{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:17:17Z"
  },
  "sheet": {
    "id": "2A90",
    "title": "MPM CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 101
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 2: THE TWO PAGES ARE TWO REVISIONS OF THE WHOLE CARD, NOT TWO PAGES OF ONE DRAWING. Title block of this page: \"MPM CONTROL 1090, F,G,H\", sheet 2A90, last change lines \"OPPDAT. T.O.M. ECO NO.10-419 (F) 5.8.77\", \"OPPDAT T.O.M ECO NO 10-463 + PAF G 20.1.78\" and \"Paf. H, iflg. ECO 10-517. 28.7.78\". Title block of the other page (p01.txt): \"MPM CONTROL 1090/V\", the same sheet number 2A90, last change 13/5-77. Each page draws every chip of the card. Against the other page this one has: the name OK (level 1) on the output of 1D pin 6, which also goes to 14B pin 2 and 9B pin 10; 11D pin 6 as a stub; the second half of 11D with pins 10 and 13 swapped and 9 and 8 swapped; gate 9D/12 without the BUSY input; TD (level 0), made from TD (level 1) by two inverters 3C and one gate 19B, on 9D pin 9. Where the two differ the check reports the pin in two nets: that is a difference between the revisions, not a reading fault.\nsheet 2: How wires go from place to place on this page: by printed signal names (a name at a wire end, or a name beside an open diamond on a wire) and by circled plug pin numbers. There are no page-to-page marks.\nsheet 2: Level digits: most are printed as a small ring that the scan has filled to a round blob (REQR, ALBAA, TIMEOUT ...); a 1 is a short upright stroke (CLRE, BUSY, OSC). A round blob is read as 0. Clear open rings: DR at circle 44, BDR, WRITE, BWRITE, and the typed REQA/REQB/REQC/REQD at the inverters 3C.\nsheet 2: 3B: the box prints \"9318\" and under it \"(74148)\"; the parts list has 1 pk 74148 and no 9318. Written 74148.\nsheet 2: 11B: the box prints \"DC 10-35T\" (with a space and a dash); the catalogue file is DC1035T.\nsheet 2: 11D is drawn as two boxes (two halves), both with 74S74 in the box; 19D is one box (one half), 74S74 in the box.\nsheet 2: 13A and 7A print 74157 (no S); 10A prints 74S157. The parts list has 2 pk 74S157 and 1 pk 74157. Written as printed in each box.\nsheet 2: Types of the gate positions come from the parts list, one list line per symbol kind: inverter 3C = 1 pk 7414; four-input NAND 9B, 4A, 1A = 3 pk 74S20; eight-input NAND 3D = 1 pk 7430; three-input AND with an S in the symbol 9D = 1 pk 74S11; AND 14D = 1 pk 7408; OR 17D = 1 pk 7432; NOR 19B = 1 pk 7402; pointed gate 16A = 1 pk 7438; two-input NAND with bars at the box 14B = 1 pk 74S132. The drawn pin numbers of every gate fit the catalogue pins of these types.\nsheet 2: Parts list as printed: 1 pk 7414, 1 pk 7402, 1 7408, 1 74S11, 3 74S20, 1 7430, 1 7432, 1 7438, 2 74S74, 1 74S132, 1 74148, 1 74S151, 2 74S157, 1 74157, 3 74S175, 1 74175, 1 DC 10-35T, total 23 pk. 1 stk 180 ohm, 4 220 ohm, 2 3,3 kohm, 2 5,6 kohm, 7 1 kohm; 1 stk 220pF, 1 2200pF; 1 stk 2N3904. 23 positions are drawn.\nsheet 2: Plug: the supply circles do not fit the I/O bus file catalog/connectors/nord10-io-card-backplane.json (that has +5V on 0, 1, 98, 99): here 0 and 1 are printed N.C., 48 and 49 go to a diamond named 5V, 98 and 99 go to the transistor with no name, 2, 3, 96, 97 to a diamond named GND, 54 to a ground symbol. So NORD10-CARD-EDGE with no connector line.\nsheet 2: C-14B-1 is printed 680pF on this page. The parts list has 220pF and 2200pF and no 680pF.\nsheet 2: Both resistors at the transistor are printed 3.3k. R-16A-1 is printed 5,6k; the parts list counts 2 of 5,6 kohm, one is drawn.\nsheet 2: The resistors and capacitors have no printed names; they are named after the chip position they stand nearest to. Pin 1 = the supply end or the left end, pin 2 = the other end. Q-19B-1 pins: 1 emitter, 2 base, 3 collector (the drawing prints no pin numbers; the arrow is on the lower leg).\nsheet 2: R-6D-1 (1k on the REQC line): its upper end is a bare bar with no text. Left open, not put on +5V.\nsheet 2: On the lines of REQA, REQB (at 6B) and REQD (at 6D) a small U-shaped mark stands on a short stub with a dot on the line, with no text, where the lines of REQR and REQC have a drawn 1k resistor. No part is written for the three marks. The parts list counts 7 of 1 kohm; 4 are drawn as resistors (REQR, REQC, the H source, circle 42). OPEN: whether the three marks are the other three 1k resistors.\nsheet 2: Each of the five request lines, and each of the five outputs ALBAR, ALBAA, ALBAB, ALBAC, ALBAD, has a short branch that ends in an open diamond with no name. Nothing is written for them.\nsheet 2: 6B pin 4 and 6D pins 4 and 5 go to ground symbols; 3B pin 5 carries the text GND. 3B pin 3 is a boxed number under pin 4: joined to the H line of pin 4. 3B pin 15 is a short stub.\nsheet 2: Inside 6B, 6D, 1B and 17B a 1 or a 0 is printed at each output (1 at 6B pins 7, 10, 15 and 6D pins 10, 15; at 1B 0 at pins 6, 11, 14 and 1 at pins 7, 10, 15).\nsheet 2: The six outputs of 1B run down as six upright wires (page x about 1315, 1284, 1255, 1226, 1196, 1166 for pins 6, 7, 11, 10, 14, 15). Each gate input wire starts at one of them with a dot or a corner and crosses the others on its way to the gate. A crossing was taken as a joint only where the gate wire ends there; every other crossing would tie two outputs of 1B together. The four inverter outputs cross all of them without a joint.\nsheet 2: Bottom of the bundle: the wire of 1B pin 7 turns left at page y 1323 and comes down to 1D pin 9; the wire of 1B pin 10 steps right and comes down to 1D pin 10; the wire of 1B pin 15 turns right at y 1375 and comes down to 1D pin 11. The numbers 9, 10, 11 stand left of their wires.\nsheet 2: 10A: pin 2 is a boxed number whose wire goes up, over the chip and down to the dot on the wire of pin 4. Pins 5, 14 and 11 are boxed numbers; the top edge of each box is a line that runs on across the chip box and comes out on the right, where it goes down to the dot on the output wire below it (pin 7, 12, 9). Read as: each output is fed back to the input boxed beside it. Because the path runs through the chip box, pins 5, 14 and 11 are marked worked out.\nsheet 2: 13A: pins 13, 10, 3, 6 and, at the bottom, 1 and 15 are on one upright wire that ends in a ground symbol.\nsheet 2: 7A: pins 3, 6, 13 and 10 are on one upright wire to the name H. The wires of ALBAB, ALBAC and ALBAD cross that wire on their way to pins 5, 14 and 11; taken as crossings (they do not end there).\nsheet 2: AR is printed at two different wires: with level digit 0 at the diamond on the output of 17D pin 6, and at plug circle 4 with a level digit that is broken on this page (it reads as a 0 with a gap; the other page prints a 0 there). Circle 4 is on the wire of BAR (circle 8, 17D pin 5). The inputs that carry only the name AR (19D pin 4, 14D pin 1, 9D pin 13) are left open.\nsheet 2: DR with level digit 0 is printed at two different wires: at plug circle 44, which is on the wire of BDR (circle 52), and at the diamond on the output of 14D pin 8. The input that carries only the name DR (16A pin 12) is left open.\nsheet 2: The wire circle 8 - circle 4 is named after circle 8 (BAR); the wire circle 52 - circle 44 after circle 52 (BDR).\nsheet 2: REQ~: one wire from circle 5 (printed REQ, level 0) to circle 10 (printed BREQ, level 0), nothing else on it.\nsheet 2: 19B pins 8 and 9, and 11 and 12: the lower number is boxed, both inputs of the gate are on the one wire.\nsheet 2: The input name at 16A pins 4 and 5 is printed DATALOCK (level 0); the output of 19D pin 6 and the input 10A pin 1 are printed DATLOCK (level 0). Two spellings, so they are not joined; DATALOCK~ has no driver in this reading. OPEN: whether they are one signal.\nsheet 2: C-14B-1: its upper end goes to a mark of three bars getting shorter upward (a ground symbol drawn upside down), with no text. Put on GND and marked worked out.\nsheet 2: 19D: pin 1 on top (RESDATA), pin 4 at the bottom (AR, left open), pin 2 carries the text GND.\nsheet 2: R-7A-1 (1k to the diamond named H): its upper end is a bare bar with no text. Left open.\nsheet 2: BA16T7~: the name under circle 42; its fifth character reads T or 1 (BA16T7 or BA1617), level digit 0.\nsheet 2: Circles 0 and 1 carry the text N.C. Circles 48 and 49 are joined to a diamond named 5V (no plus sign; the resistors on the page are on bars named +5V). The two names are kept apart as printed.\nsheet 2: Circles 98 and 99 are joined and go to the collector of the transistor and to one end of R-19B-1; no name is printed on that wire.\nsheet 2: 11D first half: pin 6 is a short stub. A wire leaves the right edge of the box at page y 1581 and goes to 14B pin 1; NO pin number is printed where it leaves 11D, so no pin of 11D is written on it (net 14B_1 holds 14B pin 1 alone). Of the pins of this half the drawing prints 1, 2, 3, 4 and 6; the 74S74 has pin 5 besides. OPEN: a person must confirm that the wire is pin 5.\nsheet 2: 11D second half on this page: pin 10 on top (from 14D pin 3), pin 12 upper left (from 14B pin 3), pin 11 (CLDE), pin 13 at the bottom (SETBUSY), pin 9 upper right (BUSY level 0), pin 8 lower right (BUSY level 1). The other page prints 13 on top, 10 at the bottom, 8 upper right and 9 lower right.\nsheet 2: The output of 1D pin 6 goes to 11D pin 2 and, from a dot, down and right to the diamond named OK (level 1); from a dot on that wire a branch goes up to 14B pin 2.\nsheet 2: 11D pin 11 carries the name CLDE (level 1). The drawing prints \"TB1 (=CLDE1)\" at 11B pin 5, so the pin is put on TB; marked worked out.\nsheet 2: 1D: a 0 is printed inside the box at output pin 6. 1D pin 3 is a boxed number under pin 4 (H).\nsheet 2: 3D: the number 6 stands on the top edge of the box drawn round the numbers 11 and 12; the wire named H enters that box. Pins 6, 11 and 12 are all on H.\nsheet 2: 11B: pins 2, 3, 4, 6, 12, 10, 9 are short stubs; inside the box the delays 10, 20, 40, 60, 70 are printed at pins 2, 3, 5, 12, 11. Pin 14 has a wire to the text NC. Pin 7 goes to a ground symbol.\nsheet 2: 17B: the wire from the bottom of the box to the OSC line has no pin number printed; no pin is written for it (the 74175 clock is pin 9).\nsheet 2: 17B: the wire of output pin 2 goes right, down and back to the box at a line that runs across the chip box; on the left that line is the top of a box that leads down to pin 5. The same from pin 7 to pin 12 and from pin 10 to pin 13. Because the path runs through the chip box, pins 5, 12 and 13 are marked worked out. A 1 is printed inside at pins 2, 7, 10 and a 0 at pin 14.\nsheet 2: The text 500 ns stands under the oscillator gate 14B pins 4, 5, 6.\nsheet 2: 9B (gate with output 8): pin 9 = TD (level 1), pin 10 = OK (level 1); the number 12 stands on the top edge of the box drawn round 13, and the wire named CLRE enters that box: pins 12 and 13 are on CLRE.\nsheet 2: 9D (gate with output 12): pin 2 is a boxed number under pin 1; both are on the wire from 17D pin 3. 19B pins 5 and 6: 6 is boxed, both on the wire from 3C pin 10.\nsheet 2: No supply pins of the chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 11B.10 11B.12 11B.14 11B.2 11B.3 11B.4 11B.6 11B.9 11D.6 3B.15 P.0 P.1\nOPEN, pins not settled from the drawing (left out of every net): 14D.1 16A.12 19D.4 9D.13 R-6D-1.1 R-7A-1.1"
  },
  "parts": [
    {
      "ref": "6B",
      "type": "74S175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "74S175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "DC1035T",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "74S175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "74148",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "74S74",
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
      "ref": "17D",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "74S132",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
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
      "ref": "19D",
      "type": "74S74",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "74S151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "74S11",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "74S20",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "74S20",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "74S20",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-14B-1",
      "type": "C",
      "confidence": "read",
      "value": "680PF",
      "page": "1"
    },
    {
      "ref": "C-14B-2",
      "type": "C",
      "confidence": "read",
      "value": "2200PF",
      "page": "1"
    },
    {
      "ref": "Q-19B-1",
      "type": "2N3904",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-14B-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-14D-1",
      "type": "R",
      "confidence": "read",
      "value": "680OHM",
      "page": "1"
    },
    {
      "ref": "R-16A-1",
      "type": "R",
      "confidence": "read",
      "value": "5.6KOHM",
      "page": "1"
    },
    {
      "ref": "R-16A-2",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-16A-3",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-16A-4",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-16A-5",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-19B-1",
      "type": "R",
      "confidence": "read",
      "value": "3.3KOHM",
      "page": "1"
    },
    {
      "ref": "R-19B-2",
      "type": "R",
      "confidence": "read",
      "value": "3.3KOHM",
      "page": "1"
    },
    {
      "ref": "R-19B-3",
      "type": "R",
      "confidence": "read",
      "value": "180OHM",
      "page": "1"
    },
    {
      "ref": "R-6B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6D-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-7A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "9B/6",
      "part": "9B",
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
      "id": "4A/8",
      "part": "4A",
      "kind": "nand",
      "inputs": [
        13,
        12,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4A/6",
      "part": "4A",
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
      "id": "1A/8",
      "part": "1A",
      "kind": "nand",
      "inputs": [
        13,
        12,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1A/6",
      "part": "1A",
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
      "id": "17D/6",
      "part": "17D",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17D/8",
      "part": "17D",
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
      "kind": "or",
      "inputs": [
        2,
        1
      ],
      "output": 3,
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
      "id": "14D/3",
      "part": "14D",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "14D/6",
      "part": "14D",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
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
      "id": "19B/10",
      "part": "19B",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "19B/13",
      "part": "19B",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "19B/1",
      "part": "19B",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "19B/4",
      "part": "19B",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "16A/6",
      "part": "16A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16A/11",
      "part": "16A",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16A/8",
      "part": "16A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14B/8",
      "part": "14B",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14B/3",
      "part": "14B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "14B/11",
      "part": "14B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "14B/6",
      "part": "14B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3D/8",
      "part": "3D",
      "kind": "nand",
      "inputs": [
        3,
        1,
        2,
        4,
        5,
        6,
        11,
        12
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9D/8",
      "part": "9D",
      "kind": "and",
      "inputs": [
        11,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9D/12",
      "part": "9D",
      "kind": "and",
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
      "kind": "and",
      "inputs": [
        3,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "9B/8",
      "part": "9B",
      "kind": "nand",
      "inputs": [
        9,
        10,
        12,
        13
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "REQR",
      "active": "low",
      "printed": "REQR~",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "R-6B-1.2",
          "confidence": "read"
        },
        {
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "1D.2",
          "confidence": "read"
        },
        {
          "at": "3D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQA",
      "active": "low",
      "printed": "REQA~",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "3C.1",
          "confidence": "read"
        },
        {
          "at": "1D.1",
          "confidence": "read"
        },
        {
          "at": "3D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQB",
      "active": "low",
      "printed": "REQB~",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "3C.3",
          "confidence": "read"
        },
        {
          "at": "1D.15",
          "confidence": "read"
        },
        {
          "at": "3D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQC",
      "active": "low",
      "printed": "REQC~",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "R-6D-1.2",
          "confidence": "read"
        },
        {
          "at": "6D.12",
          "confidence": "read"
        },
        {
          "at": "3C.5",
          "confidence": "read"
        },
        {
          "at": "1D.14",
          "confidence": "read"
        },
        {
          "at": "3D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQD",
      "active": "low",
      "printed": "REQD~",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "6D.13",
          "confidence": "read"
        },
        {
          "at": "3C.9",
          "confidence": "read"
        },
        {
          "at": "1D.13",
          "confidence": "read"
        },
        {
          "at": "3D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-6B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-14D-1.1",
          "confidence": "read"
        },
        {
          "at": "R-16A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-16A-2.1",
          "confidence": "read"
        },
        {
          "at": "R-16A-4.1",
          "confidence": "read"
        },
        {
          "at": "R-16A-5.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "6D.1",
          "confidence": "read"
        },
        {
          "at": "3B.4",
          "confidence": "read"
        },
        {
          "at": "3B.3",
          "confidence": "read"
        },
        {
          "at": "3B.10",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        },
        {
          "at": "9B.1",
          "confidence": "read"
        },
        {
          "at": "7A.3",
          "confidence": "read"
        },
        {
          "at": "7A.6",
          "confidence": "read"
        },
        {
          "at": "7A.13",
          "confidence": "read"
        },
        {
          "at": "7A.10",
          "confidence": "read"
        },
        {
          "at": "R-7A-1.2",
          "confidence": "read"
        },
        {
          "at": "1D.4",
          "confidence": "read"
        },
        {
          "at": "1D.3",
          "confidence": "read"
        },
        {
          "at": "1D.12",
          "confidence": "read"
        },
        {
          "at": "11D.1",
          "confidence": "read"
        },
        {
          "at": "11D.4",
          "confidence": "read"
        },
        {
          "at": "3D.6",
          "confidence": "read"
        },
        {
          "at": "3D.11",
          "confidence": "read"
        },
        {
          "at": "3D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "6B.4",
          "confidence": "read"
        },
        {
          "at": "6D.4",
          "confidence": "read"
        },
        {
          "at": "6D.5",
          "confidence": "read"
        },
        {
          "at": "3B.5",
          "confidence": "read"
        },
        {
          "at": "10A.15",
          "confidence": "read"
        },
        {
          "at": "13A.13",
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
          "at": "13A.6",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        },
        {
          "at": "13A.15",
          "confidence": "read"
        },
        {
          "at": "17D.4",
          "confidence": "read"
        },
        {
          "at": "C-14B-1.2",
          "confidence": "inferred"
        },
        {
          "at": "19D.2",
          "confidence": "read"
        },
        {
          "at": "P.2",
          "confidence": "read"
        },
        {
          "at": "P.3",
          "confidence": "read"
        },
        {
          "at": "P.96",
          "confidence": "read"
        },
        {
          "at": "P.97",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "R-19B-3.2",
          "confidence": "read"
        },
        {
          "at": "1D.7",
          "confidence": "read"
        },
        {
          "at": "11B.7",
          "confidence": "read"
        },
        {
          "at": "C-14B-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLRE",
      "active": "high",
      "pins": [
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "6D.9",
          "confidence": "read"
        },
        {
          "at": "11D.3",
          "confidence": "read"
        },
        {
          "at": "9D.8",
          "confidence": "read"
        },
        {
          "at": "11B.1",
          "confidence": "read"
        },
        {
          "at": "9B.12",
          "confidence": "read"
        },
        {
          "at": "9B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_7",
      "active": "none",
      "pins": [
        {
          "at": "6B.7",
          "confidence": "read"
        },
        {
          "at": "3B.2",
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
          "at": "3B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_15",
      "active": "none",
      "pins": [
        {
          "at": "6B.15",
          "confidence": "read"
        },
        {
          "at": "3B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_10",
      "active": "none",
      "pins": [
        {
          "at": "6D.10",
          "confidence": "read"
        },
        {
          "at": "3B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_15",
      "active": "none",
      "pins": [
        {
          "at": "6D.15",
          "confidence": "read"
        },
        {
          "at": "3B.11",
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
          "at": "1B.5",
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
          "at": "1B.12",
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
          "at": "1B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLAD",
      "active": "high",
      "pins": [
        {
          "at": "1B.9",
          "confidence": "read"
        },
        {
          "at": "9D.6",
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
          "at": "9B.2",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_7",
      "active": "none",
      "pins": [
        {
          "at": "1B.7",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "1A.12",
          "confidence": "read"
        },
        {
          "at": "1A.2",
          "confidence": "read"
        },
        {
          "at": "1D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_11",
      "active": "none",
      "pins": [
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "1A.10",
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
          "at": "9B.4",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "1A.4",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_14",
      "active": "none",
      "pins": [
        {
          "at": "1B.14",
          "confidence": "read"
        },
        {
          "at": "9B.5",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "1A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_15",
      "active": "none",
      "pins": [
        {
          "at": "1B.15",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "1A.9",
          "confidence": "read"
        },
        {
          "at": "1D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_2",
      "active": "none",
      "pins": [
        {
          "at": "3C.2",
          "confidence": "read"
        },
        {
          "at": "4A.13",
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
          "at": "4A.1",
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
          "at": "1A.13",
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
          "at": "1A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALBAR",
      "active": "low",
      "printed": "ALBAR~",
      "pins": [
        {
          "at": "9B.6",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "17D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALBAA",
      "active": "low",
      "printed": "ALBAA~",
      "pins": [
        {
          "at": "4A.8",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "7A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALBAB",
      "active": "low",
      "printed": "ALBAB~",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALBAC",
      "active": "low",
      "printed": "ALBAC~",
      "pins": [
        {
          "at": "1A.8",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        },
        {
          "at": "7A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALBAD",
      "active": "low",
      "printed": "ALBAD~",
      "pins": [
        {
          "at": "1A.6",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DATLOCK",
      "active": "low",
      "printed": "DATLOCK~",
      "pins": [
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "19D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_4",
      "active": "none",
      "pins": [
        {
          "at": "10A.4",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "13A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_7",
      "active": "none",
      "pins": [
        {
          "at": "10A.7",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "inferred"
        },
        {
          "at": "13A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_12",
      "active": "none",
      "pins": [
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "10A.14",
          "confidence": "inferred"
        },
        {
          "at": "13A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_9",
      "active": "none",
      "pins": [
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "inferred"
        },
        {
          "at": "13A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALBDA",
      "active": "low",
      "printed": "ALBDA~",
      "pins": [
        {
          "at": "13A.12",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALBDB",
      "active": "low",
      "printed": "ALBDB~",
      "pins": [
        {
          "at": "13A.9",
          "confidence": "read"
        },
        {
          "at": "P.50",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALBDC",
      "active": "low",
      "printed": "ALBDC~",
      "pins": [
        {
          "at": "13A.4",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALBDD",
      "active": "low",
      "printed": "ALBDD~",
      "pins": [
        {
          "at": "13A.7",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TIMEOUT",
      "active": "low",
      "printed": "TIMEOUT~",
      "pins": [
        {
          "at": "7A.1",
          "confidence": "read"
        },
        {
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "14D.2",
          "confidence": "read"
        },
        {
          "at": "17D.1",
          "confidence": "read"
        },
        {
          "at": "17B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RESETREQ",
      "active": "high",
      "pins": [
        {
          "at": "7A.15",
          "confidence": "read"
        },
        {
          "at": "19B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RESREQA",
      "active": "low",
      "printed": "RESREQA~",
      "pins": [
        {
          "at": "7A.4",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RESREQB",
      "active": "low",
      "printed": "RESREQB~",
      "pins": [
        {
          "at": "7A.7",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RESREQC",
      "active": "low",
      "printed": "RESREQC~",
      "pins": [
        {
          "at": "7A.12",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RESREQD",
      "active": "low",
      "printed": "RESREQD~",
      "pins": [
        {
          "at": "7A.9",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BDR",
      "active": "low",
      "printed": "BDR~",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "R-14D-1.2",
          "confidence": "read"
        },
        {
          "at": "14D.10",
          "confidence": "read"
        },
        {
          "at": "P.44",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BAR",
      "active": "low",
      "printed": "BAR~",
      "pins": [
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "17D.5",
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
          "at": "17D.6",
          "confidence": "read"
        },
        {
          "at": "17D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17D_8",
      "active": "none",
      "pins": [
        {
          "at": "17D.8",
          "confidence": "read"
        },
        {
          "at": "14D.9",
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
          "at": "14D.8",
          "confidence": "read"
        },
        {
          "at": "19B.8",
          "confidence": "read"
        },
        {
          "at": "19B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_10",
      "active": "none",
      "pins": [
        {
          "at": "19B.10",
          "confidence": "read"
        },
        {
          "at": "19B.11",
          "confidence": "read"
        },
        {
          "at": "19B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEDR",
      "active": "low",
      "printed": "DEDR~",
      "pins": [
        {
          "at": "19B.13",
          "confidence": "read"
        },
        {
          "at": "19D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQ",
      "active": "low",
      "printed": "REQ~",
      "pins": [
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DATALOCK",
      "active": "low",
      "printed": "DATALOCK~",
      "pins": [
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "16A.5",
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
          "at": "R-16A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-14B-1.1",
          "confidence": "read"
        },
        {
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RESDATA",
      "active": "low",
      "printed": "RESDATA~",
      "pins": [
        {
          "at": "14B.8",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_11",
      "active": "none",
      "pins": [
        {
          "at": "16A.11",
          "confidence": "read"
        },
        {
          "at": "R-16A-2.2",
          "confidence": "read"
        },
        {
          "at": "R-16A-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_9",
      "active": "none",
      "pins": [
        {
          "at": "R-16A-3.2",
          "confidence": "read"
        },
        {
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "16A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BRDATE",
      "active": "low",
      "printed": "BRDATE~",
      "pins": [
        {
          "at": "16A.8",
          "confidence": "read"
        },
        {
          "at": "R-16A-4.2",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA16T7",
      "active": "low",
      "printed": "BA16T7~",
      "pins": [
        {
          "at": "R-16A-5.2",
          "confidence": "read"
        },
        {
          "at": "P.42",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5V",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_98",
      "active": "none",
      "pins": [
        {
          "at": "P.98",
          "confidence": "read"
        },
        {
          "at": "P.99",
          "confidence": "read"
        },
        {
          "at": "Q-19B-1.3",
          "confidence": "read"
        },
        {
          "at": "R-19B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CMI",
      "active": "low",
      "printed": "CMI~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "R-19B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-19B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "Q-19B-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-19B-2.2",
          "confidence": "read"
        },
        {
          "at": "Q-19B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MI",
      "active": "low",
      "printed": "MI~",
      "pins": [
        {
          "at": "Q-19B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-19B-3.1",
          "confidence": "read"
        },
        {
          "at": "19B.3",
          "confidence": "read"
        },
        {
          "at": "19B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OK",
      "active": "high",
      "pins": [
        {
          "at": "1D.6",
          "confidence": "read"
        },
        {
          "at": "11D.2",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "9B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_1",
      "active": "none",
      "pins": [
        {
          "at": "14B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_3",
      "active": "none",
      "pins": [
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "11D.12",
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
          "at": "11D.10",
          "confidence": "read"
        },
        {
          "at": "14D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BUSY",
      "active": "low",
      "printed": "BUSY~",
      "pins": [
        {
          "at": "11D.9",
          "confidence": "read"
        },
        {
          "at": "14D.5",
          "confidence": "read"
        },
        {
          "at": "9D.4",
          "confidence": "read"
        },
        {
          "at": "9D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDLE",
      "active": "high",
      "pins": [
        {
          "at": "14D.6",
          "confidence": "read"
        },
        {
          "at": "9D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TB",
      "active": "high",
      "pins": [
        {
          "at": "11D.11",
          "confidence": "inferred"
        },
        {
          "at": "11B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SETBUSY",
      "active": "low",
      "printed": "SETBUSY~",
      "pins": [
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "9B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BUSY",
      "active": "high",
      "pins": [
        {
          "at": "11D.8",
          "confidence": "read"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        },
        {
          "at": "17B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALREQ",
      "active": "low",
      "printed": "ALREQ~",
      "pins": [
        {
          "at": "14B.11",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3D_8",
      "active": "none",
      "pins": [
        {
          "at": "3D.8",
          "confidence": "read"
        },
        {
          "at": "9D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD",
      "active": "low",
      "printed": "TD~",
      "pins": [
        {
          "at": "19B.4",
          "confidence": "read"
        },
        {
          "at": "9D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD",
      "active": "high",
      "pins": [
        {
          "at": "3C.13",
          "confidence": "read"
        },
        {
          "at": "11B.8",
          "confidence": "read"
        },
        {
          "at": "9B.9",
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
          "at": "3C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_10",
      "active": "none",
      "pins": [
        {
          "at": "3C.10",
          "confidence": "read"
        },
        {
          "at": "19B.5",
          "confidence": "read"
        },
        {
          "at": "19B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC",
      "active": "high",
      "pins": [
        {
          "at": "11B.11",
          "confidence": "read"
        },
        {
          "at": "9D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OSC",
      "active": "high",
      "pins": [
        {
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "R-14B-1.2",
          "confidence": "read"
        },
        {
          "at": "17D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_4",
      "active": "none",
      "pins": [
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "R-14B-1.1",
          "confidence": "read"
        },
        {
          "at": "C-14B-2.1",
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
          "at": "9D.1",
          "confidence": "read"
        },
        {
          "at": "9D.2",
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
          "at": "17B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17B_2",
      "active": "none",
      "pins": [
        {
          "at": "17B.2",
          "confidence": "read"
        },
        {
          "at": "17B.5",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "17B_7",
      "active": "none",
      "pins": [
        {
          "at": "17B.7",
          "confidence": "read"
        },
        {
          "at": "17B.12",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "17B_10",
      "active": "none",
      "pins": [
        {
          "at": "17B.10",
          "confidence": "read"
        },
        {
          "at": "17B.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "WRITE",
      "active": "low",
      "printed": "WRITE~",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "14D.12",
          "confidence": "read"
        },
        {
          "at": "14D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BWRITE",
      "active": "low",
      "printed": "BWRITE~",
      "pins": [
        {
          "at": "14D.11",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1090",
    "partNumber": "322171",
    "title": "MPM Control",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "MPM controller.",
    "printVersion": "G",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "II",
        "eco": "_"
      },
      {
        "print": "V",
        "eco": "4"
      },
      {
        "print": "F",
        "eco": "1"
      },
      {
        "print": "G",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322171.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322171.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322171.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322171.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322171.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322171.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322171.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322171.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322171.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322171.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322171.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322171.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1090-mpm-control-files/sources/2A90-p101.png",
      "title": "2A90 MPM CONTROL (book page 101)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 101,
        "dpi": 300
      }
    },
    {
      "file": "1090-mpm-control-files/sources/2A90-p102.png",
      "title": "2A90 MPM CONTROL (book page 102)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 102,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "MPM CONTROL",
      "source": 2,
      "sheetNumber": "2A90"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 453,
      "y": 195,
      "width": 92,
      "height": 358,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.838
    },
    {
      "source": 2,
      "x": 486,
      "y": 188,
      "width": 92,
      "height": 358,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.869
    },
    {
      "source": 1,
      "x": 2003,
      "y": 731,
      "width": 92,
      "height": 357,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.879
    },
    {
      "source": 2,
      "x": 2025,
      "y": 731,
      "width": 92,
      "height": 357,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.904
    },
    {
      "source": 1,
      "x": 1019,
      "y": 199,
      "width": 92,
      "height": 357,
      "kind": "chip",
      "ref": "1B",
      "by": "tool",
      "score": 0.518
    },
    {
      "source": 2,
      "x": 1049,
      "y": 194,
      "width": 92,
      "height": 357,
      "kind": "chip",
      "ref": "1B",
      "by": "tool",
      "score": 0.594
    },
    {
      "source": 1,
      "x": 2003,
      "y": 219,
      "width": 92,
      "height": 355,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0.852
    },
    {
      "source": 2,
      "x": 2029,
      "y": 219,
      "width": 92,
      "height": 355,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0.903
    },
    {
      "source": 1,
      "x": 1372,
      "y": 2022,
      "width": 93,
      "height": 298,
      "kind": "chip",
      "ref": "11B",
      "by": "tool",
      "score": 0.479
    },
    {
      "source": 2,
      "x": 1389,
      "y": 2018,
      "width": 93,
      "height": 298,
      "kind": "chip",
      "ref": "11B",
      "by": "tool",
      "score": 0.405
    },
    {
      "source": 1,
      "x": 451,
      "y": 637,
      "width": 93,
      "height": 357,
      "kind": "chip",
      "ref": "6D",
      "by": "tool",
      "score": 0.752
    },
    {
      "source": 2,
      "x": 482,
      "y": 630,
      "width": 93,
      "height": 357,
      "kind": "chip",
      "ref": "6D",
      "by": "tool",
      "score": 0.761
    },
    {
      "source": 1,
      "x": 1766,
      "y": 203,
      "width": 92,
      "height": 355,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 2,
      "x": 1792,
      "y": 202,
      "width": 92,
      "height": 355,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.364
    },
    {
      "source": 1,
      "x": 750,
      "y": 288,
      "width": 92,
      "height": 267,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0.755
    },
    {
      "source": 2,
      "x": 781,
      "y": 282,
      "width": 92,
      "height": 267,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0.752
    },
    {
      "source": 2,
      "x": 2017,
      "y": 1875,
      "width": 91,
      "height": 358,
      "kind": "chip",
      "ref": "17B",
      "by": "tool",
      "score": 0.356
    },
    {
      "source": 1,
      "x": 2003,
      "y": 1876,
      "width": 91,
      "height": 358,
      "kind": "chip",
      "ref": "17B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 1484,
      "y": 1433,
      "width": 93,
      "height": 178,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0.398
    },
    {
      "source": 1,
      "x": 1463,
      "y": 1436,
      "width": 93,
      "height": 178,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1853,
      "y": 1435,
      "width": 93,
      "height": 179,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 1872,
      "y": 1434,
      "width": 93,
      "height": 179,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2447,
      "y": 1733,
      "width": 61,
      "height": 67,
      "kind": "gate",
      "ref": "14D",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.469
    },
    {
      "source": 1,
      "x": 2033,
      "y": 1363,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "14D",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.359
    },
    {
      "source": 1,
      "x": 2892,
      "y": 290,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "ref": "14D",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.304
    },
    {
      "source": 1,
      "x": 1764,
      "y": 1349,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "14D",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.496
    },
    {
      "source": 2,
      "x": 2052,
      "y": 1363,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "14D",
      "gateKind": "and",
      "by": "tool",
      "score": 0.413
    },
    {
      "source": 2,
      "x": 2914,
      "y": 295,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "ref": "14D",
      "gateKind": "and",
      "by": "tool",
      "score": 0.425
    },
    {
      "source": 2,
      "x": 2461,
      "y": 1735,
      "width": 61,
      "height": 67,
      "kind": "gate",
      "ref": "14D",
      "gateKind": "and",
      "by": "tool",
      "score": 0.438
    },
    {
      "source": 2,
      "x": 1784,
      "y": 1347,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "14D",
      "gateKind": "and",
      "by": "tool",
      "score": 0.347
    },
    {
      "source": 1,
      "x": 1672,
      "y": 1818,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "ref": "17D",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 2743,
      "y": 305,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "ref": "17D",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.487
    },
    {
      "source": 1,
      "x": 2595,
      "y": 379,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "17D",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.456
    },
    {
      "source": 2,
      "x": 2618,
      "y": 383,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "17D",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.423
    },
    {
      "source": 2,
      "x": 2766,
      "y": 310,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "ref": "17D",
      "gateKind": "or",
      "by": "tool",
      "score": 0.37
    },
    {
      "source": 2,
      "x": 1689,
      "y": 1816,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "ref": "17D",
      "gateKind": "or",
      "by": "tool",
      "score": 0.382
    },
    {
      "source": 1,
      "x": 2918,
      "y": 1217,
      "width": 46,
      "height": 66,
      "kind": "gate",
      "ref": "16A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.504
    },
    {
      "source": 1,
      "x": 2627,
      "y": 568,
      "width": 57,
      "height": 63,
      "kind": "gate",
      "ref": "16A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.518
    },
    {
      "source": 1,
      "x": 2625,
      "y": 1206,
      "width": 52,
      "height": 58,
      "kind": "gate",
      "ref": "16A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.672
    },
    {
      "source": 2,
      "x": 2934,
      "y": 1222,
      "width": 46,
      "height": 66,
      "kind": "gate",
      "ref": "16A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.596
    },
    {
      "source": 2,
      "x": 2649,
      "y": 572,
      "width": 57,
      "height": 63,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.365
    },
    {
      "source": 2,
      "x": 2642,
      "y": 1209,
      "width": 52,
      "height": 58,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.441
    },
    {
      "source": 1,
      "x": 3272,
      "y": 334,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "19B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.33
    },
    {
      "source": 1,
      "x": 3125,
      "y": 333,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "19B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 805,
      "y": 1699,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "19B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.582
    },
    {
      "source": 2,
      "x": 827,
      "y": 1845,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "19B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.587
    },
    {
      "source": 2,
      "x": 3146,
      "y": 339,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "19B",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.405
    },
    {
      "source": 2,
      "x": 828,
      "y": 1693,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "19B",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.702
    },
    {
      "source": 2,
      "x": 3293,
      "y": 341,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "19B",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.576
    },
    {
      "source": 1,
      "x": 1162,
      "y": 1788,
      "width": 35,
      "height": 241,
      "kind": "gate",
      "ref": "3D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.312
    },
    {
      "source": 2,
      "x": 1182,
      "y": 1783,
      "width": 35,
      "height": 241,
      "kind": "gate",
      "ref": "3D",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.583
    },
    {
      "source": 1,
      "x": 1850,
      "y": 2260,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "14B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.318
    },
    {
      "source": 1,
      "x": 2064,
      "y": 1539,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "14B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.344
    },
    {
      "source": 2,
      "x": 1863,
      "y": 2259,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "14B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.338
    },
    {
      "source": 2,
      "x": 2911,
      "y": 589,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "14B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.328
    },
    {
      "source": 2,
      "x": 2081,
      "y": 1539,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "14B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.339
    },
    {
      "source": 2,
      "x": 1665,
      "y": 1567,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "ref": "14B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.33
    },
    {
      "source": 1,
      "x": 2891,
      "y": 584,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "14B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1644,
      "y": 1450,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "14B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 993,
      "y": 1040,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "ref": "3C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.518
    },
    {
      "source": 1,
      "x": 995,
      "y": 746,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "3C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.537
    },
    {
      "source": 1,
      "x": 993,
      "y": 1187,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "ref": "3C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.524
    },
    {
      "source": 1,
      "x": 993,
      "y": 893,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "ref": "3C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.432
    },
    {
      "source": 2,
      "x": 1019,
      "y": 1034,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "ref": "3C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.475
    },
    {
      "source": 2,
      "x": 593,
      "y": 1860,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "3C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.493
    },
    {
      "source": 2,
      "x": 1018,
      "y": 1181,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "ref": "3C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.43
    },
    {
      "source": 2,
      "x": 710,
      "y": 1859,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "3C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.502
    },
    {
      "source": 2,
      "x": 1020,
      "y": 887,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "ref": "3C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.449
    },
    {
      "source": 2,
      "x": 1023,
      "y": 740,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "3C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.494
    },
    {
      "source": 1,
      "x": 2859,
      "y": 819,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "ref": "19D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 2877,
      "y": 824,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "ref": "19D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1163,
      "y": 1436,
      "width": 123,
      "height": 266,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0.375
    },
    {
      "source": 2,
      "x": 1185,
      "y": 1431,
      "width": 123,
      "height": 266,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 1911,
      "y": 1775,
      "width": 65,
      "height": 94,
      "kind": "gate",
      "ref": "9D",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.353
    },
    {
      "source": 1,
      "x": 775,
      "y": 2050,
      "width": 63,
      "height": 97,
      "kind": "gate",
      "ref": "9D",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.325
    },
    {
      "source": 1,
      "x": 1312,
      "y": 1891,
      "width": 64,
      "height": 94,
      "kind": "gate",
      "ref": "9D",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.37
    },
    {
      "source": 2,
      "x": 1927,
      "y": 1774,
      "width": 65,
      "height": 94,
      "kind": "gate",
      "ref": "9D",
      "gateKind": "and",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 2,
      "x": 795,
      "y": 2043,
      "width": 63,
      "height": 97,
      "kind": "gate",
      "ref": "9D",
      "gateKind": "and",
      "by": "tool",
      "score": 0.333
    },
    {
      "source": 2,
      "x": 1331,
      "y": 1887,
      "width": 64,
      "height": 94,
      "kind": "gate",
      "ref": "9D",
      "gateKind": "and",
      "by": "tool",
      "score": 0.525
    },
    {
      "source": 2,
      "x": 1372,
      "y": 609,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "ref": "9B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.431
    },
    {
      "source": 1,
      "x": 1345,
      "y": 613,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "ref": "9B",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 775,
      "y": 2198,
      "width": 33,
      "height": 125,
      "kind": "gate",
      "ref": "9B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 795,
      "y": 2191,
      "width": 33,
      "height": 125,
      "kind": "gate",
      "ref": "9B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 1371,
      "y": 757,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 1345,
      "y": 761,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1345,
      "y": 907,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "ref": "4A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 1370,
      "y": 903,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "ref": "4A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1345,
      "y": 1055,
      "width": 34,
      "height": 122,
      "kind": "gate",
      "ref": "1A",
      "gate": 1,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1345,
      "y": 1201,
      "width": 34,
      "height": 123,
      "kind": "gate",
      "ref": "1A",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 1369,
      "y": 1051,
      "width": 34,
      "height": 122,
      "kind": "gate",
      "ref": "1A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 1368,
      "y": 1197,
      "width": 34,
      "height": 123,
      "kind": "gate",
      "ref": "1A",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 101,
        "sheetNumber": "2A90",
        "revision": "1090/V",
        "title": "MPM CONTROL",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 102,
        "sheetNumber": "2A90",
        "revision": "1090.F,G,H",
        "title": "MPM CONTROL",
        "source": 2,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322171-1.jpg",
        "catalogueFile": "322171/322171-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322171-2.jpg",
        "catalogueFile": "322171/322171-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322171-3.jpg",
        "catalogueFile": "322171/322171-Component Side - PCB Version V.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322171-4.jpg",
        "catalogueFile": "322171/322171-Solder Side - PCB Version V.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322171-5.jpg",
        "catalogueFile": "322171/322171-Component Side - PCB Version F.jpg",
        "side": "component",
        "version": "F",
        "caption": "Component side, PCB version F"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322171-6.jpg",
        "catalogueFile": "322171/322171-Solder Side - PCB Version F.jpg",
        "side": "solder",
        "version": "F",
        "caption": "Solder side, PCB version F"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322171-7.jpg",
        "catalogueFile": "322171/322171-Component Side - PCB Version G.jpg",
        "side": "component",
        "version": "G",
        "caption": "Component side, PCB version G"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322171-8.jpg",
        "catalogueFile": "322171/322171-Solder Side - PCB Version G.jpg",
        "side": "solder",
        "version": "G",
        "caption": "Solder side, PCB version G"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322171.html",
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
      "x": 453,
      "y": 195,
      "width": 92,
      "height": 358,
      "kind": "chip",
      "code": "6B",
      "type": "74S175",
      "readBy": "a person, 2026-12-24",
      "score": 0.838,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S175 written in the box",
      "found": {
        "x": 457,
        "y": 146,
        "width": 89,
        "height": 472
      }
    },
    {
      "source": 1,
      "x": 2003,
      "y": 731,
      "width": 92,
      "height": 357,
      "kind": "chip",
      "code": "7A",
      "type": "74157",
      "score": 0.879,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written in the box; the parts list has 2 pk 74S157 and 1 pk 74157, the drawing shows S only on 10A",
      "found": {
        "x": 2001,
        "y": 689,
        "width": 91,
        "height": 457
      }
    },
    {
      "source": 1,
      "x": 1019,
      "y": 199,
      "width": 92,
      "height": 357,
      "kind": "chip",
      "code": "1B",
      "type": "74S175",
      "readBy": "a person, 2026-12-24",
      "score": 0.518,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S175 written in the box",
      "found": {
        "x": 1014,
        "y": 173,
        "width": 96,
        "height": 409
      }
    },
    {
      "source": 1,
      "x": 2003,
      "y": 219,
      "width": 92,
      "height": 355,
      "kind": "chip",
      "code": "13A",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.852,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written in the box; the parts list has 2 pk 74S157 and 1 pk 74157, the drawing shows S only on 10A",
      "found": {
        "x": 2002,
        "y": 174,
        "width": 89,
        "height": 432
      }
    },
    {
      "source": 1,
      "x": 1372,
      "y": 2022,
      "width": 93,
      "height": 298,
      "kind": "chip",
      "code": "11B",
      "type": "DC1035T",
      "readBy": "a person, 2026-12-24",
      "score": 0.479,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "DC10-35T written in the box",
      "found": {
        "x": 1359,
        "y": 1977,
        "width": 117,
        "height": 322
      }
    },
    {
      "source": 1,
      "x": 451,
      "y": 637,
      "width": 93,
      "height": 357,
      "kind": "chip",
      "code": "6D",
      "type": "74S175",
      "readBy": "a person, 2026-12-24",
      "score": 0.752,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S175 written in the box",
      "found": {
        "x": 453,
        "y": 625,
        "width": 90,
        "height": 378
      }
    },
    {
      "source": 1,
      "x": 1766,
      "y": 203,
      "width": 92,
      "height": 355,
      "kind": "chip",
      "code": "10A",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S157 written in the box",
      "found": {
        "x": 1760,
        "y": 217,
        "width": 99,
        "height": 264
      }
    },
    {
      "source": 1,
      "x": 1163,
      "y": 1436,
      "width": 123,
      "height": 266,
      "kind": "chip",
      "code": "1D",
      "readBy": "a person, 2026-12-24",
      "score": 0.375,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S151 written in the box; the catalogue has no 74S151 file, type left empty",
      "found": {
        "x": 1172,
        "y": 1465,
        "width": 116,
        "height": 211
      }
    },
    {
      "source": 1,
      "x": 750,
      "y": 288,
      "width": 92,
      "height": 267,
      "kind": "chip",
      "code": "3B",
      "type": "74148",
      "score": 0.755,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "9318 and below it (74148) written in the box; type from the parts list (1 pk 74148)",
      "found": {
        "x": 754,
        "y": 290,
        "width": 82,
        "height": 255
      }
    },
    {
      "source": 2,
      "x": 2029,
      "y": 219,
      "width": 92,
      "height": 355,
      "kind": "chip",
      "code": "13A",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.903,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written in the box; the parts list has 2 pk 74S157 and 1 pk 74157, the drawing shows S only on 10A",
      "found": {
        "x": 2031,
        "y": 131,
        "width": 86,
        "height": 526
      }
    },
    {
      "source": 2,
      "x": 2025,
      "y": 731,
      "width": 92,
      "height": 357,
      "kind": "chip",
      "code": "7A",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.904,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written in the box; the parts list has 2 pk 74S157 and 1 pk 74157, the drawing shows S only on 10A",
      "found": {
        "x": 2025,
        "y": 694,
        "width": 90,
        "height": 448
      }
    },
    {
      "source": 2,
      "x": 1049,
      "y": 194,
      "width": 92,
      "height": 357,
      "kind": "chip",
      "code": "1B",
      "type": "74S175",
      "readBy": "a person, 2026-12-24",
      "score": 0.594,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S175 written in the box",
      "found": {
        "x": 1046,
        "y": 167,
        "width": 97,
        "height": 415
      }
    },
    {
      "source": 2,
      "x": 486,
      "y": 188,
      "width": 92,
      "height": 358,
      "kind": "chip",
      "code": "6B",
      "type": "74S175",
      "readBy": "a person, 2026-12-24",
      "score": 0.869,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S175 written in the box",
      "found": {
        "x": 490,
        "y": 156,
        "width": 88,
        "height": 444
      }
    },
    {
      "source": 2,
      "x": 482,
      "y": 630,
      "width": 93,
      "height": 357,
      "kind": "chip",
      "code": "6D",
      "type": "74S175",
      "readBy": "a person, 2026-12-24",
      "score": 0.761,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S175 written in the box",
      "found": {
        "x": 485,
        "y": 610,
        "width": 83,
        "height": 399
      }
    },
    {
      "source": 2,
      "x": 1389,
      "y": 2018,
      "width": 93,
      "height": 298,
      "kind": "chip",
      "code": "11B",
      "type": "DC1035T",
      "readBy": "a person, 2026-12-24",
      "score": 0.405,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "DC10-35T written in the box",
      "found": {
        "x": 1381,
        "y": 1978,
        "width": 106,
        "height": 303
      }
    },
    {
      "source": 2,
      "x": 1185,
      "y": 1431,
      "width": 123,
      "height": 266,
      "kind": "chip",
      "code": "1D",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S151 written in the box; the catalogue has no 74S151 file, type left empty",
      "found": {
        "x": 1192,
        "y": 1453,
        "width": 117,
        "height": 219
      }
    },
    {
      "source": 2,
      "x": 1792,
      "y": 202,
      "width": 92,
      "height": 355,
      "kind": "chip",
      "code": "10A",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S157 written in the box",
      "found": {
        "x": 1794,
        "y": 235,
        "width": 86,
        "height": 229
      }
    },
    {
      "source": 2,
      "x": 2017,
      "y": 1875,
      "width": 91,
      "height": 358,
      "kind": "chip",
      "code": "17B",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74175 written in the box",
      "found": {
        "x": 2016,
        "y": 1825,
        "width": 92,
        "height": 202
      }
    },
    {
      "source": 2,
      "x": 781,
      "y": 282,
      "width": 92,
      "height": 267,
      "kind": "chip",
      "code": "3B",
      "type": "74148",
      "readBy": "a person, 2026-12-24",
      "score": 0.752,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "9318 and below it (74148) written in the box; type from the parts list (1 pk 74148)",
      "found": {
        "x": 788,
        "y": 303,
        "width": 78,
        "height": 214
      }
    },
    {
      "source": 2,
      "x": 1484,
      "y": 1433,
      "width": 93,
      "height": 178,
      "kind": "chip",
      "code": "11D",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0.398,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a dual flip-flop, 74S74 written in the box",
      "found": {
        "x": 1492,
        "y": 1438,
        "width": 83,
        "height": 193
      }
    },
    {
      "source": 1,
      "x": 1911,
      "y": 1775,
      "width": 65,
      "height": 94,
      "kind": "gate",
      "gate": "and",
      "code": "9D",
      "readBy": "a person, 2026-12-24",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate (box with a triangle half) with S for Schottky drawn below; type from the parts list (1 pk 74S11); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 1918,
        "y": 1772,
        "width": 56,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 2447,
      "y": 1733,
      "width": 61,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "14D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate (box with a triangle half); type from the parts list (1 pk 7408)",
      "found": {
        "x": 2445,
        "y": 1730,
        "width": 67,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2033,
      "y": 1363,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "14D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.359,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate (box with a triangle half); type from the parts list (1 pk 7408)",
      "found": {
        "x": 2034,
        "y": 1362,
        "width": 63,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 775,
      "y": 2050,
      "width": 63,
      "height": 97,
      "kind": "gate",
      "gate": "and",
      "code": "9D",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate (box with a triangle half) with S for Schottky drawn below; type from the parts list (1 pk 74S11); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 774,
        "y": 2071,
        "width": 56,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2892,
      "y": 290,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "14D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate (box with a triangle half); type from the parts list (1 pk 7408)",
      "found": {
        "x": 2884,
        "y": 295,
        "width": 61,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1312,
      "y": 1891,
      "width": 64,
      "height": 94,
      "kind": "gate",
      "gate": "and",
      "code": "9D",
      "readBy": "a person, 2026-12-24",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate (box with a triangle half) with S for Schottky drawn below; type from the parts list (1 pk 74S11); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 1309,
        "y": 1917,
        "width": 58,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1672,
      "y": 1818,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "17D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate (box with an X half and a triangle half); type from the parts list (1 pk 7432)",
      "found": {
        "x": 1676,
        "y": 1817,
        "width": 60,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2918,
      "y": 1217,
      "width": 46,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed open-collector driver gate, code 16A written beside it; type from the parts list (1 pk 7438); the pins fit",
      "found": {
        "x": 2916,
        "y": 1206,
        "width": 44,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 2627,
      "y": 568,
      "width": 57,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.518,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed open-collector driver gate, code 16A written beside it; type from the parts list (1 pk 7438); the pins fit",
      "found": {
        "x": 2621,
        "y": 562,
        "width": 42,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 2625,
      "y": 1206,
      "width": 52,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.672,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed open-collector driver gate, code 16A written beside it; type from the parts list (1 pk 7438); the pins fit",
      "found": {
        "x": 2619,
        "y": 1197,
        "width": 45,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 2743,
      "y": 305,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "17D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.487,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate (box with an X half and a triangle half); type from the parts list (1 pk 7432)",
      "found": {
        "x": 2745,
        "y": 308,
        "width": 58,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1764,
      "y": 1349,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "14D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.496,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate (box with a triangle half); type from the parts list (1 pk 7408)",
      "found": {
        "x": 1763,
        "y": 1356,
        "width": 56,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2595,
      "y": 379,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "17D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate (box with an X half and a triangle half); type from the parts list (1 pk 7432)",
      "found": {
        "x": 2592,
        "y": 382,
        "width": 52,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 3272,
      "y": 334,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "19B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 3253,
        "y": 330,
        "width": 50,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1162,
      "y": 1788,
      "width": 35,
      "height": 241,
      "kind": "gate",
      "gate": "nand",
      "code": "3D",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input NAND gate; type from the parts list (1 pk 7430)",
      "found": {
        "x": 1161,
        "y": 1876,
        "width": 41,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1850,
      "y": 2260,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "type": "74S132",
      "readBy": "a person, 2026-12-24",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with the code inside; type from the parts list: the pointed open-collector gates 16A are the 7438, which leaves the 1 pk 74S132 for 14B; the pins fit",
      "found": {
        "x": 1836,
        "y": 2243,
        "width": 45,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2064,
      "y": 1539,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "type": "74S132",
      "readBy": "a person, 2026-12-24",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with the code inside; type from the parts list: the pointed open-collector gates 16A are the 7438, which leaves the 1 pk 74S132 for 14B; the pins fit",
      "found": {
        "x": 2055,
        "y": 1517,
        "width": 40,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 993,
      "y": 1040,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.518,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7414, the only inverter pack)",
      "found": {
        "x": 994,
        "y": 1041,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 995,
      "y": 746,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.537,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7414, the only inverter pack)",
      "found": {
        "x": 996,
        "y": 749,
        "width": 35,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 3125,
      "y": 333,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "19B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 3126,
        "y": 332,
        "width": 32,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 993,
      "y": 1187,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7414, the only inverter pack)",
      "found": {
        "x": 994,
        "y": 1189,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 993,
      "y": 893,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.432,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7414, the only inverter pack)",
      "found": {
        "x": 995,
        "y": 899,
        "width": 36,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 805,
      "y": 1699,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "19B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.582,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 808,
        "y": 1700,
        "width": 29,
        "height": 54
      }
    },
    {
      "source": 2,
      "x": 2052,
      "y": 1363,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "14D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate (box with a triangle half); type from the parts list (1 pk 7408)",
      "found": {
        "x": 2053,
        "y": 1358,
        "width": 65,
        "height": 71
      }
    },
    {
      "source": 2,
      "x": 2914,
      "y": 295,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "14D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate (box with a triangle half); type from the parts list (1 pk 7408)",
      "found": {
        "x": 2914,
        "y": 288,
        "width": 62,
        "height": 74
      }
    },
    {
      "source": 2,
      "x": 1927,
      "y": 1774,
      "width": 65,
      "height": 94,
      "kind": "gate",
      "gate": "and",
      "code": "9D",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate (box with a triangle half) with S for Schottky drawn below; type from the parts list (1 pk 74S11); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 1935,
        "y": 1766,
        "width": 53,
        "height": 80
      }
    },
    {
      "source": 2,
      "x": 2618,
      "y": 383,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "17D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate (box with an X half and a triangle half); type from the parts list (1 pk 7432)",
      "found": {
        "x": 2618,
        "y": 386,
        "width": 66,
        "height": 64
      }
    },
    {
      "source": 2,
      "x": 1372,
      "y": 609,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "9B",
      "readBy": "a person, 2026-12-24",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list (3 pk 74S20: 9B, 4A, 1A); the catalogue has no 74S20 file, type left empty",
      "found": {
        "x": 1372,
        "y": 621,
        "width": 43,
        "height": 91
      }
    },
    {
      "source": 2,
      "x": 2934,
      "y": 1222,
      "width": 46,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.596,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed open-collector driver gate, code 16A written beside it; type from the parts list (1 pk 7438); the pins fit",
      "found": {
        "x": 2931,
        "y": 1207,
        "width": 45,
        "height": 86
      }
    },
    {
      "source": 2,
      "x": 2461,
      "y": 1735,
      "width": 61,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "14D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate (box with a triangle half); type from the parts list (1 pk 7408)",
      "found": {
        "x": 2453,
        "y": 1742,
        "width": 60,
        "height": 63
      }
    },
    {
      "source": 2,
      "x": 1863,
      "y": 2259,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "type": "74S132",
      "readBy": "a person, 2026-12-24",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with the code inside; type from the parts list: the pointed open-collector gates 16A are the 7438, which leaves the 1 pk 74S132 for 14B; the pins fit",
      "found": {
        "x": 1851,
        "y": 2222,
        "width": 47,
        "height": 80
      }
    },
    {
      "source": 2,
      "x": 2766,
      "y": 310,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "17D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate (box with an X half and a triangle half); type from the parts list (1 pk 7432)",
      "found": {
        "x": 2767,
        "y": 312,
        "width": 62,
        "height": 60
      }
    },
    {
      "source": 2,
      "x": 2649,
      "y": 572,
      "width": 57,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "16A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.365,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed open-collector driver gate, code 16A written beside it; type from the parts list (1 pk 7438); the pins fit",
      "found": {
        "x": 2649,
        "y": 569,
        "width": 56,
        "height": 66
      }
    },
    {
      "source": 2,
      "x": 2911,
      "y": 589,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "type": "74S132",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with the code inside; type from the parts list: the pointed open-collector gates 16A are the 7438, which leaves the 1 pk 74S132 for 14B; the pins fit",
      "found": {
        "x": 2896,
        "y": 560,
        "width": 52,
        "height": 69
      }
    },
    {
      "source": 2,
      "x": 795,
      "y": 2043,
      "width": 63,
      "height": 97,
      "kind": "gate",
      "gate": "and",
      "code": "9D",
      "readBy": "a person, 2026-12-24",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate (box with a triangle half) with S for Schottky drawn below; type from the parts list (1 pk 74S11); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 793,
        "y": 2072,
        "width": 59,
        "height": 60
      }
    },
    {
      "source": 2,
      "x": 1689,
      "y": 1816,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "17D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.382,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate (box with an X half and a triangle half); type from the parts list (1 pk 7432)",
      "found": {
        "x": 1694,
        "y": 1817,
        "width": 56,
        "height": 58
      }
    },
    {
      "source": 2,
      "x": 1371,
      "y": 757,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "gate": "nor",
      "code": "4A",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list (3 pk 74S20: 9B, 4A, 1A); the catalogue has no 74S20 file, type left empty",
      "found": {
        "x": 1367,
        "y": 778,
        "width": 44,
        "height": 73
      }
    },
    {
      "source": 2,
      "x": 1784,
      "y": 1347,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "14D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.347,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate (box with a triangle half); type from the parts list (1 pk 7408)",
      "found": {
        "x": 1781,
        "y": 1356,
        "width": 59,
        "height": 53
      }
    },
    {
      "source": 2,
      "x": 2642,
      "y": 1209,
      "width": 52,
      "height": 58,
      "kind": "gate",
      "gate": "and",
      "code": "16A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.441,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed open-collector driver gate, code 16A written beside it; type from the parts list (1 pk 7438); the pins fit",
      "found": {
        "x": 2649,
        "y": 1211,
        "width": 58,
        "height": 52
      }
    },
    {
      "source": 2,
      "x": 1331,
      "y": 1887,
      "width": 64,
      "height": 94,
      "kind": "gate",
      "gate": "and",
      "code": "9D",
      "readBy": "a person, 2026-12-24",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate (box with a triangle half) with S for Schottky drawn below; type from the parts list (1 pk 74S11); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 1330,
        "y": 1895,
        "width": 47,
        "height": 63
      }
    },
    {
      "source": 2,
      "x": 2081,
      "y": 1539,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "type": "74S132",
      "readBy": "a person, 2026-12-24",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with the code inside; type from the parts list: the pointed open-collector gates 16A are the 7438, which leaves the 1 pk 74S132 for 14B; the pins fit",
      "found": {
        "x": 2076,
        "y": 1516,
        "width": 38,
        "height": 68
      }
    },
    {
      "source": 2,
      "x": 1182,
      "y": 1783,
      "width": 35,
      "height": 241,
      "kind": "gate",
      "gate": "nand",
      "code": "3D",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input NAND gate; type from the parts list (1 pk 7430)",
      "found": {
        "x": 1185,
        "y": 1865,
        "width": 33,
        "height": 75
      }
    },
    {
      "source": 2,
      "x": 827,
      "y": 1845,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "19B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.587,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 829,
        "y": 1845,
        "width": 33,
        "height": 65
      }
    },
    {
      "source": 2,
      "x": 1019,
      "y": 1034,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.475,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7414, the only inverter pack)",
      "found": {
        "x": 1020,
        "y": 1037,
        "width": 36,
        "height": 58
      }
    },
    {
      "source": 2,
      "x": 3146,
      "y": 339,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "19B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.405,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 3145,
        "y": 339,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 2,
      "x": 593,
      "y": 1860,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.493,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7414, the only inverter pack)",
      "found": {
        "x": 594,
        "y": 1863,
        "width": 33,
        "height": 60
      }
    },
    {
      "source": 2,
      "x": 828,
      "y": 1693,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "19B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.702,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 830,
        "y": 1691,
        "width": 31,
        "height": 63
      }
    },
    {
      "source": 2,
      "x": 1018,
      "y": 1181,
      "width": 32,
      "height": 65,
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
        "x": 1018,
        "y": 1186,
        "width": 39,
        "height": 50
      }
    },
    {
      "source": 2,
      "x": 3293,
      "y": 341,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "19B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.576,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 3294,
        "y": 339,
        "width": 31,
        "height": 62
      }
    },
    {
      "source": 2,
      "x": 710,
      "y": 1859,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.502,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7414, the only inverter pack)",
      "found": {
        "x": 713,
        "y": 1862,
        "width": 33,
        "height": 57
      }
    },
    {
      "source": 2,
      "x": 1020,
      "y": 887,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.449,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7414, the only inverter pack)",
      "found": {
        "x": 1022,
        "y": 895,
        "width": 39,
        "height": 47
      }
    },
    {
      "source": 2,
      "x": 1023,
      "y": 740,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7414, the only inverter pack)",
      "found": {
        "x": 1026,
        "y": 743,
        "width": 33,
        "height": 55
      }
    },
    {
      "source": 2,
      "x": 1665,
      "y": 1567,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "type": "74S132",
      "readBy": "a person, 2026-12-24",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with the code inside; type from the parts list: the pointed open-collector gates 16A are the 7438, which leaves the 1 pk 74S132 for 14B; the pins fit",
      "found": {
        "x": 1669,
        "y": 1570,
        "width": 26,
        "height": 55
      }
    },
    {
      "source": 2,
      "x": 806,
      "y": 1709,
      "width": 23,
      "height": 32,
      "kind": "gate",
      "gate": "nand",
      "code": "19B",
      "score": 0.342,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin number 2 beside NOR gate 19B, not a symbol; the gate has its own box"
    },
    {
      "source": 1,
      "x": 1463,
      "y": 1436,
      "width": 93,
      "height": 178,
      "kind": "chip",
      "code": "11D",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual flip-flop, 74S74 written in the box"
    },
    {
      "source": 1,
      "x": 1853,
      "y": 1435,
      "width": 93,
      "height": 179,
      "kind": "chip",
      "code": "11D",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual flip-flop, 74S74 written in the box"
    },
    {
      "source": 1,
      "x": 2859,
      "y": 819,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "code": "19D",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "the one drawn half of a dual flip-flop, 74S74 written in the box"
    },
    {
      "source": 1,
      "x": 2003,
      "y": 1876,
      "width": 91,
      "height": 358,
      "kind": "chip",
      "code": "17B",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "74175 written in the box"
    },
    {
      "source": 1,
      "x": 1345,
      "y": 613,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "code": "9B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list (3 pk 74S20: 9B, 4A, 1A); the catalogue has no 74S20 file, type left empty"
    },
    {
      "source": 1,
      "x": 775,
      "y": 2198,
      "width": 33,
      "height": 125,
      "kind": "gate",
      "code": "9B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list (3 pk 74S20: 9B, 4A, 1A); the catalogue has no 74S20 file, type left empty"
    },
    {
      "source": 1,
      "x": 1345,
      "y": 761,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "code": "4A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list (3 pk 74S20: 9B, 4A, 1A); the catalogue has no 74S20 file, type left empty"
    },
    {
      "source": 1,
      "x": 1345,
      "y": 907,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "code": "4A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list (3 pk 74S20: 9B, 4A, 1A); the catalogue has no 74S20 file, type left empty"
    },
    {
      "source": 1,
      "x": 1345,
      "y": 1055,
      "width": 34,
      "height": 122,
      "kind": "gate",
      "code": "1A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list (3 pk 74S20: 9B, 4A, 1A); the catalogue has no 74S20 file, type left empty"
    },
    {
      "source": 1,
      "x": 1345,
      "y": 1201,
      "width": 34,
      "height": 123,
      "kind": "gate",
      "code": "1A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list (3 pk 74S20: 9B, 4A, 1A); the catalogue has no 74S20 file, type left empty"
    },
    {
      "source": 1,
      "x": 2891,
      "y": 584,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "code": "14B",
      "type": "74S132",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND gate with the code inside; type from the parts list: the pointed open-collector gates 16A are the 7438, which leaves the 1 pk 74S132 for 14B; the pins fit"
    },
    {
      "source": 1,
      "x": 1644,
      "y": 1450,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "code": "14B",
      "type": "74S132",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND gate with the code inside; type from the parts list: the pointed open-collector gates 16A are the 7438, which leaves the 1 pk 74S132 for 14B; the pins fit"
    },
    {
      "source": 2,
      "x": 1872,
      "y": 1434,
      "width": 93,
      "height": 179,
      "kind": "chip",
      "code": "11D",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual flip-flop, 74S74 written in the box"
    },
    {
      "source": 2,
      "x": 2877,
      "y": 824,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "code": "19D",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "the one drawn half of a dual flip-flop, 74S74 written in the box"
    },
    {
      "source": 2,
      "x": 795,
      "y": 2191,
      "width": 33,
      "height": 125,
      "kind": "gate",
      "code": "9B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list (3 pk 74S20: 9B, 4A, 1A); the catalogue has no 74S20 file, type left empty"
    },
    {
      "source": 2,
      "x": 1370,
      "y": 903,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "code": "4A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list (3 pk 74S20: 9B, 4A, 1A); the catalogue has no 74S20 file, type left empty"
    },
    {
      "source": 2,
      "x": 1369,
      "y": 1051,
      "width": 34,
      "height": 122,
      "kind": "gate",
      "code": "1A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list (3 pk 74S20: 9B, 4A, 1A); the catalogue has no 74S20 file, type left empty"
    },
    {
      "source": 2,
      "x": 1368,
      "y": 1197,
      "width": 34,
      "height": 123,
      "kind": "gate",
      "code": "1A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list (3 pk 74S20: 9B, 4A, 1A); the catalogue has no 74S20 file, type left empty"
    }
  ]
}
