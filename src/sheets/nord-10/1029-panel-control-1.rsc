{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:16:52Z"
  },
  "sheet": {
    "id": "2A29",
    "title": "PANEL CONTROL 1",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 36
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: 2C, 16B, 16A: the box prints 123 only; the parts list prints 3 - 74123. 12A, 10A: the box prints MSD 047; the parts list prints 2 - MSD 047 (7447).\nsheet 1: 14C and 10B are each drawn as two boxes with the same position code (two halves of one chip).\nsheet 1: Gate types come from the parts list (1 pk 7402, 2 - 7404, 3 - 7416 (el. 06), 1 - 7438, 1 - 7486, 1 - 74132), one list line for each symbol kind: 12B is the box marked with a hysteresis sign and B (74132), 18C the exclusive-or box (7486), 8B the nor box (7402), 6A and 2B the inverters (7404), 16C the pointed two-input gate (7438), 8A, 14A, 14B the pointed one-input gate (7416). The drawn pin numbers fit each chip file.\nsheet 1: 8A, 14A, 14B: the parts list prints \"7416 (el. 06)\", that is 7416 or 7406. The drawing does not say which is fitted; 7416 is written as the list prints it first.\nsheet 1: Plug: the circles run from 6 to 95 and the names at circles 6-55 are the card's own (T5, LS, TP13, PLE, TP1, T13, PLS, CARRY, OSC, TC0, TC1, CE, CPUR, UP, STEP, ION, PON, TEST, IDLE, ADREN, DD0-DD4, DOW, UPW, MWA-MWG); they are not the I/O bus names of nord10-io-card-backplane, and +5V is drawn on 46 and 56, ground on 92 and 94, which does not fit that file. So the plug is NORD10-CARD-EDGE with no connector line.\nsheet 1: The four diodes carry no type on the drawing; the parts list prints 4 stk. 1N4151 and four diodes are drawn (one at each one-shot of 16B and 16A). Pin 1 = anode = the end at the resistor-capacitor joint, pin 2 = cathode (the bar) = the end at the chip pin.\nsheet 1: Values: 15 uF and 27K are printed at the first one-shot of 16B only; the other three one-shots (16B pins 14/15, 16A pins 6/7, 16A pins 14/15) are drawn the same with no value, so those parts are written R and C. The parts list prints 6 stk. 27K, 4 stk. 15 uF, 2 stk. 2,2K, 1 stk. 10K, 3 stk. 1K.\nsheet 1: The parts list and the drawing do not agree on resistors: the drawing shows two 10K (at 2C and at 12B pins 1, 2) and one 8,2K (at 2C), the list prints 1 stk. 10K and no 8,2K; the list prints 6 stk. 27K, the drawing has four resistors at the 16B/16A one-shots. OPEN.\nsheet 1: The 15 uF capacitors are drawn with a bracket-shaped plate on the chip-pin side (pins 6 and 14) and a flat plate on the joint side; no plus sign is printed. Pin 1 = the end at the chip pin 6 or 14, pin 2 = the joint.\nsheet 1: R-12B-1 and R-12B-2: each is drawn as a small U-shaped sign standing on the UPW~ and DOW~ line with a dot; 2.2K is printed over the upper one only, the lower one has no value (written R). The other end of the sign joins nothing on the page: pin 1 is open.\nsheet 1: The UPW~ line (circle 66) and the DOW~ line (circle 67) each also end in an off-page flag with no name.\nsheet 1: 12B latch: the output of pin 8 runs to 14C pin 6 and crosses down to pin 12; the output of pin 11 crosses up to pin 10. The two diagonals cross with no dot.\nsheet 1: R-18C-1 (1k, from the UPW line up) and R-18C-2 (1k, from the DOW line down) each end on a bare bar with no text: open. The two 10 nF capacitors end on ground signs.\nsheet 1: 4C: only pins 8, 9, 11, 6, 5 are drawn (one half of the 74107); pin 6 is a short stub. The wire from CARRY down to 6A pin 1 crosses the pin 9 wire with no dot.\nsheet 1: The signal printed 1 with level digit 1 comes from a 1k resistor drawn alone at the top of the page (written R-14C-1, 14C being the nearest chip); its upper end is a bare bar with no text: open.\nsheet 1: 18A and 6B, pins 9 and 2: the pin 9 wire leaves the box above the pin 2 wire, turns down and crosses the pin 2 wire with no dot. On 18A pin 9 goes to the GND line (dot) and pin 2 is OSCA; on 6B pin 9 goes to the 1 line (dot) and pin 2 is OSCL~.\nsheet 1: 18B: pins 1, 2, 3, 4 are short stubs; pins 10 and 11 are not drawn.\nsheet 1: The four timing resistors of 16B and 16A end on bare bars with no text: open.\nsheet 1: 16B and 16A inputs: the STR wire comes up from the rail under the boxes to the upper pin of each pair (10, 2, 10, 2) and crosses the C0~ - C3~ wire with no dot; C0~ - C3~ go to the lower pin (9, 1, 9, 1).\nsheet 1: Texts at the lamp outputs: WL20 USER IND, WL21 PROT. USER IND, WL22 SYST., WL23 PROT.SYST., WL24 INTERRUPT, WL25 PAGING, WL26 IDLE, WL27 TEST.\nsheet 1: The output of 8A pins 2 and 12 carries two names: WL24 with level digit 0 at circle 72 and ION with level digit 0 at a flag. The net is written ION~ (the name the input 8B pin 5 carries).\nsheet 1: The wire from 6A pin 10 down to 16C pin 5 crosses the wires 14C pin 16 - 16C pin 2 and 14C pin 15 - 16C pin 4 with no dot.\nsheet 1: R-2C-1 (10K) and R-2C-2 (8,2K) end on bare bars with no text: open. At the first half the joint of the 33 pF capacitor, the 10K resistor and the pin 15 wire is a small ring, and the pin 15 wire is faint.\nsheet 1: The OSCA~ wire from 2C pin 12 runs down, crosses the 2C pin 5 wire (OSCA) with no dot, joins the wire from 2C pin 2 at a dot and ends at 6A pin 13.\nsheet 1: T1 at 4B pin 1: the level digit is a small blot; it is taken as 0 because the same name is printed T1 with a clear 0 at 18C pin 9 and no other T1 output is drawn.\nsheet 1: 2B_4: circle 6 is printed T5 with level digit 0. It is the output of 2B pin 4 and not the same wire as T5~ from 4B pin 3 (which feeds 2B pin 9); it is named after its driver so that the two outputs do not merge by name.\nsheet 1: 2B 13 > 12: drawn with a short stub on each side, joined to nothing.\nsheet 1: The line of 12B pins 1 and 2 (10K to +5V, +5V printed) goes on to the left through two small rings joined by a line and ends on a ground sign. The rings carry no text; no part is written for them and the line is NOT put on GND. OPEN: what the two rings are (terminals of a link or a switch). The parts list prints 63 term.\nsheet 1: Circle 10 prints TP1 and under it (PACS), both level digit 1.\nsheet 1: The CPUR line at circle 22 and the PLS line at circle 12 each also end in an off-page flag with no name; so do TC0 (circle 17), TC1 (circle 18), T13~ (circle 11) and PLE (circle 9).\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 18B.1 18B.2 18B.3 18B.4 2B.12 2B.13 4B.11 4B.2 4B.4 4B.6 4B.9 4C.6\nOPEN, pins not settled from the drawing (left out of every net): R-12B-1.1 R-12B-2.1 R-14C-1.1 R-16A-1.2 R-16A-2.2 R-16B-1.2 R-16B-2.2 R-18C-1.1 R-18C-2.1 R-2C-1.2 R-2C-2.2"
  },
  "parts": [
    {
      "ref": "6B",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "7442",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "7442",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "7475",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "74120",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "74107",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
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
      "type": "7416",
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
      "ref": "12B",
      "type": "74132",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "7416",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "7416",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "MSD047",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "MSD047",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-16A-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-16A-2",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-16B-1",
      "type": "C",
      "confidence": "read",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-16B-2",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-18C-1",
      "type": "C",
      "confidence": "read",
      "value": "10NF",
      "page": "1"
    },
    {
      "ref": "C-18C-2",
      "type": "C",
      "confidence": "read",
      "value": "10NF",
      "page": "1"
    },
    {
      "ref": "C-2C-1",
      "type": "C",
      "confidence": "read",
      "value": "33PF",
      "page": "1"
    },
    {
      "ref": "C-2C-2",
      "type": "C",
      "confidence": "read",
      "value": "10PF",
      "page": "1"
    },
    {
      "ref": "D-16A-1",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-16A-2",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-16B-1",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-16B-2",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "R-12B-1",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-12B-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12B-3",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-14C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-16A-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16A-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16B-1",
      "type": "R",
      "confidence": "read",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-16B-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-18C-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-2C-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-2C-2",
      "type": "R",
      "confidence": "read",
      "value": "8.2KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "12B/8",
      "part": "12B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12B/11",
      "part": "12B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12B/3",
      "part": "12B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12B/6",
      "part": "12B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18C/11",
      "part": "18C",
      "kind": "other",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18C/3",
      "part": "18C",
      "kind": "other",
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
      "kind": "other",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18C/8",
      "part": "18C",
      "kind": "other",
      "inputs": [
        9,
        10
      ],
      "output": 8,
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
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "6A/10",
      "part": "6A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "6A/2",
      "part": "6A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "6A/6",
      "part": "6A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6A/12",
      "part": "6A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "6A/8",
      "part": "6A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6A/4",
      "part": "6A",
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
      "id": "16C/3",
      "part": "16C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "16C/6",
      "part": "16C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16C/8",
      "part": "16C",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16C/11",
      "part": "16C",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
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
    },
    {
      "id": "14A/4",
      "part": "14A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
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
      "id": "14A/6",
      "part": "14A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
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
      "id": "14B/4",
      "part": "14B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "14B/10",
      "part": "14B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "14B/2",
      "part": "14B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "14B/12",
      "part": "14B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "14B/6",
      "part": "14B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14B/8",
      "part": "14B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "UPW",
      "active": "low",
      "printed": "UPW~",
      "pins": [
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "R-12B-1.2",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "10B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DOW",
      "active": "low",
      "printed": "DOW~",
      "pins": [
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "R-12B-2.2",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_8",
      "active": "none",
      "pins": [
        {
          "at": "12B.8",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "14C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_11",
      "active": "none",
      "pins": [
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PP1",
      "active": "high",
      "pins": [
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UP",
      "active": "high",
      "pins": [
        {
          "at": "14C.10",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DOWN",
      "active": "high",
      "pins": [
        {
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UPW",
      "active": "high",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "C-18C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-18C-1.2",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DOW",
      "active": "high",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "C-18C-2.1",
          "confidence": "read"
        },
        {
          "at": "R-18C-2.2",
          "confidence": "read"
        },
        {
          "at": "18C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "C-18C-1.2",
          "confidence": "read"
        },
        {
          "at": "C-18C-2.2",
          "confidence": "read"
        },
        {
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "18A.7",
          "confidence": "read"
        },
        {
          "at": "18A.10",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "2C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_11",
      "active": "none",
      "pins": [
        {
          "at": "18C.11",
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
      "name": "TC2",
      "active": "high",
      "pins": [
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "4B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC3",
      "active": "high",
      "pins": [
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_9",
      "active": "none",
      "pins": [
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STEP",
      "active": "high",
      "pins": [
        {
          "at": "10B.7",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_6",
      "active": "none",
      "pins": [
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CARRY",
      "active": "high",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "4C.8",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_2",
      "active": "none",
      "pins": [
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PLE",
      "active": "high",
      "pins": [
        {
          "at": "4C.5",
          "confidence": "read"
        },
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "R-14C-1.2",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "10B.15",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "6B.7",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PCR0",
      "active": "low",
      "printed": "PCR0~",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "18A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PCR1",
      "active": "low",
      "printed": "PCR1~",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "18A.5",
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
          "at": "18A.11",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        },
        {
          "at": "18B.15",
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
          "at": "18A.12",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "18C.5",
          "confidence": "read"
        },
        {
          "at": "18B.14",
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
          "at": "18A.13",
          "confidence": "read"
        },
        {
          "at": "18C.2",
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
          "at": "18A.14",
          "confidence": "read"
        },
        {
          "at": "18C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OSCA",
      "active": "high",
      "pins": [
        {
          "at": "2C.5",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_3",
      "active": "none",
      "pins": [
        {
          "at": "18C.3",
          "confidence": "read"
        },
        {
          "at": "8B.8",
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
          "at": "8B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EQUAL",
      "active": "high",
      "pins": [
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "6A.9",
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
          "at": "8B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STR",
      "active": "high",
      "pins": [
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "16A.10",
          "confidence": "read"
        },
        {
          "at": "16A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PON",
      "active": "high",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        },
        {
          "at": "14A.5",
          "confidence": "read"
        },
        {
          "at": "14A.9",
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
          "at": "18B.5",
          "confidence": "read"
        },
        {
          "at": "16A.1",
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
          "at": "18B.6",
          "confidence": "read"
        },
        {
          "at": "16A.9",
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
          "at": "18B.7",
          "confidence": "read"
        },
        {
          "at": "16B.1",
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
          "at": "18B.9",
          "confidence": "read"
        },
        {
          "at": "16B.9",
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
          "at": "C-16B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-16B-1_2",
      "active": "none",
      "pins": [
        {
          "at": "C-16B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-16B-1.1",
          "confidence": "read"
        },
        {
          "at": "D-16B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_7",
      "active": "none",
      "pins": [
        {
          "at": "16B.7",
          "confidence": "read"
        },
        {
          "at": "D-16B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_14",
      "active": "none",
      "pins": [
        {
          "at": "16B.14",
          "confidence": "read"
        },
        {
          "at": "C-16B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-16B-2_2",
      "active": "none",
      "pins": [
        {
          "at": "C-16B-2.2",
          "confidence": "read"
        },
        {
          "at": "R-16B-2.1",
          "confidence": "read"
        },
        {
          "at": "D-16B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_15",
      "active": "none",
      "pins": [
        {
          "at": "16B.15",
          "confidence": "read"
        },
        {
          "at": "D-16B-2.2",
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
          "at": "C-16A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-16A-1_2",
      "active": "none",
      "pins": [
        {
          "at": "C-16A-1.2",
          "confidence": "read"
        },
        {
          "at": "R-16A-1.1",
          "confidence": "read"
        },
        {
          "at": "D-16A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_7",
      "active": "none",
      "pins": [
        {
          "at": "16A.7",
          "confidence": "read"
        },
        {
          "at": "D-16A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_14",
      "active": "none",
      "pins": [
        {
          "at": "16A.14",
          "confidence": "read"
        },
        {
          "at": "C-16A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-16A-2_2",
      "active": "none",
      "pins": [
        {
          "at": "C-16A-2.2",
          "confidence": "read"
        },
        {
          "at": "R-16A-2.1",
          "confidence": "read"
        },
        {
          "at": "D-16A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_15",
      "active": "none",
      "pins": [
        {
          "at": "16A.15",
          "confidence": "read"
        },
        {
          "at": "D-16A-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D0",
      "active": "high",
      "pins": [
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "14B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D1",
      "active": "high",
      "pins": [
        {
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D2",
      "active": "high",
      "pins": [
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D3",
      "active": "high",
      "pins": [
        {
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "14A.1",
          "confidence": "read"
        },
        {
          "at": "14A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL20",
      "active": "low",
      "printed": "WL20~",
      "pins": [
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL21",
      "active": "low",
      "printed": "WL21~",
      "pins": [
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL22",
      "active": "low",
      "printed": "WL22~",
      "pins": [
        {
          "at": "14A.4",
          "confidence": "read"
        },
        {
          "at": "14A.10",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL23",
      "active": "low",
      "printed": "WL23~",
      "pins": [
        {
          "at": "14A.2",
          "confidence": "read"
        },
        {
          "at": "14A.12",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ION",
      "active": "high",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ION",
      "active": "low",
      "printed": "ION~",
      "pins": [
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL25",
      "active": "low",
      "printed": "WL25~",
      "pins": [
        {
          "at": "14A.6",
          "confidence": "read"
        },
        {
          "at": "14A.8",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL27",
      "active": "low",
      "printed": "WL27~",
      "pins": [
        {
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "14B.8",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDLE",
      "active": "low",
      "printed": "IDLE~",
      "pins": [
        {
          "at": "P.29",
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
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "8A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL26",
      "active": "low",
      "printed": "WL26~",
      "pins": [
        {
          "at": "8A.4",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ADREN",
      "active": "low",
      "printed": "ADREN~",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_10",
      "active": "none",
      "pins": [
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "16C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB6",
      "active": "low",
      "printed": "PB6~",
      "pins": [
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "14C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB7",
      "active": "low",
      "printed": "PB7~",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "14C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PLS",
      "active": "high",
      "pins": [
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "14C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_16",
      "active": "none",
      "pins": [
        {
          "at": "14C.16",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_15",
      "active": "none",
      "pins": [
        {
          "at": "14C.15",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL16",
      "active": "low",
      "printed": "WL16~",
      "pins": [
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL17",
      "active": "low",
      "printed": "WL17~",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL30",
      "active": "low",
      "printed": "WL30~",
      "pins": [
        {
          "at": "16C.8",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL31",
      "active": "low",
      "printed": "WL31~",
      "pins": [
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DD0",
      "active": "high",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "12A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DD1",
      "active": "high",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DD2",
      "active": "high",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DD3",
      "active": "high",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LWA",
      "active": "low",
      "printed": "LWA~",
      "pins": [
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LWB",
      "active": "low",
      "printed": "LWB~",
      "pins": [
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LWC",
      "active": "low",
      "printed": "LWC~",
      "pins": [
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LWD",
      "active": "low",
      "printed": "LWD~",
      "pins": [
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LWE",
      "active": "low",
      "printed": "LWE~",
      "pins": [
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LWF",
      "active": "low",
      "printed": "LWF~",
      "pins": [
        {
          "at": "12A.15",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LWG",
      "active": "low",
      "printed": "LWG~",
      "pins": [
        {
          "at": "12A.14",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DD4",
      "active": "high",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "10A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MWA",
      "active": "low",
      "printed": "MWA~",
      "pins": [
        {
          "at": "10A.13",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MWB",
      "active": "low",
      "printed": "MWB~",
      "pins": [
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MWC",
      "active": "low",
      "printed": "MWC~",
      "pins": [
        {
          "at": "10A.11",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MWD",
      "active": "low",
      "printed": "MWD~",
      "pins": [
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MWE",
      "active": "low",
      "printed": "MWE~",
      "pins": [
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MWF",
      "active": "low",
      "printed": "MWF~",
      "pins": [
        {
          "at": "10A.15",
          "confidence": "read"
        },
        {
          "at": "P.50",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MWG",
      "active": "low",
      "printed": "MWG~",
      "pins": [
        {
          "at": "10A.14",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "R-12B-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_14",
      "active": "none",
      "pins": [
        {
          "at": "2C.14",
          "confidence": "read"
        },
        {
          "at": "C-2C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_15",
      "active": "none",
      "pins": [
        {
          "at": "2C.15",
          "confidence": "read"
        },
        {
          "at": "C-2C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-2C-1.1",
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
          "at": "C-2C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_7",
      "active": "none",
      "pins": [
        {
          "at": "2C.7",
          "confidence": "read"
        },
        {
          "at": "C-2C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-2C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_4",
      "active": "none",
      "pins": [
        {
          "at": "2C.4",
          "confidence": "read"
        },
        {
          "at": "2C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OSCA",
      "active": "low",
      "printed": "OSCA~",
      "pins": [
        {
          "at": "2C.12",
          "confidence": "read"
        },
        {
          "at": "2C.2",
          "confidence": "read"
        },
        {
          "at": "6A.13",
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
      "name": "OSC",
      "active": "low",
      "printed": "OSC~",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OSCL",
      "active": "low",
      "printed": "OSCL~",
      "pins": [
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "6B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OSC",
      "active": "high",
      "pins": [
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC0",
      "active": "high",
      "pins": [
        {
          "at": "6B.14",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "2B.11",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC1",
      "active": "high",
      "pins": [
        {
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "4B.15",
          "confidence": "read"
        },
        {
          "at": "12B.5",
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
          "at": "2B.10",
          "confidence": "read"
        },
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T1",
      "active": "low",
      "printed": "T1~",
      "pins": [
        {
          "at": "4B.1",
          "confidence": "inferred"
        },
        {
          "at": "18C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T5",
      "active": "low",
      "printed": "T5~",
      "pins": [
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "2B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T9",
      "active": "low",
      "printed": "T9~",
      "pins": [
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "18C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T13",
      "active": "low",
      "printed": "T13~",
      "pins": [
        {
          "at": "4B.7",
          "confidence": "read"
        },
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CC",
      "active": "low",
      "printed": "CC~",
      "pins": [
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T5",
      "active": "high",
      "pins": [
        {
          "at": "2B.8",
          "confidence": "read"
        },
        {
          "at": "2B.3",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        },
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "2A.12",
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
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T13",
      "active": "high",
      "pins": [
        {
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        },
        {
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "2A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CE",
      "active": "low",
      "printed": "CE~",
      "pins": [
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "6A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CE",
      "active": "high",
      "pins": [
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "4A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T1+T9",
      "active": "high",
      "pins": [
        {
          "at": "18C.8",
          "confidence": "read"
        },
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "4A.5",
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
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "R-12B-3.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PTEST",
      "active": "high",
      "pins": [
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPUR",
      "active": "high",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "4A.14",
          "confidence": "read"
        },
        {
          "at": "2A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TP1",
      "active": "high",
      "pins": [
        {
          "at": "4A.7",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LS",
      "active": "high",
      "pins": [
        {
          "at": "2A.7",
          "confidence": "read"
        },
        {
          "at": "P.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TP13",
      "active": "high",
      "pins": [
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1029",
    "partNumber": "322028",
    "title": "Panel Control 1",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Front panel control 1.",
    "printVersion": "VI",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "IV",
        "eco": "7"
      },
      {
        "print": "VI",
        "eco": "0"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 118
      },
      "layers": 2
    },
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322028.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322028.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322028.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322028.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322028.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322028.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322028.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322028.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322028.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322028.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322028.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322028.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1029-panel-control-1-files/sources/2A29-p36.png",
      "title": "2A29 PANEL CONTROL 1 (book page 36)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 36,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "PANEL CONTROL 1",
      "source": 1,
      "sheetNumber": "2A29"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 310,
      "y": 1472,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.804
    },
    {
      "source": 1,
      "x": 312,
      "y": 2007,
      "width": 93,
      "height": 333,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.836
    },
    {
      "source": 1,
      "x": 1205,
      "y": 847,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.906
    },
    {
      "source": 1,
      "x": 1736,
      "y": 459,
      "width": 94,
      "height": 335,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0.925
    },
    {
      "source": 1,
      "x": 1744,
      "y": 1853,
      "width": 94,
      "height": 305,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.804
    },
    {
      "source": 1,
      "x": 2163,
      "y": 341,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.374
    },
    {
      "source": 1,
      "x": 546,
      "y": 258,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.528
    },
    {
      "source": 1,
      "x": 2282,
      "y": 1851,
      "width": 94,
      "height": 306,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.84
    },
    {
      "source": 1,
      "x": 547,
      "y": 583,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.469
    },
    {
      "source": 1,
      "x": 309,
      "y": 703,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 516,
      "y": 1087,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.315
    },
    {
      "source": 1,
      "x": 310,
      "y": 1089,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 997,
      "y": 523,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0.402
    },
    {
      "source": 1,
      "x": 2370,
      "y": 443,
      "width": 52,
      "height": 67,
      "kind": "gate",
      "ref": "16C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.674
    },
    {
      "source": 1,
      "x": 2369,
      "y": 325,
      "width": 55,
      "height": 66,
      "kind": "gate",
      "ref": "16C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.612
    },
    {
      "source": 1,
      "x": 2370,
      "y": 637,
      "width": 53,
      "height": 64,
      "kind": "gate",
      "ref": "16C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.631
    },
    {
      "source": 1,
      "x": 2370,
      "y": 725,
      "width": 53,
      "height": 66,
      "kind": "gate",
      "ref": "16C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.667
    },
    {
      "source": 1,
      "x": 251,
      "y": 587,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "18C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.751
    },
    {
      "source": 1,
      "x": 1535,
      "y": 253,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "ref": "18C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.697
    },
    {
      "source": 1,
      "x": 1747,
      "y": 2293,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "18C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.647
    },
    {
      "source": 1,
      "x": 1534,
      "y": 372,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.698
    },
    {
      "source": 1,
      "x": 1682,
      "y": 327,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.388
    },
    {
      "source": 1,
      "x": 2431,
      "y": 1354,
      "width": 33,
      "height": 88,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.719
    },
    {
      "source": 1,
      "x": 1084,
      "y": 1643,
      "width": 34,
      "height": 72,
      "kind": "gate",
      "ref": "8B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.632
    },
    {
      "source": 1,
      "x": 2549,
      "y": 1287,
      "width": 55,
      "height": 64,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.398
    },
    {
      "source": 1,
      "x": 2549,
      "y": 1376,
      "width": 53,
      "height": 65,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.477
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1492,
      "width": 51,
      "height": 65,
      "kind": "gate",
      "ref": "8A",
      "gate": 3,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.44
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1404,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "ref": "8A",
      "gate": 4,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.393
    },
    {
      "source": 1,
      "x": 1054,
      "y": 1947,
      "width": 39,
      "height": 65,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.304
    },
    {
      "source": 1,
      "x": 1205,
      "y": 1946,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.577
    },
    {
      "source": 1,
      "x": 755,
      "y": 1292,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "2B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.564
    },
    {
      "source": 1,
      "x": 195,
      "y": 2275,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "2B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.587
    },
    {
      "source": 1,
      "x": 1207,
      "y": 2065,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "2B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.565
    },
    {
      "source": 1,
      "x": 1204,
      "y": 1825,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "2B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.504
    },
    {
      "source": 1,
      "x": 756,
      "y": 1857,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.323
    },
    {
      "source": 1,
      "x": 368,
      "y": 259,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.314
    },
    {
      "source": 1,
      "x": 369,
      "y": 377,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "ref": "12B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.31
    },
    {
      "source": 1,
      "x": 1056,
      "y": 2243,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "12B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.465
    },
    {
      "source": 1,
      "x": 906,
      "y": 1634,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.488
    },
    {
      "source": 1,
      "x": 910,
      "y": 643,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "6A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.481
    },
    {
      "source": 1,
      "x": 2220,
      "y": 223,
      "width": 38,
      "height": 65,
      "kind": "gate",
      "ref": "6A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.603
    },
    {
      "source": 1,
      "x": 757,
      "y": 1471,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "6A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.546
    },
    {
      "source": 1,
      "x": 1206,
      "y": 2243,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.478
    },
    {
      "source": 1,
      "x": 756,
      "y": 1204,
      "width": 37,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.569
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1314,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "ref": "14A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.327
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1670,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "ref": "14A",
      "gate": 2,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.51
    },
    {
      "source": 1,
      "x": 2968,
      "y": 574,
      "width": 54,
      "height": 66,
      "kind": "gate",
      "ref": "14A",
      "gate": 3,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.318
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1581,
      "width": 53,
      "height": 65,
      "kind": "gate",
      "ref": "14A",
      "gate": 4,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.317
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1226,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "ref": "14A",
      "gate": 5,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.363
    },
    {
      "source": 1,
      "x": 2967,
      "y": 664,
      "width": 53,
      "height": 66,
      "kind": "gate",
      "ref": "14A",
      "gate": 6,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.392
    },
    {
      "source": 1,
      "x": 3177,
      "y": 1848,
      "width": 51,
      "height": 65,
      "kind": "gate",
      "ref": "14B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.427
    },
    {
      "source": 1,
      "x": 2967,
      "y": 219,
      "width": 53,
      "height": 64,
      "kind": "gate",
      "ref": "14B",
      "gate": 2,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.368
    },
    {
      "source": 1,
      "x": 2968,
      "y": 486,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "ref": "14B",
      "gate": 3,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.322
    },
    {
      "source": 1,
      "x": 2967,
      "y": 308,
      "width": 53,
      "height": 64,
      "kind": "gate",
      "ref": "14B",
      "gate": 4,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.365
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1759,
      "width": 53,
      "height": 66,
      "kind": "gate",
      "ref": "14B",
      "gate": 5,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.39
    },
    {
      "source": 1,
      "x": 2967,
      "y": 397,
      "width": 53,
      "height": 64,
      "kind": "gate",
      "ref": "14B",
      "gate": 6,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1203,
      "y": 1411,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1475,
      "y": 1409,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1744,
      "y": 1408,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "ref": "16A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1408,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "ref": "16A",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 36,
        "sheetNumber": "2A29",
        "revision": "1029/VI",
        "title": "PANEL CONTROL 1",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "NORD-10 Operator's Panel Hardware Description (PDF kept outside the repository)",
        "pdfPage": 25,
        "sheetNumber": "2A29",
        "revision": "PANEL CONTROL 1 1029/VI",
        "confidence": "proven",
        "note": "a copy of the drawing in another document"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322028-1.jpg",
        "catalogueFile": "322028/322028-Component Side - PCB Version IV.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322028-2.jpg",
        "catalogueFile": "322028/322028-Solder Side - PCB Version IV.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322028-3.jpg",
        "catalogueFile": "322028/322028-Component Side - PCB Version VI.jpg",
        "side": "component",
        "version": "VI",
        "caption": "Component side, PCB version VI"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322028-4.jpg",
        "catalogueFile": "322028/322028-Solder Side - PCB Version VI.jpg",
        "side": "solder",
        "version": "VI",
        "caption": "Solder side, PCB version VI"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322028-5.jpg",
        "catalogueFile": "322028/322028-Component Side - PCB Version VI (nd-322028-5).jpg",
        "side": "component",
        "version": "VI",
        "caption": "Component side, PCB version VI"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322028-6.jpg",
        "catalogueFile": "322028/322028-Solder Side - PCB Version VI (nd-322028-6).jpg",
        "side": "solder",
        "version": "VI",
        "caption": "Solder side, PCB version VI"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322028.html",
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
      "x": 310,
      "y": 1472,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "code": "6B",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.804,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74161",
      "found": {
        "x": 300,
        "y": 1418,
        "width": 109,
        "height": 480
      }
    },
    {
      "source": 1,
      "x": 312,
      "y": 2007,
      "width": 93,
      "height": 333,
      "kind": "chip",
      "code": "4B",
      "type": "7442",
      "readBy": "a person, 2026-12-24",
      "score": 0.836,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7442",
      "found": {
        "x": 312,
        "y": 1922,
        "width": 92,
        "height": 504
      }
    },
    {
      "source": 1,
      "x": 1205,
      "y": 847,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "code": "18A",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.906,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74161",
      "found": {
        "x": 1211,
        "y": 775,
        "width": 85,
        "height": 510
      }
    },
    {
      "source": 1,
      "x": 1736,
      "y": 459,
      "width": 94,
      "height": 335,
      "kind": "chip",
      "code": "18B",
      "type": "7442",
      "readBy": "a person, 2026-12-24",
      "score": 0.925,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7442",
      "found": {
        "x": 1735,
        "y": 393,
        "width": 93,
        "height": 457
      }
    },
    {
      "source": 1,
      "x": 1298,
      "y": 1379,
      "width": 168,
      "height": 190,
      "kind": "chip",
      "score": 0.446,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wires between two one-shot halves found as a chip"
    },
    {
      "source": 1,
      "x": 1744,
      "y": 1853,
      "width": 94,
      "height": 305,
      "kind": "chip",
      "code": "4A",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.804,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153",
      "found": {
        "x": 1750,
        "y": 1835,
        "width": 79,
        "height": 366
      }
    },
    {
      "source": 1,
      "x": 1574,
      "y": 1376,
      "width": 152,
      "height": 188,
      "kind": "chip",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wires between two one-shot halves found as a chip"
    },
    {
      "source": 1,
      "x": 2163,
      "y": 341,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "code": "14C",
      "type": "7475",
      "readBy": "a person, 2026-12-24",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of the latch 14C, written 7475; the parts list has 1 pk 7475",
      "found": {
        "x": 2165,
        "y": 297,
        "width": 91,
        "height": 297
      }
    },
    {
      "source": 1,
      "x": 2282,
      "y": 1851,
      "width": 94,
      "height": 306,
      "kind": "chip",
      "code": "2A",
      "type": "74153",
      "score": 0.84,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153",
      "found": {
        "x": 2286,
        "y": 1869,
        "width": 86,
        "height": 291
      }
    },
    {
      "source": 1,
      "x": 546,
      "y": 258,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "14C",
      "type": "7475",
      "readBy": "a person, 2026-12-24",
      "score": 0.528,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of the latch 14C, written 7475; the parts list has 1 pk 7475",
      "found": {
        "x": 551,
        "y": 216,
        "width": 86,
        "height": 268
      }
    },
    {
      "source": 1,
      "x": 2073,
      "y": 875,
      "width": 93,
      "height": 273,
      "kind": "chip",
      "code": "12A",
      "score": 0.858,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written MSD 047; the parts list says 2 pk MSD 047 (7447); no catalogue file for 7447, type left empty",
      "found": {
        "x": 2080,
        "y": 880,
        "width": 84,
        "height": 259
      }
    },
    {
      "source": 1,
      "x": 2700,
      "y": 873,
      "width": 93,
      "height": 273,
      "kind": "chip",
      "code": "10A",
      "score": 0.904,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written MSD 047; the parts list says 2 pk MSD 047 (7447); no catalogue file for 7447, type left empty",
      "found": {
        "x": 2706,
        "y": 871,
        "width": 80,
        "height": 270
      }
    },
    {
      "source": 1,
      "x": 547,
      "y": 583,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "10B",
      "type": "74120",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of 10B, written 74120; the parts list has 1 pk 74120",
      "found": {
        "x": 552,
        "y": 569,
        "width": 85,
        "height": 242
      }
    },
    {
      "source": 1,
      "x": 410,
      "y": 1088,
      "width": 102,
      "height": 187,
      "kind": "chip",
      "score": 0.679,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wires between two one-shot halves found as a chip"
    },
    {
      "source": 1,
      "x": 516,
      "y": 1087,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "2C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 2C, written 123; the parts list has 3 pk 74123: 2C, 16B, 16A",
      "found": {
        "x": 525,
        "y": 1078,
        "width": 82,
        "height": 207
      }
    },
    {
      "source": 1,
      "x": 997,
      "y": 523,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "4C",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 4C, written 74107; the other half is not drawn",
      "found": {
        "x": 1002,
        "y": 526,
        "width": 80,
        "height": 200
      }
    },
    {
      "source": 1,
      "x": 2370,
      "y": 443,
      "width": 52,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, two inputs; the parts list has 1 pk 7438",
      "found": {
        "x": 2368,
        "y": 433,
        "width": 44,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 251,
      "y": 587,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "18C",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.751,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals mark (exclusive OR); the parts list has 1 pk 7486",
      "found": {
        "x": 256,
        "y": 586,
        "width": 54,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2369,
      "y": 325,
      "width": 55,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.612,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, two inputs; the parts list has 1 pk 7438",
      "found": {
        "x": 2369,
        "y": 312,
        "width": 41,
        "height": 85
      }
    },
    {
      "source": 1,
      "x": 1535,
      "y": 253,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "gate": "other",
      "code": "18C",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.697,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals mark (exclusive OR); the parts list has 1 pk 7486",
      "found": {
        "x": 1540,
        "y": 254,
        "width": 51,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1682,
      "y": 327,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402; three of its four gates are drawn",
      "found": {
        "x": 1668,
        "y": 319,
        "width": 45,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2549,
      "y": 1287,
      "width": 55,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.398,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A; four of the six gates of 8A are drawn",
      "found": {
        "x": 2553,
        "y": 1282,
        "width": 50,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1054,
      "y": 1947,
      "width": 39,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 6A, 2B",
      "found": {
        "x": 1033,
        "y": 1931,
        "width": 43,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2370,
      "y": 637,
      "width": 53,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, two inputs; the parts list has 1 pk 7438",
      "found": {
        "x": 2366,
        "y": 636,
        "width": 42,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1747,
      "y": 2293,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "other",
      "code": "18C",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.647,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals mark (exclusive OR); the parts list has 1 pk 7486",
      "found": {
        "x": 1756,
        "y": 2289,
        "width": 44,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2370,
      "y": 725,
      "width": 53,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.667,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, two inputs; the parts list has 1 pk 7438",
      "found": {
        "x": 2368,
        "y": 721,
        "width": 38,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 200,
      "y": 641,
      "width": 34,
      "height": 74,
      "kind": "gate",
      "gate": "nand",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the 1k resistor beside 18C found as a gate"
    },
    {
      "source": 1,
      "x": 2549,
      "y": 1376,
      "width": 53,
      "height": 65,
      "kind": "gate",
      "gate": "buffer",
      "code": "8A",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A; four of the six gates of 8A are drawn",
      "found": {
        "x": 2549,
        "y": 1376,
        "width": 42,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 756,
      "y": 1857,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 1 pk 74132 and no other NAND type",
      "found": {
        "x": 757,
        "y": 1856,
        "width": 33,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 906,
      "y": 1634,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.488,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 6A, 2B",
      "found": {
        "x": 909,
        "y": 1635,
        "width": 36,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 368,
      "y": 259,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 1 pk 74132 and no other NAND type",
      "found": {
        "x": 369,
        "y": 259,
        "width": 32,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1205,
      "y": 1946,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.577,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 6A, 2B",
      "found": {
        "x": 1206,
        "y": 1950,
        "width": 39,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1314,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A",
      "found": {
        "x": 3179,
        "y": 1312,
        "width": 36,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 369,
      "y": 377,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 1 pk 74132 and no other NAND type",
      "found": {
        "x": 370,
        "y": 381,
        "width": 31,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1056,
      "y": 2243,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.465,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 1 pk 74132 and no other NAND type",
      "found": {
        "x": 1058,
        "y": 2247,
        "width": 32,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 3177,
      "y": 1848,
      "width": 51,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "14B",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A",
      "found": {
        "x": 3179,
        "y": 1850,
        "width": 37,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 755,
      "y": 1292,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.564,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 6A, 2B",
      "found": {
        "x": 758,
        "y": 1299,
        "width": 39,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 195,
      "y": 2275,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.587,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 6A, 2B",
      "found": {
        "x": 197,
        "y": 2277,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1207,
      "y": 2065,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.565,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 6A, 2B",
      "found": {
        "x": 1208,
        "y": 2069,
        "width": 35,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2431,
      "y": 1354,
      "width": 33,
      "height": 88,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.719,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402; three of its four gates are drawn",
      "found": {
        "x": 2433,
        "y": 1379,
        "width": 32,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1492,
      "width": 51,
      "height": 65,
      "kind": "gate",
      "gate": "buffer",
      "code": "8A",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.44,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A; four of the six gates of 8A are drawn",
      "found": {
        "x": 3180,
        "y": 1494,
        "width": 31,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 910,
      "y": 643,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.481,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 6A, 2B",
      "found": {
        "x": 914,
        "y": 645,
        "width": 33,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2220,
      "y": 223,
      "width": 38,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.603,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 6A, 2B",
      "found": {
        "x": 2223,
        "y": 227,
        "width": 36,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 757,
      "y": 1471,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 6A, 2B",
      "found": {
        "x": 760,
        "y": 1476,
        "width": 35,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1206,
      "y": 2243,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 6A, 2B",
      "found": {
        "x": 1208,
        "y": 2248,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 756,
      "y": 1204,
      "width": 37,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.569,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 6A, 2B",
      "found": {
        "x": 759,
        "y": 1210,
        "width": 37,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1084,
      "y": 1643,
      "width": 34,
      "height": 72,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.632,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402; three of its four gates are drawn",
      "found": {
        "x": 1089,
        "y": 1648,
        "width": 27,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2967,
      "y": 219,
      "width": 53,
      "height": 64,
      "kind": "gate",
      "gate": "buffer",
      "code": "14B",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A",
      "found": {
        "x": 2972,
        "y": 220,
        "width": 30,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1204,
      "y": 1825,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 6A, 2B",
      "found": {
        "x": 1208,
        "y": 1833,
        "width": 35,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1670,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "gate": "buffer",
      "code": "14A",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.51,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A",
      "found": {
        "x": 3179,
        "y": 1674,
        "width": 31,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1534,
      "y": 372,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "other",
      "code": "18C",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.698,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals mark (exclusive OR); the parts list has 1 pk 7486",
      "found": {
        "x": 1544,
        "y": 383,
        "width": 42,
        "height": 40
      }
    },
    {
      "source": 1,
      "x": 2968,
      "y": 486,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "gate": "buffer",
      "code": "14B",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A",
      "found": {
        "x": 2972,
        "y": 489,
        "width": 30,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2968,
      "y": 574,
      "width": 54,
      "height": 66,
      "kind": "gate",
      "gate": "buffer",
      "code": "14A",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A",
      "found": {
        "x": 2972,
        "y": 578,
        "width": 30,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2967,
      "y": 308,
      "width": 53,
      "height": 64,
      "kind": "gate",
      "gate": "buffer",
      "code": "14B",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.365,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A",
      "found": {
        "x": 2971,
        "y": 312,
        "width": 31,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1759,
      "width": 53,
      "height": 66,
      "kind": "gate",
      "gate": "buffer",
      "code": "14B",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.39,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A",
      "found": {
        "x": 3180,
        "y": 1764,
        "width": 30,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1581,
      "width": 53,
      "height": 65,
      "kind": "gate",
      "gate": "buffer",
      "code": "14A",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A",
      "found": {
        "x": 3180,
        "y": 1585,
        "width": 29,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1226,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "gate": "buffer",
      "code": "14A",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A",
      "found": {
        "x": 3180,
        "y": 1232,
        "width": 30,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1404,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "gate": "buffer",
      "code": "8A",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A; four of the six gates of 8A are drawn",
      "found": {
        "x": 3178,
        "y": 1410,
        "width": 33,
        "height": 40
      }
    },
    {
      "source": 1,
      "x": 2967,
      "y": 664,
      "width": 53,
      "height": 66,
      "kind": "gate",
      "gate": "buffer",
      "code": "14A",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.392,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A",
      "found": {
        "x": 2973,
        "y": 671,
        "width": 28,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 309,
      "y": 703,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "10B",
      "type": "74120",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one part of 10B, written 74120; the parts list has 1 pk 74120"
    },
    {
      "source": 1,
      "x": 310,
      "y": 1089,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "code": "2C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 2C, written 123; the parts list has 3 pk 74123: 2C, 16B, 16A"
    },
    {
      "source": 1,
      "x": 1203,
      "y": 1411,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "code": "16B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 16B, written 123; the parts list has 3 pk 74123: 2C, 16B, 16A"
    },
    {
      "source": 1,
      "x": 1475,
      "y": 1409,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "16B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 16B, written 123; the parts list has 3 pk 74123: 2C, 16B, 16A"
    },
    {
      "source": 1,
      "x": 1744,
      "y": 1408,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "code": "16A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 16A, written 123; the parts list has 3 pk 74123: 2C, 16B, 16A"
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1408,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "code": "16A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 16A, written 123; the parts list has 3 pk 74123: 2C, 16B, 16A"
    },
    {
      "source": 1,
      "x": 2967,
      "y": 397,
      "width": 53,
      "height": 64,
      "kind": "gate",
      "code": "14B",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: buffer; box with a second bar and a pointed right end, one input; the parts list has 3 pk 7416 (or 06): 14B, 14A, 8A"
    }
  ]
}
