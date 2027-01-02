{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:17:14Z"
  },
  "sheet": {
    "id": "2A77",
    "title": "SMD CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 92
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 1 pk 74S04, 1 7408, 2 7400, 3 7402, 1 7403, 4 7404, 1 7410, 1 7414, 1 7420, 1 7425, 1 7425, 1 7432, 1 74S51, 1 74H55, 74S64 (no count printed on that line), 3 7474, 4 74123, 1 74132, 1 74S163, 1 SWITCH, total 32 pk. The 31 chip positions drawn plus the switch make 32 when the 74S64 line counts 2 (15C and 17A are both drawn).\nsheet 1: Types from the parts list and the symbol: 2D, 8C, 19C, 19A are the four one-shot boxes with timing parts (4 x 74123; pins 1,2,3,4,13,14,15 and 9,10,11,5,12,6,7 fit the catalogue). 6B is a flip-flop box with 7474 pins (3 x 7474: 17B and 13C have 7474 printed). 17A is drawn like 15C (74S64 printed there) with an S at its foot and the same pin groups. 11C: AND-OR-INVERT 2 x 2 inputs with an S at its foot (1 x 74S51). 17C: NOR box followed by the inverter half (1 x 7432). 17D: NAND box followed by the inverter half (1 x 7408). 13B: four-input NOR like 11D (the second 7425 line). 13A: four-input NAND (1 x 7420). 2A: three-input NAND (1 x 7410). 6D: NAND box with a double line, open collector (1 x 7403). 8B, 15B, 4A: NOR boxes with pins 2,3>1 5,6>4 8,9>10 11,12>13 (3 x 7402). 8A: inverter with S printed under every one of its six gates (1 x 74S04).\nsheet 1: 6C and 4C: every gate of 6C (six inverters) and of 4C (four NANDs) is drawn with the top edge running on to the right and the bottom edge running on to the left, the Schmitt trigger mark of the ND symbol manual (docs/SYMBOL-CATALOG.md). The list has one 7414 and one 74132, so 6C is the 7414 and 4C the 74132. The NANDs 6A and 11B have plain boxes: the two 7400. The inverters 2B, 15A, 15D, 11A have plain boxes: the four 7404.\nsheet 1: The page also prints, above the title block: \"7455 endr. t. 74H55 2.10.78\" and \"11D endr. t. 7425 20.2.76\".\nsheet 1: The names at the circles are the card's own (33 = CL, 18 = DRD, 10 = M2 ...), not the I/O bus names of nord10-io-card-backplane (33 = BA1, 10 = BD0), so no connector file is named. No supply circles are drawn.\nsheet 1: 11D and 13B (7425): the strobe pins 3 and 11 are not drawn at any of the four gates; nothing is written for them.\nsheet 1: 15C and 17A (74S64): the box has dividers after the first four, the next two, the next three and the last two inputs; the groups are 11,1,12,13 / 3,2 / 6,4,5 / 10,9 on 15C and 11,12,1,13 / 2,3 / 6,5,4 / 9,10 on 17A. 2C (74H55): one divider, groups 12,10,13,11 / 1,4,2,3. 11C (74S51): groups 2,3 / 5,4 > 6 and 9,10 / 1,13 > 8.\nsheet 1: H: at the right edge the page draws +5V - 1k - a joint with the net label H - 10 uF - ground. Every \"H\" at a chip pin is this line. The 10 uF is drawn with the box-shaped plate of a polarised capacitor, the box plate on the H side; no + sign is printed.\nsheet 1: 4B: three short stubs on the right side carry the names C0, C1, C2 (no level digit) and no pin numbers; they stand above pin 11 in that order. Pins 14, 13, 12 (QA, QB, QC of the catalogue file) are placed from that order and the names, not from printed numbers. Nothing else on the page uses C0, C1 or C2.\nsheet 1: 4B pins 3, 4, 5: pin 3 runs to a ground symbol; pins 4 and 5 are joined to that wire by a bracket with a joint dot.\nsheet 1: 4C pins 4,5>6 and 4B: the wire DRD (circle 18) has a net label diamond with no name beside it; the same at CL~ (circle 33), PH14 (circle 14), B15~ (circle 45), PH5~ (circle 20), ONCYL~ (circle 35), PH8~ (circle 26), M3~ (circle 11), M0~ (circle 6), M1~ (circle 7).\nsheet 1: 2D first half: 1200 pF between pins 14 and 15, 10k from pin 15 to a bare supply bar, \"300 ns\" printed. RS (level digit 1) at 17D pin 1 is on no other pin of the page.\nsheet 1: Bare supply bars: the resistors R-2D-1, R-8C-1, R-8C-2, R-19C-2, R-6D-1 and R-4A-1 end in a bar with no text. The same bar carries +5V at R-2D-2, R-19C-1 and R-19A-1 on this page, so they are placed on +5V as inferred.\nsheet 1: 8B pins 12 and 11: pin 11 is on the wire from circle 44; pin 12 is joined to it by a bracket with a joint dot.\nsheet 1: Circle 69 carries the name WRITE CORE with level digit 1; its wire joins the wire named M0 (level digit 1) at 11C pin 2 with a joint dot. The net takes the name at the driver (4C pin 3, M0).\nsheet 1: Circle 56 is read DRO with level digit 1 (the third letter is round, not the D of DRD at circle 18).\nsheet 1: 2D second half: 100 pF between pins 6 and 7, 5,6k from pin 7 to +5V, \"150 ns\" printed; pin 9 to a ground symbol.\nsheet 1: START (circle 37) goes through 220 ohm to 6C pin 1, with 10 nF from that pin to ground. The output of 6C pin 2 is the wire with the label START and level digit 0; circle 41 is on it and has no name of its own.\nsheet 1: 8C first half: 1000 pF between pins 14 and 15, 33k from pin 15 to a bare bar, \"10 us\" printed. Second half: 33 uF between pins 6 and 7, 47k from pin 7 to a bare bar, \"170 ms\" printed. Between the inverters 6C 13>12 and 6C 11>10 a 4700 pF goes to ground. SB6 at circle 25 has \"(TIMEOUT)\" printed under it.\nsheet 1: Circle 48 has no name of its own; it is on the wire of 6B pin 8 that carries the label ME with level digit 0.\nsheet 1: 19C half with pins 6, 7: 100 pF between them, 10k from pin 7 to +5V, no time printed; pin 9 to a ground symbol. 15C pins 12 and 13: pin 12 is on the WG wire, pin 13 joined to it by a bracket with a joint dot.\nsheet 1: 19C half with pins 14, 15: 22 pF between them, 15k from pin 15 to a bare bar, no time printed.\nsheet 1: 19A: 330 pF between pins 14 and 15, 10k from pin 15 to +5V, \"1 us\" printed. 17A pins 1 and 13: pin 1 is on the wire from 15A pin 2, pin 13 joined to it by a bracket with a joint dot. M6C (circle 57) has 470 ohm to +5V.\nsheet 1: 13C READ GATE: pin 5 (Q in the catalogue file) goes to circle 16 with the name RG and level digit 0, pin 6 to the label RG with level digit 1; written as drawn. Pin 1 is not drawn. EQ (level digit 1) at 6D pin 2 is on no other pin of the page. 6D pin 3 has 470 ohm up to a bare bar.\nsheet 1: At 4A pin 3: a 1K resistor from a bare bar down to a lamp symbol (circle with a cross) with the text LED, then to the wire of 4A pin 3; on the same wire a single switch contact, drawn open, to a ground symbol. The lamp symbol is written as LAMP (pin 1 = the resistor end, pin 2 = the 4A end); no colour or polarity is printed.\nsheet 1: The switch is NOT written as a part: the drawing prints no position, type or lever number for it (the parts list has \"1 SWITCH\"). Its two ends are ground and the wire of 4A pin 3 (net 4A_3). OPEN: its position on the board and how many levers the part has.\nsheet 1: Circle 54 has no name of its own; it is on the wire with the label WF, level digit 0, \"(WRITE FORMAT)\" printed beside it.\nsheet 1: READ at 2A pin 6 has no level digit printed. Circle 52 carries the name TRANSFER with level digit 1 on the wire of 11B pin 6, which also has the label RA with level digit 1; the net takes RA.\nsheet 1: 13C pins 11 and 12: the names printed there are PH4I and AM with NO level digit. They are joined to PH4I (2D pin 13) and AM (11A pin 12), both printed with level digit 1 elsewhere, as inferred.\nsheet 1: The name at circle 36 is read SB9 with level digit 0: its first sign looks like a 5 (589), the other status names on the page are SB5, SB6, SB7. 13B pins 9 and 12: pin 9 is on the ME wire, pin 12 joined to it by a bracket with a joint dot.\nsheet 1: EQUAL (circle 55) has 390 ohm to +5V. 4C pins 9 and 10: pin 9 is on the wire from 2C pin 8, pin 10 joined to it by a bracket with a joint dot. 6B WRITE GATE: pin 2 to a ground symbol; pin 5 (Q in the catalogue file) goes to circle 22 with the name WG and level digit 0, pin 6 to the label WG with level digit 1; written as drawn.\nsheet 1: No supply pins of the chips are drawn on this page; none are written."
  },
  "parts": [
    {
      "ref": "19A",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "74H55",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "74S64",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17D",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "74S51",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17C",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "7403",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "7425",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "74S04",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "74S163",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "74132",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "7414",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-19A-1",
      "type": "C",
      "confidence": "read",
      "value": "330PF",
      "page": "1"
    },
    {
      "ref": "C-19C-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-19C-2",
      "type": "C",
      "confidence": "read",
      "value": "22PF",
      "page": "1"
    },
    {
      "ref": "C-2D-1",
      "type": "C",
      "confidence": "read",
      "value": "1200PF",
      "page": "1"
    },
    {
      "ref": "C-2D-2",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-6C-1",
      "type": "C",
      "confidence": "read",
      "value": "10NF",
      "page": "1"
    },
    {
      "ref": "C-6C-2",
      "type": "C",
      "confidence": "read",
      "value": "4700PF",
      "page": "1"
    },
    {
      "ref": "C-8C-1",
      "type": "C",
      "confidence": "read",
      "value": "1000PF",
      "page": "1"
    },
    {
      "ref": "C-8C-2",
      "type": "C",
      "confidence": "read",
      "value": "33UF",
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
      "ref": "L-4A-1",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-17D-1",
      "type": "R",
      "confidence": "read",
      "value": "470OHM",
      "page": "1"
    },
    {
      "ref": "R-19A-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-19C-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-19C-2",
      "type": "R",
      "confidence": "read",
      "value": "15KOHM",
      "page": "1"
    },
    {
      "ref": "R-2D-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-2D-2",
      "type": "R",
      "confidence": "read",
      "value": "5.6KOHM",
      "page": "1"
    },
    {
      "ref": "R-4A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-6C-2",
      "type": "R",
      "confidence": "read",
      "value": "390OHM",
      "page": "1"
    },
    {
      "ref": "R-6D-1",
      "type": "R",
      "confidence": "read",
      "value": "470OHM",
      "page": "1"
    },
    {
      "ref": "R-8C-1",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-8C-2",
      "type": "R",
      "confidence": "read",
      "value": "47KOHM",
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
      "id": "8A/12",
      "part": "8A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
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
      "id": "6C/2",
      "part": "6C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "6C/4",
      "part": "6C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "6C/6",
      "part": "6C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6C/8",
      "part": "6C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6C/10",
      "part": "6C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "6C/12",
      "part": "6C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "15A/2",
      "part": "15A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "15A/4",
      "part": "15A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "15A/6",
      "part": "15A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "15A/10",
      "part": "15A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "15A/12",
      "part": "15A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "11A/2",
      "part": "11A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "11A/4",
      "part": "11A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "11A/8",
      "part": "11A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11A/10",
      "part": "11A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "11A/12",
      "part": "11A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "15D/4",
      "part": "15D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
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
      "id": "4C/6",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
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
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "6A/3",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6A/6",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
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
      "id": "11B/3",
      "part": "11B",
      "kind": "nand",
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
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11B/11",
      "part": "11B",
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
        1,
        2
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
      "id": "6D/11",
      "part": "6D",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "2A/6",
      "part": "2A",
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
      "id": "2A/8",
      "part": "2A",
      "kind": "nand",
      "inputs": [
        10,
        9,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13A/6",
      "part": "13A",
      "kind": "nand",
      "inputs": [
        4,
        2,
        1,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13A/8",
      "part": "13A",
      "kind": "nand",
      "inputs": [
        12,
        13,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8B/1",
      "part": "8B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "8B/4",
      "part": "8B",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "8B/10",
      "part": "8B",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "8B/13",
      "part": "8B",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "15B/1",
      "part": "15B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "15B/4",
      "part": "15B",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "15B/10",
      "part": "15B",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "15B/13",
      "part": "15B",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "4A/1",
      "part": "4A",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "4A/4",
      "part": "4A",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "4A/10",
      "part": "4A",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "4A/13",
      "part": "4A",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "11D/6",
      "part": "11D",
      "kind": "nor",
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
      "id": "11D/8",
      "part": "11D",
      "kind": "nor",
      "inputs": [
        9,
        13,
        10,
        12
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13B/6",
      "part": "13B",
      "kind": "nor",
      "inputs": [
        5,
        2,
        4,
        1
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13B/8",
      "part": "13B",
      "kind": "nor",
      "inputs": [
        10,
        13,
        9,
        12
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17C/3",
      "part": "17C",
      "kind": "or",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "17C/6",
      "part": "17C",
      "kind": "or",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17C/8",
      "part": "17C",
      "kind": "or",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17D/3",
      "part": "17D",
      "kind": "and",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "17D/6",
      "part": "17D",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17D/11",
      "part": "17D",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "11C/6",
      "part": "11C",
      "kind": "and-or-invert",
      "inputs": [
        2,
        3,
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11C/8",
      "part": "11C",
      "kind": "and-or-invert",
      "inputs": [
        9,
        10,
        1,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15C/8",
      "part": "15C",
      "kind": "and-or-invert",
      "inputs": [
        11,
        1,
        12,
        13,
        3,
        2,
        6,
        4,
        5,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17A/8",
      "part": "17A",
      "kind": "and-or-invert",
      "inputs": [
        11,
        12,
        1,
        13,
        2,
        3,
        6,
        5,
        4,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2C/8",
      "part": "2C",
      "kind": "and-or-invert",
      "inputs": [
        12,
        10,
        13,
        11,
        1,
        4,
        2,
        3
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
          "at": "R-H-1.1",
          "confidence": "read"
        },
        {
          "at": "R-2D-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-2D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-8C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-8C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-19C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-19C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-19A-1.2",
          "confidence": "read"
        },
        {
          "at": "R-17D-1.1",
          "confidence": "read"
        },
        {
          "at": "R-6D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-4A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-6C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "R-H-1.2",
          "confidence": "read"
        },
        {
          "at": "C-H-1.1",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "2D.2",
          "confidence": "read"
        },
        {
          "at": "2D.3",
          "confidence": "read"
        },
        {
          "at": "17B.2",
          "confidence": "read"
        },
        {
          "at": "17B.4",
          "confidence": "read"
        },
        {
          "at": "2D.11",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "19C.11",
          "confidence": "read"
        },
        {
          "at": "19C.2",
          "confidence": "read"
        },
        {
          "at": "19C.3",
          "confidence": "read"
        },
        {
          "at": "19A.2",
          "confidence": "read"
        },
        {
          "at": "19A.3",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "C-H-1.2",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "2D.9",
          "confidence": "read"
        },
        {
          "at": "C-6C-1.2",
          "confidence": "read"
        },
        {
          "at": "C-6C-2.2",
          "confidence": "read"
        },
        {
          "at": "19C.9",
          "confidence": "read"
        },
        {
          "at": "6B.2",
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
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "11D.5",
          "confidence": "read"
        },
        {
          "at": "11D.9",
          "confidence": "read"
        },
        {
          "at": "11C.3",
          "confidence": "read"
        },
        {
          "at": "13B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CL",
      "active": "high",
      "pins": [
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "11C.5",
          "confidence": "read"
        },
        {
          "at": "2D.10",
          "confidence": "read"
        },
        {
          "at": "13A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRD",
      "active": "high",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "4B.7",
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
          "at": "2B.8",
          "confidence": "read"
        },
        {
          "at": "4C.5",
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
          "at": "4B.9",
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
          "at": "2B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SYNCHC",
      "active": "high",
      "pins": [
        {
          "at": "4B.15",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C0",
      "active": "high",
      "pins": [
        {
          "at": "4B.14",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "C1",
      "active": "high",
      "pins": [
        {
          "at": "4B.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "C2",
      "active": "high",
      "pins": [
        {
          "at": "4B.12",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "PH3",
      "active": "low",
      "printed": "PH3~",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "6A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCE",
      "active": "high",
      "pins": [
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "17B.5",
          "confidence": "read"
        },
        {
          "at": "6D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_3",
      "active": "none",
      "pins": [
        {
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_2",
      "active": "none",
      "pins": [
        {
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH14",
      "active": "high",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "2B.13",
          "confidence": "read"
        },
        {
          "at": "13A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH14",
      "active": "low",
      "printed": "PH14~",
      "pins": [
        {
          "at": "2B.12",
          "confidence": "read"
        },
        {
          "at": "15B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH4",
      "active": "low",
      "printed": "PH4~",
      "pins": [
        {
          "at": "2D.1",
          "confidence": "read"
        },
        {
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "2B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH4I",
      "active": "high",
      "pins": [
        {
          "at": "2D.13",
          "confidence": "read"
        },
        {
          "at": "15D.3",
          "confidence": "read"
        },
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "13C.11",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "2D_14",
      "active": "none",
      "pins": [
        {
          "at": "C-2D-1.1",
          "confidence": "read"
        },
        {
          "at": "2D.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_15",
      "active": "none",
      "pins": [
        {
          "at": "2D.15",
          "confidence": "read"
        },
        {
          "at": "C-2D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-2D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_4",
      "active": "none",
      "pins": [
        {
          "at": "15D.4",
          "confidence": "read"
        },
        {
          "at": "17D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RS",
      "active": "high",
      "pins": [
        {
          "at": "17D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17D_3",
      "active": "none",
      "pins": [
        {
          "at": "17D.3",
          "confidence": "read"
        },
        {
          "at": "17B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B255",
      "active": "low",
      "printed": "B255~",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "15B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_4",
      "active": "none",
      "pins": [
        {
          "at": "15B.4",
          "confidence": "read"
        },
        {
          "at": "17B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCE",
      "active": "low",
      "printed": "RCE~",
      "pins": [
        {
          "at": "17B.6",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B8191",
      "active": "low",
      "printed": "B8191~",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_13",
      "active": "none",
      "pins": [
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "11D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B15",
      "active": "low",
      "printed": "B15~",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "11D.4",
          "confidence": "read"
        },
        {
          "at": "11D.10",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        },
        {
          "at": "13B.4",
          "confidence": "read"
        },
        {
          "at": "6C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH5",
      "active": "low",
      "printed": "PH5~",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "11D.2",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15P5",
      "active": "high",
      "pins": [
        {
          "at": "11D.6",
          "confidence": "read"
        },
        {
          "at": "17C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B31",
      "active": "low",
      "printed": "B31~",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "15A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B31",
      "active": "high",
      "pins": [
        {
          "at": "15A.10",
          "confidence": "read"
        },
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "2C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH2",
      "active": "low",
      "printed": "PH2~",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "11D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15P2",
      "active": "high",
      "pins": [
        {
          "at": "11D.8",
          "confidence": "read"
        },
        {
          "at": "17C.10",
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
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        },
        {
          "at": "19C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_8",
      "active": "none",
      "pins": [
        {
          "at": "2A.8",
          "confidence": "read"
        },
        {
          "at": "8A.5",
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
          "at": "4A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WEN",
      "active": "low",
      "printed": "WEN~",
      "pins": [
        {
          "at": "4A.8",
          "confidence": "read"
        },
        {
          "at": "11C.8",
          "confidence": "read"
        },
        {
          "at": "11A.11",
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
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "6A.5",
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
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "P.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LBP5",
      "active": "high",
      "pins": [
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "15C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RG",
      "active": "high",
      "pins": [
        {
          "at": "4C.12",
          "confidence": "read"
        },
        {
          "at": "15C.9",
          "confidence": "read"
        },
        {
          "at": "11B.12",
          "confidence": "read"
        },
        {
          "at": "13C.6",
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
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "P.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M0",
      "active": "high",
      "pins": [
        {
          "at": "11C.2",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "4C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WEN",
      "active": "high",
      "pins": [
        {
          "at": "11C.4",
          "confidence": "read"
        },
        {
          "at": "11A.10",
          "confidence": "read"
        },
        {
          "at": "15C.4",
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
          "at": "11C.6",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_6",
      "active": "none",
      "pins": [
        {
          "at": "C-2D-2.1",
          "confidence": "read"
        },
        {
          "at": "2D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_7",
      "active": "none",
      "pins": [
        {
          "at": "2D.7",
          "confidence": "read"
        },
        {
          "at": "C-2D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-2D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_12",
      "active": "none",
      "pins": [
        {
          "at": "2D.12",
          "confidence": "read"
        },
        {
          "at": "6D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB7",
      "active": "low",
      "printed": "SB7~",
      "pins": [
        {
          "at": "6D.6",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRO",
      "active": "high",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "6D.12",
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
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "15B.12",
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
          "at": "15B.11",
          "confidence": "read"
        },
        {
          "at": "6C.2",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "8B.3",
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
          "at": "6D.13",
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
          "at": "6D.11",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "START",
      "active": "high",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "R-6C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_1",
      "active": "none",
      "pins": [
        {
          "at": "R-6C-1.2",
          "confidence": "read"
        },
        {
          "at": "C-6C-1.1",
          "confidence": "read"
        },
        {
          "at": "6C.1",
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
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MS",
      "active": "high",
      "pins": [
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "8B.8",
          "confidence": "read"
        },
        {
          "at": "15C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_14",
      "active": "none",
      "pins": [
        {
          "at": "C-8C-1.1",
          "confidence": "read"
        },
        {
          "at": "8C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_15",
      "active": "none",
      "pins": [
        {
          "at": "8C.15",
          "confidence": "read"
        },
        {
          "at": "C-8C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-8C-1.1",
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
          "at": "C-6C-2.1",
          "confidence": "read"
        },
        {
          "at": "6C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_10",
      "active": "none",
      "pins": [
        {
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DSTART",
      "active": "high",
      "pins": [
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_6",
      "active": "none",
      "pins": [
        {
          "at": "C-8C-2.1",
          "confidence": "read"
        },
        {
          "at": "8C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_7",
      "active": "none",
      "pins": [
        {
          "at": "8C.7",
          "confidence": "read"
        },
        {
          "at": "C-8C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-8C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_5",
      "active": "none",
      "pins": [
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "8B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_4",
      "active": "none",
      "pins": [
        {
          "at": "8B.4",
          "confidence": "read"
        },
        {
          "at": "8A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB6",
      "active": "low",
      "printed": "SB6~",
      "pins": [
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "P.25",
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
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "17A.3",
          "confidence": "read"
        },
        {
          "at": "19A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ONCYL",
      "active": "high",
      "pins": [
        {
          "at": "8A.4",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_1",
      "active": "none",
      "pins": [
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEC",
      "active": "low",
      "printed": "SEC~",
      "pins": [
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "4A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEC",
      "active": "high",
      "pins": [
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "17A.4",
          "confidence": "read"
        },
        {
          "at": "2C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ME",
      "active": "low",
      "printed": "ME~",
      "pins": [
        {
          "at": "6B.8",
          "confidence": "read"
        },
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "13B.9",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        },
        {
          "at": "4A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ME",
      "active": "high",
      "pins": [
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "13A.4",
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
          "at": "11B.9",
          "confidence": "read"
        },
        {
          "at": "6D.1",
          "confidence": "read"
        },
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "11B.5",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        },
        {
          "at": "15B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WF",
      "active": "low",
      "printed": "WF~",
      "pins": [
        {
          "at": "11B.10",
          "confidence": "read"
        },
        {
          "at": "15C.5",
          "confidence": "read"
        },
        {
          "at": "13A.2",
          "confidence": "read"
        },
        {
          "at": "11A.2",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M1F",
      "active": "high",
      "pins": [
        {
          "at": "11B.8",
          "confidence": "read"
        },
        {
          "at": "11C.10",
          "confidence": "read"
        },
        {
          "at": "11A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WG",
      "active": "high",
      "pins": [
        {
          "at": "11C.9",
          "confidence": "read"
        },
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "15C.13",
          "confidence": "read"
        },
        {
          "at": "6B.6",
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
          "at": "11A.3",
          "confidence": "read"
        },
        {
          "at": "11B.1",
          "confidence": "read"
        },
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M3",
      "active": "high",
      "pins": [
        {
          "at": "11A.4",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EQUALD",
      "active": "high",
      "pins": [
        {
          "at": "11C.13",
          "confidence": "read"
        },
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "2C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11A_8",
      "active": "none",
      "pins": [
        {
          "at": "11A.8",
          "confidence": "read"
        },
        {
          "at": "11B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE",
      "active": "high",
      "pins": [
        {
          "at": "11B.3",
          "confidence": "read"
        },
        {
          "at": "15C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH1",
      "active": "high",
      "pins": [
        {
          "at": "6C.8",
          "confidence": "read"
        },
        {
          "at": "2C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_6",
      "active": "none",
      "pins": [
        {
          "at": "C-19C-1.1",
          "confidence": "read"
        },
        {
          "at": "19C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_7",
      "active": "none",
      "pins": [
        {
          "at": "19C.7",
          "confidence": "read"
        },
        {
          "at": "C-19C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-19C-1.1",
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
          "at": "17C.9",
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
        },
        {
          "at": "15C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WF",
      "active": "high",
      "pins": [
        {
          "at": "15C.1",
          "confidence": "read"
        },
        {
          "at": "17A.6",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "11A.1",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        },
        {
          "at": "2C.12",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH4",
      "active": "high",
      "pins": [
        {
          "at": "17C.4",
          "confidence": "read"
        },
        {
          "at": "2B.10",
          "confidence": "read"
        },
        {
          "at": "17D.4",
          "confidence": "read"
        },
        {
          "at": "2C.2",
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
        },
        {
          "at": "15C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_8",
      "active": "none",
      "pins": [
        {
          "at": "15C.8",
          "confidence": "read"
        },
        {
          "at": "15B.3",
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
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "15A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WCZ",
      "active": "high",
      "pins": [
        {
          "at": "15A.4",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        },
        {
          "at": "17A.12",
          "confidence": "read"
        },
        {
          "at": "17A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_1",
      "active": "none",
      "pins": [
        {
          "at": "15B.1",
          "confidence": "read"
        },
        {
          "at": "19C.1",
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
          "at": "19C.4",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IRQ",
      "active": "high",
      "pins": [
        {
          "at": "19C.13",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_14",
      "active": "none",
      "pins": [
        {
          "at": "C-19C-2.1",
          "confidence": "read"
        },
        {
          "at": "19C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_15",
      "active": "none",
      "pins": [
        {
          "at": "19C.15",
          "confidence": "read"
        },
        {
          "at": "C-19C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-19C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH8",
      "active": "low",
      "printed": "PH8~",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "15A.1",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_2",
      "active": "none",
      "pins": [
        {
          "at": "15A.2",
          "confidence": "read"
        },
        {
          "at": "17A.1",
          "confidence": "read"
        },
        {
          "at": "17A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RA",
      "active": "high",
      "pins": [
        {
          "at": "17A.11",
          "confidence": "read"
        },
        {
          "at": "13A.10",
          "confidence": "read"
        },
        {
          "at": "11B.6",
          "confidence": "read"
        },
        {
          "at": "P.52",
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
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "15A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_12",
      "active": "none",
      "pins": [
        {
          "at": "15A.12",
          "confidence": "read"
        },
        {
          "at": "17A.2",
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
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "15A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_6",
      "active": "none",
      "pins": [
        {
          "at": "15A.6",
          "confidence": "read"
        },
        {
          "at": "17A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_14",
      "active": "none",
      "pins": [
        {
          "at": "C-19A-1.1",
          "confidence": "read"
        },
        {
          "at": "19A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_15",
      "active": "none",
      "pins": [
        {
          "at": "19A.15",
          "confidence": "read"
        },
        {
          "at": "C-19A-1.2",
          "confidence": "read"
        },
        {
          "at": "R-19A-1.1",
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
          "at": "17A.10",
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
        },
        {
          "at": "17D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M6C",
      "active": "low",
      "printed": "M6C~",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "R-17D-1.2",
          "confidence": "read"
        },
        {
          "at": "17D.13",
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
          "at": "17D.11",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WA",
      "active": "low",
      "printed": "WA~",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "11B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_11",
      "active": "none",
      "pins": [
        {
          "at": "11B.11",
          "confidence": "read"
        },
        {
          "at": "11A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AM",
      "active": "high",
      "pins": [
        {
          "at": "11A.12",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "B15",
      "active": "high",
      "pins": [
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_8",
      "active": "none",
      "pins": [
        {
          "at": "6A.8",
          "confidence": "read"
        },
        {
          "at": "13A.5",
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
        },
        {
          "at": "8A.9",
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
          "at": "13C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EQ",
      "active": "high",
      "pins": [
        {
          "at": "6D.2",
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
          "at": "R-6D-1.2",
          "confidence": "read"
        },
        {
          "at": "17D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17D_6",
      "active": "none",
      "pins": [
        {
          "at": "17D.6",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B63",
      "active": "high",
      "pins": [
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "13A.13",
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
        },
        {
          "at": "13C.3",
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
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-4A-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-4A-1.2",
          "confidence": "read"
        },
        {
          "at": "L-4A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_3",
      "active": "none",
      "pins": [
        {
          "at": "L-4A-1.2",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M5",
      "active": "low",
      "printed": "M5~",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "4A.2",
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
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "2A.4",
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
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ",
      "active": "high",
      "pins": [
        {
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "2B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_4",
      "active": "none",
      "pins": [
        {
          "at": "2B.4",
          "confidence": "read"
        },
        {
          "at": "11B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M1",
      "active": "high",
      "pins": [
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "2C.1",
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
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "17C.2",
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
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "17C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17C_3",
      "active": "none",
      "pins": [
        {
          "at": "17C.3",
          "confidence": "read"
        },
        {
          "at": "15B.8",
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
          "at": "13B.10",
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
        },
        {
          "at": "13C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EQUAL",
      "active": "low",
      "printed": "EQUAL~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "R-6C-2.2",
          "confidence": "read"
        },
        {
          "at": "6C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_6",
      "active": "none",
      "pins": [
        {
          "at": "6C.6",
          "confidence": "read"
        },
        {
          "at": "2C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_8",
      "active": "none",
      "pins": [
        {
          "at": "2C.8",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_8",
      "active": "none",
      "pins": [
        {
          "at": "4C.8",
          "confidence": "read"
        },
        {
          "at": "6B.3",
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
          "at": "4A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_13",
      "active": "none",
      "pins": [
        {
          "at": "4A.13",
          "confidence": "read"
        },
        {
          "at": "6B.4",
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
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1077",
    "partNumber": "322158",
    "title": "SMD Control",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "SMD controller. The swich on the old PCB is broken.",
    "printVersion": "V",
    "ecoVersion": "1",
    "printVersions": [
      {
        "print": "V",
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
    "leds": [
      {
        "id": "LD1",
        "color": "red",
        "text": "LD1 (red) -"
      }
    ],
    "switches": [
      {
        "text": "- (position E5) -"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1077-smd-control-files/sources/2A77-p92.png",
      "title": "2A77 SMD CONTROL (book page 92)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 92,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "SMD CONTROL",
      "source": 1,
      "sheetNumber": "2A77"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2778,
      "y": 1607,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "ref": "19A",
      "by": "tool",
      "score": 0.34
    },
    {
      "source": 1,
      "x": 2748,
      "y": 844,
      "width": 94,
      "height": 181,
      "kind": "chip",
      "ref": "19C",
      "by": "tool",
      "score": 0.388
    },
    {
      "source": 1,
      "x": 1976,
      "y": 725,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "ref": "19C",
      "by": "tool",
      "score": 0.441
    },
    {
      "source": 1,
      "x": 1035,
      "y": 1005,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.365
    },
    {
      "source": 1,
      "x": 2151,
      "y": 2124,
      "width": 94,
      "height": 182,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 562,
      "y": 992,
      "width": 93,
      "height": 181,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.356
    },
    {
      "source": 1,
      "x": 590,
      "y": 1491,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1241,
      "y": 2109,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0.533
    },
    {
      "source": 1,
      "x": 2154,
      "y": 1550,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1945,
      "y": 2036,
      "width": 64,
      "height": 241,
      "kind": "gate",
      "ref": "2C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.417
    },
    {
      "source": 1,
      "x": 3079,
      "y": 1209,
      "width": 63,
      "height": 330,
      "kind": "gate",
      "ref": "17A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.815
    },
    {
      "source": 1,
      "x": 2419,
      "y": 844,
      "width": 66,
      "height": 328,
      "kind": "gate",
      "ref": "15C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.788
    },
    {
      "source": 1,
      "x": 2005,
      "y": 1550,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "17D",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.478
    },
    {
      "source": 1,
      "x": 1475,
      "y": 549,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "17D",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.497
    },
    {
      "source": 1,
      "x": 3225,
      "y": 1589,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "17D",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.377
    },
    {
      "source": 1,
      "x": 2448,
      "y": 519,
      "width": 66,
      "height": 123,
      "kind": "gate",
      "ref": "11C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.43
    },
    {
      "source": 1,
      "x": 1684,
      "y": 991,
      "width": 63,
      "height": 124,
      "kind": "gate",
      "ref": "11C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.448
    },
    {
      "source": 1,
      "x": 2213,
      "y": 828,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "ref": "17C",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.37
    },
    {
      "source": 1,
      "x": 856,
      "y": 2039,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "17C",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.36
    },
    {
      "source": 1,
      "x": 2213,
      "y": 1006,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "17C",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.371
    },
    {
      "source": 1,
      "x": 3226,
      "y": 604,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.382
    },
    {
      "source": 1,
      "x": 1798,
      "y": 1566,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "6D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.535
    },
    {
      "source": 1,
      "x": 2959,
      "y": 501,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "6D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.498
    },
    {
      "source": 1,
      "x": 2213,
      "y": 1109,
      "width": 34,
      "height": 122,
      "kind": "gate",
      "ref": "13B",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.413
    },
    {
      "source": 1,
      "x": 1152,
      "y": 1993,
      "width": 34,
      "height": 123,
      "kind": "gate",
      "ref": "13B",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.393
    },
    {
      "source": 1,
      "x": 1005,
      "y": 1978,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "15B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.301
    },
    {
      "source": 1,
      "x": 2599,
      "y": 961,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "15B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.308
    },
    {
      "source": 1,
      "x": 1420,
      "y": 697,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "15B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.737
    },
    {
      "source": 1,
      "x": 3137,
      "y": 723,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "15B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.482
    },
    {
      "source": 1,
      "x": 1976,
      "y": 1917,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.308
    },
    {
      "source": 1,
      "x": 2123,
      "y": 1904,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.342
    },
    {
      "source": 1,
      "x": 2718,
      "y": 193,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.677
    },
    {
      "source": 1,
      "x": 381,
      "y": 1829,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.577
    },
    {
      "source": 1,
      "x": 1976,
      "y": 1403,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "ref": "13A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.691
    },
    {
      "source": 1,
      "x": 2005,
      "y": 1640,
      "width": 34,
      "height": 122,
      "kind": "gate",
      "ref": "13A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.438
    },
    {
      "source": 1,
      "x": 2125,
      "y": 432,
      "width": 32,
      "height": 119,
      "kind": "gate",
      "ref": "11D",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.402
    },
    {
      "source": 1,
      "x": 2125,
      "y": 294,
      "width": 33,
      "height": 109,
      "kind": "gate",
      "ref": "11D",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.488
    },
    {
      "source": 1,
      "x": 976,
      "y": 905,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.502
    },
    {
      "source": 1,
      "x": 1974,
      "y": 210,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.35
    },
    {
      "source": 1,
      "x": 827,
      "y": 1595,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "8B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.544
    },
    {
      "source": 1,
      "x": 830,
      "y": 1123,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "ref": "8B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.571
    },
    {
      "source": 1,
      "x": 324,
      "y": 491,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.579
    },
    {
      "source": 1,
      "x": 2570,
      "y": 179,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.57
    },
    {
      "source": 1,
      "x": 976,
      "y": 815,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "8A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.518
    },
    {
      "source": 1,
      "x": 945,
      "y": 1595,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "8A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.754
    },
    {
      "source": 1,
      "x": 2094,
      "y": 1432,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "8A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.718
    },
    {
      "source": 1,
      "x": 917,
      "y": 1065,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "8A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.609
    },
    {
      "source": 1,
      "x": 1567,
      "y": 225,
      "width": 91,
      "height": 181,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2749,
      "y": 489,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1565,
      "y": 638,
      "width": 92,
      "height": 179,
      "kind": "chip",
      "ref": "17B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2448,
      "y": 169,
      "width": 35,
      "height": 89,
      "kind": "gate",
      "ref": "2A",
      "gate": 1,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 381,
      "y": 2051,
      "width": 35,
      "height": 95,
      "kind": "gate",
      "ref": "2A",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 770,
      "y": 224,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.705
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 92,
        "sheetNumber": "2A77",
        "revision": "1077/V",
        "title": "SMD CONTROL",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322158-3.jpg",
        "catalogueFile": "322158/322158-Component Side - PCB Version V old.jpg",
        "side": "component",
        "version": "V",
        "variant": "old",
        "caption": "Component side, PCB version V, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322158-4.jpg",
        "catalogueFile": "322158/322158-Solder Side - PCB Version V old.jpg",
        "side": "solder",
        "version": "V",
        "variant": "old",
        "caption": "Solder side, PCB version V, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322158-1.jpg",
        "catalogueFile": "322158/322158-Component Side - PCB Version V new.jpg",
        "side": "component",
        "version": "V",
        "variant": "new",
        "caption": "Component side, PCB version V, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322158-2.jpg",
        "catalogueFile": "322158/322158-Solder Side - PCB Version V new.jpg",
        "side": "solder",
        "version": "V",
        "variant": "new",
        "caption": "Solder side, PCB version V, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322158.html",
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
    "summary": "SMD / ECC disk controllers (one emulator class, three card families)",
    "addresses": [
      {
        "range": "1540-1547",
        "setting": "Disk System I",
        "ident": "17",
        "levels": "11",
        "dma": "yes (1092 buffered DMA)",
        "source": "ND-11.013.01A App. N.1, sec 7 (\"wired to interrupt level 11\"), sec 9.10, App. D",
        "confidence": "proven",
        "status": "PROVEN (address, level); ident 17 MATCHES-SINTRAN (BDISTABLE s3vs-4.symb:17232)",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "range": "1550-1557 (\"add 10 octal\")",
        "setting": "Disk System II",
        "ident": "20",
        "levels": "11",
        "dma": "yes",
        "source": "ND-11.013.01A App. N.1, App. D",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "range": "540-547 / 550-557",
        "setting": "emulator #3 / #4",
        "ident": "2 / 6",
        "levels": "11",
        "source": "see SMD addressing table below",
        "confidence": "inferred",
        "status": "ident MATCHES-SINTRAN, address EMULATOR-ONLY",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "range": "1540-1547 \"Big Disk System 1\"",
        "setting": "8",
        "ident": "17",
        "levels": "11",
        "dma": "yes",
        "source": "ND-06.015.02 D.11.2; level from SINTRAN ITB11+16/BIGDI (s3vs-4.symb:76801)",
        "confidence": "proven",
        "status": "PROVEN (address, ident); level MATCHES-SINTRAN",
        "note": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\")"
      },
      {
        "range": "1550-1557 \"Big Disk System 2\"",
        "setting": "9",
        "ident": "20",
        "levels": "11",
        "dma": "yes",
        "source": "ND-06.015.02 D.11.2",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\")"
      },
      {
        "range": "\"unused\"",
        "setting": "0-7, 10-15",
        "source": "ND-06.015.02 D.11.2",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\")"
      },
      {
        "range": "1540-1547",
        "setting": "0",
        "ident": "17 / 17",
        "levels": "11",
        "dma": "yes",
        "source": "SMD.cs:914-921; device_smd.c:2467-2470, 2494; ND-11.020.01 sec 2 (\"Standard device no. 1540,1550; ident 17,20; level 11\") and sec 6.4.1; SINTRAN HDEV 1540 (s3vs-4.symb:3141-3152), BDISTABLE ident 17 (s3vs-4.symb:17232)",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01"
      },
      {
        "range": "1550-1557",
        "setting": "1",
        "ident": "20 / 20",
        "levels": "11",
        "dma": "yes",
        "source": "SMD.cs:923-930; device_smd.c:2472-2475; ND-11.020.01 sec 6.4.1 (prints \"1550-1547\" - OCR); SINTRAN HDEV 1550 (s3vs-4.symb:3184-3195)",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01"
      },
      {
        "range": "540-547",
        "setting": "2",
        "ident": "2 / 23",
        "levels": "11",
        "dma": "yes",
        "source": "SMD.cs:932-939; device_smd.c:2477-2480; SINTRAN BDISTABLE \"BIGD3, 565, 2\" (s3vs-4.symb:17233)",
        "confidence": "inferred",
        "status": "ident 2: MATCHES-SINTRAN (RetroCore); nd100x 023: CONFLICT with SINTRAN and RetroCore (the nd100x comment even says \"Octal 02\"). Address 540: EMULATOR-ONLY (SINTRAN's BIGD3 hardware device number not found in s3vs-4.symb - only BIGDI and BIGD2 have an MBSMD line); no thumbwheel setting for it on 3044/3019",
        "note": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01"
      },
      {
        "range": "550-557",
        "setting": "3",
        "ident": "6 / 6",
        "levels": "11",
        "dma": "yes",
        "source": "SMD.cs:940-947; device_smd.c:2482-2485; SINTRAN \"BIGD4, 566, 6\" (s3vs-4.symb:17233)",
        "confidence": "inferred",
        "status": "ident 6 MATCHES-SINTRAN; address EMULATOR-ONLY",
        "note": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01"
      }
    ],
    "registers": [
      {
        "offset": "0",
        "iox": "1540",
        "access": "read",
        "source": "CWR15=0: Read core address; CWR15=1: Read core address; Manual note: one 16-bit register; bits 16-17 on 1155",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "1",
        "iox": "1541",
        "access": "write",
        "source": "CWR15=0: Load core address; CWR15=1: Load core address; Manual note: NOT \"count memory address\" as on 3043/3044",
        "confidence": "proven",
        "status": "PROVEN; emulators do the 15 MHz \"count\" function for this type too (CONFLICT)",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "2",
        "iox": "1542",
        "access": "read",
        "source": "CWR15=0: Read seek condition; CWR15=1: Read ECC count",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "3",
        "iox": "1543",
        "access": "write",
        "source": "CWR15=0: Load block address I; CWR15=1: Load block address II",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "4",
        "iox": "1544",
        "access": "read",
        "source": "CWR15=0: Read status; CWR15=1: Read ECC pattern",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "5",
        "iox": "1545",
        "access": "write",
        "source": "CWR15=0: Load control word; CWR15=1: Load control word",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "6",
        "iox": "1546",
        "access": "read",
        "source": "CWR15=0: Read block address I; CWR15=1: Read block address II; Manual note: \"implemented for maintenance purposes only. By first loading a control word with bit 3 (Test Mode) this instruction will return the previously loaded block address\"",
        "confidence": "proven",
        "status": "PROVEN; emulators return it in any mode (difference)",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "7",
        "iox": "1547",
        "access": "write",
        "source": "CWR15=0: Load word count; CWR15=1: Load ECC control; Manual note: \"Each transfer is limited to one track (18 sectors)\"",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "0",
        "iox": "1540",
        "access": "read",
        "meaning": "3043/3044: two reads, bits 0-15 then 16-23 (upper byte undefined); ECC: one 16-bit read",
        "source": "CWR15: 0; Register: Read memory address; RetroCore: SMD.cs:1059-1078; nd100x: device_smd.c:537-549; SINTRAN: RCA read twice in BRSR6, second masked 0377 as bank (s3vs-4.symb:26716-26737); Manual: ND-11.020.01 2.1; ND-11.013.01A N.1",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "0",
        "iox": "1540",
        "access": "read",
        "meaning": "24 bits, two reads, same flip-flop",
        "source": "CWR15: 1; Register: Read word count; RetroCore: SMD.cs:1029-1057; nd100x: device_smd.c:512-529; SINTRAN: not used; Manual: ND-11.020.01 2.1",
        "confidence": "proven",
        "status": "PROVEN (15 MHz); ECC manual has \"read core address\" here instead - emulators give word count for ECC type too (CONFLICT, ECC only)",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "1",
        "iox": "1541",
        "access": "write",
        "meaning": "15 MHz: two writes, first = bits 16-23, second = bits 0-15",
        "source": "CWR15: 0; Register: Load memory address; RetroCore: SMD.cs:1300-1346; nd100x: device_smd.c:766-797; SINTRAN: LCA written CMAD1 (bank) then CMAD2 (BLCA1/BLCA3, s3vs-4.symb:26431-26434); Manual: ND-11.020.01 2.2",
        "confidence": "proven",
        "status": "PROVEN + MATCHES-SINTRAN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "1",
        "iox": "1541",
        "access": "write",
        "meaning": "maintenance: after control word 102010 each write adds 1 to address, subtracts 1 from word count",
        "source": "CWR15: 1; Register: Count memory address and word count; RetroCore: SMD.cs:1282-1299 (only if test mode AND marginal bit); nd100x: device_smd.c:752-765 (same); SINTRAN: not used; Manual: ND-11.020.01 2.2",
        "confidence": "proven",
        "status": "PROVEN (15 MHz only; ECC manual: still \"load core address\")",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "2",
        "iox": "1542",
        "access": "read",
        "meaning": "see bit table",
        "source": "CWR15: 0; Register: Read seek condition; RetroCore: SMD.cs:1086-1145; nd100x: device_smd.c:557-632; SINTRAN: BRSC5/BRSC6/BRSC1, WSEEK (IP-P2-DISK-START.NPL:469); Manual: ND-11.020.01 2.3; ND-11.013.01A N.4",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "2",
        "iox": "1542",
        "access": "read",
        "meaning": "bit displacement + 2 to last error bit",
        "source": "CWR15: 1; Register: Read ECC count; RetroCore: SMD.cs:1081-1085 (eccCount, never computed: M8 does nothing); nd100x: device_smd.c:553-556; SINTRAN: BRSC3/BRSC4: count must be 2..8249; 8249 (20071 octal) = not correctable; > 8203 = data already OK (s3vs-4.symb:26236-26238, 26272-26281); Manual: ND-11.020.01 2.3",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "3",
        "iox": "1543",
        "access": "write",
        "meaning": "bits 0-7 sector, 8-15 surface",
        "source": "CWR15: 0; Register: Load block address I; RetroCore: SMD.cs:1348-1374; nd100x: device_smd.c:799-815; SINTRAN: BLBA1 (s3vs-4.symb:26419); Manual: ND-11.020.01 2.4",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "3",
        "iox": "1543",
        "access": "write",
        "meaning": "cylinder bits 0-15",
        "source": "CWR15: 1; Register: Load block address II; RetroCore: same; nd100x: same; SINTRAN: BLBA3; for functions 043/044 (read/write format table) SINTRAN sets bit 15 of the cylinder word (s3vs-4.symb:26422-26430); Manual: ND-11.020.01 2.4",
        "confidence": "proven",
        "status": "PROVEN; bit 15 use: MATCHES-SINTRAN only, no manual meaning found, emulators take the cylinder as all 16 bits",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "4",
        "iox": "1544",
        "access": "read",
        "meaning": "see bit table; resets the memory-address / word-count flip-flop",
        "source": "CWR15: 0; Register: Read status; RetroCore: SMD.cs:1194-1222 (ReadStatusRegister SMD.cs:670-696); nd100x: device_smd.c:682-707; SINTRAN: BRSR1/2/3/8 (s3vs-4.symb:26039-26051, 26414); \"CLEAR UPPER/LOWER CORE ADDR. FLIP-FLOP\" (s3vs-4.symb:26417); Manual: ND-11.020.01 2.5, 2.1; ND-11.013.01A N.5",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "4",
        "iox": "1544",
        "access": "read",
        "meaning": "bits 0-10 pattern, 11-15 fixed signature",
        "source": "CWR15: 1; Register: Read ECC pattern; RetroCore: SMD.cs:1148-1193; nd100x: device_smd.c:636-681; SINTRAN: BRSR4 (11-bit pattern, s3vs-4.symb:26257-26266); BRSR5 interface test (s3vs-4.symb:26486-26494); Manual: ND-11.020.01 2.5; ND-11.013.01A N.7",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "5",
        "iox": "1545",
        "access": "write",
        "meaning": "see bit table; bit 15 selects the bank for all other offsets",
        "source": "CWR15: any; Register: Load control word; RetroCore: SMD.cs:1375-1587; nd100x: device_smd.c:817-982; SINTRAN: BLCO1, BLCOF, BLCOG, BLCOH, BLCO8; BSEEK, WSEEK; Manual: ND-11.020.01 2.6; ND-11.013.01A N.3",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "6",
        "iox": "1546",
        "access": "read",
        "meaning": "last transferred sector address",
        "source": "CWR15: 0; Register: Read block address I; RetroCore: SMD.cs:1228-1244; nd100x: device_smd.c:710-719; SINTRAN: not used; Manual: ND-11.020.01 2.7",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "6",
        "iox": "1546",
        "access": "read",
        "meaning": "cylinder",
        "source": "CWR15: 1; Register: Read block address II; RetroCore: same; nd100x: same; SINTRAN: not used; Manual: ND-11.020.01 2.7",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "7",
        "iox": "1547",
        "access": "write",
        "meaning": "15 MHz: 24 bits, two writes (upper 8 first)",
        "source": "CWR15: 0; Register: Load word count; RetroCore: SMD.cs:1676-1716; nd100x: device_smd.c:1066-1088; SINTRAN: LWC written SVLWK (upper) then SVLWC (BLWC2/BLWC1, s3vs-4.symb:26435-26438); Manual: ND-11.020.01 2.8",
        "confidence": "proven",
        "status": "PROVEN + MATCHES-SINTRAN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "7",
        "iox": "1547",
        "access": "write",
        "meaning": "one write; see bit table",
        "source": "CWR15: 1; Register: Load ECC control; RetroCore: SMD.cs:1599-1675; nd100x: device_smd.c:1021-1064; SINTRAN: RESEC writes 1 + layout word 5 (\"FORMAT (0 OR 020)\") with CWR15=1 (s3vs-4.symb:26706-26713); Manual: ND-11.020.01 2.8",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      }
    ],
    "bits": [
      {
        "register": "Control word",
        "bit": "2",
        "access": "write",
        "source": "ECC manual: activate (row missing in the N.3.1 table - OCR - but N.3.4 says \"given together with bit 2 (activate device)\"); Emulator ECC type: activate",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Control word",
        "bit": "5, 6",
        "access": "write",
        "source": "ECC manual: address bits 16, 17; Emulator ECC type: address bits 16-17 (SMD.cs:1435-1438; device_smd.c:885-888)",
        "confidence": "proven",
        "status": "PROVEN, both emulators match"
      },
      {
        "register": "Control word",
        "bit": "7-9",
        "access": "write",
        "source": "ECC manual: unit select, \"unit number (0-7) has to be set up in bits 7-9\" (N.3.2); \"maximum 4 units\"; Emulator ECC type: 3 bits, units 4-7 select no drive",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Control word",
        "bit": "10",
        "access": "write",
        "source": "ECC manual: marginal recovery (N.3.3; the N.3.1 table prints \"11-14 Marginal recovery\" - OCR); Emulator ECC type: bit 10",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Control word",
        "bit": "11-14",
        "access": "write",
        "source": "ECC manual: M0-M8 (no M9 on this controller); Emulator ECC type: M0-M9 decoded",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Seek condition",
        "bit": "0-7",
        "access": "write",
        "source": "ECC manual: seek complete units 0-7; Emulator ECC type: RetroCore returns bits 0-3 only (SMD.cs:1127); nd100x 8 bits (device_smd.h:212)",
        "confidence": "proven",
        "status": "PROVEN; RetroCore differs"
      },
      {
        "register": "Seek condition",
        "bit": "8-10",
        "access": "write",
        "source": "ECC manual: unit select; Emulator ECC type: 3 bits both",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Seek condition",
        "bit": "12",
        "access": "write",
        "source": "ECC manual: \"Not defined\"; Emulator ECC type: 0 for this type",
        "confidence": "proven",
        "status": "PROVEN (15 MHz manual: \"always 0 on the NORD-10 controller\")"
      },
      {
        "register": "Status",
        "bit": "5",
        "access": "write",
        "source": "ECC manual: \"Illegal load, i.e. load while status bit 2 is true or load of block address while the unit is not on cylinder\"; Emulator ECC type: RetroCore: active only; nd100x: active, or not on cylinder for memory address, block address and word count (device_smd.c:2115-2129)",
        "confidence": "proven",
        "status": "PROVEN; RetroCore misses the not-on-cylinder half, nd100x applies it to more registers than the manual names"
      },
      {
        "register": "Status",
        "bit": "12",
        "access": "write",
        "source": "ECC manual: abnormal completion: loss of ready, address mismatch when not formatting, fault, illegal load while busy, timeout (sec 7.2.3); Emulator ECC type: RetroCore never sets it (SMD.cs:500 \"Not implemented\"); nd100x sets it on every error (device_smd.c:2284)",
        "confidence": "proven",
        "status": "PROVEN; both emulators differ from the manual's list"
      },
      {
        "register": "Status",
        "bit": "15",
        "access": "write",
        "source": "ECC manual: \"Register multiplex bit (from CWR bit 15)\"; Emulator ECC type: CWR15 (SMD.cs:693; device_smd.c:844-845)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "ECC pattern",
        "bit": "11-14",
        "access": "write",
        "source": "ECC manual: \"Set to logical one\"; Emulator ECC type: 11-14 = 1 (SMD.cs:1175-1183; device_smd.c:658-667)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "ECC pattern",
        "bit": "15",
        "access": "write",
        "source": "ECC manual: CWR bit 15; Emulator ECC type: 1",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "ECC control",
        "bit": "0-2",
        "access": "write",
        "source": "ECC manual: reset ECC, force parity error, long; no format bits; Emulator ECC type: bits 0-6 accepted",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "0",
        "name": "Enable interrupt on device not active",
        "meaning": "interrupt at end of operation",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.6; ND-11.013.01A N.3.1; SMD.cs:1412-1418; device_smd.c:877-882; SINTRAN \"AAA 5 % ACTIVATE & ENABLE INTERRUPT\" (s3vs-4.symb:26632)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "1",
        "name": "Enable interrupt on errors",
        "access": "write",
        "source": "Sources: same; SMD.cs:1420-1423; device_smd.c:879",
        "confidence": "proven",
        "status": "PROVEN (SINTRAN never sets it)"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "2",
        "name": "Activate device operation",
        "meaning": "starts the op in bits 11-14",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.6; SMD.cs:1425-1428, 1552-1574; device_smd.c:869, 933-966; SINTRAN 020004 = M4 + bit 2 (IP-P2-DISK-START.NPL:446)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "3",
        "name": "Test mode",
        "meaning": "data from internal generator",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.6, 4.4; SMD.cs:1430; SINTRAN BSET ONE 30 commented out (s3vs-4.symb:26043)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "4",
        "name": "Device clear",
        "meaning": "clears active and error bits; resets flip-flop and ECC",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.6, 2.8; ND-11.013.01A N.3.1 and 7.2.2 (\"programmed master clear\"); SMD.cs:1462-1504; device_smd.c:893-923",
        "confidence": "proven",
        "status": "PROVEN; both emulators also zero core address, block address and word count (not stated in either manual - EMULATOR-ONLY)"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "5-6",
        "name": "Address bits 16-17 (ECC); \"Not used\" (15 MHz)",
        "access": "write",
        "source": "Sources: ND-11.013.01A N.3.1 vs ND-11.020.01 2.6; SMD.cs:1435-1438; device_smd.c:885-888; SINTRAN always puts CMAD1 bits 0-1 here (s3vs-4.symb:26605-26608)",
        "confidence": "proven",
        "status": "PROVEN per card"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "7-9",
        "name": "Unit select",
        "meaning": "ECC: bits 7-9 (0-7, max 4 units); 15 MHz: bits 7-8 (0-3), bit 9 \"Not used\"",
        "access": "write",
        "source": "Sources: ND-11.013.01A 2.1.1, N.3.2; ND-11.020.01 2.6; SMD.cs:1440 (3 bits); device_smd.c:890, 2243-2264 (3 bits, units 4-7 select no drive); SINTRAN mask 0700 shifted left 1 = bits 7-9 (s3vs-4.symb:26026-26028, 26609-26611)",
        "confidence": "unknown",
        "status": "CONFLICT between the two manuals on bit 9; emulators and SINTRAN use 3 bits"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "10",
        "name": "Marginal recovery cycle",
        "meaning": "9-step servo offset / strobe cycle on M0, M2, M3",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.6; SMD.cs:1456 (stored, no effect); SINTRAN BSET ONE 120 (s3vs-4.symb:26332)",
        "confidence": "proven",
        "status": "PROVEN; emulators store it only"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "11-14",
        "name": "Device operation M0-M9",
        "meaning": "M0 read, M1 write, M2 read parity, M3 compare, M4 initiate seek, M5 write format, M6 seek complete search, M7 return to zero, M8 run ECC, M9 select/release (15 MHz only)",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.6; SMD.cs:1457, 1873-2183; device_smd.c:1422-1946; SINTRAN 030005 = M6 + int + active (IP-P2-DISK-START.NPL:466), 40005 = M8 (s3vs-4.symb:26244)",
        "confidence": "proven",
        "status": "PROVEN. RetroCore M8 does nothing and never ends the operation (SMD.cs:2181-2182), M9 not in the switch; nd100x ends both at once (device_smd.c:1920-1942)"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "15",
        "name": "Register multiplex bit",
        "meaning": "selects bank",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.6; SMD.cs:1506; device_smd.c:844-845; SINTRAN BSET ONE 170 / BONE 17",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "0",
        "name": "Controller not active, interrupt enabled",
        "meaning": "copy of control word bit 0; cleared at IDENT",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SMD.cs:474, 999-1007; device_smd.c:1115-1134",
        "confidence": "proven",
        "status": "PROVEN (clear at IDENT: EMULATOR-ONLY)"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "1",
        "name": "Error interrupt enabled",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SMD.cs:475",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "2",
        "name": "Controller active",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SINTRAN BSKP ZRO 20 \"CONTROLLER ACTIV?\" (s3vs-4.symb:26041), \"NOT ACTIVE AFTER ACTIVATE\" (s3vs-4.symb:26443-26444, 26764)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "3",
        "name": "Controller finished with a device operation",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; WSEEK \"IF A NBIT 3 GO L1 % NOT FINISHED\" (IP-P2-DISK-START.NPL:461)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "4",
        "name": "Inclusive OR of errors (bits 5-13)",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; ND-11.013.01A N.5 and 7.1 (\"5, 6, 7, 8, 9, 10, 11, 12 and 13\"); WSEEK \"IF A BIT 4 GO CTRLR % ERROR\" (IP-P2-DISK-START.NPL:460)",
        "confidence": "proven",
        "status": "PROVEN. CONFLICT with both emulators: RetroCore ORs 5-11 only (ErrorMask SMD.cs:507); nd100x ORs 5,6,7,8,9,10 plus seek-condition bit 11 and leaves out 11-13 (device_smd.c:688-693). OCR doubt: ND-11.020.01 also prints \"Bit 13: Inclusive OR of bits 5, 6, 7, 8 and 13\" under the table"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "5",
        "name": "Illegal load",
        "meaning": "15 MHz: load of any register while bit 2 true; ECC: also load of block address while not on cylinder",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; ND-11.013.01A N.5; SMD.cs:1302-1310, 1349-1355, 1402-1407, 1593-1597; device_smd.c:2115-2129",
        "confidence": "proven",
        "status": "PROVEN; emulators differ (see group A)"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "6",
        "name": "Timeout",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SMD.cs:2575-2577 (M6 with no seek, 500 ms)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "7",
        "name": "Hardware error",
        "meaning": "disk fault, missing read clocks, missing servo clocks, ECC parity error",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SMD.cs:1557, 1651, 1758",
        "confidence": "proven",
        "status": "PROVEN (setting it for a GO to a unit with no pack: EMULATOR-ONLY, from DISC-TEMA)"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "8",
        "name": "Address mismatch",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SMD.cs:1795, 1855",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "9",
        "name": "Data error",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SINTRAN \"BSKP ONE 110 DA % SKIP IF DATA ERROR\" (s3vs-4.symb:26217)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "10",
        "name": "Compare error",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "11",
        "name": "DMA channel error",
        "meaning": "FIFO over/underrun or ND-100 bus error",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SINTRAN \"BSKP ONE 0130 ... NOT DMA-ERROR\" (s3vs-4.symb:26111-26112); RetroCore SMD.cs:499, 2119; nd100x never sets it (notUsed11, device_smd.h:120)",
        "confidence": "proven",
        "status": "PROVEN; nd100x differs"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "12",
        "name": "Abnormal completion",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; ND-11.013.01A 7.2.3",
        "confidence": "proven",
        "status": "PROVEN; RetroCore never sets; nd100x on every error (device_smd.c:2284)"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "13",
        "name": "Disk unit not ready",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SMD.cs:684-690; device_smd.c:695-706",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "14",
        "name": "On cylinder",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SINTRAN \"BSKP ONE 160 DA % ON CYLINDER?\" (s3vs-4.symb:26052), BRSR8 wait loop (s3vs-4.symb:26414-26418)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "15",
        "name": "Read-back of control word bit 15",
        "meaning": "15 MHz: \"Always 0\" (because CWR15=1 shows the ECC pattern instead); ECC: register multiplex bit",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; ND-11.013.01A N.5; WSEEK \"IF A BIT 17 THEN % MUST RESET CWR\" (IP-P2-DISK-START.NPL:458)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - ECC pattern register (offset 4, read, CWR15 = 1)",
        "bit": "0-10",
        "access": "read",
        "source": "3043/3044: error pattern, right-justified; NORD-10 ECC: same; 3018/3019 (SINTRAN only): same; RetroCore / nd100x: always 0 (no M8) SMD.cs:1171; device_smd.c:654",
        "confidence": "proven",
        "status": "PROVEN; emulators never fill it"
      },
      {
        "register": "Bit table - ECC pattern register (offset 4, read, CWR15 = 1)",
        "bit": "11-13",
        "access": "read",
        "source": "3043/3044: always 1; NORD-10 ECC: 1; 3018/3019 (SINTRAN only): 1; RetroCore / nd100x: 1",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - ECC pattern register (offset 4, read, CWR15 = 1)",
        "bit": "14",
        "access": "read",
        "source": "3043/3044: always 0; NORD-10 ECC: 1; 3018/3019 (SINTRAN only): 1 (SINTRAN \"10 KHZ INTERFACE\" = 174000); RetroCore / nd100x: 1 for ECC/BIG, 0 for 10 and 15 MHz",
        "confidence": "proven",
        "status": "PROVEN for 3043/3044 and ECC; CONFLICT for the 10 MHz type"
      },
      {
        "register": "Bit table - ECC pattern register (offset 4, read, CWR15 = 1)",
        "bit": "15",
        "access": "read",
        "source": "3043/3044: 1 (CWR15); NORD-10 ECC: CWR15; 3018/3019 (SINTRAN only): 1; RetroCore / nd100x: 1",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Seek condition (offset 2, read, CWR15 = 0)",
        "bit": "0-3 (15 MHz) / 0-7 (ECC)",
        "meaning": "seek complete per unit, set only after an initiate seek for that unit, lasts until a transfer",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.3; ND-11.013.01A N.4; WSEEK tests bits 0-3 (IP-P2-DISK-START.NPL:472-479); SMD.cs:1127 (bits 0-3); device_smd.c:2019 (8-bit field)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Seek condition (offset 2, read, CWR15 = 0)",
        "bit": "8-9 (15 MHz) / 8-10 (ECC)",
        "meaning": "unit selected by last control word",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.3; ND-11.013.01A N.4; SMD.cs:1129 and device_smd.c:612 (3 bits)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Seek condition (offset 2, read, CWR15 = 0)",
        "bit": "11",
        "meaning": "seek error, cleared only by M7 (or master clear)",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.3",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Seek condition (offset 2, read, CWR15 = 0)",
        "bit": "12",
        "meaning": "15 MHz: always 1; NORD-10: 0 / \"not defined\"",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.3; ND-11.013.01A N.4; SINTRAN BRSC1 \"BSKP ONE 0140 ... N10 INTERFACE, OR OK\" (s3vs-4.symb:26732-26734); SMD.cs:1132-1136; device_smd.c:597-625",
        "confidence": "proven",
        "status": "PROVEN + MATCHES-SINTRAN"
      },
      {
        "register": "Bit table - Seek condition (offset 2, read, CWR15 = 0)",
        "bit": "13",
        "meaning": "ECC correctable (after M8)",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.3; SINTRAN \"BSKP ZRO 150 DT ... CORRECTABLE\" (s3vs-4.symb:26230-26231)",
        "confidence": "proven",
        "status": "PROVEN; never set by emulators"
      },
      {
        "register": "Bit table - Seek condition (offset 2, read, CWR15 = 0)",
        "bit": "14",
        "meaning": "ECC parity error (also sets status bit 7)",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.3",
        "confidence": "proven",
        "status": "PROVEN; never set by emulators (force-parity sets status 7 only, SMD.cs:1645-1652)"
      },
      {
        "register": "Bit table - Seek condition (offset 2, read, CWR15 = 0)",
        "bit": "15",
        "meaning": "error was in the address field",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.3; SINTRAN \"BSKP ZRO 170 DA % SKIP IF NOT ADDRESS FIELD\" (s3vs-4.symb:26224)",
        "confidence": "proven",
        "status": "PROVEN; never set"
      },
      {
        "register": "Bit table - ECC control (offset 7, write, CWR15 = 1)",
        "bit": "0",
        "name": "Reset ECC",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.8; ND-11.013.01A N.8; SINTRAN RESEC \"SAA 1\" (s3vs-4.symb:26710); SMD.cs:1641",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - ECC control (offset 7, write, CWR15 = 1)",
        "bit": "1",
        "name": "Force parity error (maintenance)",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.8; SMD.cs:1645-1652 sets status 7",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - ECC control (offset 7, write, CWR15 = 1)",
        "bit": "2",
        "name": "Long (64 extra bits per sector)",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.8; SMD.cs:1655-1666, 1862",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - ECC control (offset 7, write, CWR15 = 1)",
        "bit": "3-4",
        "name": "Format A, B: 00 old 1 KB first address checked; 10 old 1 KB all checked; 01 new 1 KB all checked; 11 new 0.5 KB",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.8; SINTRAN layout word 5 \"FORMAT (0 OR 020)\" (s3vs-4.symb:25929) i.e. bit 4",
        "confidence": "proven",
        "status": "PROVEN (15 MHz only); emulators store, do not act on them"
      },
      {
        "register": "Bit table - ECC control (offset 7, write, CWR15 = 1)",
        "bit": "5",
        "name": "Format C (address and data during format)",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.8",
        "confidence": "proven",
        "status": "PROVEN; not emulated"
      },
      {
        "register": "Bit table - ECC control (offset 7, write, CWR15 = 1)",
        "bit": "6",
        "name": "Format D (read maker's defect list)",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.8",
        "confidence": "proven",
        "status": "PROVEN; not emulated"
      },
      {
        "register": "Bit table - ECC control (offset 7, write, CWR15 = 1)",
        "bit": "7-15",
        "name": "not used",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.8",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "I",
        "bit": "0-7",
        "meaning": "sector (10 MHz drives 0-21 octal)",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.4; SINTRAN sector mask 037 (s3vs-4.symb:26159)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "I",
        "bit": "8-15",
        "meaning": "surface",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.4; SINTRAN head mask 17400 (s3vs-4.symb:26165)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "II",
        "bit": "0-15",
        "meaning": "cylinder",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.4",
        "confidence": "proven",
        "status": "PROVEN"
      }
    ],
    "facts": [
      {
        "text": "How the emulator's controller types map to cards: RetroCore has ONE class, NDBusDiscControllerSMD, with a ControllerType (Emulated.H (kept outside the repository)W\\ND\\CPU\\NDBUS\\NDBusDiscControllerSMD.cs:39-62). nd100x has the same four types in ControllerType (\\\\wsl.localhost\\Ubuntu\\home\\ronny\\repos\\nd100x\\src\\devices\\smd\\device_smd.h:40-45).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "How the emulator's controller types map to cards: Emulator type: BIG_DISC_CONTR; What the type changes (both emulators): Same as ECC below (no flip-flop, ECC pattern bit 14 = 1, seek-condition bit 12 = 0). RetroCore comment \"AT THE MOMENT UN-IMPLEMENTED\" (SMD.cs:41-44, 757). Not reachable from any ND-100 device string. nd100x only via env ND100X_SMD_TYPE=bigdisc (device_smd.c:2396-2399).; Card(s) it should be, and why: NORD-10 \"33/66 MB\" (non-ECC) big disc controller. SINTRAN TYPEC bit 0 \"1: ECC INTERFACE 0: 33/66MB INTERFACE\" (s3vs-4.symb:25864). No card number tied; candidates in pcb.json are NORD-10 1036-1039 \"Disc Transceiver/Control/Sequence/Timing\" (322035-322038) but nothing found that links them.; Status: not verified",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "How the emulator's controller types map to cards: Emulator type: ECC_DISC_CONTR; What the type changes (both emulators): No memory-address/word-count flip-flop: one 16-bit write/read; address bits 16-17 come from control-word bits 5-6 (SMD.cs:762-766, 1435-1438; device_smd.c:2410-2417, 885-888). ECC pattern read gives bit 14 = 1 (SMD.cs:1178-1183; device_smd.c:663-667). Seek condition bit 12 = 0 (SMD.cs:1132-1136; device_smd.c:597-605). RetroCore device string \"ECC\" (ND100Machine.cs:579-582) and CreateController(\"smd\") (ND100Machine.cs:381-382). nd100x only via ND100X_SMD_TYPE=ecc.; Card(s) it should be, and why: NORD-10 ECC disk controller ND 558, manual ND-11.013.01A, a 9-12 slot card set (see Card group A below). This behaviour matches that manual (one core-address register, bits 16/17 in control word, ECC pattern bits 11-14 all 1, seek bit 12 \"not defined\"), and SINTRAN reads seek-condition bit 12 = 0 as \"N10 INTERFACE\" (s3vs-4.symb:26732-26734).; Status: PROVEN (ND-11.013.01A App. N) + MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "proven"
      },
      {
        "text": "How the emulator's controller types map to cards: Emulator type: SMD_10MHZ_CONTR; What the type changes (both emulators): Exactly the same register behaviour as SMD_15MHZ_CONTR: flip-flops on (SMD.cs:768-773), ECC pattern bit 14 = 0, seek bit 12 = 1. RetroCore device strings \"SMD\", \"SMD-10\" AND \"HAWK\" (ND100Machine.cs:567-570, 584-588). nd100x via ND100X_SMD_TYPE=smd10.; Card(s) it should be, and why: Should be the old ND-100 10 MHz controller, cards 3018 SMD Control + 3019 SMD Data (ND-06.015.02 sec D.11 calls 3018/3019 \"the ECC disk controller\"; D.27 says 3043/3044 \"replaces the older disk controller (3018 and 3019)\"). CONFLICT: SINTRAN tells the two ND-100 interfaces apart by the ECC pattern register: bits 11-15 = 134000 means \"15KHZ INTERFACE\", = 174000 (bit 14 also 1) means \"10 KHZ INTERFACE\" (s3vs-4.symb:26486-26494, routine BRSR5). The 15 MHz manual says ECC pattern bit 14 is \"Always 0. To distinguish from the old ND-100 SMD controller\" (ND-11.020.01 sec 2.5). So the old 3018/3019 card answers bit 14 = 1, and SINTRAN also limits it to a 16-bit word count (\"OLD INTERFACE (10 KHZ) ... THE WORD COUNT REGISTER HAS ONLY 16 BITS\", s3vs-4.symb:25527-25532). The emulator's 10 MHz type answers bit 14 = 0 and has a 24-bit word count, so SINTRAN takes it for a 3043/3044.; Status: CONFLICT (emulator vs SINTRAN + ND-11.020.01)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "How the emulator's controller types map to cards: Emulator type: SMD_15MHZ_CONTR; What the type changes (both emulators): Flip-flops on: memory address and word count each loaded/read as a pair through ONE shared flip-flop (SMD.cs:589-615; device_smd.h:250-266). ECC pattern bit 14 = 0, seek bit 12 = 1. RetroCore device string \"SMD-15\" (ND100Machine.cs:590-593). nd100x DEFAULT type (device_smd.c:2387).; Card(s) it should be, and why: 15 MHz SMD Disk Controller ND-632, cards 3043 SMD Control + 3044 SMD Data (ND-11.020.01 Preface and sec 2). Matches that manual on the points SINTRAN checks (ECC pattern bit 14 = 0, seek bit 12 = 1, 24-bit counts).; Status: PROVEN (ND-11.020.01) + MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "proven"
      },
      {
        "text": "How the emulator's controller types map to cards: One thing RetroCore never does: it has no type for the 3018/3019 as SINTRAN sees it (16-bit word count, ECC pattern bit 14 = 1, seek bit 12 = 1). Whether 3018/3019 reads the memory address in two halves is inferred only: SINTRAN reads the core address twice and compares the second read (masked 0377) with the bank number whenever seek-condition bit 12 = 1, i.e. on every ND-100 interface (s3vs-4.symb:26716-26737, routine BRSR6). Not found in any ND manual for 3018/3019 (searched NDInsight for 3018/3019: only ND-06.015.02 D.11, ND500-HW.md, the ND-500 course, release notes).",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: Identity (the controller is a set of NORD-10 cards; numbers from ND-11.013.01A section 9 \"LOGIC BOARDS - SHORT DESCRIPTION\", positions as printed there):",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1013; ND part number: 322012; pcb.json title: Device Registers; ndSystem: 10; photos present/total: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322012.html; role (ND-11.013.01A sec 9): 9.1 Device registers (pos 32): status bits 4-15, block address, op decode",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1134; ND part number: 322069; pcb.json title: ECC Control; ndSystem: 10; photos present/total: 8/8; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322069.html; role (ND-11.013.01A sec 9): 9.2 (pos 31): cylinder register, IOX decode, ECC control bits 14-15, ECC pattern bits 11-14",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1092; ND part number: 322173; pcb.json title: Buffered DMA Register; ndSystem: 10; photos present/total: 6/6; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322173.html; role (ND-11.013.01A sec 9): 9.3 (pos 30): 64-word FIFO, word counter, status bit 11",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1133; ND part number: 322068; pcb.json title: ECC Polynomials; ndSystem: 10; photos present/total: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322068.html; role (ND-11.013.01A sec 9): 9.4 (pos 29)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1135; ND part number: 322070; pcb.json title: SMD Timing; ndSystem: 10; photos present/total: 6/6; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322070.html; role (ND-11.013.01A sec 9): 9.5 (pos 28)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1077; ND part number: 322158; pcb.json title: SMD Control; ndSystem: 10; photos present/total: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322158.html; role (ND-11.013.01A sec 9): 9.6 (pos 27)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1078; ND part number: 322159; pcb.json title: SMD Receiver; ndSystem: 10; photos present/total: 6/6; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322159.html; role (ND-11.013.01A sec 9): 9.7 (pos 26), status bit 12 gate 18D (sec 7.2.3)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1154; ND part number: 322088; pcb.json title: SMD Transmitter; ndSystem: 10; photos present/total: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322088.html; role (ND-11.013.01A sec 9): 9.8 (pos 25), replaces 1079",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1156; ND part number: 322090; pcb.json title: SMD Unit Control; ndSystem: 10; photos present/total: 6/6; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322090.html; role (ND-11.013.01A sec 9): 9.9 (pos 24), one per unit, unit-define switch 9D (sec 2.1)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1155; ND part number: 322089; pcb.json title: Bus Control; ndSystem: 10; photos present/total: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322089.html; role (ND-11.013.01A sec 9): 9.10: device select switches, ident switches, address bits 16-17; replaces 1022",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1022; ND part number: 322021; pcb.json title: Bus Control; ndSystem: 10; photos present/total: 6/6; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322021.html; role (ND-11.013.01A sec 9): older bus control (sec 9.10 note 1)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1079; ND part number: 322160; pcb.json title: SMD Transmitter; ndSystem: 10; photos present/total: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322160.html; role (ND-11.013.01A sec 9): older transmitter (sec 9.8 note 1)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1076; ND part number: 322157; pcb.json title: SMD Timing; ndSystem: 10; photos present/total: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322157.html; role (ND-11.013.01A sec 9): named in App. B layout only (see OCR note)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: OCR note: Appendix B \"Controller PCB Layout\" (ND-11.013.01A p. B-1) prints 1076/1077/1135/1193/1192/1134 in positions 27-32 with labels that do not match section 9 (it puts 1134 under \"DEVICE REGISTERS\" and shows \"1193/1192\"). Section 9 is consistent with pcb.json, so section 9 is used; the App. B table is treated as an OCR error (not verified against the scan).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: Emulator code: RetroCore NDBusDiscControllerSMD(ControllerType.ECC_DISC_CONTR, n) (SMD.cs:909), wired via \"ECC\" (ND100Machine.cs:579-582). nd100x smd_create_device with env ND100X_SMD_TYPE=ecc (device_smd.c:2357, 2392-2395). NOTE: this is a NORD-10 card set, emulated on an ND-100 machine.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: Register table (Appendix N.1 of ND-11.013.01A, default IOX 1540). Where the register behaves differently from the 15 MHz card the difference is stated; full emulator citations are in the shared register table further down.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: Bits that differ on the ECC controller (all ND-11.013.01A App. N unless said):",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: Interrupts (ND-11.013.01A sec 7): error interrupt when status bit 4 is on and control word bit 1 set; end-of-operation interrupt when the BUSY latch resets and control word bit 0 set. BUSY resets on normal end (word count zero; on cylinder after M4; one track formatted; on cylinder track 0 after RTZ; M6 found a seek), forced clear (master clear, control word bit 4) or abnormal end (status bit 12). Note \"M4 ends when on cylinder is reached\" here, while ND-11.020.01 says M4 ends \"as soon as this function is accepted by the disk\" - CONFLICT between the two manuals; both emulators end M4 at once (SMD.cs:2070-2096; device_smd.c:1718-1779).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: Documents: ND-11.013.01 Rev A \"Error Correction Control (ECC) Disk Controller\" (Oct 1978) - App. N programming spec (pp. 149-155), sec 7 interrupts (pp. 47-50), sec 9 boards (pp. 57-65), App. D 1155 switches (p. 87), App. L SINTRAN driver flow chart.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\"): card number: 3018; ND part number: 322618; pcb.json title: N-100 SMD Control; ndSystem: 100; photos: 4/6; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\"): card number: 3019; ND part number: 322619; pcb.json title: N-100 SMD Data; ndSystem: 100; photos: 4/10; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322619.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\"): Emulator code: intended as RetroCore ControllerType.SMD_10MHZ_CONTR (comment SMD.cs:14-16, 788) and nd100x CONTR_SMD_10MHZ; but see the CONFLICT above - the emulated register behaviour is the 3043/3044's, not what SINTRAN expects of this card.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\"): Addressing (ND-06.015.02 ND-100 Functional Description, D.11.2 \"SMD Data (3019)\", Device Number Thumbwheel on 3019):",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\"): Indicators: 3018 LEDs ECC, COMP, PAR, FORM, RG, WG; 3019 LEDs START (active), CYL (on cylinder), ERR (inclusive OR of errors) (ND-06.015.02 D.11.1, D.11.2).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\"): Register map: no programming manual for 3018/3019 found (searched NDInsight Reference-Manuals for 3018/3019/322618/322619). What is known only from SINTRAN (all MATCHES-SINTRAN, s3vs-4.symb section 43.5 BDISK): same eight IOX offsets as below; word count 16 bits; ECC pattern bits 11-15 all 1; seek-condition bit 12 = 1 (ND-100 interface); second core-address read returns the bank. SINTRAN M/N release notes require \"SMD Control (print 3018) ECO level R\" and \"SMD Data (print 3019) ECO level BE\" (ND-860230-7A sec at line 382; ND-860230-8 line 350).",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\"): Documents: ND-06.015.02 ND-100 Functional Description App. D.11 (p. 323-324). Also listed as \"Large disc controller (ND 550)\" cards 3018/3019 in Installation\\Machines\\ND500-HW.md:193 and the ND-500 course (500\\NEC-01:4807-4808).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: card number: 3043; ND part number: 322673; pcb.json title: N-100 15MHz SMD Control; ndSystem: 100; photos: 6/10; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322673.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: card number: 3043; ND part number: 322673; pcb.json title: N-100 15MHz SMD Control (NEC CCIS); ndSystem: 100; photos: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322673NCCI.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: card number: 3043; ND part number: 324116; pcb.json title: N-100 15MHz SMD Control, Single Drive; ndSystem: 100; photos: 2/8; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324116.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: card number: 3044; ND part number: 322674; pcb.json title: N-100 15MHz SMD Data; ndSystem: 100; photos: 10/10; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322674.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: card number: 3044; ND part number: 322674; pcb.json title: N-100 15MHz SMD Data (NEC CCIS); ndSystem: 100; photos: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322674NCCI.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: OCR note: ND-11.020.01 App. C sheet 5 title block (line 4650 of the .md) prints \"P/NO 322671\" for \"15 MHZ SMD DATA UNIT CONTROL, project 3044\". 322671 is the 3041 ST-506 card in pcb.json; every other 3044 sheet says 322674. Taken as an OCR or drawing error, not verified against the scan.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: Emulator code: RetroCore NDBusDiscControllerSMD(ControllerType.SMD_15MHZ_CONTR, n) (SMD.cs:909), device string \"SMD-15\" (ND100Machine.cs:590-593), registered as controller id smd{n} (ND100Machine.cs:291-297). nd100x smd_create_device(thumbwheel) (device_smd.c:2357), default type smd15 (device_smd.c:2387), added at thumbwheel 0 by default (devicemanager.c:133-134, created at devicemanager.c:486-487).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: Addressing table (applies to the emulated class for every type):",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: Units: \"up to four drives\"; manual 3043 DIP switch 7E per unit for flat B-cables (ND-11.020.01 sec 2, sec 6.3.2).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit): SINTRAN offsets symbol block: RCA=0, LCA=1, RSC=2, LBA=3, RSR=4, LCO=5, LWC=7, INIOX=165540 (s3vs-4.symb:25535-25542, BDISK driver section 43.5, \"SUPER DISK (AND ECC CARTRIDGE DISKS) TRANSFER ROUTINE\"); and RSC=2, LBA=3, RSR=4, LCO=5 in IP-P2-DISK-START.NPL:417-420 (BSEEK/WSEEK). Nothing at offset 6 is used by SINTRAN.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit): Write-only reads / read-only writes: an IOX read of offsets 1, 3, 5, 7 or a write to 0, 2, 4, 6 does nothing in both emulators (switch default, SMD.cs:1245-1246, 1279-1719; device_smd.c:722-724, 1090-1092). Not described in either manual.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Bit table - Status register (offset 4, read, CWR15 = 0): SINTRAN error masks on this status word: 037760 = bits 4-13 \"errors in the previous transfer\" (s3vs-4.symb:26060-26061); 036740 = bits 5-8 and 10-13, \"all errors (others)\" than data error (s3vs-4.symb:26219); 176757 clears bits 4 and 9 after a correction (s3vs-4.symb:26302). MATCHES-SINTRAN.",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      }
    ],
    "conflicts": [
      {
        "what": "register 1 ",
        "sides": [
          {
            "text": "PROVEN; emulators do the 15 MHz \"count\" function for this type too (CONFLICT); CWR15=0: Load core address; CWR15=1: Load core address; Manual note: NOT \"count memory address\" as on 3043/3044",
            "source": "CWR15=0: Load core address; CWR15=1: Load core address; Manual note: NOT \"count memory address\" as on 3043/3044",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "address 540-547",
        "sides": [
          {
            "text": "ident 2: MATCHES-SINTRAN (RetroCore); nd100x 023: CONFLICT with SINTRAN and RetroCore (the nd100x comment even says \"Octal 02\"). Address 540: EMULATOR-ONLY (SINTRAN's BIGD3 hardware device number not found in s3vs-4.symb - only BIGDI and BIGD2 have an MBSMD line); no thumbwheel setting for it on 3044/3019; SMD.cs:932-939; device_smd.c:2477-2480; SINTRAN BDISTABLE \"BIGD3, 565, 2\" (s3vs-4.symb:17233)",
            "source": "SMD.cs:932-939; device_smd.c:2477-2480; SINTRAN BDISTABLE \"BIGD3, 565, 2\" (s3vs-4.symb:17233)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "register 0 ",
        "sides": [
          {
            "text": "PROVEN (15 MHz); ECC manual has \"read core address\" here instead - emulators give word count for ECC type too (CONFLICT, ECC only); CWR15: 1; Register: Read word count; RetroCore: SMD.cs:1029-1057; nd100x: device_smd.c:512-529; SINTRAN: not used; Manual: ND-11.020.01 2.1",
            "source": "CWR15: 1; Register: Read word count; RetroCore: SMD.cs:1029-1057; nd100x: device_smd.c:512-529; SINTRAN: not used; Manual: ND-11.020.01 2.1",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 7-9 of Bit table - Control word (offset 5, write) (Unit select)",
        "sides": [
          {
            "text": "CONFLICT between the two manuals on bit 9; emulators and SINTRAN use 3 bits; Sources: ND-11.013.01A 2.1.1, N.3.2; ND-11.020.01 2.6; SMD.cs:1440 (3 bits); device_smd.c:890, 2243-2264 (3 bits, units 4-7 select no drive); SINTRAN mask 0700 shifted left 1 = bits 7-9 (s3vs-4.symb:26026-26028, 26609-26611)",
            "source": "Sources: ND-11.013.01A 2.1.1, N.3.2; ND-11.020.01 2.6; SMD.cs:1440 (3 bits); device_smd.c:890, 2243-2264 (3 bits, units 4-7 select no drive); SINTRAN mask 0700 shifted left 1 = bits 7-9 (s3vs-4.symb:26026-26028, 26609-26611)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 4 of Bit table - Status register (offset 4, read, CWR15 = 0) (Inclusive OR of errors (bits 5-13))",
        "sides": [
          {
            "text": "PROVEN. CONFLICT with both emulators: RetroCore ORs 5-11 only (ErrorMask SMD.cs:507); nd100x ORs 5,6,7,8,9,10 plus seek-condition bit 11 and leaves out 11-13 (device_smd.c:688-693). OCR doubt: ND-11.020.01 also prints \"Bit 13: Inclusive OR of bits 5, 6, 7, 8 and 13\" under the table; Sources: ND-11.020.01 2.5; ND-11.013.01A N.5 and 7.1 (\"5, 6, 7, 8, 9, 10, 11, 12 and 13\"); WSEEK \"IF A BIT 4 GO CTRLR % ERROR\" (IP-P2-DISK-START.NPL:460)",
            "source": "Sources: ND-11.020.01 2.5; ND-11.013.01A N.5 and 7.1 (\"5, 6, 7, 8, 9, 10, 11, 12 and 13\"); WSEEK \"IF A BIT 4 GO CTRLR % ERROR\" (IP-P2-DISK-START.NPL:460)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 14 of Bit table - ECC pattern register (offset 4, read, CWR15 = 1)",
        "sides": [
          {
            "text": "PROVEN for 3043/3044 and ECC; CONFLICT for the 10 MHz type; 3043/3044: always 0; NORD-10 ECC: 1; 3018/3019 (SINTRAN only): 1 (SINTRAN \"10 KHZ INTERFACE\" = 174000); RetroCore / nd100x: 1 for ECC/BIG, 0 for 10 and 15 MHz",
            "source": "3043/3044: always 0; NORD-10 ECC: 1; 3018/3019 (SINTRAN only): 1 (SINTRAN \"10 KHZ INTERFACE\" = 174000); RetroCore / nd100x: 1 for ECC/BIG, 0 for 10 and 15 MHz",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): 10 MHz type behaves as the 15 MHz card in both emulators; SINTRAN would detect i",
        "sides": [
          {
            "text": "10 MHz type behaves as the 15 MHz card in both emulators; SINTRAN would detect it as the 15 kHz interface (ECC pattern bit 14 = 0). The real 3018/3019, per SINTRAN and ND-11.020.01, gives bit 14 = 1 and has a 16-bit word count. CONFLICT.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Ident for setting 2 (IOX 540): RetroCore 2, nd100x 023, SINTRAN BDISTABLE 2. nd1",
        "sides": [
          {
            "text": "Ident for setting 2 (IOX 540): RetroCore 2, nd100x 023, SINTRAN BDISTABLE 2. nd100x CONFLICT.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): IOX 540/550 for settings 2/3: no ND manual or SINTRAN source found; both manuals",
        "sides": [
          {
            "text": "IOX 540/550 for settings 2/3: no ND manual or SINTRAN source found; both manuals' thumbwheel tables say only 8 and 9 are used. EMULATOR-ONLY.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "emulator-only"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Status bit 4: manuals say OR of bits 5-13. RetroCore ORs 5-11, nd100x ORs 5-10 p",
        "sides": [
          {
            "text": "Status bit 4: manuals say OR of bits 5-13. RetroCore ORs 5-11, nd100x ORs 5-10 plus seek error. Both differ.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Status bit 12: RetroCore never, nd100x on every error, manual names five causes.",
        "sides": [
          {
            "text": "Status bit 12: RetroCore never, nd100x on every error, manual names five causes.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Status bit 11: RetroCore sets it on a failed Write Format DMA read; nd100x never",
        "sides": [
          {
            "text": "Status bit 11: RetroCore sets it on a failed Write Format DMA read; nd100x never.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Illegal load (bit 5): RetroCore only while active; nd100x also while not on cyli",
        "sides": [
          {
            "text": "Illegal load (bit 5): RetroCore only while active; nd100x also while not on cylinder (memory address, block address, word count); ECC manual: not on cylinder applies to block address only.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Seek condition bits 0-7: RetroCore returns only 0-3 (fine for 15 MHz, short for ",
        "sides": [
          {
            "text": "Seek condition bits 0-7: RetroCore returns only 0-3 (fine for 15 MHz, short for ECC's 0-7).",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): M8 run ECC: RetroCore never ends the operation (stays active); nd100x ends it at",
        "sides": [
          {
            "text": "M8 run ECC: RetroCore never ends the operation (stays active); nd100x ends it at once. Neither fills the ECC count/pattern, so SINTRAN's correction path (count 2..8249) can never succeed. (Real mechanism not modelled - stated, not fixed.)",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): M9 select/release: RetroCore ignores; nd100x ends at once and deselects.",
        "sides": [
          {
            "text": "M9 select/release: RetroCore ignores; nd100x ends at once and deselects.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Device clear zeroes address, block and word count registers in both emulators; n",
        "sides": [
          {
            "text": "Device clear zeroes address, block and word count registers in both emulators; not in the manuals.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): ECC type: offset 1 with CWR15=1 should still be \"load core address\", offset 0 wi",
        "sides": [
          {
            "text": "ECC type: offset 1 with CWR15=1 should still be \"load core address\", offset 0 with CWR15=1 \"read core address\"; both emulators use the 15 MHz meanings for every type.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Device string \"HAWK\" in RetroCore creates an SMD 10 MHz controller, not the Hawk",
        "sides": [
          {
            "text": "Device string \"HAWK\" in RetroCore creates an SMD 10 MHz controller, not the Hawk class (ND100Machine.cs:567-570).",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Block address II bit 15 is set by SINTRAN for format-table functions 043/044; no",
        "sides": [
          {
            "text": "Block address II bit 15 is set by SINTRAN for format-table functions 043/044; no manual meaning found; emulators treat it as part of the cylinder.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      }
    ],
    "documents": [
      "ND-11.020.01 \"SMD Disk Controller\" (15 MHz, ND-632, cards 3043/3044): ch. 2 programming spec (pp. 7-19), 3 functional description, 6.3/6.4 switches (pp. 71-74), App. A-D logic diagrams of 3043 and 3044 (pp. 79-115+). ND-11.020.01 SMD Disk Controller.md (kept outside the repository)",
      "ND-11.013.01 Rev A \"Error Correction Control (ECC) Disk Controller\" (NORD-10 ND 558): App. N programming spec, sec 7 interrupts, sec 9 boards, App. D switches, App. L SINTRAN driver. ND-11.013.01A EN ECC Disk Controller.md (kept outside the repository)",
      "ND-06.015.02 ND-100 Functional Description App. D.11 (3018/3019) and D.27 (3043/3044 switches and LEDs).",
      "SINTRAN III listing s3vs-4.symb section 43.5 BDISK (driver, lines 25330-26800), DP-P2-DISK-GEN datafields (lines 3128-3200), BDISTABLE (line 17229-17234), ITB11 level-11 ident table (line 76801-76804); IP-P2-DISK-START.NPL BSEEK/WSEEK (lines 412-470).",
      "AI-written claim: SMD-CONTROLLER-PROGRAMMING-GUIDE.md (kept outside the repository) - its thumbwheel table (lines 65-70, ident 023 for 540) is copied from nd100x and disagrees with SINTRAN's BDISTABLE (ident 2). EMULATOR-ONLY."
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 770,
      "y": 224,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "code": "4B",
      "score": 0.705,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S163 written in the box; the catalogue has no 74S163 file, type left empty",
      "found": {
        "x": 778,
        "y": 222,
        "width": 80,
        "height": 328
      }
    },
    {
      "source": 1,
      "x": 2778,
      "y": 1607,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "code": "19A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a dual one-shot; no type in the box; type from the parts list (4 pk 74123: 8C, 2D, 19C, 19A); the one drawn half",
      "found": {
        "x": 2785,
        "y": 1550,
        "width": 90,
        "height": 288
      }
    },
    {
      "source": 1,
      "x": 2748,
      "y": 844,
      "width": 94,
      "height": 181,
      "kind": "chip",
      "code": "19C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a dual one-shot; no type in the box; type from the parts list (4 pk 74123: 8C, 2D, 19C, 19A)",
      "found": {
        "x": 2753,
        "y": 787,
        "width": 90,
        "height": 279
      }
    },
    {
      "source": 1,
      "x": 1976,
      "y": 725,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "code": "19C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.441,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a dual one-shot; no type in the box; type from the parts list (4 pk 74123: 8C, 2D, 19C, 19A)",
      "found": {
        "x": 1982,
        "y": 681,
        "width": 88,
        "height": 273
      }
    },
    {
      "source": 1,
      "x": 1035,
      "y": 1005,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "code": "6B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.365,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a dual flip-flop; type from the parts list (3 pk 7474: 6B, 17B, 13C)",
      "found": {
        "x": 1035,
        "y": 997,
        "width": 87,
        "height": 203
      }
    },
    {
      "source": 1,
      "x": 562,
      "y": 992,
      "width": 93,
      "height": 181,
      "kind": "chip",
      "code": "8C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a dual one-shot; no type in the box; type from the parts list (4 pk 74123: 8C, 2D, 19C, 19A)",
      "found": {
        "x": 566,
        "y": 983,
        "width": 80,
        "height": 214
      }
    },
    {
      "source": 1,
      "x": 1241,
      "y": 2109,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "code": "13C",
      "type": "7474",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a dual flip-flop, 7474 written in the box",
      "found": {
        "x": 1252,
        "y": 2109,
        "width": 78,
        "height": 201
      }
    },
    {
      "source": 1,
      "x": 1945,
      "y": 2036,
      "width": 64,
      "height": 241,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "2C",
      "type": "74H55",
      "readBy": "a person, 2026-12-24",
      "score": 0.417,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate, 74H55 written below the box",
      "found": {
        "x": 1945,
        "y": 2060,
        "width": 66,
        "height": 179
      }
    },
    {
      "source": 1,
      "x": 3079,
      "y": 1209,
      "width": 63,
      "height": 330,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "17A",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.815,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate with an S for Schottky at its foot; type from the parts list (74S64, the second pack beside 15C)",
      "found": {
        "x": 3081,
        "y": 1281,
        "width": 59,
        "height": 187
      }
    },
    {
      "source": 1,
      "x": 2419,
      "y": 844,
      "width": 66,
      "height": 328,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "15C",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.788,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate, 74S64 written below the box",
      "found": {
        "x": 2419,
        "y": 922,
        "width": 63,
        "height": 175
      }
    },
    {
      "source": 1,
      "x": 773,
      "y": 187,
      "width": 80,
      "height": 134,
      "kind": "gate",
      "gate": "other",
      "code": "4B",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin numbers 7 and 10 and the upper part of counter 4B, found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 2005,
      "y": 1550,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "17D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (1 pk 7408)",
      "found": {
        "x": 2005,
        "y": 1538,
        "width": 66,
        "height": 87
      }
    },
    {
      "source": 1,
      "x": 2448,
      "y": 519,
      "width": 66,
      "height": 123,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "11C",
      "type": "74S51",
      "readBy": "a person, 2026-12-24",
      "score": 0.43,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of an AND-OR-INVERT pack with an S for Schottky at its foot; type from the parts list (1 pk 74S51)",
      "found": {
        "x": 2447,
        "y": 531,
        "width": 45,
        "height": 102
      }
    },
    {
      "source": 1,
      "x": 2213,
      "y": 828,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "17C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list (1 pk 7432)",
      "found": {
        "x": 2212,
        "y": 828,
        "width": 67,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1684,
      "y": 991,
      "width": 63,
      "height": 124,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "11C",
      "type": "74S51",
      "readBy": "a person, 2026-12-24",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of an AND-OR-INVERT pack with an S for Schottky at its foot; type from the parts list (1 pk 74S51)",
      "found": {
        "x": 1684,
        "y": 1010,
        "width": 45,
        "height": 95
      }
    },
    {
      "source": 1,
      "x": 3226,
      "y": 604,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "6D",
      "type": "7403",
      "readBy": "a person, 2026-12-24",
      "score": 0.382,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate (box with a double line); type from the parts list (1 pk 7403)",
      "found": {
        "x": 3222,
        "y": 587,
        "width": 44,
        "height": 95
      }
    },
    {
      "source": 1,
      "x": 2213,
      "y": 1109,
      "width": 34,
      "height": 122,
      "kind": "gate",
      "gate": "nor",
      "code": "13B",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a four-input NOR with strobe; type from the parts list (two lines of 1 pk 7425: 11D, 13B)",
      "found": {
        "x": 2209,
        "y": 1116,
        "width": 41,
        "height": 100
      }
    },
    {
      "source": 1,
      "x": 856,
      "y": 2039,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "17C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list (1 pk 7432)",
      "found": {
        "x": 858,
        "y": 2038,
        "width": 63,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2213,
      "y": 1006,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "17C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list (1 pk 7432)",
      "found": {
        "x": 2214,
        "y": 1007,
        "width": 64,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1475,
      "y": 549,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "17D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.497,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (1 pk 7408)",
      "found": {
        "x": 1474,
        "y": 551,
        "width": 65,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1798,
      "y": 1566,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "6D",
      "type": "7403",
      "readBy": "a person, 2026-12-24",
      "score": 0.535,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate (box with a double line); type from the parts list (1 pk 7403)",
      "found": {
        "x": 1796,
        "y": 1547,
        "width": 41,
        "height": 94
      }
    },
    {
      "source": 1,
      "x": 1005,
      "y": 1978,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "15B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 8B, 15B, 4A)",
      "found": {
        "x": 984,
        "y": 1969,
        "width": 53,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 305,
      "y": 2170,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 6A, 11B and the drawing does not say which is which, type left empty",
      "found": {
        "x": 285,
        "y": 2155,
        "width": 50,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 3225,
      "y": 1589,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "17D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (1 pk 7408)",
      "found": {
        "x": 3225,
        "y": 1589,
        "width": 59,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1976,
      "y": 1917,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "4A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 8B, 15B, 4A)",
      "found": {
        "x": 1958,
        "y": 1912,
        "width": 48,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1976,
      "y": 1403,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "13A",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.691,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list (1 pk 7420)",
      "found": {
        "x": 1977,
        "y": 1415,
        "width": 34,
        "height": 95
      }
    },
    {
      "source": 1,
      "x": 2125,
      "y": 432,
      "width": 32,
      "height": 119,
      "kind": "gate",
      "gate": "nor",
      "code": "11D",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the four-input NOR with strobe, 7425 written below the box",
      "found": {
        "x": 2127,
        "y": 443,
        "width": 37,
        "height": 86
      }
    },
    {
      "source": 1,
      "x": 2808,
      "y": 282,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "readBy": "a person, 2026-12-24",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 6A, 11B and the drawing does not say which is which, type left empty",
      "found": {
        "x": 2787,
        "y": 268,
        "width": 46,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2752,
      "y": 1446,
      "width": 38,
      "height": 78,
      "kind": "gate",
      "gate": "not",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin number 5 left of inverter 15A, not a symbol; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2599,
      "y": 961,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "15B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 8B, 15B, 4A)",
      "found": {
        "x": 2582,
        "y": 956,
        "width": 49,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2474,
      "y": 537,
      "width": 40,
      "height": 73,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of the AND-OR-INVERT gate 11C found as a gate; the whole gate has its own box"
    },
    {
      "source": 1,
      "x": 2005,
      "y": 1640,
      "width": 34,
      "height": 122,
      "kind": "gate",
      "gate": "nand",
      "code": "13A",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list (1 pk 7420)",
      "found": {
        "x": 2004,
        "y": 1661,
        "width": 36,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 2125,
      "y": 294,
      "width": 33,
      "height": 109,
      "kind": "gate",
      "gate": "nor",
      "code": "11D",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.488,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the four-input NOR with strobe, 7425 written below the box",
      "found": {
        "x": 2123,
        "y": 304,
        "width": 37,
        "height": 77
      }
    },
    {
      "source": 1,
      "x": 2123,
      "y": 1904,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "4A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.342,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 8B, 15B, 4A)",
      "found": {
        "x": 2109,
        "y": 1898,
        "width": 43,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 531,
      "y": 1310,
      "width": 38,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "6C",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin number 13 left of inverter 6C, not a symbol; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2124,
      "y": 394,
      "width": 37,
      "height": 72,
      "kind": "gate",
      "gate": "nor",
      "code": "1D",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the wires and the code between the two halves of 11D, not a symbol"
    },
    {
      "source": 1,
      "x": 1447,
      "y": 1535,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "readBy": "a person, 2026-12-24",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 6A, 11B and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1439,
        "y": 1513,
        "width": 39,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 622,
      "y": 639,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "readBy": "a person, 2026-12-24",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 6A, 11B and the drawing does not say which is which, type left empty",
      "found": {
        "x": 623,
        "y": 633,
        "width": 36,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 976,
      "y": 905,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.502,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 8B, 15B, 4A)",
      "found": {
        "x": 973,
        "y": 906,
        "width": 41,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 684,
      "y": 1308,
      "width": 36,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "6C",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin number 11 left of inverter 6C, not a symbol; the gate has its own box"
    },
    {
      "source": 1,
      "x": 590,
      "y": 2184,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "readBy": "a person, 2026-12-24",
      "score": 0.345,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 6A, 11B and the drawing does not say which is which, type left empty",
      "found": {
        "x": 591,
        "y": 2185,
        "width": 37,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2959,
      "y": 501,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "6D",
      "type": "7403",
      "readBy": "a person, 2026-12-24",
      "score": 0.498,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate (box with a double line); type from the parts list (1 pk 7403)",
      "found": {
        "x": 2954,
        "y": 500,
        "width": 39,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1800,
      "y": 1478,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "readBy": "a person, 2026-12-24",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 6A, 11B and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1799,
        "y": 1477,
        "width": 35,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2718,
      "y": 193,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "4A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.677,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 8B, 15B, 4A)",
      "found": {
        "x": 2718,
        "y": 194,
        "width": 37,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 472,
      "y": 2171,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "score": 0.551,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 473,
        "y": 2171,
        "width": 36,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1974,
      "y": 210,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 8B, 15B, 4A)",
      "found": {
        "x": 1974,
        "y": 208,
        "width": 37,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1769,
      "y": 844,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "6C",
      "score": 0.528,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1767,
        "y": 846,
        "width": 38,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 324,
      "y": 491,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with an S for Schottky below it; type from the parts list (1 pk 74S04)",
      "found": {
        "x": 325,
        "y": 492,
        "width": 36,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2777,
      "y": 1313,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "score": 0.463,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 2780,
        "y": 1317,
        "width": 37,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 500,
      "y": 1829,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "readBy": "a person, 2026-12-24",
      "score": 0.636,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 502,
        "y": 1834,
        "width": 39,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 381,
      "y": 1829,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "4A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.577,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 8B, 15B, 4A)",
      "found": {
        "x": 382,
        "y": 1828,
        "width": 32,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2570,
      "y": 179,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.57,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with an S for Schottky below it; type from the parts list (1 pk 74S04)",
      "found": {
        "x": 2570,
        "y": 179,
        "width": 34,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 412,
      "y": 1109,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6C",
      "score": 0.472,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 414,
        "y": 1107,
        "width": 33,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1152,
      "y": 1993,
      "width": 34,
      "height": 123,
      "kind": "gate",
      "gate": "nor",
      "code": "13B",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a four-input NOR with strobe; type from the parts list (two lines of 1 pk 7425: 11D, 13B)",
      "found": {
        "x": 1153,
        "y": 2018,
        "width": 32,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1769,
      "y": 2050,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6C",
      "score": 0.472,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1770,
        "y": 2051,
        "width": 34,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1479,
      "y": 1215,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 6A, 11B and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1471,
        "y": 1199,
        "width": 38,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1360,
      "y": 1229,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "readBy": "a person, 2026-12-24",
      "score": 0.655,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1361,
        "y": 1233,
        "width": 35,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1211,
      "y": 223,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "score": 0.581,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1212,
        "y": 228,
        "width": 38,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 947,
      "y": 402,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "score": 0.614,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 949,
        "y": 405,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 827,
      "y": 1595,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.544,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 8B, 15B, 4A)",
      "found": {
        "x": 828,
        "y": 1597,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1769,
      "y": 2311,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "6C",
      "score": 0.622,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1769,
        "y": 2313,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1712,
      "y": 1315,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "score": 0.528,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1715,
        "y": 1316,
        "width": 32,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1420,
      "y": 697,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "15B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.737,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 8B, 15B, 4A)",
      "found": {
        "x": 1422,
        "y": 697,
        "width": 30,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1804,
      "y": 452,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "score": 0.545,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1807,
        "y": 453,
        "width": 33,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 830,
      "y": 1123,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 8B, 15B, 4A)",
      "found": {
        "x": 831,
        "y": 1122,
        "width": 30,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2898,
      "y": 1255,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "readBy": "a person, 2026-12-24",
      "score": 0.598,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 2902,
        "y": 1257,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 976,
      "y": 815,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.518,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with an S for Schottky below it; type from the parts list (1 pk 74S04)",
      "found": {
        "x": 978,
        "y": 822,
        "width": 39,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 739,
      "y": 639,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "score": 0.701,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 741,
        "y": 642,
        "width": 34,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 3137,
      "y": 723,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "15B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.482,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 8B, 15B, 4A)",
      "found": {
        "x": 3139,
        "y": 721,
        "width": 29,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 561,
      "y": 1315,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6C",
      "score": 0.47,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 564,
        "y": 1320,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 945,
      "y": 1595,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.754,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with an S for Schottky below it; type from the parts list (1 pk 74S04)",
      "found": {
        "x": 946,
        "y": 1603,
        "width": 39,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 711,
      "y": 1315,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "6C",
      "score": 0.491,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 713,
        "y": 1319,
        "width": 34,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 592,
      "y": 2287,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "score": 0.588,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 593,
        "y": 2291,
        "width": 34,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1329,
      "y": 534,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "15D",
      "score": 0.681,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1331,
        "y": 541,
        "width": 37,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2508,
      "y": 741,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "score": 0.607,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 2511,
        "y": 746,
        "width": 37,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1478,
      "y": 1007,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "readBy": "a person, 2026-12-24",
      "score": 0.493,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 6A, 11B and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1479,
        "y": 1009,
        "width": 31,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1479,
      "y": 1124,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "readBy": "a person, 2026-12-24",
      "score": 0.582,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1481,
        "y": 1128,
        "width": 34,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2094,
      "y": 1432,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.718,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with an S for Schottky below it; type from the parts list (1 pk 74S04)",
      "found": {
        "x": 2098,
        "y": 1436,
        "width": 34,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2778,
      "y": 1461,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "readBy": "a person, 2026-12-24",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 2781,
        "y": 1465,
        "width": 35,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1565,
      "y": 1537,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "score": 0.636,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1568,
        "y": 1543,
        "width": 36,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 917,
      "y": 1065,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.609,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with an S for Schottky below it; type from the parts list (1 pk 74S04)",
      "found": {
        "x": 918,
        "y": 1072,
        "width": 39,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 1800,
      "y": 1110,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 4 pk 7404 and 1 pk 7414 for the inverter packs 2B, 6C, 15A, 15D, 11A and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1802,
        "y": 1113,
        "width": 33,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1129,
      "y": 2037,
      "width": 27,
      "height": 38,
      "kind": "gate",
      "gate": "nor",
      "code": "13B",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin number 9 left of gate 13B, not a symbol"
    },
    {
      "source": 1,
      "x": 590,
      "y": 1491,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "code": "8C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual one-shot; no type in the box; type from the parts list (4 pk 74123: 8C, 2D, 19C, 19A)"
    },
    {
      "source": 1,
      "x": 1567,
      "y": 225,
      "width": 91,
      "height": 181,
      "kind": "chip",
      "code": "2D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual one-shot; no type in the box; type from the parts list (4 pk 74123: 8C, 2D, 19C, 19A)"
    },
    {
      "source": 1,
      "x": 2749,
      "y": 489,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "code": "2D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual one-shot; no type in the box; type from the parts list (4 pk 74123: 8C, 2D, 19C, 19A)"
    },
    {
      "source": 1,
      "x": 2151,
      "y": 2124,
      "width": 94,
      "height": 182,
      "kind": "chip",
      "code": "6B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual flip-flop; type from the parts list (3 pk 7474: 6B, 17B, 13C); WRITE GATE written in the box"
    },
    {
      "source": 1,
      "x": 1565,
      "y": 638,
      "width": 92,
      "height": 179,
      "kind": "chip",
      "code": "17B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "the one drawn half of a dual flip-flop, 7474 written in the box; READ CLOCK ENABLE written in the box"
    },
    {
      "source": 1,
      "x": 2154,
      "y": 1550,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "code": "13C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual flip-flop; type from the parts list (3 pk 7474: 6B, 17B, 13C); READ GATE written in the box"
    },
    {
      "source": 1,
      "x": 622,
      "y": 432,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 6A, 11B and the drawing does not say which is which, type left empty"
    },
    {
      "source": 1,
      "x": 3226,
      "y": 309,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 6A, 11B and the drawing does not say which is which, type left empty"
    },
    {
      "source": 1,
      "x": 2065,
      "y": 2227,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 6A, 11B and the drawing does not say which is which, type left empty"
    },
    {
      "source": 1,
      "x": 2448,
      "y": 169,
      "width": 35,
      "height": 89,
      "kind": "gate",
      "code": "2A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (1 pk 7410)"
    },
    {
      "source": 1,
      "x": 381,
      "y": 2051,
      "width": 35,
      "height": 95,
      "kind": "gate",
      "code": "2A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (1 pk 7410)"
    }
  ]
}
