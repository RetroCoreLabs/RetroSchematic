{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 10,
    "modified": "2027-01-02T01:17:05Z"
  },
  "sheet": {
    "id": "2A58",
    "title": "INTERRUPT CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 72
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: The circled numbers are written as pins of P with no connector line: the names printed at circles 10-55 (IOERR at 10, IB14 at 12, PFAIL at 13, IB2 at 14, T3 at 15 ...) are this card's own and not the bus names that catalog/connectors/nord10-io-card-backplane.json gives those pins. No supply circle is drawn on the page.\nsheet 1: MCL~ at circle 47: the wire also ends in a diamond with the letter B printed beside it. 15C pin 1 hangs on that wire at a dot; 7C pin 1 and 1D pin 1 carry the name MCL with level digit 0.\nsheet 1: Diamonds: an open diamond at a wire end is the page's mark for a signal that is used elsewhere on the page by name. Diamonds with no name of their own stand on the wires of circles 47 (letter B), 57, 10, 5, 45, 37, 81, 87, 77, 74, 15, 95, 67 and on the output of 17C pin 11.\nsheet 1: 15C pins 14 and 15, and 7C pins 14 and 15, are not on the drawing.\nsheet 1: The net 1: every pin in it has its own short line that ends at a printed digit 1 (the logic-1 level). The page does not show where that level is made.\nsheet 1: Three clock columns: one vertical wire joins 13D pin 11, 13D pin 3, 17D pin 3 and 17D pin 11 and meets the name TRAIIC (level 0) at a dot at 17D pin 11; a second joins 15D pin 3, 15D pin 11, 7D pin 11, 7D pin 3 with the name TRAIIC (level 0) at 7D pin 3; a third joins 5D pin 11 and 5D pin 3 with the name TRAIIC (level 0) at 5D pin 3. Each column CROSSES the lines to the other pins of those flip-flops (the preset, data 1 and clear lines) with no dot: the joints are large round dots, the crossings have none.\nsheet 1: TRAIIC~ is made by 13C pins 10 and 4: the two outputs are drawn joined at one dot before the diamond named TRAIIC (level 0). Two outputs on one wire, as drawn.\nsheet 1: PF~ (circle 57): a 4,7k resistor (R-17D-1) goes from the wire up to a bare bar with no text; a small ring with an unnamed diamond sits between the resistor and the wire. The bar end R-17D-1.2 is open.\nsheet 1: 1B pin 8 to 5D pin 13: the wire crosses the third clock column with no dot. A small mark like the digit 1 stands under the output of that 1B gate, beside no wire; it is not read as anything.\nsheet 1: Circle 13 is printed PFAIL (level 0). Circle 48 has no name of its own; a slanted line joins it at a dot to the wire of circle 13, where the 820 ohm resistor to the text +5V also ends. The text TRAIIC (level 0) beside circle 48 belongs to the line into 5D pin 3. Both circles are in PFAIL~.\nsheet 1: MOPC: the first letter is drawn like an H at 1B pin 9; at 1D pins 10 and 11 and at 13A pin 4 it reads M. One name, MOPC. Circle 4 is printed MOPC (level 1); circle 94 hangs on the same wire at a dot and has no name.\nsheet 1: 15D pin 5: the wire goes on from the dot at the diamond ID5 (level 0) up to 9A pin 9; 9A pin 8 is the diamond ID5 (level 1).\nsheet 1: 17D pin 9: from a dot at the diamond ID4 (level 0) a wire goes down to 11C pins 1 and 2 (joined at a dot); 11C pin 3 is the diamond ID4 (level 1).\nsheet 1: Pins 6 and 8 of the 7474 halves are not on the drawing.\nsheet 1: 9D pins 4, 3, 2, 1 and 13 are joined by one vertical wire with a dot at each, and the top one ends at a printed 1. 9D pin 5 ends at the text GND.\nsheet 1: The wire from 9D pin 9 down to 9C pin 9 crosses the lines of 11D pins 6, 7 and 9 with no dot; the wire from 9D pin 7 down to 9C pin 4 crosses the line of 11D pin 6 with no dot (looked at 8 times enlarged beside the real dot at 11C pins 4 and 5).\nsheet 1: 9D pins 6 and 14 of 11D: 9D pin 6 and 11D pin 14 are not on the drawing.\nsheet 1: SI is printed at two different wires: at circle 35 (into 3A pin 1) and at the diamond on the output 11C pin 11, which is made from SI~ . The inputs that carry only the name SI (11C pin 10, 11A pin 12, 11A pin 4) are open: the page does not say which of the two wires they take. The output wire is named 11C_11.\nsheet 1: SI~: from 1B pin 11 a dot joins circle 63 (SI, level 0), a wire up to 11C pins 12 and 13, and a wire down to 13A pin 1 (dot) and on to 13A pin 2. That wire crosses the T3 line into 13A pin 13 with no dot. 1B pin 4 carries the name SI (level 0).\nsheet 1: 1C: pins 2 and 14 end at the text GND; pins 7 and 9 are joined at a dot to a ground symbol. Pin 13 goes up the right side to a dot on the pin 3 wire (circle 16) and crosses the pin 5 wire (circle 12) with no dot. Pins 10 and 11 are not on the drawing.\nsheet 1: 1D pin 15 is not on the drawing.\nsheet 1: 7A: each of the outputs 12, 4 and 7 is drawn back round the box to an input of its own section (12 to 14, 4 to 2, 7 to 5). The wire from 9A pin 2 into pin 3 and the wire from 9A pin 10 into pin 6 cross those loops with no dot. Pins 11 and 10 are joined at a dot on the line named ID5 (level 1).\nsheet 1: C-3A-1 (100pF) goes from the dot between the 100 ohm resistor and 3A pin 13 to a ground symbol.\nsheet 1: 19D: pins 1, 2 and 3 are joined by a wire down their left ends, and the line named ID6 (level 0) meets it at a dot at pin 3.\nsheet 1: 11A: the pin numbers stand above their lines. Pin 1 is the wire from 19D pin 8; a short wire from the dot there goes down the left of the boxed numbers to the line under 13, so pin 13 is on the same wire; the line between them (pin 12) carries the name SI. Pins 11 and 10 are joined the same way on the wire from 15A pin 6, which also goes to pin 5. Pins 2 and 3 are joined on the line named CDIFF.\nsheet 1: Circle 28 is printed PRIVINT (level 0); circle 29 hangs on the same wire at a dot and has no name.\nsheet 1: The wire from 3B pin 8 to 5A pins 3 and 4 crosses the TR14 wire (down to 7B pins 2 and 3) and the wire from 7B pin 1 up to 5A pin 2 with no dot; it has dots where it goes up to 7B pin 11 and down to 5A pin 4.\nsheet 1: PJMP at circle 79: the third letter is drawn like an H, as the M is elsewhere on this page.\nsheet 1: R-1A-1 (4,7k) goes from the dot on the MORE wire (circle 54) to a bare bar with no text: R-1A-1.2 is open.\nsheet 1: 19A is drawn as two boxes, both marked 19A. First box: pins 14 and 15 on top with the 10pF capacitor between them and a 10k resistor from pin 15 to a bare bar with no text (R-19A-1.2 open); pin 1 on the input drawn with a small box (IGRANT, level 0), pin 2 at a printed 1, pin 3 at the bottom at a printed 1; the output marked 0 is pin 4, the output marked 1 is pin 13. Second box: pins 6 and 7 on top with the 4,7nF capacitor and a 33k resistor from pin 7 to a bare bar with no text (R-19A-2.2 open); pin 10 from the pin 4 wire, pin 9 (the input with the small box) to a ground symbol, pin 11 at a printed 1.\nsheet 1: 19A second box: the output marked 0 has a short line with no pin number and nothing on it; the output marked 1 has no line. No pin is written for them.\nsheet 1: Circle 83 has no name of its own; it hangs at a dot on the wire of 19A pin 4, whose diamond is named STARTP (level 0). Circle 85 has no name of its own; it is on the output 15A pin 11, whose diamond is named PSTR (level 0).\nsheet 1: IGRANT~: from a dot on the circle 70 wire a wire goes down to a dot at 15A pin 9, on to pin 10, and from the same dot up to 17A pin 5.\nsheet 1: C-15A-1 is printed 100 with no unit: written with type C. It goes from the dot between the 220 ohm resistor and 15A pin 13 to a ground symbol.\nsheet 1: R-19C-1 (4,7k) goes from a dot on the OK wire (circle 75) up to a bare bar with no text: R-19C-1.2 is open.\nsheet 1: The wire from 17A pin 10 down to 3B pin 1 runs along the top of circle 14 and touches its ring; circle 14 (IB2, level 0) has its own line into 3B pin 2. They are read as two wires.\nsheet 1: WPCR at circle 65: the first letter is blotted and is read as W.\nsheet 1: TRA~ (circle 69): the wire crosses the TR5 wire going down from circle 74 with no dot, then has dots at 13C pin 2 and pin 3 and goes on down to 13C pin 12.\nsheet 1: 13B first half: pin 4 MPV (level 0), pin 2 to a ground symbol, pin 3 from 17C pin 11, pin 1 at a printed 1, pin 5 to 11B pin 10. The wire of 17C pin 11 goes on down to an unnamed diamond and to circle 62, printed PGSE (level 0). Second half: pin 10 and pin 13 at a printed 1, pin 12 CYCL3 (level 0), pin 11 PGSKL (level 1), pin 9 the diamond QCY3 (level 0).\nsheet 1: 13C pin 13 goes to a dot from which one wire goes up to 13C pin 9 (dot) and pin 8, and one down to pin 5 (dot) and pin 6.\nsheet 1: Spare gates: 9C pins 1, 2 > 3 and 5C pins 1, 2 > 3 are drawn with a small open ring at the end of every pin and no wire.\nsheet 1: Spare resistor: a 4,7k resistor is drawn from a bare bar to a small open ring with the text 17B6. The page prints \"1 stk. BECKMAN 4,7k\" under circle 29 and \"76 term.\" beside it. No type or position of that resistor pack is printed apart from the text 17B6, so the pack is not written as a part; the three 4,7k resistors that are drawn on wires (at circles 57, 75 and 54) are written as single resistors R-17D-1, R-19C-1 and R-1A-1, and the spare one is not written.\nsheet 1: OPEN: whether the four 4,7k resistors are the one Beckman pack at position 17B, and which pack pins they are.\nsheet 1: Parts list as printed: 5 pk 7400, 4 7402, 1 7403, 2 7404, 1 7408, 1 7410, 1 7420, 1 7430, 3 7432, 2 7450, 1 74S64, 6 7474, 1 74123, 1 74157, 2 74174, 1 74175, 1 8831, 2 9318; 36 pk.\nsheet 1: Types printed in the box: 74174 (15C, 7C), 9318 (9D, 11D), 7474 (both halves of 13D, 17D, 15D, 7D, 5D, 13B), 74157 (7A), 74175 (1D), 8831 (1C).\nsheet 1: Types from the parts list, each symbol kind fitting one list line and the drawn pin numbers fitting the chip: the five small boxes with two inputs 9C, 11C, 5C, 19C, 15A = 7400; the same box with three inputs 13A = 7410, four inputs 15B = 7420, eight inputs 19D = 7430; the four crossed boxes 7B, 17A, 5B, 13C = 7402; the three crossed boxes with a triangle 1B, 11B, 17C = 7432; the box with a triangle and the position printed inside 3B = 7408; the two boxes with one slanted line 9A, 3A = 7404; the one symbol drawn with two upright bars 1A = 7403; the two boxes with two input groups 3D, 5A = 7450; the box with four input groups (4, 2, 3 and 2 inputs) 11A = 74S64; the two one-shot boxes 19A = 74123.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 5C.1 5C.2 5C.3 9C.1 9C.2 9C.3\nOPEN, pins not settled from the drawing (left out of every net): 11A.12 11A.4 11C.10 R-17D-1.2 R-19A-1.2 R-19A-2.2 R-19C-1.2 R-1A-1.2"
  },
  "parts": [
    {
      "ref": "17D",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "74175",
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
      "ref": "19A",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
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
      "ref": "5D",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "7450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "7450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "7432",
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
      "ref": "15A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19D",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "7403",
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
      "ref": "13A",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7D",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "9318",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "9318",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "C-15A-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-19A-1",
      "type": "C",
      "confidence": "read",
      "value": "10PF",
      "page": "1"
    },
    {
      "ref": "C-19A-2",
      "type": "C",
      "confidence": "read",
      "value": "4.7NF",
      "page": "1"
    },
    {
      "ref": "C-3A-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "R-15A-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-17D-1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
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
      "ref": "R-19A-2",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-19C-1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-1A-1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-1B-1",
      "type": "R",
      "confidence": "read",
      "value": "820OHM",
      "page": "1"
    },
    {
      "ref": "R-3A-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "9C/11",
      "part": "9C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "9C/6",
      "part": "9C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "9C/8",
      "part": "9C",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9C/3",
      "part": "9C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11C/6",
      "part": "11C",
      "kind": "nand",
      "inputs": [
        4,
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
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11C/3",
      "part": "11C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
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
      "id": "5C/8",
      "part": "5C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5C/6",
      "part": "5C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5C/3",
      "part": "5C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "19C/11",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "19C/6",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "19C/8",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19C/3",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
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
      "id": "7B/13",
      "part": "7B",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "7B/10",
      "part": "7B",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "7B/1",
      "part": "7B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "17A/4",
      "part": "17A",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "17A/10",
      "part": "17A",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "17A/1",
      "part": "17A",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "17A/13",
      "part": "17A",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "5B/4",
      "part": "5B",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5B/13",
      "part": "5B",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "5B/1",
      "part": "5B",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "5B/10",
      "part": "5B",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "13C/1",
      "part": "13C",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "13C/13",
      "part": "13C",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "13C/10",
      "part": "13C",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "13C/4",
      "part": "13C",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "1A/3",
      "part": "1A",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "9A/8",
      "part": "9A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9A/12",
      "part": "9A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "9A/2",
      "part": "9A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "9A/10",
      "part": "9A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "9A/4",
      "part": "9A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "9A/6",
      "part": "9A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3A/4",
      "part": "3A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "3A/12",
      "part": "3A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "3A/2",
      "part": "3A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "3B/8",
      "part": "3B",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3B/11",
      "part": "3B",
      "kind": "and",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "3B/6",
      "part": "3B",
      "kind": "and",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3B/3",
      "part": "3B",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "13A/8",
      "part": "13A",
      "kind": "nand",
      "inputs": [
        10,
        11,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13A/6",
      "part": "13A",
      "kind": "nand",
      "inputs": [
        3,
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13A/12",
      "part": "13A",
      "kind": "nand",
      "inputs": [
        1,
        13,
        2
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "15B/8",
      "part": "15B",
      "kind": "nand",
      "inputs": [
        12,
        13,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15B/6",
      "part": "15B",
      "kind": "nand",
      "inputs": [
        2,
        1,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "19D/8",
      "part": "19D",
      "kind": "nand",
      "inputs": [
        1,
        2,
        3,
        4,
        6,
        5,
        11,
        12
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1B/8",
      "part": "1B",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1B/6",
      "part": "1B",
      "kind": "or",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1B/3",
      "part": "1B",
      "kind": "or",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1B/11",
      "part": "1B",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "11B/3",
      "part": "11B",
      "kind": "or",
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
      "kind": "or",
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
      "kind": "or",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17C/8",
      "part": "17C",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17C/6",
      "part": "17C",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17C/11",
      "part": "17C",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "3D/8",
      "part": "3D",
      "kind": "and-or-invert",
      "inputs": [
        1,
        13,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3D/6",
      "part": "3D",
      "kind": "and-or-invert",
      "inputs": [
        3,
        2,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5A/6",
      "part": "5A",
      "kind": "and-or-invert",
      "inputs": [
        2,
        3,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5A/8",
      "part": "5A",
      "kind": "and-or-invert",
      "inputs": [
        1,
        13,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11A/8",
      "part": "11A",
      "kind": "and-or-invert",
      "inputs": [
        1,
        12,
        13,
        11,
        10,
        9,
        5,
        4,
        6,
        2,
        3
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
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
          "at": "15C.1",
          "confidence": "read"
        },
        {
          "at": "7C.1",
          "confidence": "read"
        },
        {
          "at": "1D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB1",
      "active": "high",
      "pins": [
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "15C.11",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        },
        {
          "at": "5C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB2",
      "active": "high",
      "pins": [
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "15C.4",
          "confidence": "read"
        },
        {
          "at": "3D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB3",
      "active": "high",
      "pins": [
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "15C.13",
          "confidence": "read"
        },
        {
          "at": "5C.4",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB4",
      "active": "high",
      "pins": [
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "15C.6",
          "confidence": "read"
        },
        {
          "at": "1D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB5",
      "active": "high",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "15C.3",
          "confidence": "read"
        },
        {
          "at": "1D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB6",
      "active": "high",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "7C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB7",
      "active": "high",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "7C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB8",
      "active": "high",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "7C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB9",
      "active": "high",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "7C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB10",
      "active": "high",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "7C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE1",
      "active": "high",
      "pins": [
        {
          "at": "15C.10",
          "confidence": "read"
        },
        {
          "at": "13D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE2",
      "active": "high",
      "pins": [
        {
          "at": "15C.5",
          "confidence": "read"
        },
        {
          "at": "13D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE3",
      "active": "high",
      "pins": [
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "17D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE4",
      "active": "high",
      "pins": [
        {
          "at": "15C.7",
          "confidence": "read"
        },
        {
          "at": "17D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE5",
      "active": "high",
      "pins": [
        {
          "at": "15C.2",
          "confidence": "read"
        },
        {
          "at": "15D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE6",
      "active": "high",
      "pins": [
        {
          "at": "7C.10",
          "confidence": "read"
        },
        {
          "at": "15D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE7",
      "active": "high",
      "pins": [
        {
          "at": "7C.12",
          "confidence": "read"
        },
        {
          "at": "7D.10",
          "confidence": "read"
        },
        {
          "at": "3B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE8",
      "active": "high",
      "pins": [
        {
          "at": "7C.5",
          "confidence": "read"
        },
        {
          "at": "7D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE9",
      "active": "high",
      "pins": [
        {
          "at": "7C.2",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        },
        {
          "at": "3B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE10",
      "active": "high",
      "pins": [
        {
          "at": "7C.7",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IEKL",
      "active": "high",
      "pins": [
        {
          "at": "17C.6",
          "confidence": "read"
        },
        {
          "at": "15C.9",
          "confidence": "read"
        },
        {
          "at": "7C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "13D.12",
          "confidence": "read"
        },
        {
          "at": "13D.2",
          "confidence": "read"
        },
        {
          "at": "17D.2",
          "confidence": "read"
        },
        {
          "at": "17D.12",
          "confidence": "read"
        },
        {
          "at": "15D.2",
          "confidence": "read"
        },
        {
          "at": "15D.12",
          "confidence": "read"
        },
        {
          "at": "7D.12",
          "confidence": "read"
        },
        {
          "at": "7D.2",
          "confidence": "read"
        },
        {
          "at": "5D.12",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        },
        {
          "at": "9D.4",
          "confidence": "read"
        },
        {
          "at": "9D.3",
          "confidence": "read"
        },
        {
          "at": "9D.2",
          "confidence": "read"
        },
        {
          "at": "9D.1",
          "confidence": "read"
        },
        {
          "at": "9D.13",
          "confidence": "read"
        },
        {
          "at": "11D.10",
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
          "at": "19A.11",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        },
        {
          "at": "13B.10",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCALL",
      "active": "low",
      "printed": "MCALL~",
      "pins": [
        {
          "at": "1D.14",
          "confidence": "read"
        },
        {
          "at": "13D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPV",
      "active": "low",
      "printed": "MPV~",
      "pins": [
        {
          "at": "15B.8",
          "confidence": "read"
        },
        {
          "at": "13D.1",
          "confidence": "read"
        },
        {
          "at": "13B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PF",
      "active": "low",
      "printed": "PF~",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "17D.1",
          "confidence": "read"
        },
        {
          "at": "R-17D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROR",
      "active": "low",
      "printed": "ROR~",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "17D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "Z",
      "active": "low",
      "printed": "Z~",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "15D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PRIV",
      "active": "low",
      "printed": "PRIV~",
      "pins": [
        {
          "at": "5A.6",
          "confidence": "read"
        },
        {
          "at": "15D.13",
          "confidence": "read"
        },
        {
          "at": "11B.5",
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
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "7D.13",
          "confidence": "read"
        },
        {
          "at": "5B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PERR",
      "active": "low",
      "printed": "PERR~",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "7D.1",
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
          "at": "5D.13",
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
          "at": "5D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MOPC",
      "active": "high",
      "pins": [
        {
          "at": "1D.10",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "1B.9",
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
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "1B.10",
          "confidence": "read"
        },
        {
          "at": "5B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PFAIL",
      "active": "low",
      "printed": "PFAIL~",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "P.48",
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
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-1B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SI",
      "active": "low",
      "printed": "SI~",
      "pins": [
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "11C.12",
          "confidence": "read"
        },
        {
          "at": "11C.13",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        },
        {
          "at": "13A.2",
          "confidence": "read"
        },
        {
          "at": "1B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRAIIC",
      "active": "low",
      "printed": "TRAIIC~",
      "pins": [
        {
          "at": "13C.10",
          "confidence": "read"
        },
        {
          "at": "13C.4",
          "confidence": "read"
        },
        {
          "at": "13D.11",
          "confidence": "read"
        },
        {
          "at": "13D.3",
          "confidence": "read"
        },
        {
          "at": "17D.3",
          "confidence": "read"
        },
        {
          "at": "17D.11",
          "confidence": "read"
        },
        {
          "at": "15D.3",
          "confidence": "read"
        },
        {
          "at": "15D.11",
          "confidence": "read"
        },
        {
          "at": "7D.11",
          "confidence": "read"
        },
        {
          "at": "7D.3",
          "confidence": "read"
        },
        {
          "at": "5D.11",
          "confidence": "read"
        },
        {
          "at": "5D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID1",
      "active": "low",
      "printed": "ID1~",
      "pins": [
        {
          "at": "13D.9",
          "confidence": "read"
        },
        {
          "at": "11D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID2",
      "active": "low",
      "printed": "ID2~",
      "pins": [
        {
          "at": "13D.5",
          "confidence": "read"
        },
        {
          "at": "11D.12",
          "confidence": "read"
        },
        {
          "at": "19D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID3",
      "active": "low",
      "printed": "ID3~",
      "pins": [
        {
          "at": "17D.5",
          "confidence": "read"
        },
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "19D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID4",
      "active": "low",
      "printed": "ID4~",
      "pins": [
        {
          "at": "17D.9",
          "confidence": "read"
        },
        {
          "at": "11D.1",
          "confidence": "read"
        },
        {
          "at": "19D.6",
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
      "name": "ID5",
      "active": "low",
      "printed": "ID5~",
      "pins": [
        {
          "at": "15D.5",
          "confidence": "read"
        },
        {
          "at": "11D.2",
          "confidence": "read"
        },
        {
          "at": "9A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID6",
      "active": "low",
      "printed": "ID6~",
      "pins": [
        {
          "at": "15D.9",
          "confidence": "read"
        },
        {
          "at": "11D.3",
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
          "at": "19D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID7",
      "active": "low",
      "printed": "ID7~",
      "pins": [
        {
          "at": "7D.9",
          "confidence": "read"
        },
        {
          "at": "11D.4",
          "confidence": "read"
        },
        {
          "at": "19D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID8",
      "active": "low",
      "printed": "ID8~",
      "pins": [
        {
          "at": "7D.5",
          "confidence": "read"
        },
        {
          "at": "9D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID9",
      "active": "low",
      "printed": "ID9~",
      "pins": [
        {
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "9D.11",
          "confidence": "read"
        },
        {
          "at": "19D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID10",
      "active": "low",
      "printed": "ID10~",
      "pins": [
        {
          "at": "5D.5",
          "confidence": "read"
        },
        {
          "at": "9D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID5",
      "active": "high",
      "pins": [
        {
          "at": "9A.8",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        },
        {
          "at": "7A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID4",
      "active": "high",
      "pins": [
        {
          "at": "11C.3",
          "confidence": "read"
        },
        {
          "at": "11A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "9D.5",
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
          "at": "1C.7",
          "confidence": "read"
        },
        {
          "at": "1C.9",
          "confidence": "read"
        },
        {
          "at": "C-3A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-15A-1.2",
          "confidence": "read"
        },
        {
          "at": "19A.9",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_15",
      "active": "none",
      "pins": [
        {
          "at": "9D.15",
          "confidence": "read"
        },
        {
          "at": "11D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_14",
      "active": "none",
      "pins": [
        {
          "at": "9D.14",
          "confidence": "read"
        },
        {
          "at": "9C.12",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IIC3",
      "active": "high",
      "pins": [
        {
          "at": "9C.11",
          "confidence": "read"
        },
        {
          "at": "P.92",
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
          "at": "11C.4",
          "confidence": "read"
        },
        {
          "at": "11C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IIC2",
      "active": "high",
      "pins": [
        {
          "at": "11C.6",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_7",
      "active": "none",
      "pins": [
        {
          "at": "9D.7",
          "confidence": "read"
        },
        {
          "at": "9C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_7",
      "active": "none",
      "pins": [
        {
          "at": "11D.7",
          "confidence": "read"
        },
        {
          "at": "9C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IIC1",
      "active": "high",
      "pins": [
        {
          "at": "9C.6",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_9",
      "active": "none",
      "pins": [
        {
          "at": "11D.9",
          "confidence": "read"
        },
        {
          "at": "9C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_9",
      "active": "none",
      "pins": [
        {
          "at": "9D.9",
          "confidence": "read"
        },
        {
          "at": "9C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IIC0",
      "active": "high",
      "pins": [
        {
          "at": "9C.8",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_15",
      "active": "none",
      "pins": [
        {
          "at": "11D.15",
          "confidence": "read"
        },
        {
          "at": "11C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IINT",
      "active": "low",
      "printed": "IINT~",
      "pins": [
        {
          "at": "11C.8",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SI",
      "active": "high",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "3A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_2",
      "active": "none",
      "pins": [
        {
          "at": "3A.2",
          "confidence": "read"
        },
        {
          "at": "1B.12",
          "confidence": "read"
        },
        {
          "at": "1B.13",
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
        }
      ]
    },
    {
      "name": "T3",
      "active": "high",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "13A.13",
          "confidence": "read"
        },
        {
          "at": "5A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PILKL",
      "active": "high",
      "pins": [
        {
          "at": "13A.12",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB0",
      "active": "high",
      "pins": [
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "3D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ION",
      "active": "high",
      "pins": [
        {
          "at": "1D.7",
          "confidence": "read"
        },
        {
          "at": "3D.13",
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
          "at": "1D.6",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "1C.4",
          "confidence": "read"
        },
        {
          "at": "3D.9",
          "confidence": "read"
        },
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "11B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_8",
      "active": "none",
      "pins": [
        {
          "at": "5C.8",
          "confidence": "read"
        },
        {
          "at": "3D.10",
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
          "at": "1D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PON",
      "active": "high",
      "pins": [
        {
          "at": "1D.2",
          "confidence": "read"
        },
        {
          "at": "3D.2",
          "confidence": "read"
        },
        {
          "at": "3B.10",
          "confidence": "read"
        },
        {
          "at": "15B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PON",
      "active": "low",
      "printed": "PON~",
      "pins": [
        {
          "at": "1D.3",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "1C.6",
          "confidence": "read"
        },
        {
          "at": "3D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_6",
      "active": "none",
      "pins": [
        {
          "at": "5C.6",
          "confidence": "read"
        },
        {
          "at": "3D.5",
          "confidence": "read"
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
          "at": "1D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MOPC",
      "active": "low",
      "printed": "MOPC~",
      "pins": [
        {
          "at": "1D.11",
          "confidence": "read"
        },
        {
          "at": "13A.4",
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
          "at": "1D.9",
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
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "1C.1",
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
          "at": "1C.3",
          "confidence": "read"
        },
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
      "name": "IB14",
      "active": "low",
      "printed": "IB14~",
      "pins": [
        {
          "at": "1C.5",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "QCY3",
      "active": "low",
      "printed": "QCY3~",
      "pins": [
        {
          "at": "13B.9",
          "confidence": "read"
        },
        {
          "at": "1C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PGSE",
      "active": "low",
      "printed": "PGSE~",
      "pins": [
        {
          "at": "17C.11",
          "confidence": "read"
        },
        {
          "at": "13B.3",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "1C.15",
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
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "7A.15",
          "confidence": "read"
        },
        {
          "at": "3A.3",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_4",
      "active": "none",
      "pins": [
        {
          "at": "3A.4",
          "confidence": "read"
        },
        {
          "at": "R-3A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_13",
      "active": "none",
      "pins": [
        {
          "at": "R-3A-1.2",
          "confidence": "read"
        },
        {
          "at": "3A.13",
          "confidence": "read"
        },
        {
          "at": "C-3A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_12",
      "active": "none",
      "pins": [
        {
          "at": "3A.12",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DIFF",
      "active": "low",
      "printed": "DIFF~",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "9A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_12",
      "active": "none",
      "pins": [
        {
          "at": "9A.12",
          "confidence": "read"
        },
        {
          "at": "7A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CDIFF",
      "active": "high",
      "pins": [
        {
          "at": "7A.12",
          "confidence": "read"
        },
        {
          "at": "7A.14",
          "confidence": "read"
        },
        {
          "at": "11A.2",
          "confidence": "read"
        },
        {
          "at": "11A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CID5",
      "active": "high",
      "pins": [
        {
          "at": "7A.9",
          "confidence": "read"
        },
        {
          "at": "11A.9",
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
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "9A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_2",
      "active": "none",
      "pins": [
        {
          "at": "9A.2",
          "confidence": "read"
        },
        {
          "at": "7A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "COINC",
      "active": "low",
      "printed": "COINC~",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "9A.11",
          "confidence": "read"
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
          "at": "7A.2",
          "confidence": "read"
        },
        {
          "at": "9A.3",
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
          "at": "9A.4",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_7",
      "active": "none",
      "pins": [
        {
          "at": "7A.7",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "read"
        },
        {
          "at": "9A.5",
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
          "at": "9A.6",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL1",
      "active": "high",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "13A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL2",
      "active": "high",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL3",
      "active": "high",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "13A.9",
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
          "at": "13A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE14",
      "active": "high",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "13A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IIE",
      "active": "low",
      "printed": "IIE~",
      "pins": [
        {
          "at": "13A.6",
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
          "at": "5B.5",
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
          "at": "11A.5",
          "confidence": "read"
        },
        {
          "at": "11A.11",
          "confidence": "read"
        },
        {
          "at": "11A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_8",
      "active": "none",
      "pins": [
        {
          "at": "19D.8",
          "confidence": "read"
        },
        {
          "at": "11A.1",
          "confidence": "read"
        },
        {
          "at": "11A.13",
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
          "at": "11B.1",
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
          "at": "11B.3",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "11B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PRIVINT",
      "active": "low",
      "printed": "PRIVINT~",
      "pins": [
        {
          "at": "11B.6",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "P.29",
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
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "7B.3",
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
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "3B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_8",
      "active": "none",
      "pins": [
        {
          "at": "3B.8",
          "confidence": "read"
        },
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "5A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_13",
      "active": "none",
      "pins": [
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "7B.8",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRIO",
      "active": "low",
      "printed": "TRIO~",
      "pins": [
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "P.58",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_1",
      "active": "none",
      "pins": [
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "5A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PJMP",
      "active": "high",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "5A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_4",
      "active": "none",
      "pins": [
        {
          "at": "5B.4",
          "confidence": "read"
        },
        {
          "at": "3B.12",
          "confidence": "read"
        },
        {
          "at": "3B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_11",
      "active": "none",
      "pins": [
        {
          "at": "3B.11",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_13",
      "active": "none",
      "pins": [
        {
          "at": "5B.13",
          "confidence": "read"
        },
        {
          "at": "1B.2",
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
          "at": "5B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_1",
      "active": "none",
      "pins": [
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "1B.1",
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
          "at": "1A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MORE",
      "active": "high",
      "pins": [
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "1A.1",
          "confidence": "read"
        },
        {
          "at": "R-1A-1.1",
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
          "at": "1A.3",
          "confidence": "read"
        },
        {
          "at": "P.41",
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
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "19A.1",
          "confidence": "read"
        },
        {
          "at": "15A.9",
          "confidence": "read"
        },
        {
          "at": "15A.10",
          "confidence": "read"
        },
        {
          "at": "17A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_14",
      "active": "none",
      "pins": [
        {
          "at": "19A.14",
          "confidence": "read"
        },
        {
          "at": "C-19A-1.1",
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
      "name": "STARTP",
      "active": "low",
      "printed": "STARTP~",
      "pins": [
        {
          "at": "19A.4",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "19A.10",
          "confidence": "read"
        },
        {
          "at": "11B.9",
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
          "at": "17A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17A_4",
      "active": "none",
      "pins": [
        {
          "at": "17A.4",
          "confidence": "read"
        },
        {
          "at": "15A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_8",
      "active": "none",
      "pins": [
        {
          "at": "15A.8",
          "confidence": "read"
        },
        {
          "at": "R-15A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_13",
      "active": "none",
      "pins": [
        {
          "at": "R-15A-1.2",
          "confidence": "read"
        },
        {
          "at": "15A.13",
          "confidence": "read"
        },
        {
          "at": "C-15A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PSTR",
      "active": "low",
      "printed": "PSTR~",
      "pins": [
        {
          "at": "15A.11",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "17A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_6",
      "active": "none",
      "pins": [
        {
          "at": "19A.6",
          "confidence": "read"
        },
        {
          "at": "C-19A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_7",
      "active": "none",
      "pins": [
        {
          "at": "19A.7",
          "confidence": "read"
        },
        {
          "at": "C-19A-2.2",
          "confidence": "read"
        },
        {
          "at": "R-19A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OK",
      "active": "high",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "R-19C-1.1",
          "confidence": "read"
        },
        {
          "at": "19C.12",
          "confidence": "read"
        },
        {
          "at": "19C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OK",
      "active": "low",
      "printed": "OK~",
      "pins": [
        {
          "at": "19C.11",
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
          "at": "5B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHPS",
      "active": "high",
      "pins": [
        {
          "at": "17A.1",
          "confidence": "read"
        },
        {
          "at": "5A.10",
          "confidence": "read"
        },
        {
          "at": "15B.10",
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
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "17A.9",
          "confidence": "read"
        },
        {
          "at": "17C.13",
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
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "17A.8",
          "confidence": "read"
        },
        {
          "at": "17C.10",
          "confidence": "read"
        },
        {
          "at": "17C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRRPCR",
      "active": "high",
      "pins": [
        {
          "at": "17A.10",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "3B.1",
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
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "3B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_3",
      "active": "none",
      "pins": [
        {
          "at": "3B.3",
          "confidence": "read"
        },
        {
          "at": "5A.1",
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
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "5B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_10",
      "active": "none",
      "pins": [
        {
          "at": "5B.10",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WPCR",
      "active": "low",
      "printed": "WPCR~",
      "pins": [
        {
          "at": "5A.8",
          "confidence": "read"
        },
        {
          "at": "P.65",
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
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "17A.11",
          "confidence": "read"
        },
        {
          "at": "17A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHADOW",
      "active": "high",
      "pins": [
        {
          "at": "17A.13",
          "confidence": "read"
        },
        {
          "at": "17A.2",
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
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        },
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        },
        {
          "at": "17C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_5",
      "active": "none",
      "pins": [
        {
          "at": "13B.5",
          "confidence": "read"
        },
        {
          "at": "11B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PGSKL",
      "active": "high",
      "pins": [
        {
          "at": "11B.8",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "13B.11",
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
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "17C.9",
          "confidence": "read"
        },
        {
          "at": "19C.5",
          "confidence": "read"
        },
        {
          "at": "19C.10",
          "confidence": "read"
        },
        {
          "at": "15B.4",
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
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "17C.5",
          "confidence": "read"
        },
        {
          "at": "15B.5",
          "confidence": "read"
        },
        {
          "at": "13C.11",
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
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "19C.4",
          "confidence": "read"
        },
        {
          "at": "15B.1",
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
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "19C.9",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IS1",
      "active": "high",
      "pins": [
        {
          "at": "19C.6",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IS0",
      "active": "high",
      "pins": [
        {
          "at": "19C.8",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_6",
      "active": "none",
      "pins": [
        {
          "at": "15B.6",
          "confidence": "read"
        },
        {
          "at": "19C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_1",
      "active": "none",
      "pins": [
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "19C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INTRD",
      "active": "low",
      "printed": "INTRD~",
      "pins": [
        {
          "at": "19C.3",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_13",
      "active": "none",
      "pins": [
        {
          "at": "13C.13",
          "confidence": "read"
        },
        {
          "at": "13C.8",
          "confidence": "read"
        },
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "13C.6",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1058",
    "partNumber": "322139",
    "title": "Interrupt Control",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Interrupt controller.",
    "printVersion": "III",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "II",
        "eco": "_"
      },
      {
        "print": "III",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322139.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322139.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322139.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322139.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322139.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322139.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322139.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322139.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322139.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322139.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322139.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322139.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1058-interrupt-control-files/sources/2A58-p72.png",
      "title": "2A58 INTERRUPT CONTROL (book page 72)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 72,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "INTERRUPT CONTROL",
      "source": 1,
      "sheetNumber": "2A58"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1524,
      "y": 1022,
      "width": 96,
      "height": 182,
      "kind": "chip",
      "ref": "17D",
      "by": "tool",
      "score": 0.31
    },
    {
      "source": 1,
      "x": 1524,
      "y": 756,
      "width": 96,
      "height": 184,
      "kind": "chip",
      "ref": "17D",
      "by": "tool",
      "score": 0.403
    },
    {
      "source": 1,
      "x": 359,
      "y": 229,
      "width": 94,
      "height": 362,
      "kind": "chip",
      "ref": "15C",
      "by": "tool",
      "score": 0.755
    },
    {
      "source": 1,
      "x": 360,
      "y": 732,
      "width": 94,
      "height": 361,
      "kind": "chip",
      "ref": "7C",
      "by": "tool",
      "score": 0.777
    },
    {
      "source": 1,
      "x": 2629,
      "y": 900,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0.636
    },
    {
      "source": 1,
      "x": 2866,
      "y": 219,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.871
    },
    {
      "source": 1,
      "x": 689,
      "y": 1261,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "ref": "19A",
      "by": "tool",
      "score": 0.418
    },
    {
      "source": 1,
      "x": 362,
      "y": 1263,
      "width": 94,
      "height": 181,
      "kind": "chip",
      "ref": "19A",
      "by": "tool",
      "score": 0.369
    },
    {
      "source": 1,
      "x": 1406,
      "y": 2143,
      "width": 95,
      "height": 189,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0.561
    },
    {
      "source": 1,
      "x": 2007,
      "y": 2082,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 3047,
      "y": 898,
      "width": 92,
      "height": 330,
      "kind": "chip",
      "ref": "1C",
      "by": "tool",
      "score": 0.508
    },
    {
      "source": 1,
      "x": 2242,
      "y": 488,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0.381
    },
    {
      "source": 1,
      "x": 2242,
      "y": 221,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2450,
      "y": 974,
      "width": 65,
      "height": 126,
      "kind": "gate",
      "ref": "3D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.431
    },
    {
      "source": 1,
      "x": 2450,
      "y": 812,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "ref": "3D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.542
    },
    {
      "source": 1,
      "x": 1224,
      "y": 1493,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "ref": "5A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.569
    },
    {
      "source": 1,
      "x": 957,
      "y": 2102,
      "width": 63,
      "height": 125,
      "kind": "gate",
      "ref": "5A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.328
    },
    {
      "source": 1,
      "x": 660,
      "y": 2013,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "3B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.52
    },
    {
      "source": 1,
      "x": 955,
      "y": 1508,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "ref": "3B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.375
    },
    {
      "source": 1,
      "x": 925,
      "y": 1761,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "3B",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.539
    },
    {
      "source": 1,
      "x": 926,
      "y": 1865,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "ref": "3B",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.453
    },
    {
      "source": 1,
      "x": 2124,
      "y": 666,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "1B",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.418
    },
    {
      "source": 1,
      "x": 2005,
      "y": 1343,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "1B",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.433
    },
    {
      "source": 1,
      "x": 1224,
      "y": 1819,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "1B",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.356
    },
    {
      "source": 1,
      "x": 2095,
      "y": 343,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "1B",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.418
    },
    {
      "source": 1,
      "x": 2212,
      "y": 1745,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "11B",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.404
    },
    {
      "source": 1,
      "x": 2095,
      "y": 1652,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "11B",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.392
    },
    {
      "source": 1,
      "x": 2216,
      "y": 2096,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "ref": "11B",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.379
    },
    {
      "source": 1,
      "x": 2541,
      "y": 1282,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "17C",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.349
    },
    {
      "source": 1,
      "x": 2541,
      "y": 1371,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "17C",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.42
    },
    {
      "source": 1,
      "x": 1857,
      "y": 2141,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "ref": "17C",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.309
    },
    {
      "source": 1,
      "x": 388,
      "y": 1540,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "15A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.313
    },
    {
      "source": 1,
      "x": 1676,
      "y": 1668,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "15A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.385
    },
    {
      "source": 1,
      "x": 602,
      "y": 1524,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "15A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.382
    },
    {
      "source": 1,
      "x": 2272,
      "y": 1049,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "5C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.31
    },
    {
      "source": 1,
      "x": 2272,
      "y": 886,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "5C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.376
    },
    {
      "source": 1,
      "x": 2583,
      "y": 2318,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "5C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.713
    },
    {
      "source": 1,
      "x": 1014,
      "y": 225,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "9C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.301
    },
    {
      "source": 1,
      "x": 1013,
      "y": 715,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "9C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.555
    },
    {
      "source": 1,
      "x": 1014,
      "y": 803,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "9C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.641
    },
    {
      "source": 1,
      "x": 2583,
      "y": 2231,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "ref": "9C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.356
    },
    {
      "source": 1,
      "x": 3105,
      "y": 1369,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "19C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.3
    },
    {
      "source": 1,
      "x": 3106,
      "y": 1456,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "19C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 421,
      "y": 1689,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "19C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.317
    },
    {
      "source": 1,
      "x": 3106,
      "y": 1603,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "19C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.566
    },
    {
      "source": 1,
      "x": 2957,
      "y": 1559,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "ref": "15B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.432
    },
    {
      "source": 1,
      "x": 570,
      "y": 1674,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "ref": "15B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.366
    },
    {
      "source": 1,
      "x": 3106,
      "y": 1782,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "13C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.412
    },
    {
      "source": 1,
      "x": 3107,
      "y": 1869,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "13C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.706
    },
    {
      "source": 1,
      "x": 2957,
      "y": 1723,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "13C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.52
    },
    {
      "source": 1,
      "x": 2958,
      "y": 1827,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "13C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.433
    },
    {
      "source": 1,
      "x": 513,
      "y": 1435,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "17A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.364
    },
    {
      "source": 1,
      "x": 422,
      "y": 1911,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "17A",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.333
    },
    {
      "source": 1,
      "x": 659,
      "y": 2239,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "17A",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.431
    },
    {
      "source": 1,
      "x": 1406,
      "y": 1997,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "17A",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.58
    },
    {
      "source": 1,
      "x": 1075,
      "y": 1584,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "7B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.369
    },
    {
      "source": 1,
      "x": 1223,
      "y": 1374,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "7B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.499
    },
    {
      "source": 1,
      "x": 1104,
      "y": 1391,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "7B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.685
    },
    {
      "source": 1,
      "x": 1676,
      "y": 1403,
      "width": 34,
      "height": 243,
      "kind": "gate",
      "ref": "19D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.573
    },
    {
      "source": 1,
      "x": 659,
      "y": 2149,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "5B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.426
    },
    {
      "source": 1,
      "x": 1076,
      "y": 1909,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "5B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.335
    },
    {
      "source": 1,
      "x": 1075,
      "y": 1805,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "5B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.533
    },
    {
      "source": 1,
      "x": 729,
      "y": 1821,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "5B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.486
    },
    {
      "source": 1,
      "x": 1405,
      "y": 1833,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "1A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.461
    },
    {
      "source": 1,
      "x": 1675,
      "y": 1300,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "11C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.339
    },
    {
      "source": 1,
      "x": 1013,
      "y": 625,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "11C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.547
    },
    {
      "source": 1,
      "x": 895,
      "y": 921,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "11C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.715
    },
    {
      "source": 1,
      "x": 2154,
      "y": 1269,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "11C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.487
    },
    {
      "source": 1,
      "x": 1404,
      "y": 1669,
      "width": 35,
      "height": 95,
      "kind": "gate",
      "ref": "13A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.325
    },
    {
      "source": 1,
      "x": 1556,
      "y": 1669,
      "width": 34,
      "height": 97,
      "kind": "gate",
      "ref": "13A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.375
    },
    {
      "source": 1,
      "x": 2154,
      "y": 1415,
      "width": 35,
      "height": 96,
      "kind": "gate",
      "ref": "13A",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3074,
      "y": 411,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "9A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.57
    },
    {
      "source": 1,
      "x": 2063,
      "y": 103,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "9A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.544
    },
    {
      "source": 1,
      "x": 2718,
      "y": 428,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "9A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.583
    },
    {
      "source": 1,
      "x": 2717,
      "y": 251,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "9A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.653
    },
    {
      "source": 1,
      "x": 3074,
      "y": 500,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "9A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 2717,
      "y": 516,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "9A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.639
    },
    {
      "source": 1,
      "x": 1883,
      "y": 1359,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "3A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.572
    },
    {
      "source": 1,
      "x": 2629,
      "y": 665,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "3A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.64
    },
    {
      "source": 1,
      "x": 2807,
      "y": 665,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "3A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.513
    },
    {
      "source": 1,
      "x": 1524,
      "y": 223,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "13D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1523,
      "y": 491,
      "width": 97,
      "height": 184,
      "kind": "chip",
      "ref": "13D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1885,
      "y": 222,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1885,
      "y": 489,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1885,
      "y": 755,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "7D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1885,
      "y": 1021,
      "width": 94,
      "height": 181,
      "kind": "chip",
      "ref": "7D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1917,
      "y": 1505,
      "width": 63,
      "height": 331,
      "kind": "gate",
      "ref": "11A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 806,
      "y": 225,
      "width": 93,
      "height": 275,
      "kind": "chip",
      "ref": "9D",
      "by": "tool",
      "score": 0.756
    },
    {
      "source": 1,
      "x": 806,
      "y": 581,
      "width": 93,
      "height": 273,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0.715
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 72,
        "sheetNumber": "2A58",
        "revision": "1058/III",
        "title": "INTERRUPT CONTROL",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322139-1.jpg",
        "catalogueFile": "322139/322139-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322139-2.jpg",
        "catalogueFile": "322139/322139-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322139-3.jpg",
        "catalogueFile": "322139/322139-Component Side - PCB Version III old.jpg",
        "side": "component",
        "version": "III",
        "variant": "old",
        "caption": "Component side, PCB version III, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322139-4.jpg",
        "catalogueFile": "322139/322139-Solder Side - PCB Version III old.jpg",
        "side": "solder",
        "version": "III",
        "variant": "old",
        "caption": "Solder side, PCB version III, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322139-5.jpg",
        "catalogueFile": "322139/322139-Component Side - PCB Version III new.jpg",
        "side": "component",
        "version": "III",
        "variant": "new",
        "caption": "Component side, PCB version III, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322139-6.jpg",
        "catalogueFile": "322139/322139-Solder Side - PCB Version III new.jpg",
        "side": "solder",
        "version": "III",
        "variant": "new",
        "caption": "Solder side, PCB version III, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322139.html",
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
      "x": 1524,
      "y": 1022,
      "width": 96,
      "height": 182,
      "kind": "chip",
      "code": "17D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 1524,
        "y": 742,
        "width": 91,
        "height": 478
      }
    },
    {
      "source": 1,
      "x": 1524,
      "y": 756,
      "width": 96,
      "height": 184,
      "kind": "chip",
      "code": "17D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 1524,
        "y": 487,
        "width": 91,
        "height": 460
      }
    },
    {
      "source": 1,
      "x": 359,
      "y": 229,
      "width": 94,
      "height": 362,
      "kind": "chip",
      "code": "15C",
      "type": "74174",
      "readBy": "a person, 2026-12-24",
      "score": 0.755,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74174 written in the box",
      "found": {
        "x": 363,
        "y": 199,
        "width": 87,
        "height": 438
      }
    },
    {
      "source": 1,
      "x": 360,
      "y": 732,
      "width": 94,
      "height": 361,
      "kind": "chip",
      "code": "7C",
      "type": "74174",
      "readBy": "a person, 2026-12-24",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74174 written in the box",
      "found": {
        "x": 362,
        "y": 710,
        "width": 88,
        "height": 408
      }
    },
    {
      "source": 1,
      "x": 806,
      "y": 225,
      "width": 93,
      "height": 275,
      "kind": "chip",
      "code": "9D",
      "readBy": "a person, 2026-12-24",
      "score": 0.756,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "9318 written in the box; the catalogue has no 9318 file, type left empty",
      "found": {
        "x": 807,
        "y": 168,
        "width": 92,
        "height": 365
      }
    },
    {
      "source": 1,
      "x": 2629,
      "y": 900,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "code": "1D",
      "type": "74175",
      "score": 0.636,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74175 written in the box",
      "found": {
        "x": 2637,
        "y": 862,
        "width": 82,
        "height": 407
      }
    },
    {
      "source": 1,
      "x": 2866,
      "y": 219,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "code": "7A",
      "type": "74157",
      "score": 0.871,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written in the box",
      "found": {
        "x": 2872,
        "y": 219,
        "width": 84,
        "height": 383
      }
    },
    {
      "source": 1,
      "x": 689,
      "y": 1261,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "code": "19A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.418,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a one-shot with its resistor and capacitor, no type in the box; type from the parts list (1 pk 74123)",
      "found": {
        "x": 694,
        "y": 1217,
        "width": 88,
        "height": 290
      }
    },
    {
      "source": 1,
      "x": 1406,
      "y": 2143,
      "width": 95,
      "height": 189,
      "kind": "chip",
      "code": "13B",
      "type": "7474",
      "score": 0.561,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 1408,
        "y": 2100,
        "width": 91,
        "height": 276
      }
    },
    {
      "source": 1,
      "x": 3047,
      "y": 898,
      "width": 92,
      "height": 330,
      "kind": "chip",
      "code": "1C",
      "type": "8831",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8831 written in the box",
      "found": {
        "x": 3046,
        "y": 947,
        "width": 88,
        "height": 279
      }
    },
    {
      "source": 1,
      "x": 2242,
      "y": 488,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "5D",
      "type": "7474",
      "score": 0.381,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 2241,
        "y": 456,
        "width": 97,
        "height": 252
      }
    },
    {
      "source": 1,
      "x": 1914,
      "y": 1510,
      "width": 70,
      "height": 335,
      "kind": "chip",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the and-or-invert 11A found as a chip; it has its own gate box"
    },
    {
      "source": 1,
      "x": 362,
      "y": 1263,
      "width": 94,
      "height": 181,
      "kind": "chip",
      "code": "19A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.369,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a one-shot with its resistor and capacitor, no type in the box; type from the parts list (1 pk 74123)",
      "found": {
        "x": 367,
        "y": 1238,
        "width": 88,
        "height": 256
      }
    },
    {
      "source": 1,
      "x": 806,
      "y": 581,
      "width": 93,
      "height": 273,
      "kind": "chip",
      "code": "11D",
      "score": 0.715,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "9318 written in the box; the catalogue has no 9318 file, type left empty",
      "found": {
        "x": 810,
        "y": 583,
        "width": 80,
        "height": 270
      }
    },
    {
      "source": 1,
      "x": 2007,
      "y": 2082,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "13B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 2010,
        "y": 2093,
        "width": 88,
        "height": 178
      }
    },
    {
      "source": 1,
      "x": 1893,
      "y": 1036,
      "width": 82,
      "height": 188,
      "kind": "gate",
      "gate": "other",
      "code": "7D",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 7D found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 1891,
      "y": 773,
      "width": 85,
      "height": 178,
      "kind": "gate",
      "gate": "other",
      "code": "7D",
      "score": 0.424,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 7D found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 2450,
      "y": 974,
      "width": 65,
      "height": 126,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "3D",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with two two-input AND parts; type from the parts list (2 pk 7450)",
      "found": {
        "x": 2448,
        "y": 975,
        "width": 52,
        "height": 132
      }
    },
    {
      "source": 1,
      "x": 2450,
      "y": 812,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "3D",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.542,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with two two-input AND parts; type from the parts list (2 pk 7450)",
      "found": {
        "x": 2450,
        "y": 821,
        "width": 48,
        "height": 113
      }
    },
    {
      "source": 1,
      "x": 1224,
      "y": 1493,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5A",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.569,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with two two-input AND parts; type from the parts list (2 pk 7450)",
      "found": {
        "x": 1223,
        "y": 1501,
        "width": 46,
        "height": 112
      }
    },
    {
      "source": 1,
      "x": 660,
      "y": 2013,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "3B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.52,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 661,
        "y": 2008,
        "width": 65,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 2124,
      "y": 666,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "1B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.418,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2125,
        "y": 665,
        "width": 66,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2212,
      "y": 1745,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "11B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.404,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2214,
        "y": 1743,
        "width": 64,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2541,
      "y": 1282,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "17C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.349,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2542,
        "y": 1285,
        "width": 63,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 388,
      "y": 1540,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 368,
        "y": 1512,
        "width": 61,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2541,
      "y": 1371,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "17C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2543,
        "y": 1370,
        "width": 62,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2095,
      "y": 1652,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "11B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.392,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2099,
        "y": 1649,
        "width": 62,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 957,
      "y": 2102,
      "width": 63,
      "height": 125,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5A",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with two two-input AND parts; type from the parts list (2 pk 7450)",
      "found": {
        "x": 956,
        "y": 2123,
        "width": 44,
        "height": 93
      }
    },
    {
      "source": 1,
      "x": 2005,
      "y": 1343,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "1B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.433,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2006,
        "y": 1344,
        "width": 63,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1224,
      "y": 1819,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "1B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 1228,
        "y": 1818,
        "width": 60,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2216,
      "y": 2096,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "11B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.379,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2220,
        "y": 2095,
        "width": 60,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2272,
      "y": 1049,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2253,
        "y": 1037,
        "width": 50,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 1014,
      "y": 225,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 991,
        "y": 216,
        "width": 54,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1857,
      "y": 2141,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "17C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 1860,
        "y": 2144,
        "width": 60,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1676,
      "y": 1668,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.385,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1662,
        "y": 1638,
        "width": 51,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 955,
      "y": 1508,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "3B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.375,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 954,
        "y": 1518,
        "width": 64,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 925,
      "y": 1761,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "3B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.539,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 928,
        "y": 1764,
        "width": 58,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 3105,
      "y": 1369,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.3,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 3080,
        "y": 1356,
        "width": 51,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2957,
      "y": 1559,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "gate": "nand",
      "code": "15B",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.432,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list",
      "found": {
        "x": 2956,
        "y": 1575,
        "width": 37,
        "height": 88
      }
    },
    {
      "source": 1,
      "x": 3106,
      "y": 1782,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "13C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.412,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 3090,
        "y": 1774,
        "width": 50,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 513,
      "y": 1435,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "17A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 495,
        "y": 1424,
        "width": 46,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1075,
      "y": 1584,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "7B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.369,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1056,
        "y": 1576,
        "width": 52,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 422,
      "y": 1911,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "17A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 405,
        "y": 1907,
        "width": 50,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1676,
      "y": 1403,
      "width": 34,
      "height": 243,
      "kind": "gate",
      "gate": "nand",
      "code": "19D",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.573,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input NAND gate; type from the parts list",
      "found": {
        "x": 1677,
        "y": 1478,
        "width": 33,
        "height": 90
      }
    },
    {
      "source": 1,
      "x": 926,
      "y": 1865,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "3B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.453,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 949,
        "y": 1869,
        "width": 51,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 659,
      "y": 2239,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "17A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 644,
        "y": 2230,
        "width": 45,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 659,
      "y": 2149,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "5B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 644,
        "y": 2142,
        "width": 45,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 3106,
      "y": 1456,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 3103,
        "y": 1468,
        "width": 45,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1405,
      "y": 1833,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "type": "7403",
      "readBy": "a person, 2026-12-24",
      "score": 0.461,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with the double line of an open collector output; type from the parts list (1 pk 7403)",
      "found": {
        "x": 1402,
        "y": 1832,
        "width": 40,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1004,
      "y": 599,
      "width": 43,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "type": "8831",
      "readBy": "carried from chip box 10 at 1C, settled by a person",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "second box on gate 11C with its pin numbers; the gate has its own box"
    },
    {
      "source": 1,
      "x": 1675,
      "y": 1300,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1666,
        "y": 1276,
        "width": 43,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1013,
      "y": 625,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.547,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1013,
        "y": 630,
        "width": 41,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 982,
      "y": 2126,
      "width": 40,
      "height": 64,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5A",
      "score": 0.507,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of the and-or-invert 5A; it has its own box"
    },
    {
      "source": 1,
      "x": 1076,
      "y": 1909,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "5B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.335,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1062,
        "y": 1903,
        "width": 41,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1404,
      "y": 1669,
      "width": 35,
      "height": 95,
      "kind": "gate",
      "gate": "nand",
      "code": "13A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list",
      "found": {
        "x": 1399,
        "y": 1699,
        "width": 46,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 421,
      "y": 1689,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 420,
        "y": 1700,
        "width": 43,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 570,
      "y": 1674,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "15B",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list",
      "found": {
        "x": 568,
        "y": 1697,
        "width": 36,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 602,
      "y": 1524,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.382,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 592,
        "y": 1503,
        "width": 45,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 3074,
      "y": 411,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.57,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 3076,
        "y": 410,
        "width": 38,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1556,
      "y": 1669,
      "width": 34,
      "height": 97,
      "kind": "gate",
      "gate": "nand",
      "code": "13A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.375,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list",
      "found": {
        "x": 1555,
        "y": 1692,
        "width": 39,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 3098,
      "y": 1580,
      "width": 41,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "second box on gate 19C with its pin number; the gate has its own box"
    },
    {
      "source": 1,
      "x": 1075,
      "y": 1805,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "5B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1076,
        "y": 1802,
        "width": 35,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 3107,
      "y": 1869,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "13C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.706,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 3108,
        "y": 1869,
        "width": 34,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 895,
      "y": 921,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.715,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 894,
        "y": 930,
        "width": 39,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2272,
      "y": 886,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.376,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2268,
        "y": 869,
        "width": 37,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2095,
      "y": 343,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "1B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.418,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2096,
        "y": 349,
        "width": 44,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1883,
      "y": 1359,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.572,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1886,
        "y": 1359,
        "width": 34,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1223,
      "y": 1374,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "7B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1224,
        "y": 1379,
        "width": 35,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2063,
      "y": 103,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.544,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2066,
        "y": 106,
        "width": 33,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2718,
      "y": 428,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2720,
        "y": 431,
        "width": 37,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2583,
      "y": 2318,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.713,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2585,
        "y": 2319,
        "width": 33,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2717,
      "y": 251,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.653,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2720,
        "y": 255,
        "width": 37,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1013,
      "y": 715,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.555,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1015,
        "y": 723,
        "width": 37,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 3074,
      "y": 500,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 3076,
        "y": 503,
        "width": 36,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2629,
      "y": 665,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.64,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2632,
        "y": 670,
        "width": 36,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1014,
      "y": 803,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.641,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1015,
        "y": 810,
        "width": 35,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1406,
      "y": 1997,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "17A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1409,
        "y": 1998,
        "width": 31,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2807,
      "y": 665,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.513,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2809,
        "y": 668,
        "width": 36,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2957,
      "y": 1723,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "13C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.52,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2959,
        "y": 1723,
        "width": 31,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 952,
      "y": 2089,
      "width": 36,
      "height": 52,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "score": 0.3,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of the and-or-invert 5A with a pin number; it has its own box"
    },
    {
      "source": 1,
      "x": 2154,
      "y": 1269,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.487,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2155,
        "y": 1268,
        "width": 30,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2958,
      "y": 1827,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "13C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.433,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2961,
        "y": 1829,
        "width": 32,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2717,
      "y": 516,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2721,
        "y": 522,
        "width": 33,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1104,
      "y": 1391,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "7B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.685,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1108,
        "y": 1392,
        "width": 29,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 729,
      "y": 1821,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "5B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.486,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 732,
        "y": 1823,
        "width": 29,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2583,
      "y": 2231,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2584,
        "y": 2236,
        "width": 34,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 3106,
      "y": 1603,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.566,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 3107,
        "y": 1618,
        "width": 36,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1524,
      "y": 223,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "13D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 1523,
      "y": 491,
      "width": 97,
      "height": 184,
      "kind": "chip",
      "code": "13D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 1885,
      "y": 222,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "15D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 1885,
      "y": 489,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "15D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 1885,
      "y": 755,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "7D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 1885,
      "y": 1021,
      "width": 94,
      "height": 181,
      "kind": "chip",
      "code": "7D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 2242,
      "y": 221,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "code": "5D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 2154,
      "y": 1415,
      "width": 35,
      "height": 96,
      "kind": "gate",
      "code": "13A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list"
    },
    {
      "source": 1,
      "x": 1917,
      "y": 1505,
      "width": 63,
      "height": 331,
      "kind": "gate",
      "code": "11A",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: and-or-invert; AND-OR-INVERT; type from the parts list (1 pk 74S64)"
    }
  ]
}
