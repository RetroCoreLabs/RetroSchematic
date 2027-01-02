{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:17:02Z"
  },
  "sheet": {
    "id": "2A52",
    "title": "WRITE CONTROL MODULE",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 66
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Each 7474, 74107 and 74123 half is drawn as its own box with the position and the type (the one-shots print 123).\nsheet 1: Parts list on the page: 4 pk 7400, 1 pk 7402, 2 pk 7408, 1 pk 7432, 2 pk 7437, 2 pk 7454, 4 pk 7474, 4 pk 7475, 4 pk 74107, 1 pk 74123, 2 pk 74161, 3 pk 74194 = 30 pk. The 30 positions written here give the same counts.\nsheet 1: Gate types are not printed at the symbols. They are settled by the symbol shape, the printed pin numbers against the catalogue pinout, and the count in the parts list: plain box = 7400 (18C 11C 5D 3C, 14 gates drawn = 4 packs); box with a cross, output on pins 1, 4, 10 = 7402 (1C); box followed by a field with a pointed mark = 7408 (14D 8D, 8 gates = 2 packs); crossed box followed by a field with a pointed mark = 7432 (11D); box with a pointed end = 7437 (6C 2D); tall box with four pairs of inputs and a crossed field, output pin 8, pairs 1-13, 2-3, 4-5, 9-10 = 7454 (9A 10B).\nsheet 1: 18D and the box marked 8D: the page draws two one-shot boxes with 123 in them. The one with pins 1, 2, 3, 4, 13, 14, 15 is marked 18D. The one with pins 5, 6, 7, 9, 10, 11, 12 (the bit clock one-shot) is marked 8D. 8D is also printed in four AND gates that use pins 1-6 and 8-13 (a whole 7408), and the parts list has only 1 pk 74123. So the second box is written here as the other half of 18D, and its seven pins are on the inferred line. The printed mark 8D on that box is taken as a slip of the drawing; this is worked out, not read.\nsheet 1: Circled numbers 5 to 92 are plug pins. The names printed at them (FLAG 0-7, MODE 0-7, SET FLAG 2-6, MDB0-15, LOAD MODE, BIT CLOCK ...) are the card's own, not the I/O bus names that catalog/connectors/nord10-io-card-backplane.json gives pins 6-55, and no supply pin is drawn at a circle. So no connector file is named; the pins are written P.<n>.\nsheet 1: R-14C-1, R-14C-2, R-14C-3: three resistors drawn on their own in the free field left of 14C, each from a T bar at the top (pin 1) down to a name diamond (pin 2): VB1, VB2, VB3. 1K is printed at the first two; nothing is printed at the third (type R).\nsheet 1: The T bar at the top of the three resistors, the bar at the far end of the two one-shot resistors and the T bar on 14C pin 2 carry no text, and no supply name is printed anywhere on this page. Which supply the bar is, is not read: those six pins are on the open line.\nsheet 1: C-18D-1 100pF between 18D pins 14 and 15, R-18D-1 4,7K from pin 15 to a bar, the text ~0,2 us beside it. C-18D-2 100pF between pins 6 and 7, R-18D-2 22K from pin 7 to a bar, the text ~0,8 us beside it (the box marked 8D).\nsheet 1: MDB0-MDB15 are printed at the circles 59, 61 ... 89 (odd numbers), each with an arrow to a number 0-15 under one brace named LOAD DATA X (H). Everywhere else on the page these lines are named LOAD DATA n (H) (written LOAD-DATA at 3C). Two names on one wire: the nets carry the name at the circle, MDBn; LOAD DATA n (H) is the same wire.\nsheet 1: At 15A, 16B, 12A and 13B the inputs are written as a number under a brace LOAD DATA x (H), the outputs as a number under a brace ENABLE FLAG x (H) (15A, 16B) or WRITE-WORD x (H) (12A, 13B). At 9A and 10B each pair of inputs has the same number twice; an arrow names the upper line of a pair ENABLE FLAG x (H) and the lower line FLAG x (H).\nsheet 1: 18D pin 3 is printed VB with no number after it. Which of VB1, VB2, VB3 it is, is not printed; it is kept as its own name VB.\nsheet 1: The clock line of 6A and 2B (pins 11, 3, 11, 3) is one vertical line that ends at the name LOAD A(H) at 2B pin 3; the clock line of 8B and 8C (pins 3, 11, 3, 11) is a second vertical line that ends at LOAD A(H) at 8C pin 11. The two are joined by the name only.\nsheet 1: The clear line (6A 13 and 1, 2B 13 and 1, 8B 1 and 13, 8C 1 and 13) is one vertical line down to the name WRITE-CLEAR(L) at 8C pin 13. The VB1, VB3, SETM and data lines cross the two vertical lines with no dot: not joined. The joints are the big dots only.\nsheet 1: The Q outputs of the eight 7474 halves (6A 9 and 5, 2B 9 and 5, 8B 5 and 9, 8C 5 and 9) are drawn as short lines to the right that end with no name: all eight are written as unconnected stubs. MODE 0(H) (at 8D 5 and four 14D gates) and MODE 4(H) (at 11C 5 and 1) are used on the page and nothing on it is drawn or named as their source: those two nets have no driver in this reading. Reasoning only, NOT written into a net: 6A pin 9 is the Q of the half whose Q-bar is named MODE 0(L), and 8B pin 5 the Q of the half whose Q-bar is MODE 4(L), so they may be the sources. OPEN until a wire list or the board settles it.\nsheet 1: MODE 7(L) at circle 36 has (TEST) printed under it. WRITE-CLEAR is printed WRITE CLEAR(L) without the hyphen at 6B pin 10; LOAD A is printed LOADA(H) at 6B and at the 7475s.\nsheet 1: The clock line of 2A and 4A (pins 9, 12, 9, 12) is one vertical line with the name LOAD D(H) on a dot; the clock line of 4B and the first 6B half (pins 12, 9, 12) is a second one with LOAD D(H) on a dot. Joined by the name only. The SET FLAG, ground and data lines cross them with no dot.\nsheet 1: SET FLAG 0(L) has (WORD CLOCK) printed under it at 11D pin 8, SET FLAG 1(L) has (LATE RESPONSE) at 11D pin 3. SET FLAG 2-6 come from the circles 49, 50, 47, 41, 43. The second 6B half (FLAG 7) has WRITE CLEAR(L) on its clear pin 10, LOADA(H) on its clock pin 9 and VB3 on J pin 8.\nsheet 1: 6B first half has K printed inside at pin 4 and Q inside at pin 2 (the others print nothing inside). Pin 2 is Q-bar in the catalogue file; the letter in the box is noted, the pin number is what is read.\nsheet 1: 15A pin 13 and 16B pin 4 are joined by one vertical line with LOADA(H) on a dot; 15A pin 4 and 16B pin 13 each have their own LOADA(H). The same at 12A and 13B with LOAD B(H).\nsheet 1: ENABLED FLAG ON(L) at 5D pins 12 and 13 has a small pulse shape drawn before the gate.\nsheet 1: 18A: pins 3, 4, 5, 6 on one vertical line named VB2; pin 9 goes left, down to a dot on a line named VB2, which runs right to pin 10. Pin 7 is a vertical line from the box down to 8D pin 3; it CROSSES that VB2 line. The mark at the crossing is as small as at the plain crossings of the page (pin 2's line crosses the pin 9 line the same way) and far smaller than the dot beside it, so it is read as not joined: pin 7 = 8D pin 3, pin 10 = VB2. At 19B the same place has a real dot: 19B pins 7 and 10 are both on VB2.\nsheet 1: 18A pins 13 and 12 are short lines to the right with no name.\nsheet 1: 14C: the names S1(H) and S0(H) stand at the top left of the box with a short line each, and pins 9 and 10 have a short line up from the box; the scan is white between them (the page edge is damaged there). At 16C and 16D the same two names are drawn in full: S0(H) to pin 9, S1(H) to pin 10. 14C pins 9 and 10 are placed the same way, as inferred.\nsheet 1: 14C pin 2 goes up to a T bar (see the note on the bars): open. 16D pin 7 goes to a ground symbol.\nsheet 1: MODE 0(H) is one vertical line with dots to 14D pins 4, 1, 12, 9 and a corner into 8D pin 5. The line of 14C pin 12 to 16C pin 2 crosses the line of 14C pin 7 to 16C pin 15 with no dot; the same between 16C and 16D.\nsheet 1: A table on the page: S0 L, S1 L = (INHIBIT); S0 L, S1 H = SHIFT LEFT (FORWARD); S0 H, S1 L = SHIFT RIGHT (REVERSE); S0 H, S1 H = LOAD.\nsheet 1: WRITE-DATA 00(H) and 11(H) at 11C pins 13 and 2 are written as 00 and 11 under a brace WRITE-DATA x(H).\nsheet 1: 18D pin 4 is a short line to the right with no name (the text ~0,2 us stands above it). The line from pin 13 goes down past the LOAD-DATA6 line (no dot) to a dot at 3C pin 10 and on to 3C pin 12.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 18A.12 18A.13 18D.4 2B.5 2B.9 6A.5 6A.9 8B.5 8B.9 8C.5 8C.9\nOPEN, pins not settled from the drawing (left out of every net): 14C.2 R-14C-1.1 R-14C-2.1 R-14C-3.1 R-18D-1.1 R-18D-2.1"
  },
  "parts": [
    {
      "ref": "4B",
      "type": "74107",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "74107",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "74107",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "74107",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "7474",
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
      "ref": "19B",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "7475",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "7475",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "7475",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "7475",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14D",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "7400",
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
      "ref": "1C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7454",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "7454",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "74194",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "74194",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "74194",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-18D-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-18D-2",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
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
      "ref": "R-14C-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-14C-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18D-1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-18D-2",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "18C/8",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18C/6",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18C/3",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "18C/11",
      "part": "18C",
      "kind": "nand",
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
      "kind": "nand",
      "inputs": [
        5,
        4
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
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11C/11",
      "part": "11C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "11C/3",
      "part": "11C",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "5D/11",
      "part": "5D",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5D/3",
      "part": "5D",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "3C/6",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3C/3",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "3C/8",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3C/11",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "1C/10",
      "part": "1C",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "1C/4",
      "part": "1C",
      "kind": "nor",
      "inputs": [
        6,
        5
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
      "id": "14D/6",
      "part": "14D",
      "kind": "and",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14D/3",
      "part": "14D",
      "kind": "and",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "14D/11",
      "part": "14D",
      "kind": "and",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "14D/8",
      "part": "14D",
      "kind": "and",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8D/6",
      "part": "8D",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8D/3",
      "part": "8D",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8D/11",
      "part": "8D",
      "kind": "and",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8D/8",
      "part": "8D",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11D/11",
      "part": "11D",
      "kind": "or",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "11D/8",
      "part": "11D",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11D/3",
      "part": "11D",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6C/3",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6C/6",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6C/11",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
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
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "2D/3",
      "part": "2D",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "9A/8",
      "part": "9A",
      "kind": "and-or-invert",
      "inputs": [
        3,
        2,
        5,
        4,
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
        1,
        13,
        5,
        4,
        10,
        9,
        3,
        2
      ],
      "output": 8,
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
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "2A.8",
          "confidence": "read"
        },
        {
          "at": "12A.2",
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
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "12A.3",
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
          "at": "2B.12",
          "confidence": "read"
        },
        {
          "at": "4A.8",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "3C.5",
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
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "12A.7",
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
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "13B.2",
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
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "4B.8",
          "confidence": "read"
        },
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "3C.13",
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
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "13B.7",
          "confidence": "read"
        },
        {
          "at": "3C.9",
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
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "13B.3",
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
          "at": "15A.3",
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
          "at": "15A.6",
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
          "at": "15A.7",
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
          "at": "15A.2",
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
          "at": "16B.2",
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
          "at": "16B.6",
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
          "at": "16B.7",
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
          "at": "16B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB1",
      "active": "high",
      "pins": [
        {
          "at": "R-14C-1.2",
          "confidence": "read"
        },
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "2B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB2",
      "active": "high",
      "pins": [
        {
          "at": "R-14C-2.2",
          "confidence": "read"
        },
        {
          "at": "19B.7",
          "confidence": "read"
        },
        {
          "at": "19B.10",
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
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "18A.6",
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
          "at": "14C.3",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "8D.4",
          "confidence": "read"
        },
        {
          "at": "16D.6",
          "confidence": "read"
        },
        {
          "at": "18D.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "VB3",
      "active": "high",
      "pins": [
        {
          "at": "R-14C-3.2",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "6B.8",
          "confidence": "read"
        },
        {
          "at": "18D.11",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "VB",
      "active": "high",
      "pins": [
        {
          "at": "18D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LOAD_A",
      "active": "high",
      "pins": [
        {
          "at": "6C.3",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        },
        {
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "2B.11",
          "confidence": "read"
        },
        {
          "at": "2B.3",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        },
        {
          "at": "15A.13",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "16B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE-CLEAR",
      "active": "low",
      "printed": "WRITE-CLEAR~",
      "pins": [
        {
          "at": "2D.11",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "2B.13",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "19B.1",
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
          "at": "16D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SETM",
      "active": "low",
      "printed": "SETM~",
      "pins": [
        {
          "at": "3C.6",
          "confidence": "read"
        },
        {
          "at": "2B.10",
          "confidence": "read"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE_0",
      "active": "low",
      "printed": "MODE_0~",
      "pins": [
        {
          "at": "6A.8",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE_1",
      "active": "low",
      "printed": "MODE_1~",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE_2",
      "active": "low",
      "printed": "MODE_2~",
      "pins": [
        {
          "at": "2B.8",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE_3",
      "active": "low",
      "printed": "MODE_3~",
      "pins": [
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE_4",
      "active": "low",
      "printed": "MODE_4~",
      "pins": [
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "11C.10",
          "confidence": "read"
        },
        {
          "at": "11C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE_5",
      "active": "low",
      "printed": "MODE_5~",
      "pins": [
        {
          "at": "8B.8",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE_6",
      "active": "low",
      "printed": "MODE_6~",
      "pins": [
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE_7",
      "active": "low",
      "printed": "MODE_7~",
      "pins": [
        {
          "at": "8C.8",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE_0",
      "active": "high",
      "pins": [
        {
          "at": "8D.5",
          "confidence": "read"
        },
        {
          "at": "14D.4",
          "confidence": "read"
        },
        {
          "at": "14D.1",
          "confidence": "read"
        },
        {
          "at": "14D.12",
          "confidence": "read"
        },
        {
          "at": "14D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE_4",
      "active": "high",
      "pins": [
        {
          "at": "11C.5",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LOAD_D",
      "active": "high",
      "pins": [
        {
          "at": "6C.11",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "18D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET_FLAG_0",
      "active": "low",
      "printed": "SET_FLAG_0~",
      "pins": [
        {
          "at": "11D.8",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET_FLAG_1",
      "active": "low",
      "printed": "SET_FLAG_1~",
      "pins": [
        {
          "at": "11D.3",
          "confidence": "read"
        },
        {
          "at": "2A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET_FLAG_2",
      "active": "low",
      "printed": "SET_FLAG_2~",
      "pins": [
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        },
        {
          "at": "1C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET_FLAG_3",
      "active": "low",
      "printed": "SET_FLAG_3~",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET_FLAG_4",
      "active": "low",
      "printed": "SET_FLAG_4~",
      "pins": [
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET_FLAG_5",
      "active": "low",
      "printed": "SET_FLAG_5~",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET_FLAG_6",
      "active": "low",
      "printed": "SET_FLAG_6~",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        },
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "19B.3",
          "confidence": "read"
        },
        {
          "at": "19B.4",
          "confidence": "read"
        },
        {
          "at": "19B.5",
          "confidence": "read"
        },
        {
          "at": "19B.6",
          "confidence": "read"
        },
        {
          "at": "16D.7",
          "confidence": "read"
        },
        {
          "at": "18D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_0",
      "active": "high",
      "pins": [
        {
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "9A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_0",
      "active": "low",
      "printed": "FLAG_0~",
      "pins": [
        {
          "at": "2A.5",
          "confidence": "read"
        },
        {
          "at": "P.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_1",
      "active": "high",
      "pins": [
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "9A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_1",
      "active": "low",
      "printed": "FLAG_1~",
      "pins": [
        {
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_2",
      "active": "high",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "9A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_2",
      "active": "low",
      "printed": "FLAG_2~",
      "pins": [
        {
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "P.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_3",
      "active": "high",
      "pins": [
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "9A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_3",
      "active": "low",
      "printed": "FLAG_3~",
      "pins": [
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_4",
      "active": "high",
      "pins": [
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_4",
      "active": "low",
      "printed": "FLAG_4~",
      "pins": [
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "P.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_5",
      "active": "high",
      "pins": [
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_5",
      "active": "low",
      "printed": "FLAG_5~",
      "pins": [
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_6",
      "active": "high",
      "pins": [
        {
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_6",
      "active": "low",
      "printed": "FLAG_6~",
      "pins": [
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_7",
      "active": "high",
      "pins": [
        {
          "at": "6B.6",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "1C.9",
          "confidence": "read"
        },
        {
          "at": "3C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG_7",
      "active": "low",
      "printed": "FLAG_7~",
      "pins": [
        {
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "1C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENABLE_FLAG_0",
      "active": "high",
      "pins": [
        {
          "at": "15A.15",
          "confidence": "read"
        },
        {
          "at": "9A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENABLE_FLAG_1",
      "active": "high",
      "pins": [
        {
          "at": "15A.10",
          "confidence": "read"
        },
        {
          "at": "9A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENABLE_FLAG_2",
      "active": "high",
      "pins": [
        {
          "at": "15A.9",
          "confidence": "read"
        },
        {
          "at": "9A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENABLE_FLAG_3",
      "active": "high",
      "pins": [
        {
          "at": "15A.16",
          "confidence": "read"
        },
        {
          "at": "9A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENABLE_FLAG_4",
      "active": "high",
      "pins": [
        {
          "at": "16B.16",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENABLE_FLAG_5",
      "active": "high",
      "pins": [
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "10B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENABLE_FLAG_6",
      "active": "high",
      "pins": [
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENABLE_FLAG_7",
      "active": "high",
      "pins": [
        {
          "at": "16B.15",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_8",
      "active": "none",
      "pins": [
        {
          "at": "9A.8",
          "confidence": "read"
        },
        {
          "at": "8D.13",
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
          "at": "8D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENABLED_FLAG_ON",
      "active": "low",
      "printed": "ENABLED_FLAG_ON~",
      "pins": [
        {
          "at": "8D.11",
          "confidence": "read"
        },
        {
          "at": "5D.12",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_11",
      "active": "none",
      "pins": [
        {
          "at": "5D.11",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_14",
      "active": "none",
      "pins": [
        {
          "at": "19B.14",
          "confidence": "read"
        },
        {
          "at": "18C.9",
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
          "at": "18C.10",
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
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "18C.5",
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
          "at": "18C.1",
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
          "at": "18C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_8",
      "active": "none",
      "pins": [
        {
          "at": "18C.8",
          "confidence": "read"
        },
        {
          "at": "11D.13",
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
          "at": "11D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STATE_11",
      "active": "low",
      "printed": "STATE_11~",
      "pins": [
        {
          "at": "11D.11",
          "confidence": "read"
        },
        {
          "at": "19B.9",
          "confidence": "read"
        },
        {
          "at": "11D.9",
          "confidence": "read"
        },
        {
          "at": "11C.4",
          "confidence": "read"
        },
        {
          "at": "11C.9",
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
        },
        {
          "at": "1C.8",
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
          "at": "18C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OPERATION_COMPLETE",
      "active": "low",
      "printed": "OPERATION_COMPLETE~",
      "pins": [
        {
          "at": "18C.11",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "QA",
      "active": "high",
      "pins": [
        {
          "at": "18A.14",
          "confidence": "read"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "11D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "QD",
      "active": "high",
      "pins": [
        {
          "at": "18A.11",
          "confidence": "read"
        },
        {
          "at": "8D.2",
          "confidence": "read"
        },
        {
          "at": "5D.2",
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
          "at": "18A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_3",
      "active": "none",
      "pins": [
        {
          "at": "5D.3",
          "confidence": "read"
        },
        {
          "at": "11D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BIT_CLOCK",
      "active": "low",
      "printed": "BIT_CLOCK~",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "18D.9",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "WRITE-BIT_CLOCK",
      "active": "high",
      "pins": [
        {
          "at": "18D.5",
          "confidence": "inferred"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE-BIT_CLOCK",
      "active": "low",
      "printed": "WRITE-BIT_CLOCK~",
      "pins": [
        {
          "at": "18D.12",
          "confidence": "inferred"
        },
        {
          "at": "19B.2",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "16D.11",
          "confidence": "read"
        },
        {
          "at": "11D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_6",
      "active": "none",
      "pins": [
        {
          "at": "18D.6",
          "confidence": "inferred"
        },
        {
          "at": "C-18D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_7",
      "active": "none",
      "pins": [
        {
          "at": "18D.7",
          "confidence": "inferred"
        },
        {
          "at": "C-18D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-18D-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S1",
      "active": "high",
      "pins": [
        {
          "at": "11C.6",
          "confidence": "read"
        },
        {
          "at": "14C.10",
          "confidence": "inferred"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "16D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S0",
      "active": "high",
      "pins": [
        {
          "at": "11C.8",
          "confidence": "read"
        },
        {
          "at": "14C.9",
          "confidence": "inferred"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "16D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE-WORD_0",
      "active": "high",
      "pins": [
        {
          "at": "12A.16",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE-WORD_1",
      "active": "high",
      "pins": [
        {
          "at": "12A.15",
          "confidence": "read"
        },
        {
          "at": "14C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE-WORD_2",
      "active": "high",
      "pins": [
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "14C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE-WORD_3",
      "active": "high",
      "pins": [
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE-WORD_4",
      "active": "high",
      "pins": [
        {
          "at": "13B.16",
          "confidence": "read"
        },
        {
          "at": "14D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE-WORD_5",
      "active": "high",
      "pins": [
        {
          "at": "13B.10",
          "confidence": "read"
        },
        {
          "at": "14D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE-WORD_6",
      "active": "high",
      "pins": [
        {
          "at": "13B.9",
          "confidence": "read"
        },
        {
          "at": "14D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE-WORD_7",
      "active": "high",
      "pins": [
        {
          "at": "13B.15",
          "confidence": "read"
        },
        {
          "at": "14D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LOAD_B",
      "active": "high",
      "pins": [
        {
          "at": "6C.6",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "13B.4",
          "confidence": "read"
        },
        {
          "at": "13B.13",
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
          "at": "16C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_6",
      "active": "none",
      "pins": [
        {
          "at": "14D.6",
          "confidence": "read"
        },
        {
          "at": "16C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_3",
      "active": "none",
      "pins": [
        {
          "at": "14D.3",
          "confidence": "read"
        },
        {
          "at": "16D.3",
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
          "at": "16D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_8",
      "active": "none",
      "pins": [
        {
          "at": "14D.8",
          "confidence": "read"
        },
        {
          "at": "16D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_12",
      "active": "none",
      "pins": [
        {
          "at": "14C.12",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_15",
      "active": "none",
      "pins": [
        {
          "at": "16C.15",
          "confidence": "read"
        },
        {
          "at": "14C.7",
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
          "at": "16D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_15",
      "active": "none",
      "pins": [
        {
          "at": "16D.15",
          "confidence": "read"
        },
        {
          "at": "16C.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE-DATA_00",
      "active": "high",
      "pins": [
        {
          "at": "14C.15",
          "confidence": "read"
        },
        {
          "at": "11C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE-DATA_11",
      "active": "high",
      "pins": [
        {
          "at": "16D.12",
          "confidence": "read"
        },
        {
          "at": "11C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_11",
      "active": "none",
      "pins": [
        {
          "at": "11C.11",
          "confidence": "read"
        },
        {
          "at": "8D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_3",
      "active": "none",
      "pins": [
        {
          "at": "11C.3",
          "confidence": "read"
        },
        {
          "at": "8D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE-BIT",
      "active": "low",
      "printed": "WRITE-BIT~",
      "pins": [
        {
          "at": "8D.8",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LOAD_CW",
      "active": "low",
      "printed": "LOAD_CW~",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "1C.6",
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
          "at": "3C.4",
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
          "at": "3C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBUSY",
      "active": "low",
      "printed": "RBUSY~",
      "pins": [
        {
          "at": "3C.3",
          "confidence": "read"
        },
        {
          "at": "P.90",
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
          "at": "R-18D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_13",
      "active": "none",
      "pins": [
        {
          "at": "18D.13",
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
      "name": "CLEAR_SUBFLAG_4-7",
      "active": "low",
      "printed": "CLEAR_SUBFLAG_4-7~",
      "pins": [
        {
          "at": "3C.8",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLEAR_SUBFLAG_0-3",
      "active": "low",
      "printed": "CLEAR_SUBFLAG_0-3~",
      "pins": [
        {
          "at": "3C.11",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MASTER_CLEAR",
      "active": "low",
      "printed": "MASTER_CLEAR~",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "2D.9",
          "confidence": "read"
        },
        {
          "at": "2D.10",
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
          "at": "2D.12",
          "confidence": "read"
        },
        {
          "at": "2D.13",
          "confidence": "read"
        },
        {
          "at": "2D.1",
          "confidence": "read"
        },
        {
          "at": "2D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SYSTEM_CLEAR",
      "active": "low",
      "printed": "SYSTEM_CLEAR~",
      "pins": [
        {
          "at": "2D.3",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LOAD_MODE",
      "active": "low",
      "printed": "LOAD_MODE~",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        },
        {
          "at": "6C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LOAD_WRITE-WORD",
      "active": "low",
      "printed": "LOAD_WRITE-WORD~",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "6C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLEAR_FLAGS_MASKED",
      "active": "low",
      "printed": "CLEAR_FLAGS_MASKED~",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "6C.13",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1052",
    "partNumber": "322051",
    "title": "Write Control Module",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "SMD write control module.",
    "printVersion": "A",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "A",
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
    "releaseDate": "01. jan. 1981",
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322051.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322051.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322051.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322051.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322051.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322051.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322051.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322051.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322051.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322051.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322051.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322051.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322051.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1052-write-control-module-files/sources/2A52-p66.png",
      "title": "2A52 WRITE CONTROL MODULE (book page 66)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 66,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "WRITE CONTROL MODULE",
      "source": 1,
      "sheetNumber": "2A52"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 796,
      "y": 1509,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.666
    },
    {
      "source": 1,
      "x": 796,
      "y": 1245,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 795,
      "y": 715,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.651
    },
    {
      "source": 1,
      "x": 796,
      "y": 981,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 798,
      "y": 1776,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.569
    },
    {
      "source": 1,
      "x": 798,
      "y": 2043,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 315,
      "y": 160,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.311
    },
    {
      "source": 1,
      "x": 315,
      "y": 425,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 316,
      "y": 955,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0.495
    },
    {
      "source": 1,
      "x": 316,
      "y": 690,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0.335
    },
    {
      "source": 1,
      "x": 794,
      "y": 184,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.528
    },
    {
      "source": 1,
      "x": 795,
      "y": 449,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 319,
      "y": 1483,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.422
    },
    {
      "source": 1,
      "x": 317,
      "y": 1219,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1331,
      "y": 1684,
      "width": 94,
      "height": 361,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.821
    },
    {
      "source": 1,
      "x": 1330,
      "y": 1154,
      "width": 93,
      "height": 359,
      "kind": "chip",
      "ref": "19B",
      "by": "tool",
      "score": 0.812
    },
    {
      "source": 1,
      "x": 2643,
      "y": 346,
      "width": 95,
      "height": 362,
      "kind": "chip",
      "ref": "15A",
      "by": "tool",
      "score": 0.922
    },
    {
      "source": 1,
      "x": 320,
      "y": 2016,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.422
    },
    {
      "source": 1,
      "x": 318,
      "y": 1750,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.323
    },
    {
      "source": 1,
      "x": 2644,
      "y": 821,
      "width": 95,
      "height": 358,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.78
    },
    {
      "source": 1,
      "x": 3119,
      "y": 225,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.624
    },
    {
      "source": 1,
      "x": 3119,
      "y": 699,
      "width": 93,
      "height": 361,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0.715
    },
    {
      "source": 1,
      "x": 2943,
      "y": 1171,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "18D",
      "by": "tool",
      "score": 0.376
    },
    {
      "source": 1,
      "x": 1922,
      "y": 1005,
      "width": 65,
      "height": 63,
      "kind": "gate",
      "ref": "14D",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.51
    },
    {
      "source": 1,
      "x": 1923,
      "y": 915,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "14D",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.346
    },
    {
      "source": 1,
      "x": 1923,
      "y": 1092,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "14D",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.327
    },
    {
      "source": 1,
      "x": 1922,
      "y": 738,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "14D",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.436
    },
    {
      "source": 1,
      "x": 2286,
      "y": 2123,
      "width": 49,
      "height": 64,
      "kind": "gate",
      "ref": "6C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.823
    },
    {
      "source": 1,
      "x": 2284,
      "y": 1856,
      "width": 51,
      "height": 63,
      "kind": "gate",
      "ref": "6C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.849
    },
    {
      "source": 1,
      "x": 2284,
      "y": 1945,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "ref": "6C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.902
    },
    {
      "source": 1,
      "x": 2857,
      "y": 1881,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "11C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.745
    },
    {
      "source": 1,
      "x": 1629,
      "y": 2128,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "11C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.762
    },
    {
      "source": 1,
      "x": 2857,
      "y": 1792,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "11C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.724
    },
    {
      "source": 1,
      "x": 1628,
      "y": 2217,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "ref": "11C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.888
    },
    {
      "source": 1,
      "x": 1685,
      "y": 1242,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "ref": "11D",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1327,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "ref": "11D",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.433
    },
    {
      "source": 1,
      "x": 977,
      "y": 2265,
      "width": 65,
      "height": 64,
      "kind": "gate",
      "ref": "11D",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.38
    },
    {
      "source": 1,
      "x": 799,
      "y": 2281,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "5D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.743
    },
    {
      "source": 1,
      "x": 1300,
      "y": 1597,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "5D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.703
    },
    {
      "source": 1,
      "x": 3063,
      "y": 1596,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "ref": "2D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.746
    },
    {
      "source": 1,
      "x": 2944,
      "y": 1642,
      "width": 49,
      "height": 64,
      "kind": "gate",
      "ref": "2D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.744
    },
    {
      "source": 1,
      "x": 3063,
      "y": 1686,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "ref": "2D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.676
    },
    {
      "source": 1,
      "x": 2015,
      "y": 1624,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "1C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.737
    },
    {
      "source": 1,
      "x": 2015,
      "y": 1477,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "1C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.759
    },
    {
      "source": 1,
      "x": 1538,
      "y": 1537,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "1C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.744
    },
    {
      "source": 1,
      "x": 2104,
      "y": 1489,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "3C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.82
    },
    {
      "source": 1,
      "x": 3122,
      "y": 1391,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "3C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.844
    },
    {
      "source": 1,
      "x": 3122,
      "y": 1478,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "3C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.746
    },
    {
      "source": 1,
      "x": 2105,
      "y": 1637,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "3C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.861
    },
    {
      "source": 1,
      "x": 1596,
      "y": 1315,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.812
    },
    {
      "source": 1,
      "x": 1626,
      "y": 1581,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "18C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.813
    },
    {
      "source": 1,
      "x": 1595,
      "y": 1168,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.787
    },
    {
      "source": 1,
      "x": 1507,
      "y": 1257,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "18C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.842
    },
    {
      "source": 1,
      "x": 2525,
      "y": 1555,
      "width": 64,
      "height": 240,
      "kind": "gate",
      "ref": "10B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.762
    },
    {
      "source": 1,
      "x": 2525,
      "y": 1261,
      "width": 64,
      "height": 239,
      "kind": "gate",
      "ref": "9A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.816
    },
    {
      "source": 1,
      "x": 2162,
      "y": 943,
      "width": 125,
      "height": 242,
      "kind": "chip",
      "ref": "16D",
      "by": "tool",
      "score": 0.651
    },
    {
      "source": 1,
      "x": 2161,
      "y": 529,
      "width": 125,
      "height": 243,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.743
    },
    {
      "source": 1,
      "x": 2161,
      "y": 116,
      "width": 124,
      "height": 243,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.742
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 66,
        "sheetNumber": "2A52",
        "revision": "1052",
        "title": "WRITE CONTROL MODULE",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322051-1.jpg",
        "catalogueFile": "322051/322051-Component Side - PCB Version A.jpg",
        "side": "component",
        "version": "A",
        "caption": "Component side, PCB version A"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322051-2.jpg",
        "catalogueFile": "322051/322051-Solder Side - PCB Version A.jpg",
        "side": "solder",
        "version": "A",
        "caption": "Solder side, PCB version A"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322051.html",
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
      "x": 796,
      "y": 1509,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "4B",
      "type": "74107",
      "score": 0.666,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74107, 74107 written in the box",
      "found": {
        "x": 785,
        "y": 1172,
        "width": 106,
        "height": 595
      }
    },
    {
      "source": 1,
      "x": 795,
      "y": 715,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "code": "4A",
      "type": "74107",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74107, 74107 written in the box",
      "found": {
        "x": 790,
        "y": 685,
        "width": 97,
        "height": 507
      }
    },
    {
      "source": 1,
      "x": 798,
      "y": 1776,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "6B",
      "type": "74107",
      "score": 0.569,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74107, 74107 written in the box",
      "found": {
        "x": 798,
        "y": 1735,
        "width": 88,
        "height": 527
      }
    },
    {
      "source": 1,
      "x": 315,
      "y": 160,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "6A",
      "type": "7474",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 317,
        "y": 131,
        "width": 90,
        "height": 509
      }
    },
    {
      "source": 1,
      "x": 316,
      "y": 955,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "code": "2B",
      "type": "7474",
      "score": 0.495,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 317,
        "y": 659,
        "width": 89,
        "height": 509
      }
    },
    {
      "source": 1,
      "x": 794,
      "y": 184,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "2A",
      "type": "74107",
      "score": 0.528,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74107, 74107 written in the box",
      "found": {
        "x": 792,
        "y": 160,
        "width": 91,
        "height": 492
      }
    },
    {
      "source": 1,
      "x": 316,
      "y": 690,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "code": "2B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.335,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 317,
        "y": 405,
        "width": 91,
        "height": 490
      }
    },
    {
      "source": 1,
      "x": 319,
      "y": 1483,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "8B",
      "type": "7474",
      "score": 0.422,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 322,
        "y": 1198,
        "width": 88,
        "height": 488
      }
    },
    {
      "source": 1,
      "x": 1331,
      "y": 1684,
      "width": 94,
      "height": 361,
      "kind": "chip",
      "code": "18A",
      "type": "74161",
      "score": 0.821,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74161 written in the box",
      "found": {
        "x": 1330,
        "y": 1626,
        "width": 90,
        "height": 463
      }
    },
    {
      "source": 1,
      "x": 2162,
      "y": 943,
      "width": 125,
      "height": 242,
      "kind": "chip",
      "code": "16D",
      "readBy": "a person, 2026-12-24",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74194 written in the box; the catalogue has no 74194 file, type left empty",
      "found": {
        "x": 2161,
        "y": 887,
        "width": 122,
        "height": 325
      }
    },
    {
      "source": 1,
      "x": 1330,
      "y": 1154,
      "width": 93,
      "height": 359,
      "kind": "chip",
      "code": "19B",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.812,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74161 written in the box",
      "found": {
        "x": 1330,
        "y": 1104,
        "width": 89,
        "height": 444
      }
    },
    {
      "source": 1,
      "x": 2643,
      "y": 346,
      "width": 95,
      "height": 362,
      "kind": "chip",
      "code": "15A",
      "type": "7475",
      "score": 0.922,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7475 written in the box",
      "found": {
        "x": 2647,
        "y": 323,
        "width": 86,
        "height": 422
      }
    },
    {
      "source": 1,
      "x": 320,
      "y": 2016,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "8C",
      "type": "7474",
      "score": 0.422,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 334,
        "y": 1748,
        "width": 72,
        "height": 459
      }
    },
    {
      "source": 1,
      "x": 2644,
      "y": 821,
      "width": 95,
      "height": 358,
      "kind": "chip",
      "code": "16B",
      "type": "7475",
      "score": 0.78,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7475 written in the box",
      "found": {
        "x": 2648,
        "y": 808,
        "width": 84,
        "height": 389
      }
    },
    {
      "source": 1,
      "x": 318,
      "y": 1750,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "code": "8C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 328,
        "y": 1518,
        "width": 84,
        "height": 383
      }
    },
    {
      "source": 1,
      "x": 2161,
      "y": 529,
      "width": 125,
      "height": 243,
      "kind": "chip",
      "code": "16C",
      "score": 0.743,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74194 written in the box; the catalogue has no 74194 file, type left empty",
      "found": {
        "x": 2164,
        "y": 523,
        "width": 117,
        "height": 263
      }
    },
    {
      "source": 1,
      "x": 3119,
      "y": 225,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "code": "12A",
      "type": "7475",
      "readBy": "a person, 2026-12-24",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7475 written in the box",
      "found": {
        "x": 3119,
        "y": 235,
        "width": 88,
        "height": 349
      }
    },
    {
      "source": 1,
      "x": 3119,
      "y": 699,
      "width": 93,
      "height": 361,
      "kind": "chip",
      "code": "13B",
      "type": "7475",
      "readBy": "a person, 2026-12-24",
      "score": 0.715,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7475 written in the box",
      "found": {
        "x": 3123,
        "y": 710,
        "width": 85,
        "height": 328
      }
    },
    {
      "source": 1,
      "x": 2161,
      "y": 116,
      "width": 124,
      "height": 243,
      "kind": "chip",
      "code": "14C",
      "score": 0.742,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74194 written in the box; the catalogue has no 74194 file, type left empty",
      "found": {
        "x": 2170,
        "y": 128,
        "width": 111,
        "height": 227
      }
    },
    {
      "source": 1,
      "x": 2943,
      "y": 1171,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "18D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.376,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "first half of the 74123 (pins 1, 2, 3, 4, 13, 14, 15), 123 written in the box",
      "found": {
        "x": 2947,
        "y": 1178,
        "width": 85,
        "height": 200
      }
    },
    {
      "source": 1,
      "x": 796,
      "y": 1492,
      "width": 100,
      "height": 220,
      "kind": "gate",
      "gate": "other",
      "code": "4B",
      "type": "74107",
      "readBy": "carried from chip box 1 at 4B, settled by a person",
      "score": 0.862,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 4B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 791,
      "y": 1233,
      "width": 103,
      "height": 211,
      "kind": "gate",
      "gate": "other",
      "code": "4B",
      "type": "74107",
      "readBy": "carried from chip box 1 at 4B, settled by a person",
      "score": 0.884,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 4B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 316,
      "y": 940,
      "width": 98,
      "height": 212,
      "kind": "gate",
      "gate": "other",
      "code": "2B",
      "type": "7474",
      "readBy": "carried from chip box 7 at 2B, settled by a person",
      "score": 0.838,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 2B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 317,
      "y": 1477,
      "width": 99,
      "height": 202,
      "kind": "gate",
      "gate": "other",
      "code": "8B",
      "type": "7474",
      "readBy": "carried from chip box 8 at 8B, settled by a person",
      "score": 0.873,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 8B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 316,
      "y": 2008,
      "width": 100,
      "height": 197,
      "kind": "gate",
      "gate": "other",
      "code": "8C",
      "type": "7474",
      "readBy": "carried from chip box 15 at 8C, settled by a person",
      "score": 0.751,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 8C found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 317,
      "y": 1206,
      "width": 98,
      "height": 201,
      "kind": "gate",
      "gate": "other",
      "code": "8B",
      "type": "7474",
      "readBy": "carried from chip box 8 at 8B, settled by a person",
      "score": 0.88,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 8B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 317,
      "y": 1742,
      "width": 97,
      "height": 201,
      "kind": "gate",
      "gate": "other",
      "code": "8C",
      "type": "7474",
      "readBy": "carried from chip box 15 at 8C, settled by a person",
      "score": 0.832,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 8C found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 2946,
      "y": 1159,
      "width": 95,
      "height": 199,
      "kind": "gate",
      "gate": "other",
      "code": "18D",
      "type": "74123",
      "readBy": "carried from chip box 20 at 18D, settled by a person",
      "score": 0.474,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 18D found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 314,
      "y": 683,
      "width": 97,
      "height": 190,
      "kind": "gate",
      "gate": "other",
      "code": "2B",
      "type": "7474",
      "readBy": "carried from chip box 7 at 2B, settled by a person",
      "score": 0.875,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 2B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 314,
      "y": 420,
      "width": 98,
      "height": 188,
      "kind": "gate",
      "gate": "other",
      "code": "6A",
      "type": "7474",
      "readBy": "carried from chip box 4 at 6A, settled by a person",
      "score": 0.873,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 6A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 798,
      "y": 978,
      "width": 95,
      "height": 193,
      "kind": "gate",
      "gate": "other",
      "code": "4A",
      "type": "74107",
      "readBy": "carried from chip box 2 at 4A, settled by a person",
      "score": 0.783,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 4A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 1688,
      "y": 1811,
      "width": 92,
      "height": 197,
      "kind": "gate",
      "gate": "other",
      "code": "8D",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 8D found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 799,
      "y": 2042,
      "width": 93,
      "height": 193,
      "kind": "gate",
      "gate": "other",
      "code": "6B",
      "type": "74107",
      "readBy": "carried from chip box 3 at 6B, settled by a person",
      "score": 0.783,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 6B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 795,
      "y": 450,
      "width": 93,
      "height": 185,
      "kind": "gate",
      "gate": "other",
      "code": "2A",
      "type": "74107",
      "readBy": "carried from chip box 6 at 2A, settled by a person",
      "score": 0.793,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 2A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 2525,
      "y": 1555,
      "width": 64,
      "height": 240,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "10B",
      "score": 0.762,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with four two-input AND parts, no type in the box; the parts list has 2 pk 7454, the catalogue has no 7454 file, type left empty",
      "found": {
        "x": 2524,
        "y": 1551,
        "width": 67,
        "height": 253
      }
    },
    {
      "source": 1,
      "x": 796,
      "y": 187,
      "width": 92,
      "height": 175,
      "kind": "gate",
      "gate": "other",
      "code": "2A",
      "type": "74107",
      "readBy": "carried from chip box 6 at 2A, settled by a person",
      "score": 0.784,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 2A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 797,
      "y": 1783,
      "width": 90,
      "height": 175,
      "kind": "gate",
      "gate": "other",
      "code": "6B",
      "type": "74107",
      "readBy": "carried from chip box 3 at 6B, settled by a person",
      "score": 0.799,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 6B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 313,
      "y": 165,
      "width": 92,
      "height": 170,
      "kind": "gate",
      "gate": "other",
      "code": "6A",
      "type": "7474",
      "readBy": "carried from chip box 4 at 6A, settled by a person",
      "score": 0.768,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 6A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 797,
      "y": 720,
      "width": 90,
      "height": 172,
      "kind": "gate",
      "gate": "other",
      "code": "4A",
      "type": "74107",
      "readBy": "carried from chip box 2 at 4A, settled by a person",
      "score": 0.787,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 4A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 2525,
      "y": 1261,
      "width": 64,
      "height": 239,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "9A",
      "score": 0.816,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with four two-input AND parts, no type in the box; the parts list has 2 pk 7454, the catalogue has no 7454 file, type left empty",
      "found": {
        "x": 2526,
        "y": 1293,
        "width": 55,
        "height": 179
      }
    },
    {
      "source": 1,
      "x": 1922,
      "y": 1005,
      "width": 65,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "14D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.51,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1907,
        "y": 1000,
        "width": 78,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 1923,
      "y": 915,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "14D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1906,
        "y": 920,
        "width": 72,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2945,
      "y": 1835,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "8D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 2941,
        "y": 1834,
        "width": 66,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 2286,
      "y": 2123,
      "width": 49,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.823,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate without the double line; type from the parts list (2 pk 7437)",
      "found": {
        "x": 2277,
        "y": 2124,
        "width": 64,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2857,
      "y": 1881,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.745,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2851,
        "y": 1877,
        "width": 52,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 1685,
      "y": 1242,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "11D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 1686,
        "y": 1242,
        "width": 63,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1923,
      "y": 1092,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "14D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1922,
        "y": 1096,
        "width": 65,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1922,
      "y": 738,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "14D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.436,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1915,
        "y": 743,
        "width": 62,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1327,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "11D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.433,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2019,
        "y": 1327,
        "width": 61,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 977,
      "y": 2265,
      "width": 65,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "11D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.38,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 981,
        "y": 2268,
        "width": 60,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1272,
      "y": 2099,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "8D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.362,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1276,
        "y": 2096,
        "width": 54,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2284,
      "y": 1856,
      "width": 51,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.849,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate without the double line; type from the parts list (2 pk 7437)",
      "found": {
        "x": 2278,
        "y": 1861,
        "width": 56,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1629,
      "y": 2128,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.762,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1627,
        "y": 2126,
        "width": 44,
        "height": 79
      }
    },
    {
      "source": 1,
      "x": 2284,
      "y": 1945,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.902,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate without the double line; type from the parts list (2 pk 7437)",
      "found": {
        "x": 2281,
        "y": 1949,
        "width": 51,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2644,
      "y": 1497,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "8D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.472,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 2650,
        "y": 1500,
        "width": 56,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 799,
      "y": 2281,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "5D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.743,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 797,
        "y": 2282,
        "width": 41,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 3063,
      "y": 1596,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.746,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate without the double line; type from the parts list (2 pk 7437)",
      "found": {
        "x": 3058,
        "y": 1608,
        "width": 48,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1922,
      "y": 651,
      "width": 65,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "8D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1924,
        "y": 660,
        "width": 53,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2944,
      "y": 1642,
      "width": 49,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.744,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate without the double line; type from the parts list (2 pk 7437)",
      "found": {
        "x": 2943,
        "y": 1649,
        "width": 45,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2015,
      "y": 1624,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "1C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.737,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2015,
        "y": 1619,
        "width": 36,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 3063,
      "y": 1686,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate without the double line; type from the parts list (2 pk 7437)",
      "found": {
        "x": 3063,
        "y": 1685,
        "width": 38,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2015,
      "y": 1477,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "1C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.759,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2017,
        "y": 1478,
        "width": 33,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1300,
      "y": 1597,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "5D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.703,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1301,
        "y": 1597,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2857,
      "y": 1792,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.724,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2856,
        "y": 1800,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1538,
      "y": 1537,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "1C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.744,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1539,
        "y": 1542,
        "width": 32,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2104,
      "y": 1489,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.82,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2106,
        "y": 1495,
        "width": 32,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 3122,
      "y": 1391,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.844,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 3122,
        "y": 1397,
        "width": 32,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1596,
      "y": 1315,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.812,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1600,
        "y": 1320,
        "width": 29,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1628,
      "y": 2217,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.888,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1630,
        "y": 2227,
        "width": 31,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 1626,
      "y": 1581,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.813,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1629,
        "y": 1592,
        "width": 31,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 1595,
      "y": 1168,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.787,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1601,
        "y": 1174,
        "width": 28,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 1507,
      "y": 1257,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.842,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1510,
        "y": 1268,
        "width": 30,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 3122,
      "y": 1478,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.746,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 3125,
        "y": 1487,
        "width": 27,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 2105,
      "y": 1637,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.861,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2108,
        "y": 1648,
        "width": 27,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 315,
      "y": 425,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "6A",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 317,
      "y": 1219,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "code": "8B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 795,
      "y": 449,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "2A",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74107, 74107 written in the box"
    },
    {
      "source": 1,
      "x": 796,
      "y": 981,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "code": "4A",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74107, 74107 written in the box"
    },
    {
      "source": 1,
      "x": 796,
      "y": 1245,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "code": "4B",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74107, 74107 written in the box"
    },
    {
      "source": 1,
      "x": 798,
      "y": 2043,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "6B",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74107, 74107 written in the box"
    },
    {
      "source": 1,
      "x": 1686,
      "y": 1829,
      "width": 96,
      "height": 185,
      "kind": "chip",
      "code": "8D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "second half of the 74123 (pins 5, 6, 7, 9, 10, 11, 12), 123 written in the box; the box reads 8D, stored as drawn, but the first half is at 18D, 8D is a 7408 and the parts list has only 1 pk 74123"
    }
  ]
}
