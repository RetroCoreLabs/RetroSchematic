{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 10,
    "modified": "2027-01-02T01:17:18Z"
  },
  "sheet": {
    "id": "2A92",
    "title": "BUFFERED DMA REGISTER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 103
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Each MDB line from its circle has a dot with a short bracket to a name flag (a diamond) and goes on to the 74298 pin. The 8551 outputs carry the same names at name flags, and the 74191 inputs carry the names as text: joined by name.\nsheet 1: S8 to S15 also go to the circles 34 to 41, each from a dot on the output wire of 8B and 10B.\nsheet 1: 12E prints GND:8 +5V:16 and FAIRCHILD 3341 in the box. The second output of 12D and 14D looks like 11 in the scan; the same place on 16D and 18D reads 13, and pin 11 is the clock (CLB~) at the bottom of each box: written 13.\nsheet 1: SEL2 with level digit 1 is printed at pin 1 of 8A, on a wire that only goes on to a 1K resistor. Pin 1 of 10A goes to circle 7; that wire has a name flag (a diamond) with NO name printed, and no name at the circle. Circle 6 has SEL1 printed and the same flag. OPEN: whether circle 7 is SEL2 is not printed, so the two are kept apart.\nsheet 1: 2A pin 3 comes from a half-erased circle at the top edge of the page; no number and no name can be read. Its output pin 4 is PL (name flag). The PL wire down to 4B pin 8 crosses the SL wire with no dot: not joined.\nsheet 1: 12B: the four outputs 3, 2, 6, 7 are short stubs with their numbers and no wire on. The other seven 74191 have no output stubs drawn. Pin 13 of 18B and of 18C is not drawn.\nsheet 1: Under each 74191 the wire of pin 5 (to H) crosses the wire of pin 4, and the long wire from pin 13 of the chip above crosses it too. The crossings show only a thickening as wide as the line; the real joints on the page are clear round dots. Read as NOT joined. The same for the M2 and R2 output wires where the pin 13 wire passes.\nsheet 1: H: a 1K resistor from a bare supply bar (no text) down to a name flag H. H is printed at pin 5 of all eight 74191, pin 13 and pin 1 of 8D, pin 10 of 6E, and under 4E.\nsheet 1: M2 with level digit 1 is the output of 16B pin 12. The name at circle 5 is M2 with a level digit half under the circle; it is curved like a 0 and is written M2~, which keeps it apart from M2.\nsheet 1: 8551: pins 9 and 10 of each are joined and go to a ground arrow; pin 15 of all four is on one rail that ends in ground arrows at 12A and under 18A.\nsheet 1: 12C pin 12 goes by a wire to 8C pin 10; no name is printed on it (the three others are R1, R2, R3).\nsheet 1: 2B: six inverter symbols. Read clearly: 1>2 and 3>4 (DEN chain), 9>8 (BRBUSY), 5>6 (DCS). At the MR inverter the input reads 11 and the output is too faint; at the RQCZ inverter the output reads 12 and the input is 11 or 13. With the two pairs left on the chip that gives 11>10 at MR and 13>12 at RQCZ. Pins 10 and 13 are on the inferred line.\nsheet 1: The name at circle 31 is cut by the frame line of the page and cannot be read (four or five letters, level digit 0). The net is left without a name.\nsheet 1: 2A pin 12 and 2A pin 8 are wired together (a dot) with one 1K resistor to a bare supply bar, and go to 6C pin 5. 2C pin 5 is a short stub with its number and no wire.\nsheet 1: Printed under FULL~: \"(either fifo full)\"; under EMPTY~: \"(either fifo empty)\" (small hand text, partly unclear).\nsheet 1: 6E pin 4 (bottom of the second 6E box, the one with 7474 printed): its wire carries the name DRY, but the level digit lies on the frame line of the page and cannot be read (DRY or DRY~). Left open.\nsheet 1: 4E prints only 123 in the box (the list has 1 pk 74123). Pin 2 is RB~, pin 1 comes from 6E pin 5, pins 14 and 15 are on top with 22pF between them and 10K from pin 15 to a bare supply bar, pin 13 is the output CLS. A small rectangle is drawn inside the box from pin 1 down to the bottom edge, where one more pin goes to H; its number is not readable (it looks like 3 or 11). With pins 1 and 2 used, pin 3 is the clear of that half: written 3, on the inferred line.\nsheet 1: C-2B-1: a capacitor from the DCS wire (after 2B pin 6) to a ground arrow; its value text cannot be read. C-8C-1 at WCZ~: the value reads ?00pF, first digit unclear. Both are written C, no value.\nsheet 1: 2E: +5V is printed at pins 1 and 24. Pins 11 and 14 (joined by a bracket), 12 and 13 are on one rail to a ground symbol. Pins 10 and 15 are joined and go to a name flag printed +12V. OPEN: the 3341 print -12V at pin 1, and no -12V source is drawn; in the catalogue file of VP12 pins 10 and 15 are the minus end of output 1 and 11 and 14 the plus end, which with the plus end grounded gives minus 12 volts. The sign printed at 2E looks like a plus in the scan. The two are written as printed and NOT joined.\nsheet 1: The supply end of every pull-up resistor (nine 1K and the 10K at 4E) is a bare bar with no text, and no bar on this page carries a text (the +5V at 2E is a text on a wire). Left open. Pin 1 of each resistor = the bar end, pin 2 = the signal end. Capacitors: pin 1 = the signal end, pin 2 = the ground end (C-4E-1: pin 1 on 4E pin 14, pin 2 on pin 15).\nsheet 1: Types from the printed parts list (1pk 7400, 1pk 7402, 4pk 7414, 2pk 7420, 1pk 7425, 2pk 7455, 3pk 7474, 4pk 7495, 1pk 74123, 4pk 74157, 1pk 74158, 8pk 74191, 4pk 74298, 4pk 3341, 4pk 8551, 1pk VP12 = 45 pk) with the symbol and the pin numbers: 8C and 8E plain four-input boxes 1,2,4,5>6 and 9,10,12,13>8 = the two 7420; 10E the same pins with a cross in the box = the 7425; 10D two-input boxes with a cross, 2,3>1 5,6>4 8,9>10 11,12>13 = the 7402; 6D plain two-input boxes 1,2>3 4,5>6 9,10>8 12,13>11 = the 7400; 2B, 6C, 10C one-input boxes with a pointed front and a bar, six each = three of the four 7414; 8D and 2C flip-flop boxes with pins 1 to 6 and 8 to 13 = two of the three 7474 (6E has 7474 printed); 2D and 4D two four-input AND parts into one crossed box, 1,2,3,4 and 10,11,12,13 > 8 = the two 7455.\nsheet 1: OPEN (type of 2A): 2A has six one-input symbols 1>2 3>4 5>6 9>8 11>10 13>12, drawn differently from 2B, 6C and 10C (a plain box with one slanted line, no bar). Every 2A output drawn has a 1K resistor to a supply bar, and two outputs (12 and 8) are wired together, which is how open-collector outputs are used. The parts list has no inverter type other than 7414 (4 pk), so 2A is written 7414 from the list only; the drawing itself does not show which inverter it is.\nsheet 1: No catalogue file: 7455 (2D, 4D) and 74158 (4C). 74158 is printed in the box of 4C; its pins as drawn: 1 = WRITE, 15 to ground, inputs 2,3 > 4 (RB~), 5,6 > 7 (CLSI), 11,10 > 9 (CLB~), 14,13 > 12 (CLSOT).\nsheet 1: Text on the page: \"Paafort VII (ingen rettelser) 30/3/77/KK\"; \"Ny pk. pos. + endr. til III 13.6.75\"; at the right edge \"Innganger paa 74298 pkr. endr.\" with a date. Title block: BUFFERED DMA REGISTER 1092, drawing 2A92.\nPins drawn as unconnected stubs: 12B.2 12B.3 12B.6 12B.7 2C.5\nOPEN, pins not settled from the drawing (left out of every net): 2A.3 6E.4 R-12C-1.1 R-2A-1.1 R-2A-2.1 R-2A-3.1 R-2A-4.1 R-2A-5.1 R-4A-1.1 R-4E-1.1 R-6E-1.1 R-8A-1.1"
  },
  "parts": [
    {
      "ref": "6B",
      "type": "7495",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7495",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14D",
      "type": "74298",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "74298",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "74298",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "7495",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "7495",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "8551",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "8551",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "8551",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "74298",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6E",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "8551",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10E",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8E",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "7414",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7414",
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
      "ref": "6D",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4E",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2E",
      "type": "VP12",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "74158",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14E",
      "type": "3341",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18E",
      "type": "3341",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12E",
      "type": "3341",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16E",
      "type": "3341",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "7414",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "74H55",
      "confidence": "inferred",
      "note": "The type is worked out: the parts list prints 7455, no maker's data book lists a plain 7455, and the 74H55 has the pins drawn here (inputs 1 to 4 and 10 to 13, output 8). Written 74H55 on the owner's word, 2026-12-26; the reading file gives the books.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "74H55",
      "confidence": "inferred",
      "note": "The type is worked out: the parts list prints 7455, no maker's data book lists a plain 7455, and the 74H55 has the pins drawn here (inputs 1 to 4 and 10 to 13, output 8). Written 74H55 on the owner's word, 2026-12-26; the reading file gives the books.",
      "page": "1"
    },
    {
      "ref": "C-10C-1",
      "type": "C",
      "confidence": "read",
      "value": "220PF",
      "page": "1"
    },
    {
      "ref": "C-10C-2",
      "type": "C",
      "confidence": "read",
      "value": "220PF",
      "page": "1"
    },
    {
      "ref": "C-2B-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-4E-1",
      "type": "C",
      "confidence": "read",
      "value": "22PF",
      "page": "1"
    },
    {
      "ref": "C-8C-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-8C-2",
      "type": "C",
      "confidence": "read",
      "value": "1000PF",
      "page": "1"
    },
    {
      "ref": "R-12C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-2A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-2A-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-2A-3",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-2A-4",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-2A-5",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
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
      "ref": "R-4E-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-6E-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-8A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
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
      "id": "10C/8",
      "part": "10C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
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
      "id": "10C/2",
      "part": "10C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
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
      "id": "2A/2",
      "part": "2A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "2A/4",
      "part": "2A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "2A/10",
      "part": "2A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "2A/12",
      "part": "2A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "2A/6",
      "part": "2A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2A/8",
      "part": "2A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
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
      "id": "10D/1",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "10D/4",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10D/13",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "10D/10",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10E/6",
      "part": "10E",
      "kind": "nor",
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
      "id": "10E/8",
      "part": "10E",
      "kind": "nor",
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
      "id": "8E/6",
      "part": "8E",
      "kind": "nand",
      "inputs": [
        5,
        4,
        2,
        1
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8E/8",
      "part": "8E",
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
      "id": "8C/6",
      "part": "8C",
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
      "id": "8C/8",
      "part": "8C",
      "kind": "nand",
      "inputs": [
        10,
        12,
        9,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4D/8",
      "part": "4D",
      "kind": "and-or-invert",
      "inputs": [
        13,
        12,
        11,
        10,
        1,
        2,
        3,
        4
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2D/8",
      "part": "2D",
      "kind": "and-or-invert",
      "inputs": [
        13,
        12,
        11,
        10,
        1,
        2,
        3,
        4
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
          "at": "12D.6",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "12B.15",
          "confidence": "read"
        },
        {
          "at": "12C.15",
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
          "at": "12D.5",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "12C.1",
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
          "at": "12D.1",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "12C.10",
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
          "at": "12D.2",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "12C.9",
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
          "at": "14D.6",
          "confidence": "read"
        },
        {
          "at": "14A.6",
          "confidence": "read"
        },
        {
          "at": "14B.15",
          "confidence": "read"
        },
        {
          "at": "14C.15",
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
          "at": "14D.5",
          "confidence": "read"
        },
        {
          "at": "14A.5",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "14C.1",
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
          "at": "14D.1",
          "confidence": "read"
        },
        {
          "at": "14A.4",
          "confidence": "read"
        },
        {
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "14C.10",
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
          "at": "14D.2",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        },
        {
          "at": "14C.9",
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
          "at": "16D.6",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "16B.15",
          "confidence": "read"
        },
        {
          "at": "16C.15",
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
          "at": "16D.5",
          "confidence": "read"
        },
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "16C.1",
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
          "at": "16D.1",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "16C.10",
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
          "at": "16D.2",
          "confidence": "read"
        },
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "16C.9",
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
          "at": "18D.6",
          "confidence": "read"
        },
        {
          "at": "18A.6",
          "confidence": "read"
        },
        {
          "at": "18B.15",
          "confidence": "read"
        },
        {
          "at": "18C.15",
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
          "at": "18D.5",
          "confidence": "read"
        },
        {
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        },
        {
          "at": "18C.1",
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
          "at": "18D.1",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        },
        {
          "at": "18C.10",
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
          "at": "18D.2",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "18B.9",
          "confidence": "read"
        },
        {
          "at": "18C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S0",
      "active": "high",
      "pins": [
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "12D.7",
          "confidence": "read"
        },
        {
          "at": "8A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S1",
      "active": "high",
      "pins": [
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "12D.9",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S2",
      "active": "high",
      "pins": [
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "12D.4",
          "confidence": "read"
        },
        {
          "at": "8A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S3",
      "active": "high",
      "pins": [
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "12D.3",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S4",
      "active": "high",
      "pins": [
        {
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "14D.7",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S5",
      "active": "high",
      "pins": [
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "14D.9",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S6",
      "active": "high",
      "pins": [
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "14D.4",
          "confidence": "read"
        },
        {
          "at": "10A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S7",
      "active": "high",
      "pins": [
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "14D.3",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S8",
      "active": "high",
      "pins": [
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "16D.7",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S9",
      "active": "high",
      "pins": [
        {
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "16D.9",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S10",
      "active": "high",
      "pins": [
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "16D.4",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S11",
      "active": "high",
      "pins": [
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "16D.3",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S12",
      "active": "high",
      "pins": [
        {
          "at": "10B.13",
          "confidence": "read"
        },
        {
          "at": "18D.7",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S13",
      "active": "high",
      "pins": [
        {
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "18D.9",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S14",
      "active": "high",
      "pins": [
        {
          "at": "10B.11",
          "confidence": "read"
        },
        {
          "at": "18D.4",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S15",
      "active": "high",
      "pins": [
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "18D.3",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_12",
      "active": "none",
      "pins": [
        {
          "at": "12D.12",
          "confidence": "read"
        },
        {
          "at": "12E.4",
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
          "at": "12E.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_14",
      "active": "none",
      "pins": [
        {
          "at": "12D.14",
          "confidence": "read"
        },
        {
          "at": "12E.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_15",
      "active": "none",
      "pins": [
        {
          "at": "12D.15",
          "confidence": "read"
        },
        {
          "at": "12E.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_12",
      "active": "none",
      "pins": [
        {
          "at": "14D.12",
          "confidence": "read"
        },
        {
          "at": "14E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_13",
      "active": "none",
      "pins": [
        {
          "at": "14D.13",
          "confidence": "read"
        },
        {
          "at": "14E.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_14",
      "active": "none",
      "pins": [
        {
          "at": "14D.14",
          "confidence": "read"
        },
        {
          "at": "14E.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_15",
      "active": "none",
      "pins": [
        {
          "at": "14D.15",
          "confidence": "read"
        },
        {
          "at": "14E.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_12",
      "active": "none",
      "pins": [
        {
          "at": "16D.12",
          "confidence": "read"
        },
        {
          "at": "16E.4",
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
          "at": "16E.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_14",
      "active": "none",
      "pins": [
        {
          "at": "16D.14",
          "confidence": "read"
        },
        {
          "at": "16E.6",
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
          "at": "16E.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_12",
      "active": "none",
      "pins": [
        {
          "at": "18D.12",
          "confidence": "read"
        },
        {
          "at": "18E.4",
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
          "at": "18E.5",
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
          "at": "18E.6",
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
          "at": "18E.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D0",
      "active": "high",
      "pins": [
        {
          "at": "12E.13",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "12A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D1",
      "active": "high",
      "pins": [
        {
          "at": "12E.12",
          "confidence": "read"
        },
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D2",
      "active": "high",
      "pins": [
        {
          "at": "12E.11",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D3",
      "active": "high",
      "pins": [
        {
          "at": "12E.10",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "12A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D4",
      "active": "high",
      "pins": [
        {
          "at": "14E.13",
          "confidence": "read"
        },
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D5",
      "active": "high",
      "pins": [
        {
          "at": "14E.12",
          "confidence": "read"
        },
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "14A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D6",
      "active": "high",
      "pins": [
        {
          "at": "14E.11",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "14A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D7",
      "active": "high",
      "pins": [
        {
          "at": "14E.10",
          "confidence": "read"
        },
        {
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "14A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D8",
      "active": "high",
      "pins": [
        {
          "at": "16E.13",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "16A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D9",
      "active": "high",
      "pins": [
        {
          "at": "16E.12",
          "confidence": "read"
        },
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D10",
      "active": "high",
      "pins": [
        {
          "at": "16E.11",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "16A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D11",
      "active": "high",
      "pins": [
        {
          "at": "16E.10",
          "confidence": "read"
        },
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "16A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D12",
      "active": "high",
      "pins": [
        {
          "at": "18E.13",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "18A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D13",
      "active": "high",
      "pins": [
        {
          "at": "18E.12",
          "confidence": "read"
        },
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D14",
      "active": "high",
      "pins": [
        {
          "at": "18E.11",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D15",
      "active": "high",
      "pins": [
        {
          "at": "18E.10",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "18A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "-12V",
      "active": "none",
      "pins": [
        {
          "at": "12E.1",
          "confidence": "read"
        },
        {
          "at": "14E.1",
          "confidence": "read"
        },
        {
          "at": "16E.1",
          "confidence": "read"
        },
        {
          "at": "18E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SI",
      "active": "high",
      "pins": [
        {
          "at": "12E.3",
          "confidence": "read"
        },
        {
          "at": "14E.3",
          "confidence": "read"
        },
        {
          "at": "16E.3",
          "confidence": "read"
        },
        {
          "at": "18E.3",
          "confidence": "read"
        },
        {
          "at": "8D.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SOT",
      "active": "high",
      "pins": [
        {
          "at": "12E.15",
          "confidence": "read"
        },
        {
          "at": "14E.15",
          "confidence": "read"
        },
        {
          "at": "16E.15",
          "confidence": "read"
        },
        {
          "at": "18E.15",
          "confidence": "read"
        },
        {
          "at": "8D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR",
      "active": "low",
      "printed": "MR~",
      "pins": [
        {
          "at": "12E.9",
          "confidence": "read"
        },
        {
          "at": "14E.9",
          "confidence": "read"
        },
        {
          "at": "16E.9",
          "confidence": "read"
        },
        {
          "at": "18E.9",
          "confidence": "read"
        },
        {
          "at": "2B.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "IR1",
      "active": "high",
      "pins": [
        {
          "at": "12E.2",
          "confidence": "read"
        },
        {
          "at": "10E.1",
          "confidence": "read"
        },
        {
          "at": "8E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OR1",
      "active": "high",
      "pins": [
        {
          "at": "12E.14",
          "confidence": "read"
        },
        {
          "at": "10E.13",
          "confidence": "read"
        },
        {
          "at": "8E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR2",
      "active": "high",
      "pins": [
        {
          "at": "14E.2",
          "confidence": "read"
        },
        {
          "at": "10E.2",
          "confidence": "read"
        },
        {
          "at": "8E.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OR2",
      "active": "high",
      "pins": [
        {
          "at": "14E.14",
          "confidence": "read"
        },
        {
          "at": "10E.12",
          "confidence": "read"
        },
        {
          "at": "8E.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR3",
      "active": "high",
      "pins": [
        {
          "at": "16E.2",
          "confidence": "read"
        },
        {
          "at": "10E.4",
          "confidence": "read"
        },
        {
          "at": "8E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OR3",
      "active": "high",
      "pins": [
        {
          "at": "16E.14",
          "confidence": "read"
        },
        {
          "at": "10E.10",
          "confidence": "read"
        },
        {
          "at": "8E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR4",
      "active": "high",
      "pins": [
        {
          "at": "18E.2",
          "confidence": "read"
        },
        {
          "at": "10E.5",
          "confidence": "read"
        },
        {
          "at": "8E.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OR4",
      "active": "high",
      "pins": [
        {
          "at": "18E.14",
          "confidence": "read"
        },
        {
          "at": "10E.9",
          "confidence": "read"
        },
        {
          "at": "8E.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ",
      "active": "high",
      "pins": [
        {
          "at": "12D.10",
          "confidence": "read"
        },
        {
          "at": "14D.10",
          "confidence": "read"
        },
        {
          "at": "16D.10",
          "confidence": "read"
        },
        {
          "at": "18D.10",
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
          "at": "2D.13",
          "confidence": "read"
        },
        {
          "at": "4D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLB",
      "active": "low",
      "printed": "CLB~",
      "pins": [
        {
          "at": "12D.11",
          "confidence": "read"
        },
        {
          "at": "14D.11",
          "confidence": "read"
        },
        {
          "at": "16D.11",
          "confidence": "read"
        },
        {
          "at": "18D.11",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR0",
      "active": "high",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "4A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR1",
      "active": "high",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR2",
      "active": "high",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "4A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR3",
      "active": "high",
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
      "name": "SR4",
      "active": "high",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR5",
      "active": "high",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR6",
      "active": "high",
      "pins": [
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "6A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR7",
      "active": "high",
      "pins": [
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "6A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_9",
      "active": "none",
      "pins": [
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_7",
      "active": "none",
      "pins": [
        {
          "at": "4A.7",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_12",
      "active": "none",
      "pins": [
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "4B.4",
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
          "at": "4B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_9",
      "active": "none",
      "pins": [
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "6B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_7",
      "active": "none",
      "pins": [
        {
          "at": "6A.7",
          "confidence": "read"
        },
        {
          "at": "6B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_12",
      "active": "none",
      "pins": [
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_4",
      "active": "none",
      "pins": [
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "6B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_9",
      "active": "none",
      "pins": [
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_7",
      "active": "none",
      "pins": [
        {
          "at": "8A.7",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_12",
      "active": "none",
      "pins": [
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_4",
      "active": "none",
      "pins": [
        {
          "at": "8A.4",
          "confidence": "read"
        },
        {
          "at": "8B.5",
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
          "at": "10B.2",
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
          "at": "10B.3",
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
          "at": "10B.4",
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
          "at": "10B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEL1",
      "active": "high",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "R-4A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEL2",
      "active": "high",
      "pins": [
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "R-8A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_1",
      "active": "none",
      "pins": [
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "P.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "4A.15",
          "confidence": "read"
        },
        {
          "at": "6A.15",
          "confidence": "read"
        },
        {
          "at": "8A.15",
          "confidence": "read"
        },
        {
          "at": "10A.15",
          "confidence": "read"
        },
        {
          "at": "C-8C-1.2",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        },
        {
          "at": "C-10C-1.2",
          "confidence": "read"
        },
        {
          "at": "C-10C-2.2",
          "confidence": "read"
        },
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "12A.15",
          "confidence": "read"
        },
        {
          "at": "14A.9",
          "confidence": "read"
        },
        {
          "at": "14A.10",
          "confidence": "read"
        },
        {
          "at": "14A.15",
          "confidence": "read"
        },
        {
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "16A.10",
          "confidence": "read"
        },
        {
          "at": "16A.15",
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
          "at": "18A.15",
          "confidence": "read"
        },
        {
          "at": "C-8C-2.2",
          "confidence": "read"
        },
        {
          "at": "C-2B-1.2",
          "confidence": "read"
        },
        {
          "at": "4C.15",
          "confidence": "read"
        },
        {
          "at": "2E.11",
          "confidence": "read"
        },
        {
          "at": "2E.14",
          "confidence": "read"
        },
        {
          "at": "2E.12",
          "confidence": "read"
        },
        {
          "at": "2E.13",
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
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SL",
      "active": "high",
      "pins": [
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "R-2A-2.2",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PL",
      "active": "high",
      "pins": [
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "R-2A-1.2",
          "confidence": "read"
        },
        {
          "at": "4B.8",
          "confidence": "read"
        },
        {
          "at": "6B.8",
          "confidence": "read"
        },
        {
          "at": "8B.8",
          "confidence": "read"
        },
        {
          "at": "10B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRQ",
      "active": "high",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "4B.1",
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
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "6B.6",
          "confidence": "read"
        },
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "10B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCM",
      "active": "low",
      "printed": "MCM~",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MC",
      "active": "high",
      "pins": [
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "10C.11",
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
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "6D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WCS",
      "active": "low",
      "printed": "WCS~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "6D.1",
          "confidence": "read"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "14B.11",
          "confidence": "read"
        },
        {
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
        },
        {
          "at": "12C.11",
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
          "at": "18C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR",
      "active": "high",
      "pins": [
        {
          "at": "6D.3",
          "confidence": "read"
        },
        {
          "at": "2B.11",
          "confidence": "read"
        },
        {
          "at": "10D.2",
          "confidence": "read"
        },
        {
          "at": "10D.5",
          "confidence": "read"
        },
        {
          "at": "10D.12",
          "confidence": "read"
        },
        {
          "at": "2A.9",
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
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "12B.14",
          "confidence": "read"
        },
        {
          "at": "14B.14",
          "confidence": "read"
        },
        {
          "at": "16B.14",
          "confidence": "read"
        },
        {
          "at": "18B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M0",
      "active": "high",
      "pins": [
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M1",
      "active": "high",
      "pins": [
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M2",
      "active": "high",
      "pins": [
        {
          "at": "16B.12",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M3",
      "active": "high",
      "pins": [
        {
          "at": "18B.12",
          "confidence": "read"
        },
        {
          "at": "8C.2",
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
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "C-8C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_13",
      "active": "none",
      "pins": [
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_13",
      "active": "none",
      "pins": [
        {
          "at": "14B.13",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_13",
      "active": "none",
      "pins": [
        {
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_13",
      "active": "none",
      "pins": [
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_13",
      "active": "none",
      "pins": [
        {
          "at": "14C.13",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_13",
      "active": "none",
      "pins": [
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "18C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "R-12C-1.2",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        },
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "18B.5",
          "confidence": "read"
        },
        {
          "at": "12C.5",
          "confidence": "read"
        },
        {
          "at": "14C.5",
          "confidence": "read"
        },
        {
          "at": "16C.5",
          "confidence": "read"
        },
        {
          "at": "18C.5",
          "confidence": "read"
        },
        {
          "at": "8D.13",
          "confidence": "read"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "6E.10",
          "confidence": "read"
        },
        {
          "at": "4E.3",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "DATA_READY",
      "active": "low",
      "printed": "DATA_READY~",
      "pins": [
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "C-10C-1.1",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRY",
      "active": "high",
      "pins": [
        {
          "at": "10C.8",
          "confidence": "read"
        },
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "2C.3",
          "confidence": "read"
        },
        {
          "at": "4C.11",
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
          "at": "10C.6",
          "confidence": "read"
        },
        {
          "at": "6D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DINPUT",
      "active": "low",
      "printed": "DINPUT~",
      "pins": [
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_2",
      "active": "none",
      "pins": [
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "6D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EN",
      "active": "low",
      "printed": "EN~",
      "pins": [
        {
          "at": "6D.11",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        },
        {
          "at": "16A.1",
          "confidence": "read"
        },
        {
          "at": "16A.2",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "18A.2",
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
          "at": "2B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEN",
      "active": "low",
      "printed": "DEN~",
      "pins": [
        {
          "at": "2B.4",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "14A.1",
          "confidence": "read"
        },
        {
          "at": "14A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SSOT",
      "active": "high",
      "pins": [
        {
          "at": "2A.10",
          "confidence": "read"
        },
        {
          "at": "R-2A-5.2",
          "confidence": "read"
        },
        {
          "at": "12A.7",
          "confidence": "read"
        },
        {
          "at": "14A.7",
          "confidence": "read"
        },
        {
          "at": "16A.7",
          "confidence": "read"
        },
        {
          "at": "18A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RRQ",
      "active": "low",
      "printed": "RRQ~",
      "pins": [
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "C-10C-2.1",
          "confidence": "read"
        },
        {
          "at": "10C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RRQ",
      "active": "high",
      "pins": [
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "12C.14",
          "confidence": "read"
        },
        {
          "at": "14C.14",
          "confidence": "read"
        },
        {
          "at": "16C.14",
          "confidence": "read"
        },
        {
          "at": "18C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_12",
      "active": "none",
      "pins": [
        {
          "at": "12C.12",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R1",
      "active": "high",
      "pins": [
        {
          "at": "14C.12",
          "confidence": "read"
        },
        {
          "at": "8C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R2",
      "active": "high",
      "pins": [
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R3",
      "active": "high",
      "pins": [
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RQCZ",
      "active": "low",
      "printed": "RQCZ~",
      "pins": [
        {
          "at": "8C.8",
          "confidence": "read"
        },
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "C-8C-2.1",
          "confidence": "read"
        },
        {
          "at": "2B.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "RQCZ",
      "active": "high",
      "pins": [
        {
          "at": "2B.12",
          "confidence": "read"
        },
        {
          "at": "10D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLSOT",
      "active": "high",
      "pins": [
        {
          "at": "4C.12",
          "confidence": "read"
        },
        {
          "at": "8D.3",
          "confidence": "read"
        },
        {
          "at": "2D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RQF",
      "active": "high",
      "pins": [
        {
          "at": "6E.9",
          "confidence": "read"
        },
        {
          "at": "2D.11",
          "confidence": "read"
        },
        {
          "at": "2D.3",
          "confidence": "read"
        },
        {
          "at": "4D.12",
          "confidence": "read"
        },
        {
          "at": "4D.2",
          "confidence": "read"
        },
        {
          "at": "6E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EMPTY",
      "active": "high",
      "pins": [
        {
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "2D.10",
          "confidence": "read"
        },
        {
          "at": "4C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE",
      "active": "high",
      "pins": [
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "2D.1",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "read"
        },
        {
          "at": "6E.2",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DCS",
      "active": "high",
      "pins": [
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "C-2B-1.1",
          "confidence": "read"
        },
        {
          "at": "2D.2",
          "confidence": "read"
        },
        {
          "at": "4C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FULL",
      "active": "high",
      "pins": [
        {
          "at": "6C.8",
          "confidence": "read"
        },
        {
          "at": "2D.4",
          "confidence": "read"
        },
        {
          "at": "4C.2",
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
          "at": "P.31",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE_CORE",
      "active": "high",
      "pins": [
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "6C.1",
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
          "at": "10D.10",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "4D.11",
          "confidence": "read"
        },
        {
          "at": "4D.3",
          "confidence": "read"
        },
        {
          "at": "6E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FULL",
      "active": "low",
      "printed": "FULL~",
      "pins": [
        {
          "at": "6D.6",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        },
        {
          "at": "4D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EMPTY",
      "active": "low",
      "printed": "EMPTY~",
      "pins": [
        {
          "at": "6D.8",
          "confidence": "read"
        },
        {
          "at": "6C.11",
          "confidence": "read"
        },
        {
          "at": "4D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_8",
      "active": "none",
      "pins": [
        {
          "at": "4D.8",
          "confidence": "read"
        },
        {
          "at": "2C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XMR",
      "active": "high",
      "pins": [
        {
          "at": "6C.6",
          "confidence": "read"
        },
        {
          "at": "10D.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RB",
      "active": "low",
      "printed": "RB~",
      "pins": [
        {
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "4E.2",
          "confidence": "read"
        },
        {
          "at": "2C.2",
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
          "at": "2A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEVICE_REQUEST",
      "active": "low",
      "printed": "DEVICE_REQUEST~",
      "pins": [
        {
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "R-2A-3.2",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BRBUSY",
      "active": "low",
      "printed": "BRBUSY~",
      "pins": [
        {
          "at": "P.90",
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
          "at": "2A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_12",
      "active": "none",
      "pins": [
        {
          "at": "2A.12",
          "confidence": "read"
        },
        {
          "at": "2A.8",
          "confidence": "read"
        },
        {
          "at": "R-2A-4.2",
          "confidence": "read"
        },
        {
          "at": "6C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IRQ",
      "active": "high",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "6C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IRQ",
      "active": "low",
      "printed": "IRQ~",
      "pins": [
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "6E.11",
          "confidence": "read"
        },
        {
          "at": "4C.14",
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
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "6E.12",
          "confidence": "read"
        },
        {
          "at": "R-6E-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10E_6",
      "active": "none",
      "pins": [
        {
          "at": "10E.6",
          "confidence": "read"
        },
        {
          "at": "10D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_1",
      "active": "none",
      "pins": [
        {
          "at": "10D.1",
          "confidence": "read"
        },
        {
          "at": "8D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DL",
      "active": "low",
      "printed": "DL~",
      "pins": [
        {
          "at": "8E.6",
          "confidence": "read"
        },
        {
          "at": "8D.12",
          "confidence": "read"
        },
        {
          "at": "6D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLSI",
      "active": "high",
      "pins": [
        {
          "at": "4C.7",
          "confidence": "read"
        },
        {
          "at": "8D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_9",
      "active": "none",
      "pins": [
        {
          "at": "8D.9",
          "confidence": "read"
        },
        {
          "at": "6D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10E_8",
      "active": "none",
      "pins": [
        {
          "at": "10E.8",
          "confidence": "read"
        },
        {
          "at": "10D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_4",
      "active": "none",
      "pins": [
        {
          "at": "10D.4",
          "confidence": "read"
        },
        {
          "at": "8D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DS",
      "active": "low",
      "printed": "DS~",
      "pins": [
        {
          "at": "8E.8",
          "confidence": "read"
        },
        {
          "at": "8D.2",
          "confidence": "read"
        },
        {
          "at": "6D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_5",
      "active": "none",
      "pins": [
        {
          "at": "8D.5",
          "confidence": "read"
        },
        {
          "at": "6D.9",
          "confidence": "read"
        },
        {
          "at": "2A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLS",
      "active": "high",
      "pins": [
        {
          "at": "4E.13",
          "confidence": "read"
        },
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "4C.5",
          "confidence": "read"
        },
        {
          "at": "10D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_13",
      "active": "none",
      "pins": [
        {
          "at": "10D.13",
          "confidence": "read"
        },
        {
          "at": "6E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6E_5",
      "active": "none",
      "pins": [
        {
          "at": "6E.5",
          "confidence": "read"
        },
        {
          "at": "4E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4E_14",
      "active": "none",
      "pins": [
        {
          "at": "4E.14",
          "confidence": "read"
        },
        {
          "at": "C-4E-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4E_15",
      "active": "none",
      "pins": [
        {
          "at": "4E.15",
          "confidence": "read"
        },
        {
          "at": "C-4E-1.2",
          "confidence": "read"
        },
        {
          "at": "R-4E-1.2",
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
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "2E.1",
          "confidence": "read"
        },
        {
          "at": "2E.24",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+12V",
      "active": "none",
      "pins": [
        {
          "at": "2E.10",
          "confidence": "read"
        },
        {
          "at": "2E.15",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1092",
    "partNumber": "322173",
    "title": "Buffered DMA Register",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Buffered DMA register. Onboard FIFO buffer for 64 words of 16 bits each, using 64 x 4 bits FIFO memory x 4 pieces (total 128 bytes)",
    "printVersion": "VII",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "VI",
        "eco": "1"
      },
      {
        "print": "VII",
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
    "releaseDate": "01. Jan. 1981",
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "F3341",
        "description": "FIFO memory x 4 pieces",
        "url": "http://sintran.com/library/libother/extern/F3341.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1092-buffered-dma-register-files/sources/2A92-p103.png",
      "title": "2A92 BUFFERED DMA REGISTER (book page 103)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 103,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "BUFFERED DMA REGISTER",
      "source": 1,
      "sheetNumber": "2A92"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1471,
      "y": 623,
      "width": 122,
      "height": 269,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.397
    },
    {
      "source": 1,
      "x": 2948,
      "y": 1477,
      "width": 92,
      "height": 357,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0.621
    },
    {
      "source": 1,
      "x": 2475,
      "y": 1478,
      "width": 92,
      "height": 358,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0.724
    },
    {
      "source": 1,
      "x": 2946,
      "y": 59,
      "width": 92,
      "height": 360,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.477
    },
    {
      "source": 1,
      "x": 1473,
      "y": 1567,
      "width": 121,
      "height": 267,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.423
    },
    {
      "source": 1,
      "x": 2474,
      "y": 534,
      "width": 93,
      "height": 361,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.743
    },
    {
      "source": 1,
      "x": 2948,
      "y": 1007,
      "width": 92,
      "height": 356,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.404
    },
    {
      "source": 1,
      "x": 2475,
      "y": 1008,
      "width": 92,
      "height": 358,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.671
    },
    {
      "source": 1,
      "x": 1177,
      "y": 1538,
      "width": 92,
      "height": 356,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.837
    },
    {
      "source": 1,
      "x": 2474,
      "y": 62,
      "width": 94,
      "height": 359,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.654
    },
    {
      "source": 1,
      "x": 1178,
      "y": 119,
      "width": 91,
      "height": 360,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.719
    },
    {
      "source": 1,
      "x": 2947,
      "y": 533,
      "width": 93,
      "height": 360,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.476
    },
    {
      "source": 1,
      "x": 350,
      "y": 594,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "ref": "14D",
      "by": "tool",
      "score": 0.454
    },
    {
      "source": 1,
      "x": 1179,
      "y": 1067,
      "width": 90,
      "height": 357,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.838
    },
    {
      "source": 1,
      "x": 1177,
      "y": 593,
      "width": 91,
      "height": 360,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.725
    },
    {
      "source": 1,
      "x": 350,
      "y": 120,
      "width": 93,
      "height": 361,
      "kind": "chip",
      "ref": "12D",
      "by": "tool",
      "score": 0.523
    },
    {
      "source": 1,
      "x": 351,
      "y": 1068,
      "width": 93,
      "height": 357,
      "kind": "chip",
      "ref": "16D",
      "by": "tool",
      "score": 0.568
    },
    {
      "source": 1,
      "x": 1473,
      "y": 1097,
      "width": 121,
      "height": 268,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.582
    },
    {
      "source": 1,
      "x": 1472,
      "y": 149,
      "width": 121,
      "height": 271,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 1946,
      "y": 743,
      "width": 120,
      "height": 242,
      "kind": "chip",
      "ref": "16A",
      "by": "tool",
      "score": 0.4
    },
    {
      "source": 1,
      "x": 1945,
      "y": 91,
      "width": 121,
      "height": 242,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.548
    },
    {
      "source": 1,
      "x": 412,
      "y": 2126,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0.303
    },
    {
      "source": 1,
      "x": 1238,
      "y": 2127,
      "width": 91,
      "height": 182,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1944,
      "y": 1069,
      "width": 123,
      "height": 240,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.516
    },
    {
      "source": 1,
      "x": 352,
      "y": 1538,
      "width": 93,
      "height": 356,
      "kind": "chip",
      "ref": "18D",
      "by": "tool",
      "score": 0.489
    },
    {
      "source": 1,
      "x": 707,
      "y": 1892,
      "width": 92,
      "height": 179,
      "kind": "chip",
      "ref": "6E",
      "by": "tool",
      "score": 0.32
    },
    {
      "source": 1,
      "x": 1740,
      "y": 2155,
      "width": 91,
      "height": 182,
      "kind": "chip",
      "ref": "6E",
      "by": "tool",
      "score": 0.381
    },
    {
      "source": 1,
      "x": 1945,
      "y": 417,
      "width": 121,
      "height": 242,
      "kind": "chip",
      "ref": "14A",
      "by": "tool",
      "score": 0.306
    },
    {
      "source": 1,
      "x": 825,
      "y": 1363,
      "width": 33,
      "height": 125,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.59
    },
    {
      "source": 1,
      "x": 3182,
      "y": 339,
      "width": 35,
      "height": 128,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.311
    },
    {
      "source": 1,
      "x": 1061,
      "y": 2024,
      "width": 33,
      "height": 122,
      "kind": "gate",
      "ref": "10E",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.599
    },
    {
      "source": 1,
      "x": 236,
      "y": 2025,
      "width": 33,
      "height": 123,
      "kind": "gate",
      "ref": "10E",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.519
    },
    {
      "source": 1,
      "x": 1208,
      "y": 2039,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "10D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.841
    },
    {
      "source": 1,
      "x": 383,
      "y": 2038,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "ref": "10D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.78
    },
    {
      "source": 1,
      "x": 2034,
      "y": 1421,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "10D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.785
    },
    {
      "source": 1,
      "x": 1712,
      "y": 2066,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "ref": "10D",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.507
    },
    {
      "source": 1,
      "x": 235,
      "y": 2185,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "ref": "8E",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.351
    },
    {
      "source": 1,
      "x": 1060,
      "y": 2186,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "ref": "8E",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 824,
      "y": 984,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.524
    },
    {
      "source": 1,
      "x": 2061,
      "y": 1772,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.565
    },
    {
      "source": 1,
      "x": 3273,
      "y": 267,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "2B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.565
    },
    {
      "source": 1,
      "x": 1709,
      "y": 890,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "2B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.692
    },
    {
      "source": 1,
      "x": 1621,
      "y": 888,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "2B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.703
    },
    {
      "source": 1,
      "x": 1975,
      "y": 2271,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "2B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.647
    },
    {
      "source": 1,
      "x": 677,
      "y": 447,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.498
    },
    {
      "source": 1,
      "x": 1532,
      "y": 477,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "10C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.541
    },
    {
      "source": 1,
      "x": 2771,
      "y": 418,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "10C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.527
    },
    {
      "source": 1,
      "x": 766,
      "y": 448,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "10C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.58
    },
    {
      "source": 1,
      "x": 1651,
      "y": 477,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "10C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.693
    },
    {
      "source": 1,
      "x": 1739,
      "y": 996,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "10C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.7
    },
    {
      "source": 1,
      "x": 1709,
      "y": 1891,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "ref": "6C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.588
    },
    {
      "source": 1,
      "x": 2297,
      "y": 1833,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "6C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.703
    },
    {
      "source": 1,
      "x": 590,
      "y": 1949,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "6C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.595
    },
    {
      "source": 1,
      "x": 1798,
      "y": 1891,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "ref": "6C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.661
    },
    {
      "source": 1,
      "x": 1474,
      "y": 2038,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "6C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.57
    },
    {
      "source": 1,
      "x": 679,
      "y": 2186,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "ref": "6C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.635
    },
    {
      "source": 1,
      "x": 737,
      "y": 923,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "ref": "6D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.612
    },
    {
      "source": 1,
      "x": 590,
      "y": 2113,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.687
    },
    {
      "source": 1,
      "x": 1385,
      "y": 2111,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.667
    },
    {
      "source": 1,
      "x": 1826,
      "y": 1011,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "6D",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.518
    },
    {
      "source": 1,
      "x": 1946,
      "y": 2038,
      "width": 92,
      "height": 179,
      "kind": "chip",
      "ref": "4E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2062,
      "y": 1510,
      "width": 91,
      "height": 181,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3212,
      "y": 948,
      "width": 93,
      "height": 180,
      "kind": "chip",
      "ref": "2E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2180,
      "y": 1949,
      "width": 93,
      "height": 356,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0.618
    },
    {
      "source": 1,
      "x": 647,
      "y": 608,
      "width": 122,
      "height": 242,
      "kind": "chip",
      "ref": "14E",
      "by": "tool",
      "score": 0.484
    },
    {
      "source": 1,
      "x": 647,
      "y": 1554,
      "width": 123,
      "height": 238,
      "kind": "chip",
      "ref": "18E",
      "by": "tool",
      "score": 0.48
    },
    {
      "source": 1,
      "x": 647,
      "y": 134,
      "width": 121,
      "height": 270,
      "kind": "chip",
      "ref": "12E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 648,
      "y": 1083,
      "width": 121,
      "height": 239,
      "kind": "chip",
      "ref": "16E",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 103,
        "sheetNumber": "2A92",
        "revision": "1092/VI, VII",
        "title": "BUFFERED DMA REGISTER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322173-3.jpg",
        "catalogueFile": "322173/322173-Component Side - PCB Version VI.jpg",
        "side": "component",
        "version": "VI",
        "caption": "Component side, PCB version VI"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322173-4.jpg",
        "catalogueFile": "322173/322173-Solder Side - PCB Version VI.jpg",
        "side": "solder",
        "version": "VI",
        "caption": "Solder side, PCB version VI"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322173-1.jpg",
        "catalogueFile": "322173/322173-Component Side - PCB Version VII old.jpg",
        "side": "component",
        "version": "VII",
        "variant": "old",
        "caption": "Component side, PCB version VII, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322173-2.jpg",
        "catalogueFile": "322173/322173-Solder Side - PCB Version VII old.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "old",
        "caption": "Solder side, PCB version VII, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322173-5.jpg",
        "catalogueFile": "322173/322173-Component Side - PCB Version VII new.jpg",
        "side": "component",
        "version": "VII",
        "variant": "new",
        "caption": "Component side, PCB version VII, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322173-6.jpg",
        "catalogueFile": "322173/322173-Solder Side - PCB Version VII new.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "new",
        "caption": "Solder side, PCB version VII, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322173.html",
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
        "text": "DMA (proven from drawing notes): 1092 BUFFERED DMA REGISTER, 1096 DMA ADDRESS, 1129 DMA REGISTERS, 1153 DMA ADDRESS EXTENDER, 1168 DIFFERENTIAL DMA ADOPTOR, 1171 DMA CHANNEL DATA: DMA cards by title (proven titles); details not read.",
        "source": "NORD-10 drawings book or ND-06.012.01, as the text says",
        "confidence": "proven"
      },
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
      "x": 1471,
      "y": 623,
      "width": 122,
      "height": 269,
      "kind": "chip",
      "code": "6B",
      "type": "7495",
      "score": 0.397,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7495 written in the box",
      "found": {
        "x": 1465,
        "y": 545,
        "width": 130,
        "height": 355
      }
    },
    {
      "source": 1,
      "x": 2948,
      "y": 1477,
      "width": 92,
      "height": 357,
      "kind": "chip",
      "code": "18C",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.621,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74191 written in the box",
      "found": {
        "x": 2944,
        "y": 1432,
        "width": 101,
        "height": 436
      }
    },
    {
      "source": 1,
      "x": 2475,
      "y": 1478,
      "width": 92,
      "height": 358,
      "kind": "chip",
      "code": "18B",
      "type": "74191",
      "score": 0.724,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74191 written in the box",
      "found": {
        "x": 2477,
        "y": 1414,
        "width": 90,
        "height": 488
      }
    },
    {
      "source": 1,
      "x": 2946,
      "y": 59,
      "width": 92,
      "height": 360,
      "kind": "chip",
      "code": "12C",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74191 written in the box",
      "found": {
        "x": 2946,
        "y": 7,
        "width": 95,
        "height": 461
      }
    },
    {
      "source": 1,
      "x": 1473,
      "y": 1567,
      "width": 121,
      "height": 267,
      "kind": "chip",
      "code": "10B",
      "type": "7495",
      "readBy": "a person, 2026-12-24",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7495 written in the box",
      "found": {
        "x": 1477,
        "y": 1471,
        "width": 115,
        "height": 374
      }
    },
    {
      "source": 1,
      "x": 2474,
      "y": 534,
      "width": 93,
      "height": 361,
      "kind": "chip",
      "code": "14B",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.743,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74191 written in the box",
      "found": {
        "x": 2473,
        "y": 503,
        "width": 98,
        "height": 430
      }
    },
    {
      "source": 1,
      "x": 2948,
      "y": 1007,
      "width": 92,
      "height": 356,
      "kind": "chip",
      "code": "16C",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.404,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74191 written in the box",
      "found": {
        "x": 2947,
        "y": 959,
        "width": 94,
        "height": 447
      }
    },
    {
      "source": 1,
      "x": 2475,
      "y": 1008,
      "width": 92,
      "height": 358,
      "kind": "chip",
      "code": "16B",
      "type": "74191",
      "score": 0.671,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74191 written in the box",
      "found": {
        "x": 2475,
        "y": 983,
        "width": 95,
        "height": 429
      }
    },
    {
      "source": 1,
      "x": 1177,
      "y": 1538,
      "width": 92,
      "height": 356,
      "kind": "chip",
      "code": "10A",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.837,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written in the box",
      "found": {
        "x": 1176,
        "y": 1498,
        "width": 93,
        "height": 432
      }
    },
    {
      "source": 1,
      "x": 2180,
      "y": 1949,
      "width": 93,
      "height": 356,
      "kind": "chip",
      "code": "4C",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74158 written in the box; the catalogue has no 74158 file, type left empty",
      "found": {
        "x": 2182,
        "y": 1904,
        "width": 89,
        "height": 451
      }
    },
    {
      "source": 1,
      "x": 2474,
      "y": 62,
      "width": 94,
      "height": 359,
      "kind": "chip",
      "code": "12B",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74191 written in the box",
      "found": {
        "x": 2478,
        "y": 4,
        "width": 87,
        "height": 460
      }
    },
    {
      "source": 1,
      "x": 1178,
      "y": 119,
      "width": 91,
      "height": 360,
      "kind": "chip",
      "code": "4A",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.719,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written in the box",
      "found": {
        "x": 1177,
        "y": 85,
        "width": 91,
        "height": 434
      }
    },
    {
      "source": 1,
      "x": 2947,
      "y": 533,
      "width": 93,
      "height": 360,
      "kind": "chip",
      "code": "14C",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.476,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74191 written in the box",
      "found": {
        "x": 2949,
        "y": 511,
        "width": 91,
        "height": 382
      }
    },
    {
      "source": 1,
      "x": 350,
      "y": 594,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "code": "14D",
      "type": "74298",
      "readBy": "a person, 2026-12-24",
      "score": 0.454,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74298 written in the box",
      "found": {
        "x": 356,
        "y": 586,
        "width": 85,
        "height": 393
      }
    },
    {
      "source": 1,
      "x": 1179,
      "y": 1067,
      "width": 90,
      "height": 357,
      "kind": "chip",
      "code": "8A",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.838,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written in the box",
      "found": {
        "x": 1182,
        "y": 1044,
        "width": 87,
        "height": 381
      }
    },
    {
      "source": 1,
      "x": 1177,
      "y": 593,
      "width": 91,
      "height": 360,
      "kind": "chip",
      "code": "6A",
      "type": "74157",
      "score": 0.725,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written in the box",
      "found": {
        "x": 1181,
        "y": 562,
        "width": 82,
        "height": 393
      }
    },
    {
      "source": 1,
      "x": 350,
      "y": 120,
      "width": 93,
      "height": 361,
      "kind": "chip",
      "code": "12D",
      "type": "74298",
      "readBy": "a person, 2026-12-24",
      "score": 0.523,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74298 written in the box",
      "found": {
        "x": 357,
        "y": 108,
        "width": 83,
        "height": 387
      }
    },
    {
      "source": 1,
      "x": 351,
      "y": 1068,
      "width": 93,
      "height": 357,
      "kind": "chip",
      "code": "16D",
      "type": "74298",
      "readBy": "a person, 2026-12-24",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74298 written in the box",
      "found": {
        "x": 357,
        "y": 1068,
        "width": 82,
        "height": 364
      }
    },
    {
      "source": 1,
      "x": 1473,
      "y": 1097,
      "width": 121,
      "height": 268,
      "kind": "chip",
      "code": "8B",
      "type": "7495",
      "readBy": "a person, 2026-12-24",
      "score": 0.582,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7495 written in the box",
      "found": {
        "x": 1478,
        "y": 1080,
        "width": 105,
        "height": 276
      }
    },
    {
      "source": 1,
      "x": 1472,
      "y": 149,
      "width": 121,
      "height": 271,
      "kind": "chip",
      "code": "4B",
      "type": "7495",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7495 written in the box",
      "found": {
        "x": 1474,
        "y": 144,
        "width": 112,
        "height": 252
      }
    },
    {
      "source": 1,
      "x": 1946,
      "y": 743,
      "width": 120,
      "height": 242,
      "kind": "chip",
      "code": "16A",
      "type": "8551",
      "readBy": "a person, 2026-12-24",
      "score": 0.4,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8551 written in the box",
      "found": {
        "x": 1954,
        "y": 737,
        "width": 111,
        "height": 251
      }
    },
    {
      "source": 1,
      "x": 1945,
      "y": 91,
      "width": 121,
      "height": 242,
      "kind": "chip",
      "code": "12A",
      "type": "8551",
      "score": 0.548,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8551 written in the box",
      "found": {
        "x": 1948,
        "y": 79,
        "width": 110,
        "height": 253
      }
    },
    {
      "source": 1,
      "x": 647,
      "y": 608,
      "width": 122,
      "height": 242,
      "kind": "chip",
      "code": "14E",
      "readBy": "a person, 2026-12-24",
      "score": 0.484,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3341 written in the box; the catalogue has no 3341 file, type left empty",
      "found": {
        "x": 651,
        "y": 604,
        "width": 118,
        "height": 228
      }
    },
    {
      "source": 1,
      "x": 412,
      "y": 2126,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "code": "8D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a dual flip-flop; type from the parts list (3 pk 7474: 6E, 8D, 2C)",
      "found": {
        "x": 408,
        "y": 2066,
        "width": 101,
        "height": 265
      }
    },
    {
      "source": 1,
      "x": 1944,
      "y": 1069,
      "width": 123,
      "height": 240,
      "kind": "chip",
      "code": "18A",
      "type": "8551",
      "readBy": "a person, 2026-12-24",
      "score": 0.516,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8551 written in the box",
      "found": {
        "x": 1955,
        "y": 1054,
        "width": 103,
        "height": 255
      }
    },
    {
      "source": 1,
      "x": 352,
      "y": 1538,
      "width": 93,
      "height": 356,
      "kind": "chip",
      "code": "18D",
      "type": "74298",
      "readBy": "a person, 2026-12-24",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74298 written in the box",
      "found": {
        "x": 362,
        "y": 1570,
        "width": 81,
        "height": 312
      }
    },
    {
      "source": 1,
      "x": 647,
      "y": 1554,
      "width": 123,
      "height": 238,
      "kind": "chip",
      "code": "18E",
      "score": 0.48,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3341 written in the box; the catalogue has no 3341 file, type left empty",
      "found": {
        "x": 655,
        "y": 1545,
        "width": 109,
        "height": 218
      }
    },
    {
      "source": 1,
      "x": 707,
      "y": 1892,
      "width": 92,
      "height": 179,
      "kind": "chip",
      "code": "6E",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a dual flip-flop; type from the parts list (3 pk 7474: 6E, 8D, 2C)",
      "found": {
        "x": 711,
        "y": 1877,
        "width": 85,
        "height": 242
      }
    },
    {
      "source": 1,
      "x": 1945,
      "y": 417,
      "width": 121,
      "height": 242,
      "kind": "chip",
      "code": "14A",
      "type": "8551",
      "readBy": "a person, 2026-12-24",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8551 written in the box",
      "found": {
        "x": 1957,
        "y": 435,
        "width": 105,
        "height": 190
      }
    },
    {
      "source": 1,
      "x": 1740,
      "y": 2155,
      "width": 91,
      "height": 182,
      "kind": "chip",
      "code": "6E",
      "type": "7474",
      "score": 0.381,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a dual flip-flop, 7474 written in the box",
      "found": {
        "x": 1741,
        "y": 2137,
        "width": 90,
        "height": 194
      }
    },
    {
      "source": 1,
      "x": 1946,
      "y": 2010,
      "width": 97,
      "height": 225,
      "kind": "gate",
      "gate": "other",
      "code": "4E",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the one-shot half 4E found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 1739,
      "y": 2136,
      "width": 94,
      "height": 212,
      "kind": "gate",
      "gate": "other",
      "code": "6E",
      "type": "7474",
      "readBy": "carried from chip box 28 at 6E, settled by a person",
      "score": 0.351,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the flip-flop half 6E found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 707,
      "y": 1873,
      "width": 94,
      "height": 195,
      "kind": "gate",
      "gate": "other",
      "code": "6E",
      "type": "7474",
      "readBy": "carried from chip box 28 at 6E, settled by a person",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the flip-flop half 6E found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 2062,
      "y": 1493,
      "width": 95,
      "height": 186,
      "kind": "gate",
      "gate": "other",
      "code": "2C",
      "score": 0.369,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the flip-flop half 2C found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 3211,
      "y": 534,
      "width": 66,
      "height": 243,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "2D",
      "readBy": "a person, 2026-12-24",
      "score": 0.664,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate with two four-input AND parts; type from the parts list (2 pk: 2D, 4D); the catalogue has no 7455 file, type left empty",
      "found": {
        "x": 3212,
        "y": 592,
        "width": 52,
        "height": 133
      }
    },
    {
      "source": 1,
      "x": 1885,
      "y": 1481,
      "width": 64,
      "height": 241,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "4D",
      "readBy": "a person, 2026-12-24",
      "score": 0.775,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate with two four-input AND parts; type from the parts list (2 pk: 2D, 4D); the catalogue has no 7455 file, type left empty",
      "found": {
        "x": 1887,
        "y": 1544,
        "width": 45,
        "height": 124
      }
    },
    {
      "source": 1,
      "x": 825,
      "y": 1363,
      "width": 33,
      "height": 125,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.59,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list (2 pk 7420: 8C, 8E)",
      "found": {
        "x": 824,
        "y": 1383,
        "width": 41,
        "height": 85
      }
    },
    {
      "source": 1,
      "x": 3182,
      "y": 339,
      "width": 35,
      "height": 128,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list (2 pk 7420: 8C, 8E)",
      "found": {
        "x": 3180,
        "y": 362,
        "width": 42,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 1061,
      "y": 2024,
      "width": 33,
      "height": 122,
      "kind": "gate",
      "gate": "nor",
      "code": "10E",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.599,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate; type from the parts list (1 pk 7425)",
      "found": {
        "x": 1060,
        "y": 2046,
        "width": 35,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 1208,
      "y": 2039,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.841,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 1207,
        "y": 2036,
        "width": 37,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 235,
      "y": 2185,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "8E",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.351,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list (2 pk 7420: 8C, 8E)",
      "found": {
        "x": 234,
        "y": 2210,
        "width": 38,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1060,
      "y": 2186,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "8E",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list (2 pk 7420: 8C, 8E)",
      "found": {
        "x": 1058,
        "y": 2215,
        "width": 38,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 236,
      "y": 2025,
      "width": 33,
      "height": 123,
      "kind": "gate",
      "gate": "nor",
      "code": "10E",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate; type from the parts list (1 pk 7425)",
      "found": {
        "x": 232,
        "y": 2053,
        "width": 36,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2149,
      "y": 1772,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.575,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter drawn with one diagonal and no triangle, the symbol of the open-collector inverter, unlike 10C, 2B and 6C; the parts list has only 4 pk 7414 for the four inverter packs and no open-collector inverter, type left empty",
      "found": {
        "x": 2147,
        "y": 1773,
        "width": 39,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 3298,
      "y": 271,
      "width": 41,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the right edge and the output pin number of inverter 2B, not a symbol; the gate has its own box"
    },
    {
      "source": 1,
      "x": 383,
      "y": 2038,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.78,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 382,
        "y": 2041,
        "width": 38,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 824,
      "y": 984,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 821,
        "y": 985,
        "width": 44,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 447,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.498,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 676,
        "y": 452,
        "width": 42,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2180,
      "y": 1629,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.511,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter drawn with one diagonal and no triangle, the symbol of the open-collector inverter, unlike 10C, 2B and 6C; the parts list has only 4 pk 7414 for the four inverter packs and no open-collector inverter, type left empty",
      "found": {
        "x": 2180,
        "y": 1629,
        "width": 37,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1709,
      "y": 1891,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.588,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 1711,
        "y": 1891,
        "width": 33,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 737,
      "y": 923,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.612,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (1 pk 7400)",
      "found": {
        "x": 735,
        "y": 926,
        "width": 37,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1532,
      "y": 477,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.541,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 1533,
        "y": 485,
        "width": 41,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1411,
      "y": 91,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.467,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter drawn with one diagonal and no triangle, the symbol of the open-collector inverter, unlike 10C, 2B and 6C; the parts list has only 4 pk 7414 for the four inverter packs and no open-collector inverter, type left empty",
      "found": {
        "x": 1413,
        "y": 94,
        "width": 36,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2207,
      "y": 1833,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.686,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter drawn with one diagonal and no triangle, the symbol of the open-collector inverter, unlike 10C, 2B and 6C; the parts list has only 4 pk 7414 for the four inverter packs and no open-collector inverter, type left empty",
      "found": {
        "x": 2209,
        "y": 1837,
        "width": 35,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2034,
      "y": 1421,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.785,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 2035,
        "y": 1422,
        "width": 31,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1712,
      "y": 2066,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.507,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 1713,
        "y": 2071,
        "width": 32,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2297,
      "y": 1833,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "6C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.703,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 2297,
        "y": 1837,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2771,
      "y": 418,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.527,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 2773,
        "y": 419,
        "width": 35,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2061,
      "y": 1772,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.565,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 2063,
        "y": 1780,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 590,
      "y": 2113,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.687,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (1 pk 7400)",
      "found": {
        "x": 591,
        "y": 2112,
        "width": 30,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1412,
      "y": 15,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter drawn with one diagonal and no triangle, the symbol of the open-collector inverter, unlike 10C, 2B and 6C; the parts list has only 4 pk 7414 for the four inverter packs and no open-collector inverter, type left empty",
      "found": {
        "x": 1413,
        "y": 20,
        "width": 35,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 3273,
      "y": 267,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.565,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 3275,
        "y": 273,
        "width": 37,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 590,
      "y": 1949,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.595,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 592,
        "y": 1956,
        "width": 36,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1798,
      "y": 1891,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "6C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.661,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 1800,
        "y": 1897,
        "width": 36,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1474,
      "y": 2038,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "6C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.57,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 1475,
        "y": 2045,
        "width": 36,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 766,
      "y": 448,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 768,
        "y": 453,
        "width": 35,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1385,
      "y": 2111,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "6D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.667,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (1 pk 7400)",
      "found": {
        "x": 1387,
        "y": 2112,
        "width": 29,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1651,
      "y": 477,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.693,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 1652,
        "y": 482,
        "width": 36,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1414,
      "y": 2185,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter drawn with one diagonal and no triangle, the symbol of the open-collector inverter, unlike 10C, 2B and 6C; the parts list has only 4 pk 7414 for the four inverter packs and no open-collector inverter, type left empty",
      "found": {
        "x": 1416,
        "y": 2190,
        "width": 36,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1709,
      "y": 890,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.692,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 1711,
        "y": 899,
        "width": 36,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1739,
      "y": 996,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.7,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 1741,
        "y": 1001,
        "width": 33,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1621,
      "y": 888,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.703,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 1624,
        "y": 898,
        "width": 34,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 1975,
      "y": 2271,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.647,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 1977,
        "y": 2278,
        "width": 34,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 679,
      "y": 2186,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "6C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.635,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7414 for the four inverter packs 10C, 2B, 2A, 6C)",
      "found": {
        "x": 680,
        "y": 2193,
        "width": 36,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 1826,
      "y": 1011,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.518,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (1 pk 7400)",
      "found": {
        "x": 1831,
        "y": 1017,
        "width": 30,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 647,
      "y": 134,
      "width": 121,
      "height": 270,
      "kind": "chip",
      "code": "12E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "3341 written in the box; the catalogue has no 3341 file, type left empty"
    },
    {
      "source": 1,
      "x": 648,
      "y": 1083,
      "width": 121,
      "height": 239,
      "kind": "chip",
      "code": "16E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "3341 written in the box; the catalogue has no 3341 file, type left empty"
    },
    {
      "source": 1,
      "x": 1946,
      "y": 2038,
      "width": 92,
      "height": 179,
      "kind": "chip",
      "code": "4E",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "the one drawn half of a dual one-shot, 123 written in the box; type from the parts list (1 pk 74123)"
    },
    {
      "source": 1,
      "x": 1238,
      "y": 2127,
      "width": 91,
      "height": 182,
      "kind": "chip",
      "code": "8D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual flip-flop; type from the parts list (3 pk 7474: 6E, 8D, 2C)"
    },
    {
      "source": 1,
      "x": 2062,
      "y": 1510,
      "width": 91,
      "height": 181,
      "kind": "chip",
      "code": "2C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "the one drawn half of a dual flip-flop; type from the parts list (3 pk 7474: 6E, 8D, 2C)"
    },
    {
      "source": 1,
      "x": 3212,
      "y": 948,
      "width": 93,
      "height": 180,
      "kind": "chip",
      "code": "2E",
      "type": "VP12",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "VP12 written in the box"
    }
  ]
}
