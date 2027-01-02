{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 13,
    "modified": "2027-01-02T01:16:59Z"
  },
  "sheet": {
    "id": "2A47",
    "title": "CDC LINE PRINTER INTERFACE",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 61
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list as printed: 1 pk 7400, 2 7402, 1 74S04, 2 7408, 1 7414, 1 7420, 1 7430, 1 7432 (the 3 is drawn like a 9), 1 7438, 2 7474, 1 7486, 1 74123, 1 74153, 2 74155, 2 74157, 1 74S157, 2 74174, 3 8097, 4 8098, 2 8123, Totalt 32 pk. The 32 positions read on the page add up to this list, type by type.\nsheet 1: Types from the list: 1C and 18D are flip-flop boxes with 7474 pins (two halves each); 8B plain NAND boxes; 10C and 6D boxes with an X (NOR); 15C boxes with one diagonal and a triangle (inverter; the list has one 74S04 and no 7404); 1B and 17C AND boxes; 12A small boxes with a bar above and below on the filtered cable inputs (the list's one 7414; pins 1-2, 5-6, 9-8, 11-10, 13-12 fit); 12B four-input NAND; 10B eight-input NAND; 4D OR boxes; 15D rounded open-collector NAND; 10A boxes with an equal sign (exclusive OR). Pin numbers of every gate fit the catalogue pinout of its type.\nsheet 1: 2D: both halves print 123 in the box corner; written 74123 as the parts list has it. 8A prints 8097 with (8095) under it. 17A and 15A print (96) beside 8098.\nsheet 1: Connector: the names printed at circles 6-55 (BD0-BD9, BD11, BD12, BIOX, BINPUT, BCON, BINT10, BA0-BA9, BMCL, IDENT 7/6, GRANT 9/8) are the bus names catalog/connectors/nord10-io-card-backplane.json gives those pins (the page prints BIOX where the file says BIOXE). No supply circle is drawn.\nsheet 1: H: a 1 kohm resistor from a bare bar down to a diamond named H (top left of the page). Every input marked H is on this line. The bar carries no text; the same bar is printed +5V at the 1k resistor of 10A, so it is placed on +5V as inferred.\nsheet 1: 1A: pins 15 and 14 are joined by a dot on the DEQL~ line. Pins 5, 6, 7 are not on the drawing.\nsheet 1: Straps D2-D5 (text on the page: Strappefelt, D2... dev.no; Standard dev.no. 430): each is drawn as an open switch. Its right contact is a dot joined to the second input of its 10A gate (pin 5, 12, 2, 9); that end is written as pin 2. Its left end is a short line with only the name (D2 with level digit 1 ...) and nothing else on it: written as pin 1 and OPEN, the drawing does not say where it goes.\nsheet 1: At D2 and at D5 a ground symbol is drawn on the short line between the strap contact and the gate pin (10A pin 5 and 10A pin 9); at D3 and D4 there is none. This looks like the standard strapping 430 drawn in (bits 2 and 5 low). It is NOT written as a ground connection, because the 1 kohm pull-up to +5V hangs on the same point of pin 5; the two pins are kept as their own lines. OPEN: whether the ground symbols are fixed wiring or the strap setting.\nsheet 1: 1k pull-up: a full 1 kohm resistor from +5V is drawn only down to the point of 10A pin 5. It crosses the BA2~ line (pin 4) with no dot: not joined. The points of pins 12, 2 and 9 each have a short stub upward at the same x and no resistor drawn. OPEN: whether each stub stands for a 1 kohm pull-up of its own. No part is written for them.\nsheet 1: 10B inputs from the top: pin 1 = 10A pin 6, 11 = 10A pin 11, 2 = 10A pin 3, 12 = 10A pin 8, 3 = BA6~, 4 = BA7~, 5 = BA9~, 6 = 10C pin 1.\nsheet 1: 1C STROB half: pin 4 on top (H), pin 1 at the bottom, joined by a dot to the line from 1B pin 6 to 1B pin 1.\nsheet 1: 2D upper half: 0,1 uF between pins 6 and 7; 33 kohm from pin 7 to a bare bar (placed on +5V as inferred); the text 10 ms under it. 3C pins 9, 10, 11 are not on the drawing.\nsheet 1: 17A outputs: each line has a dot with a branch up to a diamond with no text of its own; the name LP0-LP5 (level digit 1) is printed at the circle on the same line.\nsheet 1: Straps I3, I4, I5 (Strappefelt: I3, I4, I5 Id.no; Standard Id.no. 3): each drawn as an open switch whose right contact is a dot joined to 8A pin 10, 14, 12 (written as pin 2). The left end is a short line with the text (GND) I3 (level digit 1) before it and no wire to anything; it is placed on GND from that printed (GND), as inferred.\nsheet 1: At each of 8A pins 10, 14 and 12 a small fork symbol (a U on a stem) stands on the line. It has no value and no text. OPEN: what it is (it stands where a pull-up would be). No part is written for it.\nsheet 1: Ground rail: circles 94, 92, 90, then 88, 86, 84, 68, 62, 64, 82, 78, 72 on one line down to a ground symbol. The fifth circle of the lower group is printed 62, and 62 is printed again at the LOAD IMAG return; by the order (68, .., 64 beside 69, 67, 65) one would expect 66 there. Written as printed: P.62.\nsheet 1: 8A pin 14 is smudged; it is the input beside output 13, and 10 and 12 are the other two, so it is read as 14.\nsheet 1: INTW~: the outputs of 15D pin 3 and 15D pin 6 are joined on one line (open-collector gates) with a 1,5 kohm resistor to a bare bar (placed on +5V as inferred).\nsheet 1: Circle 6 has no name printed (output of 4D pin 6). GRANT~ joins circles 9 and 8 with one wire and nothing else.\nsheet 1: CR~: the line from 19C pin 11 carries two dots close together (strap points; the page says CR~ kan strappes), then the dot of a 5,6 kohm resistor up to a bare bar (placed on +5V as inferred), then the name. The line is drawn unbroken, so pin 11 is on CR~. OPEN: what the two strap points are strapped to.\nsheet 1: 12B pins 1 and 2 are joined by a dot on the A4~ line. 19C pins 4, 7, 9, 10 are not on the drawing.\nsheet 1: LP6, LP7, LP8: the line from 15A pin 3, 5, 7 ends in a dot with a branch up to a diamond; then there is a GAP, and a second dot with a line to circle 69, 67, 65. The name LP6, LP7, LP8 (level digit 1) is printed at the circle. The two dots look like strap points; no strap is drawn. The chip side (with the diamond) is written as LP6, LP7, LP8, because the diamond is what carries the name to 5C and 5A; the circles are kept apart as P_69, P_67, P_65. The pins 15A.3, 15A.5, 15A.7 are on the inferred line for this reason.\nsheet 1: 15B pins 14 and 15 are not on the drawing.\nsheet 1: LINE_READY is printed LINE READY (two words, level digit 1); LOADIM is printed LOAD IM and LOADIM; the cable names below are printed READY, LINE READY, LOAD IMAG, CHREQ, each with level digit 0.\nsheet 1: DEINPUT~: INPUT~ through 220 ohm to the point of 3A pin 1 and 5A pin 1; a 330 pF capacitor goes from that point up and to the left and ends in a small mark of two short bars with no text. OPEN: what that end (C-5A-1 pin 1) is tied to.\nsheet 1: 5B pins 14 and 12 are joined by a dot and go to a ground symbol.\nsheet 1: Each cable input: circle, 47 ohm, then a point with 330 pF to ground and the 12A input; the circle under it (74, 70, 62, 80) goes to the same ground point.\nsheet 1: LOAD IM: the line from 12A pin 2 ends in a dot. After a GAP a second dot starts the line named LOADIM (level digit 1); from that dot a line goes down through another dot to a ground symbol. The page says LOAD IM kan str. til GND (can be strapped to ground). So 12A pin 2 is NOT joined to LOADIM on the drawing, and LOADIM is drawn to ground through strap points. LOADIM is kept as its own line and not written on GND. OPEN: which of the two straps (to 12A pin 2, to ground) is fitted.\nsheet 1: 4D pin 3 (ERR): the printed digit at the output is closed at the top and looks like a 9; pin 9 is the A4~ input of another 4D gate, and the inputs here are 2 and 1, so it is pin 3. On the inferred line.\nsheet 1: 6D pin 1 (inputs ILLCC~ and LOADIM): the output is a short line that ends with no name and no part.\nsheet 1: 2D lower half (MCP): 1000 pF between pins 14 and 15; 33 kohm from pin 15 to a bare bar (placed on +5V as inferred); the text 7 us under it.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nsheet 1: Strap field text on the page (dashed box): Strappefelt; D2, D3, D4, D5 dev.no. (the first two letters look like P2, P3); I3, I4, I5 Id.no.; CR~ kan strappes; LOAD IM kan str. til GND; Standard dev.no. 430, Id.no. 3. Beside it: SPE~ = 0 A = 0-37; ILCC~ = 0 A = 0-17; CC~ = 0 A = 10-17; ILLCA = 1 A = 0-17 untatt CR, LF, FF, HT; LINC = 1 A = 10-17, 30-37.\nPins drawn as unconnected stubs: 6D.1\nOPEN, pins not settled from the drawing (left out of every net): C-5A-1.1 D2.1 D3.1 D4.1 D5.1"
  },
  "parts": [
    {
      "ref": "8C",
      "type": "8123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19B",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "8123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "74155",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "74155",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19A",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17C",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "74S04",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "7414",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "C-12A-1",
      "type": "C",
      "confidence": "read",
      "value": "330PF",
      "page": "1"
    },
    {
      "ref": "C-12A-2",
      "type": "C",
      "confidence": "read",
      "value": "330PF",
      "page": "1"
    },
    {
      "ref": "C-12A-3",
      "type": "C",
      "confidence": "read",
      "value": "330PF",
      "page": "1"
    },
    {
      "ref": "C-12A-4",
      "type": "C",
      "confidence": "read",
      "value": "330PF",
      "page": "1"
    },
    {
      "ref": "C-12C-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-12C-2",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-2D-1",
      "type": "C",
      "confidence": "read",
      "value": "0.1UF",
      "page": "1"
    },
    {
      "ref": "C-2D-2",
      "type": "C",
      "confidence": "read",
      "value": "1000PF",
      "page": "1"
    },
    {
      "ref": "C-5A-1",
      "type": "C",
      "confidence": "read",
      "value": "330PF",
      "page": "1"
    },
    {
      "ref": "D2",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D3",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D4",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D5",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "I3",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "I4",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "I5",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-12A-1",
      "type": "R",
      "confidence": "read",
      "value": "47OHM",
      "page": "1"
    },
    {
      "ref": "R-12A-2",
      "type": "R",
      "confidence": "read",
      "value": "47OHM",
      "page": "1"
    },
    {
      "ref": "R-12A-3",
      "type": "R",
      "confidence": "read",
      "value": "47OHM",
      "page": "1"
    },
    {
      "ref": "R-12A-4",
      "type": "R",
      "confidence": "read",
      "value": "47OHM",
      "page": "1"
    },
    {
      "ref": "R-15D-1",
      "type": "R",
      "confidence": "read",
      "value": "1.5KOHM",
      "page": "1"
    },
    {
      "ref": "R-19C-1",
      "type": "R",
      "confidence": "read",
      "value": "5.6KOHM",
      "page": "1"
    },
    {
      "ref": "R-1A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-2D-1",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-2D-2",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-5A-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "10A/6",
      "part": "10A",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10A/11",
      "part": "10A",
      "kind": "other",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10A/3",
      "part": "10A",
      "kind": "other",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "10A/8",
      "part": "10A",
      "kind": "other",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10B/8",
      "part": "10B",
      "kind": "nand",
      "inputs": [
        1,
        11,
        2,
        12,
        3,
        4,
        5,
        6
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10C/1",
      "part": "10C",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "10C/4",
      "part": "10C",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10C/10",
      "part": "10C",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10C/13",
      "part": "10C",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "15C/12",
      "part": "15C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "15C/8",
      "part": "15C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15C/4",
      "part": "15C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "15C/6",
      "part": "15C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "15C/2",
      "part": "15C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "15C/10",
      "part": "15C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "1B/8",
      "part": "1B",
      "kind": "and",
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
      "kind": "and",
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
      "kind": "and",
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
      "kind": "and",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "17C/6",
      "part": "17C",
      "kind": "and",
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
      "kind": "and",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17C/11",
      "part": "17C",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "17C/3",
      "part": "17C",
      "kind": "and",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8B/8",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8B/11",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8B/6",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12B/6",
      "part": "12B",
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
      "id": "12B/8",
      "part": "12B",
      "kind": "nand",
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
      "id": "4D/11",
      "part": "4D",
      "kind": "or",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "4D/6",
      "part": "4D",
      "kind": "or",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4D/8",
      "part": "4D",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4D/3",
      "part": "4D",
      "kind": "or",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6D/13",
      "part": "6D",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "6D/1",
      "part": "6D",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "15D/3",
      "part": "15D",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "15D/6",
      "part": "15D",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "15D/11",
      "part": "15D",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12A/10",
      "part": "12A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "12A/6",
      "part": "12A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12A/12",
      "part": "12A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "12A/2",
      "part": "12A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "12A/8",
      "part": "12A",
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
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-1A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-10A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-2D-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-15D-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-19C-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-2D-2.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "R-1A-1.2",
          "confidence": "read"
        },
        {
          "at": "1A.1",
          "confidence": "read"
        },
        {
          "at": "1C.4",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        },
        {
          "at": "18D.1",
          "confidence": "read"
        },
        {
          "at": "18D.13",
          "confidence": "read"
        },
        {
          "at": "1C.13",
          "confidence": "read"
        },
        {
          "at": "2D.11",
          "confidence": "read"
        },
        {
          "at": "3C.2",
          "confidence": "read"
        },
        {
          "at": "19B.5",
          "confidence": "read"
        },
        {
          "at": "19B.11",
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
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "17B.13",
          "confidence": "read"
        },
        {
          "at": "15B.1",
          "confidence": "read"
        },
        {
          "at": "2D.2",
          "confidence": "read"
        },
        {
          "at": "2D.3",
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
          "at": "1A.13",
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
          "at": "1A.3",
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
          "at": "1A.15",
          "confidence": "read"
        },
        {
          "at": "1A.14",
          "confidence": "read"
        },
        {
          "at": "10B.8",
          "confidence": "read"
        },
        {
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "8C.15",
          "confidence": "read"
        },
        {
          "at": "5C.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "1A.2",
          "confidence": "read"
        },
        {
          "at": "2D.9",
          "confidence": "read"
        },
        {
          "at": "3C.6",
          "confidence": "read"
        },
        {
          "at": "3C.15",
          "confidence": "read"
        },
        {
          "at": "19B.15",
          "confidence": "read"
        },
        {
          "at": "17A.1",
          "confidence": "read"
        },
        {
          "at": "17A.15",
          "confidence": "read"
        },
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "I3.1",
          "confidence": "inferred"
        },
        {
          "at": "I4.1",
          "confidence": "inferred"
        },
        {
          "at": "I5.1",
          "confidence": "inferred"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "C-12C-1.2",
          "confidence": "read"
        },
        {
          "at": "C-12C-2.2",
          "confidence": "read"
        },
        {
          "at": "12C.15",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "5C.11",
          "confidence": "read"
        },
        {
          "at": "17B.11",
          "confidence": "read"
        },
        {
          "at": "17B.15",
          "confidence": "read"
        },
        {
          "at": "15A.1",
          "confidence": "read"
        },
        {
          "at": "15A.15",
          "confidence": "read"
        },
        {
          "at": "3B.1",
          "confidence": "read"
        },
        {
          "at": "3B.14",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "5B.14",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "C-12A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "C-12A-2.2",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "C-12A-3.2",
          "confidence": "read"
        },
        {
          "at": "C-12A-4.2",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WC",
      "active": "low",
      "printed": "WC~",
      "pins": [
        {
          "at": "1A.9",
          "confidence": "read"
        },
        {
          "at": "10C.6",
          "confidence": "read"
        },
        {
          "at": "18D.3",
          "confidence": "read"
        },
        {
          "at": "18D.11",
          "confidence": "read"
        },
        {
          "at": "1C.11",
          "confidence": "read"
        },
        {
          "at": "4D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RS",
      "active": "low",
      "printed": "RS~",
      "pins": [
        {
          "at": "1A.10",
          "confidence": "read"
        },
        {
          "at": "1B.13",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "5C.1",
          "confidence": "read"
        },
        {
          "at": "3A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_11",
      "active": "none",
      "pins": [
        {
          "at": "1A.11",
          "confidence": "read"
        },
        {
          "at": "15C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WD",
      "active": "high",
      "pins": [
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "19A.9",
          "confidence": "read"
        },
        {
          "at": "15B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RD",
      "active": "low",
      "printed": "RD~",
      "pins": [
        {
          "at": "1A.12",
          "confidence": "read"
        },
        {
          "at": "3C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BAINT",
      "active": "low",
      "printed": "BAINT~",
      "pins": [
        {
          "at": "1A.4",
          "confidence": "read"
        },
        {
          "at": "10C.9",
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
          "at": "10A.4",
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
          "at": "10A.13",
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
          "at": "10A.1",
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
          "at": "10A.10",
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
          "at": "10B.3",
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
          "at": "10B.4",
          "confidence": "read"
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
          "at": "10B.5",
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
          "at": "10C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BIOX",
      "active": "low",
      "printed": "BIOX~",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "10C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_1",
      "active": "none",
      "pins": [
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "10B.6",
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
          "at": "10B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_11",
      "active": "none",
      "pins": [
        {
          "at": "10A.11",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_3",
      "active": "none",
      "pins": [
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_8",
      "active": "none",
      "pins": [
        {
          "at": "10A.8",
          "confidence": "read"
        },
        {
          "at": "10B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_5",
      "active": "none",
      "pins": [
        {
          "at": "10A.5",
          "confidence": "read"
        },
        {
          "at": "R-10A-1.2",
          "confidence": "read"
        },
        {
          "at": "D2.2",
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
          "at": "D3.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_2",
      "active": "none",
      "pins": [
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "D4.2",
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
          "at": "D5.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A2",
      "active": "low",
      "printed": "A2~",
      "pins": [
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "19B.10",
          "confidence": "read"
        },
        {
          "at": "19C.15",
          "confidence": "read"
        },
        {
          "at": "19C.1",
          "confidence": "read"
        },
        {
          "at": "3B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_4",
      "active": "none",
      "pins": [
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "1B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INH",
      "active": "high",
      "pins": [
        {
          "at": "15C.9",
          "confidence": "read"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        },
        {
          "at": "3A.14",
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
          "at": "17C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RFT",
      "active": "high",
      "pins": [
        {
          "at": "17C.4",
          "confidence": "read"
        },
        {
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "15D.1",
          "confidence": "read"
        },
        {
          "at": "8C.14",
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
          "at": "1B.10",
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
          "at": "1C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STROB",
      "active": "high",
      "pins": [
        {
          "at": "1C.5",
          "confidence": "read"
        },
        {
          "at": "2D.10",
          "confidence": "read"
        },
        {
          "at": "3C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_6",
      "active": "none",
      "pins": [
        {
          "at": "1C.6",
          "confidence": "read"
        },
        {
          "at": "1B.2",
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
          "at": "1C.1",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENCHREQ",
      "active": "high",
      "pins": [
        {
          "at": "1B.5",
          "confidence": "read"
        },
        {
          "at": "3C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCP",
      "active": "low",
      "printed": "MCP~",
      "pins": [
        {
          "at": "1B.4",
          "confidence": "read"
        },
        {
          "at": "2D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TERD",
      "active": "low",
      "printed": "TERD~",
      "pins": [
        {
          "at": "1B.12",
          "confidence": "read"
        },
        {
          "at": "3C.4",
          "confidence": "read"
        },
        {
          "at": "5A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TERDRS",
      "active": "low",
      "printed": "TERDRS~",
      "pins": [
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "12C.6",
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
          "at": "18D.2",
          "confidence": "read"
        },
        {
          "at": "19B.13",
          "confidence": "read"
        },
        {
          "at": "19C.13",
          "confidence": "read"
        },
        {
          "at": "3B.3",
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
          "at": "18D.12",
          "confidence": "read"
        },
        {
          "at": "19B.6",
          "confidence": "read"
        },
        {
          "at": "19C.3",
          "confidence": "read"
        },
        {
          "at": "3B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A3",
      "active": "low",
      "printed": "A3~",
      "pins": [
        {
          "at": "1C.12",
          "confidence": "read"
        },
        {
          "at": "19B.3",
          "confidence": "read"
        },
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "4D.12",
          "confidence": "read"
        },
        {
          "at": "3B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INTRFT",
      "active": "high",
      "pins": [
        {
          "at": "18D.6",
          "confidence": "read"
        },
        {
          "at": "15D.2",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INTERR",
      "active": "high",
      "pins": [
        {
          "at": "18D.8",
          "confidence": "read"
        },
        {
          "at": "15D.5",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "1C.8",
          "confidence": "read"
        },
        {
          "at": "3C.1",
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
          "at": "18D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17C_11",
      "active": "none",
      "pins": [
        {
          "at": "17C.11",
          "confidence": "read"
        },
        {
          "at": "18D.10",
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
          "at": "17C.10",
          "confidence": "read"
        },
        {
          "at": "17C.12",
          "confidence": "read"
        },
        {
          "at": "1C.10",
          "confidence": "read"
        },
        {
          "at": "17C.3",
          "confidence": "read"
        },
        {
          "at": "2D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_8",
      "active": "none",
      "pins": [
        {
          "at": "8B.8",
          "confidence": "read"
        },
        {
          "at": "17C.9",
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
          "at": "17C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDR",
      "active": "high",
      "pins": [
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "15C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERR",
      "active": "high",
      "pins": [
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "15D.4",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "read"
        },
        {
          "at": "4D.3",
          "confidence": "inferred"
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
          "at": "C-2D-1.1",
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
      "name": "CHSIM",
      "active": "high",
      "pins": [
        {
          "at": "2D.12",
          "confidence": "read"
        },
        {
          "at": "3C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENSTROB",
      "active": "high",
      "pins": [
        {
          "at": "3C.7",
          "confidence": "read"
        },
        {
          "at": "15A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CHREQ",
      "active": "high",
      "pins": [
        {
          "at": "3C.14",
          "confidence": "read"
        },
        {
          "at": "12A.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LF",
      "active": "low",
      "printed": "LF~",
      "pins": [
        {
          "at": "19B.14",
          "confidence": "read"
        },
        {
          "at": "19C.6",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ILLCC",
      "active": "low",
      "printed": "ILLCC~",
      "pins": [
        {
          "at": "19B.1",
          "confidence": "read"
        },
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "4D.13",
          "confidence": "read"
        },
        {
          "at": "17B.14",
          "confidence": "read"
        },
        {
          "at": "6D.11",
          "confidence": "read"
        },
        {
          "at": "6D.2",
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
          "at": "19A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_7",
      "active": "none",
      "pins": [
        {
          "at": "19B.7",
          "confidence": "read"
        },
        {
          "at": "19A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_9",
      "active": "none",
      "pins": [
        {
          "at": "19B.9",
          "confidence": "read"
        },
        {
          "at": "19A.4",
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
          "at": "19A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A4",
      "active": "low",
      "printed": "A4~",
      "pins": [
        {
          "at": "19A.13",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "5B.3",
          "confidence": "read"
        },
        {
          "at": "4D.9",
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
          "at": "19A.14",
          "confidence": "read"
        },
        {
          "at": "17B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_10",
      "active": "none",
      "pins": [
        {
          "at": "19A.10",
          "confidence": "read"
        },
        {
          "at": "17A.10",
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
          "at": "17A.6",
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
          "at": "17A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_2",
      "active": "none",
      "pins": [
        {
          "at": "19A.2",
          "confidence": "read"
        },
        {
          "at": "17A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_12",
      "active": "none",
      "pins": [
        {
          "at": "19A.12",
          "confidence": "read"
        },
        {
          "at": "17A.12",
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
          "at": "17A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LP0",
      "active": "high",
      "pins": [
        {
          "at": "17A.9",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LP1",
      "active": "high",
      "pins": [
        {
          "at": "17A.7",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "8C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LP2",
      "active": "high",
      "pins": [
        {
          "at": "17A.5",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "8C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LP3",
      "active": "high",
      "pins": [
        {
          "at": "17A.3",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LP4",
      "active": "high",
      "pins": [
        {
          "at": "17A.11",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "5C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LP5",
      "active": "high",
      "pins": [
        {
          "at": "17A.13",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "5C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDR",
      "active": "low",
      "printed": "IDR~",
      "pins": [
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "8A.15",
          "confidence": "read"
        },
        {
          "at": "12C.12",
          "confidence": "read"
        },
        {
          "at": "C-12C-1.1",
          "confidence": "read"
        },
        {
          "at": "15C.3",
          "confidence": "read"
        },
        {
          "at": "5B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "E0",
      "active": "high",
      "pins": [
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "3A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "E1",
      "active": "high",
      "pins": [
        {
          "at": "8A.5",
          "confidence": "read"
        },
        {
          "at": "8C.7",
          "confidence": "read"
        },
        {
          "at": "3A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "E2",
      "active": "high",
      "pins": [
        {
          "at": "8A.7",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "3A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "E3",
      "active": "high",
      "pins": [
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "3A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "E4",
      "active": "high",
      "pins": [
        {
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "5C.7",
          "confidence": "read"
        },
        {
          "at": "5A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "E5",
      "active": "high",
      "pins": [
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "5C.4",
          "confidence": "read"
        },
        {
          "at": "5A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_10",
      "active": "none",
      "pins": [
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "I3.2",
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
          "at": "I4.2",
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
          "at": "I5.2",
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
          "at": "12C.14",
          "confidence": "read"
        },
        {
          "at": "12C.5",
          "confidence": "read"
        },
        {
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "15C.6",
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
          "at": "12C.7",
          "confidence": "read"
        },
        {
          "at": "3B.12",
          "confidence": "read"
        },
        {
          "at": "R-5A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CON",
      "active": "low",
      "printed": "CON~",
      "pins": [
        {
          "at": "12C.4",
          "confidence": "read"
        },
        {
          "at": "C-12C-2.1",
          "confidence": "read"
        },
        {
          "at": "3B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT",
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
          "at": "15C.5",
          "confidence": "read"
        },
        {
          "at": "4D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_10",
      "active": "none",
      "pins": [
        {
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INTW",
      "active": "low",
      "printed": "INTW~",
      "pins": [
        {
          "at": "10C.8",
          "confidence": "read"
        },
        {
          "at": "15D.3",
          "confidence": "read"
        },
        {
          "at": "15D.6",
          "confidence": "read"
        },
        {
          "at": "R-15D-1.1",
          "confidence": "read"
        },
        {
          "at": "15C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT",
      "active": "low",
      "printed": "IDENT~",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "4D.4",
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
          "at": "P.6",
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
      "name": "15C_2",
      "active": "none",
      "pins": [
        {
          "at": "15C.2",
          "confidence": "read"
        },
        {
          "at": "15D.12",
          "confidence": "read"
        },
        {
          "at": "15D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINT10",
      "active": "low",
      "printed": "BINT10~",
      "pins": [
        {
          "at": "15D.11",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "NOREADY",
      "active": "high",
      "pins": [
        {
          "at": "5C.2",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "4D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LOADIM",
      "active": "high",
      "pins": [
        {
          "at": "5C.14",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "read"
        },
        {
          "at": "6D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LP6",
      "active": "high",
      "pins": [
        {
          "at": "5C.13",
          "confidence": "read"
        },
        {
          "at": "15A.3",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "E6",
      "active": "high",
      "pins": [
        {
          "at": "5C.12",
          "confidence": "read"
        },
        {
          "at": "5A.6",
          "confidence": "read"
        },
        {
          "at": "5B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LP7",
      "active": "high",
      "pins": [
        {
          "at": "5C.10",
          "confidence": "read"
        },
        {
          "at": "15A.5",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "E7",
      "active": "high",
      "pins": [
        {
          "at": "5C.9",
          "confidence": "read"
        },
        {
          "at": "5A.10",
          "confidence": "read"
        },
        {
          "at": "5B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A5",
      "active": "low",
      "printed": "A5~",
      "pins": [
        {
          "at": "8B.4",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "17B.3",
          "confidence": "read"
        },
        {
          "at": "5B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A6",
      "active": "low",
      "printed": "A6~",
      "pins": [
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        },
        {
          "at": "15B.4",
          "confidence": "read"
        },
        {
          "at": "5B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SPE",
      "active": "low",
      "printed": "SPE~",
      "pins": [
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "17B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LINC",
      "active": "high",
      "pins": [
        {
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "17B.5",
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
          "at": "4D.11",
          "confidence": "read"
        },
        {
          "at": "19C.14",
          "confidence": "read"
        },
        {
          "at": "19C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CR",
      "active": "low",
      "printed": "CR~",
      "pins": [
        {
          "at": "19C.11",
          "confidence": "read"
        },
        {
          "at": "R-19C-1.2",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FF",
      "active": "low",
      "printed": "FF~",
      "pins": [
        {
          "at": "19C.12",
          "confidence": "read"
        },
        {
          "at": "17B.6",
          "confidence": "read"
        },
        {
          "at": "17B.4",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HT",
      "active": "low",
      "printed": "HT~",
      "pins": [
        {
          "at": "19C.5",
          "confidence": "read"
        },
        {
          "at": "15C.11",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HT",
      "active": "high",
      "pins": [
        {
          "at": "15C.10",
          "confidence": "read"
        },
        {
          "at": "17B.10",
          "confidence": "read"
        },
        {
          "at": "17B.12",
          "confidence": "read"
        },
        {
          "at": "17B.1",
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
          "at": "17B.9",
          "confidence": "read"
        },
        {
          "at": "15B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OKCC",
      "active": "high",
      "pins": [
        {
          "at": "12B.8",
          "confidence": "read"
        },
        {
          "at": "6D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ILLCA",
      "active": "high",
      "pins": [
        {
          "at": "6D.13",
          "confidence": "read"
        },
        {
          "at": "15B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A7",
      "active": "low",
      "printed": "A7~",
      "pins": [
        {
          "at": "15B.6",
          "confidence": "read"
        },
        {
          "at": "5B.9",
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
          "at": "15B.3",
          "confidence": "read"
        },
        {
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "P.21",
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
          "at": "15A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_7",
      "active": "none",
      "pins": [
        {
          "at": "15B.7",
          "confidence": "read"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_2",
      "active": "none",
      "pins": [
        {
          "at": "15B.2",
          "confidence": "read"
        },
        {
          "at": "15A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_12",
      "active": "none",
      "pins": [
        {
          "at": "15B.12",
          "confidence": "read"
        },
        {
          "at": "15A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCP",
      "active": "high",
      "pins": [
        {
          "at": "15A.12",
          "confidence": "read"
        },
        {
          "at": "2D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LP8",
      "active": "high",
      "pins": [
        {
          "at": "15A.7",
          "confidence": "inferred"
        },
        {
          "at": "5A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_69",
      "active": "none",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_67",
      "active": "none",
      "pins": [
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_65",
      "active": "none",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LCB",
      "active": "high",
      "pins": [
        {
          "at": "15A.9",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "5A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LSTROB",
      "active": "low",
      "printed": "LSTROB~",
      "pins": [
        {
          "at": "15A.13",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LMCP",
      "active": "low",
      "printed": "LMCP~",
      "pins": [
        {
          "at": "15A.11",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEINPUT",
      "active": "low",
      "printed": "DEINPUT~",
      "pins": [
        {
          "at": "3A.1",
          "confidence": "read"
        },
        {
          "at": "R-5A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-5A-1.2",
          "confidence": "read"
        },
        {
          "at": "5A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LINE_READY",
      "active": "high",
      "pins": [
        {
          "at": "3A.12",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD0",
      "active": "low",
      "printed": "BD0~",
      "pins": [
        {
          "at": "3A.3",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "3B.2",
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
          "at": "3A.5",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "3B.4",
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
          "at": "3A.7",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "3B.6",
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
          "at": "3A.9",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "3B.10",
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
          "at": "3A.11",
          "confidence": "read"
        },
        {
          "at": "P.25",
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
          "at": "3A.13",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINPUT",
      "active": "low",
      "printed": "BINPUT~",
      "pins": [
        {
          "at": "3B.11",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCON",
      "active": "low",
      "printed": "BCON~",
      "pins": [
        {
          "at": "3B.13",
          "confidence": "read"
        },
        {
          "at": "P.23",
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
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "5B.2",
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
          "at": "5A.5",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "5B.4",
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
          "at": "5A.7",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "5B.6",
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
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "5B.10",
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
          "at": "5A.13",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READY",
      "active": "low",
      "printed": "READY~",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "R-12A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_11",
      "active": "none",
      "pins": [
        {
          "at": "R-12A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-12A-1.1",
          "confidence": "read"
        },
        {
          "at": "12A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_10",
      "active": "none",
      "pins": [
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LINE_READY",
      "active": "low",
      "printed": "LINE_READY~",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "R-12A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_13",
      "active": "none",
      "pins": [
        {
          "at": "R-12A-2.2",
          "confidence": "read"
        },
        {
          "at": "C-12A-2.1",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LOAD_IMAG",
      "active": "low",
      "printed": "LOAD_IMAG~",
      "pins": [
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "R-12A-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_1",
      "active": "none",
      "pins": [
        {
          "at": "R-12A-3.2",
          "confidence": "read"
        },
        {
          "at": "C-12A-3.1",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_2",
      "active": "none",
      "pins": [
        {
          "at": "12A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CHREQ",
      "active": "low",
      "printed": "CHREQ~",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "R-12A-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_9",
      "active": "none",
      "pins": [
        {
          "at": "R-12A-4.2",
          "confidence": "read"
        },
        {
          "at": "C-12A-4.1",
          "confidence": "read"
        },
        {
          "at": "12A.9",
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
          "at": "17C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMCL",
      "active": "low",
      "printed": "BMCL~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "17C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_14",
      "active": "none",
      "pins": [
        {
          "at": "2D.14",
          "confidence": "read"
        },
        {
          "at": "C-2D-2.1",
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
          "at": "C-2D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-2D-2.1",
          "confidence": "read"
        }
      ]
    }
  ],
  "connectors": [
    {
      "ref": "P",
      "catalog": "nord10-io-card-backplane",
      "use": "the circled numbers: bus pins 6-55 and the card's own cable pins 62-95 (line printer)"
    }
  ],
  "board": {
    "number": "1047",
    "partNumber": "322046",
    "title": "CDC Line Printer Interface",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "CDC line printer interface.",
    "printVersion": "III",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "III",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1047-cdc-line-printer-interface-files/sources/2A47-p61.png",
      "title": "2A47 CDC LINE PRINTER INTERFACE (book page 61)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 61,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "1047-cdc-line-printer-interface-files/photos/322046-component-side-III-old.jpg",
      "side": "component",
      "version": "III",
      "variant": "old",
      "caption": "Component side, PCB version III, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read",
        "quote": "picture nd-322046-1.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2580,
          "y": 455,
          "width": 110,
          "height": 340,
          "code": "19?",
          "print": "SN74174N F7818",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 426,
          "y": 460,
          "width": 115,
          "height": 345,
          "code": "3?",
          "print": "SN74368AN F 7823",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 693,
          "y": 460,
          "width": 112,
          "height": 342,
          "code": "5?",
          "print": "SN74368AN F 7823",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2297,
          "y": 492,
          "width": 120,
          "height": 354,
          "code": "17?",
          "print": "SN74368AN F 7823",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 155,
          "y": 495,
          "width": 115,
          "height": 340,
          "code": "1?",
          "print": "SN74155N 7810 UK",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box was the top half only - Claude, 2026-12-23"
        },
        {
          "x": 106,
          "y": 685,
          "width": 164,
          "height": 164,
          "code": "1?",
          "state": "rejected",
          "comment": "half-chip box, the same SN74155N as box 5 - Claude, 2026-12-23"
        },
        {
          "x": 1105,
          "y": 510,
          "width": 105,
          "height": 335,
          "code": "8?",
          "print": "SN74367AN F 7814",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box was the top of the chip only - Claude, 2026-12-23"
        },
        {
          "x": 1102,
          "y": 644,
          "width": 103,
          "height": 201,
          "code": "8?",
          "state": "rejected",
          "comment": "half-chip box, the same SN74367AN as box 7 - Claude, 2026-12-23"
        },
        {
          "x": 1367,
          "y": 529,
          "width": 106,
          "height": 342,
          "code": "10?",
          "print": "SN7486N UK 7818",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2032,
          "y": 544,
          "width": 112,
          "height": 345,
          "code": "15?",
          "print": "SN74368AN F 7823",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1650,
          "y": 615,
          "width": 105,
          "height": 335,
          "code": "12?",
          "print": "SN7414N 78 23",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2562,
          "y": 1071,
          "width": 132,
          "height": 345,
          "code": "19?",
          "print": "INDONESIA",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "type number too faint to read - Claude, 2026-12-23"
        },
        {
          "x": 2580,
          "y": 1645,
          "width": 110,
          "height": 335,
          "code": "19?",
          "print": "SN74155N 7810 UK",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2405,
          "y": 2110,
          "width": 110,
          "height": 335,
          "code": "18?",
          "print": "SN7474N UK 7945",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box was the lower part of the chip only - Claude, 2026-12-23"
        },
        {
          "x": 160,
          "y": 1055,
          "width": 115,
          "height": 335,
          "code": "1?",
          "print": "SN7408N F 7818",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 431,
          "y": 1033,
          "width": 112,
          "height": 336,
          "code": "3?",
          "print": "SN74367AN F 7814",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 702,
          "y": 1036,
          "width": 109,
          "height": 331,
          "code": "5?",
          "print": "SN74367AN F 7814",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2030,
          "y": 1125,
          "width": 110,
          "height": 330,
          "code": "15?",
          "print": "SN74174N F7818",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2310,
          "y": 1085,
          "width": 110,
          "height": 325,
          "code": "17?",
          "print": "F-74153PC 7818 SINGAPORE",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1105,
          "y": 1150,
          "width": 105,
          "height": 330,
          "code": "8?",
          "print": "SN7400N 7810 UK",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1370,
          "y": 1150,
          "width": 105,
          "height": 325,
          "code": "10?",
          "print": "SN7430N F 7818",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box was the top of the chip only - Claude, 2026-12-23"
        },
        {
          "x": 1650,
          "y": 1150,
          "width": 105,
          "height": 330,
          "code": "12?",
          "print": "SN7420N F 7818",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 705,
          "y": 1540,
          "width": 110,
          "height": 375,
          "code": "5?",
          "print": "DM8123N 809",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 435,
          "y": 1555,
          "width": 110,
          "height": 330,
          "code": "3?",
          "print": "F 74107PC 7827 INDONESIA",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2305,
          "y": 1620,
          "width": 100,
          "height": 335,
          "code": "17?",
          "print": "SN7408N F 7818",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2025,
          "y": 1575,
          "width": 115,
          "height": 335,
          "code": "15?",
          "print": "F 7400PC 7822 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 160,
          "y": 1580,
          "width": 115,
          "height": 330,
          "code": "1?",
          "print": "F 7474PC INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1105,
          "y": 1625,
          "width": 105,
          "height": 365,
          "code": "8?",
          "print": "DM8123N 740",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "print faint - Claude, 2026-12-23"
        },
        {
          "x": 1370,
          "y": 1665,
          "width": 105,
          "height": 330,
          "code": "10?",
          "print": "SN7402N G7827",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1655,
          "y": 1685,
          "width": 105,
          "height": 330,
          "code": "12?",
          "print": "SN74S157N UK 7832",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 300,
          "y": 2080,
          "width": 110,
          "height": 335,
          "code": "2?",
          "print": "SN74123N UK 7827",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2025,
          "y": 2055,
          "width": 115,
          "height": 340,
          "code": "15?",
          "print": "SN7438N F 7827",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 570,
          "y": 2055,
          "width": 110,
          "height": 335,
          "code": "4?",
          "print": "SN7432N G7827",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 835,
          "y": 2055,
          "width": 110,
          "height": 335,
          "code": "6?",
          "print": "SN7402N G7827",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1047-cdc-line-printer-interface-files/photos/322046-solder-side-III-old.jpg",
      "side": "solder",
      "version": "III",
      "variant": "old",
      "caption": "Solder side, PCB version III, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read",
        "quote": "picture nd-322046-2.jpg on the board's page"
      }
    },
    {
      "file": "1047-cdc-line-printer-interface-files/photos/322046-component-side-III-new.jpg",
      "side": "component",
      "version": "III",
      "variant": "new",
      "caption": "Component side, PCB version III, new",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read",
        "quote": "picture nd-322046-3.jpg on the board's page"
      },
      "chips": [
        {
          "x": 139,
          "y": 331,
          "width": 242,
          "height": 100,
          "code": "1?",
          "state": "rejected",
          "comment": "capacitor, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 165,
          "y": 530,
          "width": 115,
          "height": 330,
          "code": "1?",
          "print": "F 74155PC 8220 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2369,
          "y": 320,
          "width": 192,
          "height": 94,
          "code": "18?",
          "state": "rejected",
          "comment": "capacitor, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 430,
          "y": 500,
          "width": 115,
          "height": 320,
          "code": "3?",
          "print": "DM74368N DM8098N P8333",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2515,
          "y": 500,
          "width": 105,
          "height": 320,
          "code": "19?",
          "print": "SN74174N B 8250 EL SALVADOR",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 695,
          "y": 500,
          "width": 110,
          "height": 325,
          "code": "5?",
          "print": "DM74368N DM8098N P8333",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box was the top of the chip only - Claude, 2026-12-23"
        },
        {
          "x": 690,
          "y": 673,
          "width": 142,
          "height": 175,
          "code": "5?",
          "state": "rejected",
          "comment": "half-chip box, the same DM74368N as box 6 - Claude, 2026-12-23"
        },
        {
          "x": 2250,
          "y": 545,
          "width": 105,
          "height": 315,
          "code": "17?",
          "print": "DM74368N DM8098N P8333",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1095,
          "y": 540,
          "width": 110,
          "height": 330,
          "code": "8?",
          "print": "SN74367AN 8022 EL SALVADOR",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1600,
          "y": 645,
          "width": 105,
          "height": 330,
          "code": "12?",
          "print": "74LS14PC 8121 SINGAPORE",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "print faint - Claude, 2026-12-23"
        },
        {
          "x": 1350,
          "y": 565,
          "width": 110,
          "height": 325,
          "code": "10?",
          "print": "SN7486N 245A EL SALVADOR",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1990,
          "y": 590,
          "width": 105,
          "height": 320,
          "code": "15?",
          "print": "DM74368N DM8098N P8333",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box was part of the chip only - Claude, 2026-12-23"
        },
        {
          "x": 170,
          "y": 1080,
          "width": 110,
          "height": 320,
          "code": "1?",
          "print": "SN7408N 245A EL SALVADOR",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 435,
          "y": 1060,
          "width": 110,
          "height": 330,
          "code": "3?",
          "print": "SN74367AN 8022 EL SALVADOR",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 701,
          "y": 1060,
          "width": 116,
          "height": 339,
          "code": "5?",
          "print": "SN74367AN 8022 EL SALVADOR",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2515,
          "y": 1105,
          "width": 100,
          "height": 315,
          "code": "19?",
          "print": "SN74157N 224 X BRAZIL",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2250,
          "y": 1110,
          "width": 100,
          "height": 310,
          "code": "17?",
          "print": "DM74153N P215",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1985,
          "y": 1150,
          "width": 105,
          "height": 320,
          "code": "15?",
          "print": "SN74174N B 8250 EL SALVADOR",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1090,
          "y": 1165,
          "width": 110,
          "height": 330,
          "code": "8?",
          "print": "SN7400N 8249B PORTUGAL",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1339,
          "y": 1166,
          "width": 125,
          "height": 348,
          "code": "10?",
          "print": "SN7430N UK 7949",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1600,
          "y": 1170,
          "width": 105,
          "height": 330,
          "code": "12?",
          "print": "SN7420N 319A EL SALVADOR",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 165,
          "y": 1640,
          "width": 115,
          "height": 330,
          "code": "1?",
          "print": "SN7474N 8105 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 435,
          "y": 1620,
          "width": 115,
          "height": 330,
          "code": "3?",
          "print": "SN74157N 224 X BRAZIL",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 700,
          "y": 1600,
          "width": 105,
          "height": 370,
          "code": "5?",
          "print": "DM8123N 933",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1090,
          "y": 1680,
          "width": 110,
          "height": 370,
          "code": "8?",
          "print": "DM8123N 737",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "print faint - Claude, 2026-12-23"
        },
        {
          "x": 1980,
          "y": 1645,
          "width": 110,
          "height": 320,
          "code": "15?",
          "print": "F-7404PC 8114 SINGAPORE",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "print faint - Claude, 2026-12-23"
        },
        {
          "x": 2245,
          "y": 1690,
          "width": 105,
          "height": 325,
          "code": "17?",
          "print": "SN7408N 245A EL SALVADOR",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2500,
          "y": 1710,
          "width": 105,
          "height": 330,
          "code": "19?",
          "print": "F 74155PC 8220 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1336,
          "y": 1726,
          "width": 125,
          "height": 320,
          "code": "10?",
          "print": "SN7402N 245B EL SALVADOR",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1600,
          "y": 1745,
          "width": 105,
          "height": 325,
          "code": "12?",
          "print": "SN74S157N 245C ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 560,
          "y": 2110,
          "width": 110,
          "height": 340,
          "code": "4?",
          "print": "7432N 8019",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 820,
          "y": 2110,
          "width": 110,
          "height": 340,
          "code": "6?",
          "print": "SN7402N 245B EL SALVADOR",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1985,
          "y": 2115,
          "width": 105,
          "height": 325,
          "code": "15?",
          "print": "SN7438N 327D MALAYSIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 300,
          "y": 2135,
          "width": 115,
          "height": 335,
          "code": "2?",
          "print": "SN74123N 8301X PORTUGAL",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2370,
          "y": 2165,
          "width": 115,
          "height": 330,
          "code": "18?",
          "print": "SN7474N 8522CS PORTUGAL",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1047-cdc-line-printer-interface-files/photos/322046-solder-side-III-new.jpg",
      "side": "solder",
      "version": "III",
      "variant": "new",
      "caption": "Solder side, PCB version III, new",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
        "confidence": "read",
        "quote": "picture nd-322046-4.jpg on the board's page"
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "CDC LINE PRINTER INTERFACE",
      "source": 1,
      "sheetNumber": "2A47"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 3099,
      "y": 750,
      "width": 93,
      "height": 363,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.944
    },
    {
      "source": 1,
      "x": 934,
      "y": 1266,
      "width": 94,
      "height": 302,
      "kind": "chip",
      "ref": "17B",
      "by": "tool",
      "score": 0.86
    },
    {
      "source": 1,
      "x": 931,
      "y": 702,
      "width": 92,
      "height": 360,
      "kind": "chip",
      "ref": "19B",
      "by": "tool",
      "score": 0.946
    },
    {
      "source": 1,
      "x": 3095,
      "y": 244,
      "width": 94,
      "height": 362,
      "kind": "chip",
      "ref": "3C",
      "by": "tool",
      "score": 0.944
    },
    {
      "source": 1,
      "x": 1319,
      "y": 1263,
      "width": 96,
      "height": 359,
      "kind": "chip",
      "ref": "15B",
      "by": "tool",
      "score": 0.852
    },
    {
      "source": 1,
      "x": 3102,
      "y": 1252,
      "width": 93,
      "height": 358,
      "kind": "chip",
      "ref": "5C",
      "by": "tool",
      "score": 0.949
    },
    {
      "source": 1,
      "x": 312,
      "y": 1831,
      "width": 94,
      "height": 299,
      "kind": "chip",
      "ref": "19C",
      "by": "tool",
      "score": 0.749
    },
    {
      "source": 1,
      "x": 2533,
      "y": 605,
      "width": 94,
      "height": 362,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.892
    },
    {
      "source": 1,
      "x": 1224,
      "y": 256,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "1C",
      "by": "tool",
      "score": 0.472
    },
    {
      "source": 1,
      "x": 2441,
      "y": 249,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "ref": "1C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2211,
      "y": 1230,
      "width": 63,
      "height": 357,
      "kind": "chip",
      "ref": "3A",
      "by": "tool",
      "score": 0.529
    },
    {
      "source": 1,
      "x": 299,
      "y": 261,
      "width": 95,
      "height": 304,
      "kind": "chip",
      "ref": "1A",
      "by": "tool",
      "score": 0.513
    },
    {
      "source": 1,
      "x": 1199,
      "y": 701,
      "width": 93,
      "height": 363,
      "kind": "chip",
      "ref": "19A",
      "by": "tool",
      "score": 0.871
    },
    {
      "source": 1,
      "x": 2657,
      "y": 1227,
      "width": 64,
      "height": 359,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0.72
    },
    {
      "source": 1,
      "x": 1976,
      "y": 1702,
      "width": 64,
      "height": 359,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.818
    },
    {
      "source": 1,
      "x": 1588,
      "y": 1261,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "ref": "15A",
      "by": "tool",
      "score": 0.585
    },
    {
      "source": 1,
      "x": 1464,
      "y": 699,
      "width": 66,
      "height": 362,
      "kind": "chip",
      "ref": "17A",
      "by": "tool",
      "score": 0.542
    },
    {
      "source": 1,
      "x": 2145,
      "y": 518,
      "width": 65,
      "height": 361,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.467
    },
    {
      "source": 1,
      "x": 2332,
      "y": 1699,
      "width": 65,
      "height": 359,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0.733
    },
    {
      "source": 1,
      "x": 1787,
      "y": 253,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "ref": "18D",
      "by": "tool",
      "score": 0.327
    },
    {
      "source": 1,
      "x": 2114,
      "y": 251,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "ref": "18D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 458,
      "y": 1652,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "ref": "4D",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.393
    },
    {
      "source": 1,
      "x": 316,
      "y": 2231,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "4D",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.443
    },
    {
      "source": 1,
      "x": 1506,
      "y": 2306,
      "width": 63,
      "height": 69,
      "kind": "gate",
      "ref": "4D",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.469
    },
    {
      "source": 1,
      "x": 2742,
      "y": 989,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "4D",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.49
    },
    {
      "source": 1,
      "x": 2266,
      "y": 993,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "ref": "15D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.653
    },
    {
      "source": 1,
      "x": 2266,
      "y": 1082,
      "width": 52,
      "height": 63,
      "kind": "gate",
      "ref": "15D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.73
    },
    {
      "source": 1,
      "x": 1704,
      "y": 1128,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "15D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.757
    },
    {
      "source": 1,
      "x": 1076,
      "y": 463,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "1B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.654
    },
    {
      "source": 1,
      "x": 810,
      "y": 555,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "ref": "1B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.52
    },
    {
      "source": 1,
      "x": 1076,
      "y": 317,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "1B",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.506
    },
    {
      "source": 1,
      "x": 1403,
      "y": 446,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "1B",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.534
    },
    {
      "source": 1,
      "x": 331,
      "y": 677,
      "width": 66,
      "height": 65,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.792
    },
    {
      "source": 1,
      "x": 332,
      "y": 944,
      "width": 65,
      "height": 64,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.842
    },
    {
      "source": 1,
      "x": 332,
      "y": 854,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.771
    },
    {
      "source": 1,
      "x": 332,
      "y": 766,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.78
    },
    {
      "source": 1,
      "x": 1730,
      "y": 504,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "17C",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.629
    },
    {
      "source": 1,
      "x": 466,
      "y": 2244,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "17C",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.587
    },
    {
      "source": 1,
      "x": 927,
      "y": 375,
      "width": 64,
      "height": 68,
      "kind": "gate",
      "ref": "17C",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.589
    },
    {
      "source": 1,
      "x": 2026,
      "y": 443,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "17C",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.444
    },
    {
      "source": 1,
      "x": 543,
      "y": 868,
      "width": 36,
      "height": 246,
      "kind": "gate",
      "ref": "10B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.493
    },
    {
      "source": 1,
      "x": 2515,
      "y": 2095,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "6D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.368
    },
    {
      "source": 1,
      "x": 908,
      "y": 1886,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "6D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.621
    },
    {
      "source": 1,
      "x": 336,
      "y": 1330,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.315
    },
    {
      "source": 1,
      "x": 1609,
      "y": 579,
      "width": 37,
      "height": 67,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.479
    },
    {
      "source": 1,
      "x": 1937,
      "y": 548,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "8B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.523
    },
    {
      "source": 1,
      "x": 907,
      "y": 1709,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.72
    },
    {
      "source": 1,
      "x": 338,
      "y": 1537,
      "width": 34,
      "height": 123,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 956,
      "y": 253,
      "width": 36,
      "height": 73,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.667
    },
    {
      "source": 1,
      "x": 455,
      "y": 1181,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "10C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.608
    },
    {
      "source": 1,
      "x": 2386,
      "y": 903,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "10C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.745
    },
    {
      "source": 1,
      "x": 456,
      "y": 1419,
      "width": 37,
      "height": 64,
      "kind": "gate",
      "ref": "10C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.631
    },
    {
      "source": 1,
      "x": 807,
      "y": 356,
      "width": 36,
      "height": 72,
      "kind": "gate",
      "ref": "15C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.59
    },
    {
      "source": 1,
      "x": 540,
      "y": 314,
      "width": 35,
      "height": 70,
      "kind": "gate",
      "ref": "15C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.543
    },
    {
      "source": 1,
      "x": 2740,
      "y": 553,
      "width": 34,
      "height": 71,
      "kind": "gate",
      "ref": "15C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.512
    },
    {
      "source": 1,
      "x": 495,
      "y": 2106,
      "width": 33,
      "height": 70,
      "kind": "gate",
      "ref": "15C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.559
    },
    {
      "source": 1,
      "x": 2741,
      "y": 885,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "15C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.579
    },
    {
      "source": 1,
      "x": 1586,
      "y": 1145,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "15C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.624
    },
    {
      "source": 1,
      "x": 1502,
      "y": 1882,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "12A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.637
    },
    {
      "source": 1,
      "x": 1504,
      "y": 2030,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "12A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.619
    },
    {
      "source": 1,
      "x": 1501,
      "y": 1734,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "12A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.688
    },
    {
      "source": 1,
      "x": 1505,
      "y": 2177,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "12A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.671
    },
    {
      "source": 1,
      "x": 1650,
      "y": 1733,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "12A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.707
    },
    {
      "source": 1,
      "x": 2769,
      "y": 247,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 853,
      "y": 2092,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 61,
        "sheetNumber": "2A47",
        "revision": "1047/III",
        "title": "CDC LINE PRINTER INTERFACE",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "Tab 03 Logic Diagrams.pdf (kept outside the repository)",
        "pdfPage": 33,
        "sheetNumber": "2A47",
        "revision": "CDC LINE PRINTER INTERFACE 1047/III",
        "confidence": "proven",
        "note": "a copy of the drawing in another document; \"OPPDATERT T.O.M. ECO NR 10-632, 09/04/81\" - updated after the book"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322046-1.jpg",
        "catalogueFile": "322046/322046-Component Side - PCB Version III old.jpg",
        "side": "component",
        "version": "III",
        "variant": "old",
        "caption": "Component side, PCB version III, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322046-2.jpg",
        "catalogueFile": "322046/322046-Solder Side - PCB Version III old.jpg",
        "side": "solder",
        "version": "III",
        "variant": "old",
        "caption": "Solder side, PCB version III, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322046-3.jpg",
        "catalogueFile": "322046/322046-Component Side - PCB Version III new.jpg",
        "side": "component",
        "version": "III",
        "variant": "new",
        "caption": "Component side, PCB version III, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322046-4.jpg",
        "catalogueFile": "322046/322046-Solder Side - PCB Version III new.jpg",
        "side": "solder",
        "version": "III",
        "variant": "new",
        "caption": "Solder side, PCB version III, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322046.html",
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
        "text": "Cards with stated device number / ident: \"Strappefelt: P2,P3,D4,D5 dev.no.; I3,I4,I5 Id.no.; Standard dev.no. 430, Id.no. 3\". Also character-set straps (SPE0, ILCC0, CC0, ILLCA1, LINC1). BINT10 on pin 27",
        "source": "book p61 and Tab 03 p33 (1047/III)",
        "confidence": "proven",
        "status": "device 430 and ident 3 proven; level 10 inferred, agrees with Appendix B line printer 1"
      },
      {
        "text": "Paper tape punch and line printer, from ND-06.012.01 Appendix D (proven, headings and register tables read): D.4 CDC 9380 line printer: device 430-433, level 10, ident 3. dev+3 write control: bit 0 enable interrupt on ready, bit 1 enable interrupt on error, bit 2 activate, bit 3 test. Card: 1047 (proven by its own strap note) or 1130 (later CDC line printer card - inferred).",
        "source": "NORD-10 drawings book or ND-06.012.01, as the text says",
        "confidence": "proven"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 3099,
      "y": 750,
      "width": 93,
      "height": 363,
      "kind": "chip",
      "code": "8C",
      "type": "8123",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.944,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8123 written in the box",
      "found": {
        "x": 3101,
        "y": 729,
        "width": 90,
        "height": 418
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 934,
      "y": 1266,
      "width": 94,
      "height": 302,
      "kind": "chip",
      "code": "17B",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.86,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74153 written in the box",
      "found": {
        "x": 934,
        "y": 1225,
        "width": 97,
        "height": 386
      }
    },
    {
      "source": 1,
      "x": 931,
      "y": 702,
      "width": 92,
      "height": 360,
      "kind": "chip",
      "code": "19B",
      "type": "74157",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.946,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written in the box",
      "found": {
        "x": 937,
        "y": 680,
        "width": 84,
        "height": 427
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3095,
      "y": 244,
      "width": 94,
      "height": 362,
      "kind": "chip",
      "code": "3C",
      "type": "74157",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.944,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written in the box",
      "found": {
        "x": 3099,
        "y": 229,
        "width": 86,
        "height": 410
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1319,
      "y": 1263,
      "width": 96,
      "height": 359,
      "kind": "chip",
      "code": "15B",
      "type": "74174",
      "readBy": "a person, 2026-12-24",
      "score": 0.852,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74174 written in the box",
      "found": {
        "x": 1324,
        "y": 1262,
        "width": 91,
        "height": 360
      }
    },
    {
      "source": 1,
      "x": 3102,
      "y": 1252,
      "width": 93,
      "height": 358,
      "kind": "chip",
      "code": "5C",
      "type": "8123",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.949,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8123 written in the box",
      "found": {
        "x": 3108,
        "y": 1243,
        "width": 82,
        "height": 399
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 312,
      "y": 1831,
      "width": 94,
      "height": 299,
      "kind": "chip",
      "code": "19C",
      "type": "74155",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.749,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74155 written in the box",
      "found": {
        "x": 317,
        "y": 1820,
        "width": 89,
        "height": 331
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2533,
      "y": 605,
      "width": 94,
      "height": 362,
      "kind": "chip",
      "code": "12C",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.892,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S157 written in the box",
      "found": {
        "x": 2541,
        "y": 618,
        "width": 81,
        "height": 352
      }
    },
    {
      "source": 1,
      "x": 1224,
      "y": 256,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "1C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.472,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, no type in the box; type from the parts list",
      "found": {
        "x": 1227,
        "y": 195,
        "width": 94,
        "height": 302
      }
    },
    {
      "source": 1,
      "x": 2211,
      "y": 1230,
      "width": 63,
      "height": 357,
      "kind": "chip",
      "code": "3A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.529,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8098 written in the box",
      "found": {
        "x": 2203,
        "y": 1235,
        "width": 86,
        "height": 311
      }
    },
    {
      "source": 1,
      "x": 299,
      "y": 261,
      "width": 95,
      "height": 304,
      "kind": "chip",
      "code": "1A",
      "type": "74155",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.513,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74155 written in the box",
      "found": {
        "x": 304,
        "y": 267,
        "width": 85,
        "height": 301
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1199,
      "y": 701,
      "width": 93,
      "height": 363,
      "kind": "chip",
      "code": "19A",
      "type": "74174",
      "readBy": "a person, 2026-12-24",
      "score": 0.871,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74174 written in the box",
      "found": {
        "x": 1206,
        "y": 731,
        "width": 80,
        "height": 318
      }
    },
    {
      "source": 1,
      "x": 2657,
      "y": 1227,
      "width": 64,
      "height": 359,
      "kind": "chip",
      "code": "3B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.72,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8097 written in the box",
      "found": {
        "x": 2653,
        "y": 1229,
        "width": 67,
        "height": 362
      }
    },
    {
      "source": 1,
      "x": 1976,
      "y": 1702,
      "width": 64,
      "height": 359,
      "kind": "chip",
      "code": "5A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.818,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8098 written in the box",
      "found": {
        "x": 1978,
        "y": 1718,
        "width": 64,
        "height": 330
      }
    },
    {
      "source": 1,
      "x": 1588,
      "y": 1261,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "code": "15A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.585,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "(96) 8098 written in the box, stored as 8098 as in the parts list",
      "found": {
        "x": 1588,
        "y": 1285,
        "width": 75,
        "height": 274
      }
    },
    {
      "source": 1,
      "x": 1464,
      "y": 699,
      "width": 66,
      "height": 362,
      "kind": "chip",
      "code": "17A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.542,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "(96) 8098 written in the box, stored as 8098 as in the parts list",
      "found": {
        "x": 1465,
        "y": 736,
        "width": 73,
        "height": 252
      }
    },
    {
      "source": 1,
      "x": 2145,
      "y": 518,
      "width": 65,
      "height": 361,
      "kind": "chip",
      "code": "8A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.467,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8097 (8095) written in the box, stored as 8097 as in the parts list",
      "found": {
        "x": 2142,
        "y": 539,
        "width": 71,
        "height": 256
      }
    },
    {
      "source": 1,
      "x": 2332,
      "y": 1699,
      "width": 65,
      "height": 359,
      "kind": "chip",
      "code": "5B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.733,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8097 written in the box",
      "found": {
        "x": 2335,
        "y": 1746,
        "width": 59,
        "height": 257
      }
    },
    {
      "source": 1,
      "x": 1787,
      "y": 253,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "code": "18D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, no type in the box; type from the parts list",
      "found": {
        "x": 1782,
        "y": 270,
        "width": 101,
        "height": 150
      }
    },
    {
      "source": 1,
      "x": 2770,
      "y": 250,
      "width": 96,
      "height": 208,
      "kind": "gate",
      "gate": "other",
      "code": "2D",
      "type": "8123",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 2D found as a gate; the chip has its own chip box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 458,
      "y": 1652,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "4D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 461,
        "y": 1651,
        "width": 64,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2266,
      "y": 993,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "15D",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.653,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open collector NAND; type from the parts list",
      "found": {
        "x": 2263,
        "y": 977,
        "width": 46,
        "height": 91
      }
    },
    {
      "source": 1,
      "x": 316,
      "y": 2231,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "4D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.443,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 318,
        "y": 2230,
        "width": 63,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1076,
      "y": 463,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "1B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1078,
        "y": 462,
        "width": 63,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 331,
      "y": 677,
      "width": 66,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "10A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.792,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (equal sign in the box); type from the parts list",
      "found": {
        "x": 337,
        "y": 671,
        "width": 53,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1979,
      "y": 1763,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "gate": "buffer",
      "code": "5A",
      "type": "8098",
      "readBy": "carried from chip box 14 at 5A, settled by a person",
      "score": 0.394,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 5A found as a gate; the chip has its own chip box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 810,
      "y": 555,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "1B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.52,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 813,
        "y": 554,
        "width": 57,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2208,
      "y": 1292,
      "width": 66,
      "height": 53,
      "kind": "gate",
      "gate": "buffer",
      "code": "3A",
      "type": "8098",
      "readBy": "carried from chip box 10 at 3A, settled by a person",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 3A found as a gate; the chip has its own chip box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1076,
      "y": 317,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "1B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.506,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1083,
        "y": 314,
        "width": 53,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 332,
      "y": 944,
      "width": 65,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "10A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.842,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (equal sign in the box); type from the parts list",
      "found": {
        "x": 339,
        "y": 942,
        "width": 51,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1506,
      "y": 2306,
      "width": 63,
      "height": 69,
      "kind": "gate",
      "gate": "or",
      "code": "4D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 1504,
        "y": 2307,
        "width": 50,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1403,
      "y": 446,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "1B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.534,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1408,
        "y": 448,
        "width": 53,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1730,
      "y": 504,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "17C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.629,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1736,
        "y": 511,
        "width": 53,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 466,
      "y": 2244,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "17C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.587,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 472,
        "y": 2247,
        "width": 52,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 543,
      "y": 868,
      "width": 36,
      "height": 246,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.493,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input NAND gate; type from the parts list",
      "found": {
        "x": 546,
        "y": 943,
        "width": 30,
        "height": 95
      }
    },
    {
      "source": 1,
      "x": 2515,
      "y": 2095,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "6D",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2499,
        "y": 2089,
        "width": 48,
        "height": 59
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 927,
      "y": 375,
      "width": 64,
      "height": 68,
      "kind": "gate",
      "gate": "and",
      "code": "17C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.589,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 931,
        "y": 384,
        "width": 54,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2026,
      "y": 443,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "17C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.444,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 2034,
        "y": 446,
        "width": 49,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2266,
      "y": 1082,
      "width": 52,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "15D",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.73,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open collector NAND; type from the parts list",
      "found": {
        "x": 2264,
        "y": 1082,
        "width": 43,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1472,
      "y": 1883,
      "width": 45,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "type": "7414",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 12A, not the gate; the gate has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1704,
      "y": 1128,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "15D",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.757,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open collector NAND; type from the parts list",
      "found": {
        "x": 1702,
        "y": 1125,
        "width": 40,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1481,
      "y": 2169,
      "width": 34,
      "height": 74,
      "kind": "gate",
      "gate": "not",
      "code": "4D",
      "type": "7414",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 12A, not the gate; the gate has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2742,
      "y": 989,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "4D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.49,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2742,
        "y": 996,
        "width": 47,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 332,
      "y": 854,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "gate": "other",
      "code": "10A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.771,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (equal sign in the box); type from the parts list",
      "found": {
        "x": 340,
        "y": 862,
        "width": 48,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 336,
      "y": 1330,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 329,
        "y": 1314,
        "width": 41,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 332,
      "y": 766,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "10A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.78,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (equal sign in the box); type from the parts list",
      "found": {
        "x": 342,
        "y": 772,
        "width": 45,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 907,
      "y": 1709,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.72,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list",
      "found": {
        "x": 911,
        "y": 1736,
        "width": 30,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 956,
      "y": 253,
      "width": 36,
      "height": 73,
      "kind": "gate",
      "gate": "nor",
      "code": "10C",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.667,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 958,
        "y": 258,
        "width": 31,
        "height": 66
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 807,
      "y": 356,
      "width": 36,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "15C",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.59,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 74S04)",
      "found": {
        "x": 810,
        "y": 363,
        "width": 33,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1609,
      "y": 579,
      "width": 37,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.479,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1612,
        "y": 589,
        "width": 35,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 455,
      "y": 1181,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "10C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.608,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 457,
        "y": 1184,
        "width": 33,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 908,
      "y": 1886,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "6D",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.621,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 912,
        "y": 1884,
        "width": 29,
        "height": 68
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 540,
      "y": 314,
      "width": 35,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "15C",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 74S04)",
      "found": {
        "x": 541,
        "y": 326,
        "width": 40,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 2386,
      "y": 903,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "10C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.745,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2387,
        "y": 902,
        "width": 30,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2740,
      "y": 553,
      "width": 34,
      "height": 71,
      "kind": "gate",
      "gate": "not",
      "code": "15C",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.512,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 74S04)",
      "found": {
        "x": 2742,
        "y": 565,
        "width": 38,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 495,
      "y": 2106,
      "width": 33,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "15C",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 74S04)",
      "found": {
        "x": 498,
        "y": 2114,
        "width": 33,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2741,
      "y": 885,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "15C",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 74S04)",
      "found": {
        "x": 2745,
        "y": 890,
        "width": 34,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1502,
      "y": 1882,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.637,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter drawn as a small box on a filtered cable input; stored as the 7414 of the parts list (1 pk)",
      "found": {
        "x": 1504,
        "y": 1889,
        "width": 36,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 456,
      "y": 1419,
      "width": 37,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "10C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 459,
        "y": 1421,
        "width": 30,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1586,
      "y": 1145,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "15C",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 74S04)",
      "found": {
        "x": 1589,
        "y": 1149,
        "width": 34,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1474,
      "y": 1740,
      "width": 33,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "type": "7414",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 12A, not the gate; the gate has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1937,
      "y": 548,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.523,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1940,
        "y": 551,
        "width": 28,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1504,
      "y": 2030,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7414",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.619,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter drawn as a small box on a filtered cable input; stored as the 7414 of the parts list (1 pk)",
      "found": {
        "x": 1505,
        "y": 2040,
        "width": 33,
        "height": 43
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1501,
      "y": 1734,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7414",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.688,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter drawn as a small box on a filtered cable input; stored as the 7414 of the parts list (1 pk)",
      "found": {
        "x": 1502,
        "y": 1745,
        "width": 32,
        "height": 41
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2361,
      "y": 919,
      "width": 32,
      "height": 36,
      "kind": "gate",
      "gate": "nor",
      "code": "19C",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 10C, not the gate; the gate has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1505,
      "y": 2177,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.671,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter drawn as a small box on a filtered cable input; stored as the 7414 of the parts list (1 pk)",
      "found": {
        "x": 1507,
        "y": 2188,
        "width": 30,
        "height": 36
      }
    },
    {
      "source": 1,
      "x": 1650,
      "y": 1733,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.707,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter drawn as a small box on a filtered cable input; stored as the 7414 of the parts list (1 pk)",
      "found": {
        "x": 1653,
        "y": 1744,
        "width": 27,
        "height": 36
      }
    },
    {
      "source": 1,
      "x": 2441,
      "y": 249,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "code": "1C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, no type in the box; type from the parts list"
    },
    {
      "source": 1,
      "x": 2114,
      "y": 251,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "18D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, no type in the box; type from the parts list"
    },
    {
      "source": 1,
      "x": 2769,
      "y": 247,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "code": "2D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 853,
      "y": 2092,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "code": "2D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 338,
      "y": 1537,
      "width": 34,
      "height": 123,
      "kind": "gate",
      "code": "12B",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list"
    }
  ]
}
