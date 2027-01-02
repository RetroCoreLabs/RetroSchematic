{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 14,
    "modified": "2027-01-02T01:16:58Z"
  },
  "sheet": {
    "id": "2A42",
    "title": "16 BIT DIGITAL OUTPUT REGISTER WITH LINEDRIVER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 53
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Title block as printed: 16 BIT DIGITAL OUTPUT REGISTER WITH LINEDRIVER 1042/III, 2A42, A/S NORSK DATA-ELEKTRONIKK. Tegn. 14.9.73, Kontr. EJ. Rows: Pafort pakkepos. 25.9.73; Ajourfort 23.11.73 EJ; 1stk. 220 ohm og 330pF i forb. m. 4A1, 7.1.74 EJ. Beside the frame: Ajourf. og forandr. t. II t. III. 10.3.75/TAA.\nsheet 1: Parts list as printed on the page: 1pk (the type on this first line is lost in a punch hole of the scan), 1pk 7404, 1pk 7408, 1pk 7432, 1pk 7438, 3pk 7474, 1pk 74155, 1pk 74S157, 1pk 74157, 3pk 74174, 3pk 8097, 2pk 8160, 1pk 8820A, 9pk 8831, Totalt 29 pk; 16 stk. brytere; 2 x 13 1k ohm; 2 stk. 100pF; 2 stk. 470pF. A 1000pF capacitor (at 4B pin 15), a 220 ohm resistor and a 330pF capacitor (at 4A pin 1) are drawn and are not in the list; the title block row of 7.1.74 names the last two.\nsheet 1: The connector file nord10-io-card-backplane was used: the names printed at circles 6-55 are the bus names it gives those numbers (INIDENT 7 and OUTIDENT 6, GRANT 9 and 8, BD0-BD15 on 10 12 13 14 16 17 18 20 21 22 24 25 26 28 29 30, BIOXE 11, BINPUT 15, BCON 23, BINT10 27, BA0-BA9 on 32 33 34 36 37 38 40 41 42 44, BMCL 55). No supply pin is drawn as a circle on this page. Circles 62 and 63 carry STROBL here; the connector file gives 62/63 as -12V of another card (2A50) on the cable side, the card's own choice of cable pins.\nsheet 1: 16D, 1D, 4D: no type is printed at the boxes. The parts list has 3pk 7474; the pin numbers printed at the six boxes (1 to 6 on one half, 9 to 13 on the other) fit the two halves of a 7474 and no other type in the list. Names printed inside the boxes: 16D DEVICE INT and ERROR INT, 1D CWOUT and RFT, 4D ERROR and (none).\nsheet 1: Gate types: no type is printed at a gate symbol. From the parts list and the pin numbers at the symbols: 11D (six one-input symbols) = the 1pk 7404; 19D (four symbols, a box with the code and a triangle half) = the 1pk 7408; 19C (four symbols with a cross half and a triangle half) = the 1pk 7432; 5C (four symbols with a double line and a slanted front, two of them with outputs wired together onto a resistor) = the 1pk 7438.\nsheet 1: 16C: four plain two-input boxes (pins 5,4>6; 10,9>8; 12,13>11; 1,2>3). The type on the parts list line that would name it (the first line, 1pk) is lost in a punch hole of the scan. The type 7400 is taken from the chip print read on the board photo in the card file (component side, column 16, third row: 7400N); it is not read on the drawing.\nsheet 1: 18A, 16A, 18B, 16B, 14B, 14A, 14C, 12C, 12A: no type is printed at the symbols. The type 8831 is taken from the parts list (9pk 8831): nine positions, each with two symbols whose pins are 12,10 > 11,13 with 14,15 at the bottom and 4,6 > 5,3 with 1,2 at the bottom. 12B: no type printed; 8820A from the parts list (1pk 8820A), two symbols with pins 1,2,3,4,5 > 6 and 13,12,11,10,9 > 8.\nsheet 1: The nine 8831 have no gate line: each symbol has two inputs and two outputs, and a gate line has one output. Their pins are in the nets.\nsheet 1: Resistor and capacitor names are made here, none is printed. Pin 1 is the end on the signal line, pin 2 the other end; the drawing prints no pin numbers for them. R-8B-1: 1k at 8B pin 2. R-8B-2: 1k on the line of 8B pin 9. R-9C-1: 1k at 9C pin 2. R-2A-1: 1k at 2A pin 6. R-4B-1: resistor on the I2 line at 4B pin 2, no value printed beside it. R-5C-1: resistor on the joined outputs 5C pin 8 and pin 6, no value printed beside it. R-5C-2: 1k at 5C pin 3. R-4A-1: 220 ohm between the name INPUT (level digit 0) and the line to 4A pin 1; pin 1 is the INPUT end. R-11D-1: 1k ohm between the bar marked +5V and the name H, drawn under the two 11D symbols at the top; pin 1 is the H end. R-14B-1: 1k ohm between a bare bar and the name HD (level digit 1), drawn under 14B; pin 1 is the HD end. C-13D-1: 100pF at 13D pin 4. C-13D-2: 100pF at 13D pin 12. C-12B-1, C-12B-2: 470pF at 12B pins 5 and 9. C-4B-1: 1000pF at 4B pin 15. C-4A-1: 330pF on the line to 4A pin 1.\nsheet 1: 6D: four short stubs on the right side between pin 11 and pin 4 carry no number and end in nothing. The 74155 pins not printed on the symbol are 5, 6, 7 and 12; which stub is which is not read, and they are not written.\nsheet 1: The lead of R-8B-1 crosses the BA2 line (8B pin 1) with no dot and ends in a dot on the line of pin 2: not joined to pin 1. The same for R-9C-1 and the BA7 line (9C pin 1), and for R-2A-1 and the DEIN line (2A pin 5).\nsheet 1: 8B pin 9: the line goes to a dot from which a wire runs down to 9C pin 9, to a dot with R-8B-2, and to the two joined inputs 12 and 13 of 16C, from where a wire goes down to a name mark DEQL with level digit 1. The output 16C pin 11 goes to a name mark DEQL with level digit 0.\nsheet 1: Switches: 16 single switches are drawn, each from a ground symbol to one line, all drawn open. Under each a name with level digit 0 is printed: D2 to D6 at the lines to 8B pins 2, 4, 6, 11, 13; D7 to D9 at 9C pins 2, 4, 6; I0, I1, I3, I4 at the lines to 2A pins 6, 3, 10, 13; I2, I5, I6, I7 at the lines to 4B pins 2, 12, 6, 10. The lines are named after these names (D2~ ... D9~, I0~ ... I7~). The parts list prints 16 stk. brytere. The drawing prints no position code, no lever numbers and no pin numbers for the switches, and not whether they are single switches or blocks: NO switch part is written, and the lines are written without the switch. OPEN.\nsheet 1: 1k pull-ups at the switch lines: a full resistor to a supply bar is drawn on four lines only (D2 with 1k, D7 with 1k, I0 with 1k, I2 with no value). Each of the other twelve switch lines (D3, D4, D5, D6, D8, D9, I1, I3, I4, I5, I6, I7) has a dot with a short stub upward, and no resistor drawn. The parts list has 2 x 13 1k ohm. OPEN: whether each stub stands for a 1k pull-up of its own; no part is written for them.\nsheet 1: 4D ERROR half: a short stub on the left side above pin 2, at the place where the other flip-flop boxes have their clock pin, carries no number and ends in nothing; it is not written. Pin 2 goes to a ground symbol, pin 4 to CLEAR (level digit 0), pin 1 to ERRS (level digit 0).\nsheet 1: STROBX: the output 4D pin 9 goes to a name mark STROBX with level digit 0. Above the STROB line (19C pin 11 to the name mark STROB, level digit 0) the name STROBX is printed once more at a short line with a dot at each end; right under it the STROB line carries two dots with nothing on them. No line joins the STROBX piece and the STROB line. It looks like a place for a strap; nothing is written for it and STROBX~ is not joined to STROB~. OPEN.\nsheet 1: TINT: the output 13D pin 9 goes to a name mark TINT with no level digit, and to 19C pin 1. The inputs 13D pins 2, 5, 14 and 11 are named TINT, also with no level digit. Written as one net.\nsheet 1: GRANT: circles 9 and 8 are joined by one wire with the name GRANT over it, no level digit.\nsheet 1: 5C pin 3: the output digit of the symbol with the joined inputs 1 and 2 is a blot that cannot be read as a digit. Written as pin 3, the output of the 7438 gate with inputs 1 and 2 (inferred). The output goes to R-5C-2 and on to a small open circle with no number and no name in it. What the circle stands for is not read; nothing is written for it. OPEN.\nsheet 1: 2A pin 5: the name at the line is printed DEIN with level digit 0 (letters in that order, not DIEN). No other end on the page is named DEIN; 16D pin 5 is named DIEN with level digit 0. The net DEIN~ is kept apart from DIEN~. OPEN: whether DEIN is a slip of the pen for DIEN.\nsheet 1: 4A outputs 3, 5, 7, 9 and 4B outputs 3, 11, 7, 9: each line has a dot from which a short wire goes up to a name mark with no name beside it, and goes on to its circle (10, 12, 14, 16 and 13, 17, 18, 20); the names BD0, BD1, BD3, BD4 and BD2, BD5, BD6, BD7 (level digit 0) are printed right of the circles. The inputs of 6A, 9A and 6B that carry the same names are joined to them by name.\nsheet 1: 4B pin 15: the line from the name CLINT (level digit 0) has a dot from which the 1000pF capacitor goes off to the right; its far end is a ground sign drawn on its side. 4B pin 1 is on CLINT (level digit 0) as well.\nsheet 1: 7C: two short stubs on the right side below pin 15 carry no number and end in nothing. The 74174 pins not printed on the symbol are 10 and 12; which stub is which is not read, and they are not written. Pins 11 and 13 are joined and go to a ground symbol.\nsheet 1: HD: R-14B-1 goes from a bare bar to a name mark HD with level digit 1. Beside it the page prints: Alle drivere: HD til 7 og 9 (all drivers: HD to 7 and 9). Pins 7 and 9 are drawn at none of the eighteen driver symbols. From that sentence pins 7 and 9 of the nine 8831 are written on HD; they are on the inferred line because the sentence, not a drawn wire, places them, and because which parts are the drivers is taken from the symbols.\nsheet 1: Each driver symbol: the two inputs (12 and 10, or 4 and 6) are joined at a dot on the line from the name; the two pins at the bottom (14 and 15, or 1 and 2) are joined and go to a ground symbol.\nsheet 1: H: the name H (no level digit) is made by R-11D-1 from the bar marked +5V. Every end named H is in this one net.\nsheet 1: Ground: written GND where the text GND is printed at the pin (6D pin 2, 13D pin 3, 2A pin 15, 6A pins 15 and 1) and where the line ends in a ground symbol (8B pins 15 and 7, 9C pins 10 to 15 and 7 on one rail, 13D pin 15, 4D pin 2, 7C pins 11 and 13, the bottom pins of the driver symbols, the far ends of the 100pF, 470pF, 330pF and 1000pF capacitors).\nsheet 1: Supply bars: the bar over R-11D-1 is marked +5V (read). The top ends of R-8B-1, R-8B-2, R-9C-1, R-2A-1, R-4B-1, R-5C-1, R-5C-2 and R-14B-1 are bare bars with no text. They are written on +5V as inferred: it is the same sign as the bar marked +5V, and no other positive supply is named on the page.\nsheet 1: Supply pins of the chips (14/7, 16/8) are not drawn on this page and are not written."
  },
  "parts": [
    {
      "ref": "16D",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6B",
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
      "ref": "9C",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "74155",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19D",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-12B-1",
      "type": "C",
      "confidence": "read",
      "value": "470PF",
      "page": "1"
    },
    {
      "ref": "C-12B-2",
      "type": "C",
      "confidence": "read",
      "value": "470PF",
      "page": "1"
    },
    {
      "ref": "C-13D-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-13D-2",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-4A-1",
      "type": "C",
      "confidence": "read",
      "value": "330PF",
      "page": "1"
    },
    {
      "ref": "C-4B-1",
      "type": "C",
      "confidence": "read",
      "value": "1000PF",
      "page": "1"
    },
    {
      "ref": "R-11D-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-14B-1",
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
      "ref": "R-4A-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-4B-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-5C-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-5C-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-8B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-8B-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-9C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "16C/6",
      "part": "16C",
      "kind": "nand",
      "inputs": [
        5,
        4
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
        12,
        13
      ],
      "output": 11,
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
      "id": "19D/6",
      "part": "19D",
      "kind": "and",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "19D/3",
      "part": "19D",
      "kind": "and",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "19D/11",
      "part": "19D",
      "kind": "and",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "19D/8",
      "part": "19D",
      "kind": "and",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19C/6",
      "part": "19C",
      "kind": "or",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "19C/3",
      "part": "19C",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "19C/8",
      "part": "19C",
      "kind": "or",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19C/11",
      "part": "19C",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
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
      "id": "5C/8",
      "part": "5C",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5C/6",
      "part": "5C",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5C/11",
      "part": "5C",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "11D/12",
      "part": "11D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "11D/8",
      "part": "11D",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11D/10",
      "part": "11D",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "11D/6",
      "part": "11D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11D/4",
      "part": "11D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "11D/2",
      "part": "11D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "12B/6",
      "part": "12B",
      "kind": "other",
      "inputs": [
        1,
        2,
        3,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12B/8",
      "part": "12B",
      "kind": "other",
      "inputs": [
        13,
        12,
        11,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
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
          "at": "6D.13",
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
          "at": "6D.3",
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
          "at": "8B.1",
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
          "at": "8B.3",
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
          "at": "8B.5",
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
          "at": "8B.10",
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
          "at": "8B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BIOXE",
      "active": "low",
      "printed": "BIOXE~",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "8B.14",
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
          "at": "9C.1",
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
          "at": "9C.3",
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
          "at": "9C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D2",
      "active": "low",
      "printed": "D2~",
      "pins": [
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "R-8B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D3",
      "active": "low",
      "printed": "D3~",
      "pins": [
        {
          "at": "8B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D4",
      "active": "low",
      "printed": "D4~",
      "pins": [
        {
          "at": "8B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D5",
      "active": "low",
      "printed": "D5~",
      "pins": [
        {
          "at": "8B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D6",
      "active": "low",
      "printed": "D6~",
      "pins": [
        {
          "at": "8B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D7",
      "active": "low",
      "printed": "D7~",
      "pins": [
        {
          "at": "9C.2",
          "confidence": "read"
        },
        {
          "at": "R-9C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D8",
      "active": "low",
      "printed": "D8~",
      "pins": [
        {
          "at": "9C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D9",
      "active": "low",
      "printed": "D9~",
      "pins": [
        {
          "at": "9C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEQL",
      "active": "high",
      "pins": [
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "9C.9",
          "confidence": "read"
        },
        {
          "at": "R-8B-2.1",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "13D.13",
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
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "6D.15",
          "confidence": "read"
        },
        {
          "at": "6D.14",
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
          "at": "6D.9",
          "confidence": "read"
        },
        {
          "at": "16D.3",
          "confidence": "read"
        },
        {
          "at": "16D.11",
          "confidence": "read"
        },
        {
          "at": "1D.11",
          "confidence": "read"
        },
        {
          "at": "4D.11",
          "confidence": "read"
        },
        {
          "at": "19C.5",
          "confidence": "read"
        },
        {
          "at": "19C.10",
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
          "at": "6D.10",
          "confidence": "read"
        },
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WD",
      "active": "low",
      "printed": "WD~",
      "pins": [
        {
          "at": "6D.11",
          "confidence": "read"
        },
        {
          "at": "9A.9",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "7C.9",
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
          "at": "6D.4",
          "confidence": "read"
        },
        {
          "at": "11D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BAINT",
      "active": "high",
      "pins": [
        {
          "at": "11D.8",
          "confidence": "read"
        },
        {
          "at": "19D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RS",
      "active": "high",
      "pins": [
        {
          "at": "11D.12",
          "confidence": "read"
        },
        {
          "at": "13D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLINT",
      "active": "high",
      "pins": [
        {
          "at": "13D.4",
          "confidence": "read"
        },
        {
          "at": "11D.11",
          "confidence": "read"
        },
        {
          "at": "C-13D-1.1",
          "confidence": "read"
        },
        {
          "at": "16C.5",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLINT",
      "active": "low",
      "printed": "CLINT~",
      "pins": [
        {
          "at": "11D.10",
          "confidence": "read"
        },
        {
          "at": "4B.15",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "C-4B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RFT",
      "active": "high",
      "pins": [
        {
          "at": "1D.5",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "5C.10",
          "confidence": "read"
        },
        {
          "at": "19C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RFT",
      "active": "low",
      "printed": "RFT~",
      "pins": [
        {
          "at": "1D.6",
          "confidence": "read"
        },
        {
          "at": "2A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_6",
      "active": "none",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "19D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_6",
      "active": "none",
      "pins": [
        {
          "at": "19D.6",
          "confidence": "read"
        },
        {
          "at": "16D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB0",
      "active": "low",
      "printed": "MDB0~",
      "pins": [
        {
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "16D.2",
          "confidence": "read"
        },
        {
          "at": "9A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DIEN",
      "active": "low",
      "printed": "DIEN~",
      "pins": [
        {
          "at": "16D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DIEN",
      "active": "high",
      "pins": [
        {
          "at": "16D.6",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERROR",
      "active": "high",
      "pins": [
        {
          "at": "4D.6",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERROR",
      "active": "low",
      "printed": "ERROR~",
      "pins": [
        {
          "at": "4D.5",
          "confidence": "read"
        },
        {
          "at": "2A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_8",
      "active": "none",
      "pins": [
        {
          "at": "16C.8",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_3",
      "active": "none",
      "pins": [
        {
          "at": "19D.3",
          "confidence": "read"
        },
        {
          "at": "16D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB1",
      "active": "low",
      "printed": "MDB1~",
      "pins": [
        {
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "16D.12",
          "confidence": "read"
        },
        {
          "at": "9A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIEN",
      "active": "low",
      "printed": "EIEN~",
      "pins": [
        {
          "at": "16D.9",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIEN",
      "active": "high",
      "pins": [
        {
          "at": "16D.8",
          "confidence": "read"
        },
        {
          "at": "5C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLEAR",
      "active": "low",
      "printed": "CLEAR~",
      "pins": [
        {
          "at": "19D.8",
          "confidence": "read"
        },
        {
          "at": "19D.5",
          "confidence": "read"
        },
        {
          "at": "19D.2",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        },
        {
          "at": "1D.4",
          "confidence": "read"
        },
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
      "name": "MDB7",
      "active": "low",
      "printed": "MDB7~",
      "pins": [
        {
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "1D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CWOUT",
      "active": "low",
      "printed": "CWOUT~",
      "pins": [
        {
          "at": "1D.9",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB2",
      "active": "low",
      "printed": "MDB2~",
      "pins": [
        {
          "at": "6A.7",
          "confidence": "read"
        },
        {
          "at": "19C.4",
          "confidence": "read"
        },
        {
          "at": "4D.12",
          "confidence": "read"
        },
        {
          "at": "9A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_6",
      "active": "none",
      "pins": [
        {
          "at": "19C.6",
          "confidence": "read"
        },
        {
          "at": "1D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STROB",
      "active": "low",
      "printed": "STROB~",
      "pins": [
        {
          "at": "19C.11",
          "confidence": "read"
        },
        {
          "at": "1D.3",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERRS",
      "active": "low",
      "printed": "ERRS~",
      "pins": [
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STROBX",
      "active": "low",
      "printed": "STROBX~",
      "pins": [
        {
          "at": "4D.9",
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
          "at": "12B.8",
          "confidence": "read"
        },
        {
          "at": "19C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB4",
      "active": "low",
      "printed": "MDB4~",
      "pins": [
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "19C.9",
          "confidence": "read"
        },
        {
          "at": "9A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_8",
      "active": "none",
      "pins": [
        {
          "at": "19C.8",
          "confidence": "read"
        },
        {
          "at": "19D.10",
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
          "at": "19D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TINT",
      "active": "high",
      "pins": [
        {
          "at": "13D.9",
          "confidence": "read"
        },
        {
          "at": "13D.2",
          "confidence": "read"
        },
        {
          "at": "13D.5",
          "confidence": "read"
        },
        {
          "at": "13D.14",
          "confidence": "read"
        },
        {
          "at": "13D.11",
          "confidence": "read"
        },
        {
          "at": "19C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INTW",
      "active": "high",
      "pins": [
        {
          "at": "19D.11",
          "confidence": "read"
        },
        {
          "at": "13D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_7",
      "active": "none",
      "pins": [
        {
          "at": "13D.7",
          "confidence": "read"
        },
        {
          "at": "11D.5",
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
          "at": "11D.6",
          "confidence": "read"
        },
        {
          "at": "R-4A-1.1",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_12",
      "active": "none",
      "pins": [
        {
          "at": "13D.12",
          "confidence": "read"
        },
        {
          "at": "C-13D-2.1",
          "confidence": "read"
        },
        {
          "at": "11D.3",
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
          "at": "11D.4",
          "confidence": "read"
        },
        {
          "at": "4A.14",
          "confidence": "read"
        },
        {
          "at": "4A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INIDENT",
      "active": "low",
      "printed": "INIDENT~",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "13D.1",
          "confidence": "read"
        },
        {
          "at": "19C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OUTIDENT",
      "active": "low",
      "printed": "OUTIDENT~",
      "pins": [
        {
          "at": "19C.3",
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
      "active": "high",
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
      "name": "5C_8",
      "active": "none",
      "pins": [
        {
          "at": "5C.8",
          "confidence": "read"
        },
        {
          "at": "5C.6",
          "confidence": "read"
        },
        {
          "at": "R-5C-1.1",
          "confidence": "read"
        },
        {
          "at": "11D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_2",
      "active": "none",
      "pins": [
        {
          "at": "11D.2",
          "confidence": "read"
        },
        {
          "at": "5C.13",
          "confidence": "read"
        },
        {
          "at": "5C.12",
          "confidence": "read"
        },
        {
          "at": "19D.13",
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
          "at": "5C.11",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_3",
      "active": "none",
      "pins": [
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "5C.1",
          "confidence": "read"
        },
        {
          "at": "5C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_3",
      "active": "none",
      "pins": [
        {
          "at": "5C.3",
          "confidence": "inferred"
        },
        {
          "at": "R-5C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEIN",
      "active": "low",
      "printed": "DEIN~",
      "pins": [
        {
          "at": "2A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "I0",
      "active": "low",
      "printed": "I0~",
      "pins": [
        {
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "R-2A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "I1",
      "active": "low",
      "printed": "I1~",
      "pins": [
        {
          "at": "2A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "I3",
      "active": "low",
      "printed": "I3~",
      "pins": [
        {
          "at": "2A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "I4",
      "active": "low",
      "printed": "I4~",
      "pins": [
        {
          "at": "2A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "I2",
      "active": "low",
      "printed": "I2~",
      "pins": [
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "R-4B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "I5",
      "active": "low",
      "printed": "I5~",
      "pins": [
        {
          "at": "4B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "I6",
      "active": "low",
      "printed": "I6~",
      "pins": [
        {
          "at": "4B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "I7",
      "active": "low",
      "printed": "I7~",
      "pins": [
        {
          "at": "4B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_7",
      "active": "none",
      "pins": [
        {
          "at": "2A.7",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_4",
      "active": "none",
      "pins": [
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_9",
      "active": "none",
      "pins": [
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "4A.6",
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
          "at": "4A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_1",
      "active": "none",
      "pins": [
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "R-4A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-4A-1.1",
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
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "6A.14",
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
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "6A.4",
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
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "6A.6",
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
          "at": "4A.7",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "9A.13",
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
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "6A.10",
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
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "9A.3",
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
          "at": "4B.7",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "6B.11",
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
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "6B.13",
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
          "at": "4A.11",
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
          "at": "4A.13",
          "confidence": "read"
        },
        {
          "at": "P.23",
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
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "6B.4",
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
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "6B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD10",
      "active": "low",
      "printed": "BD10~",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "6B.6",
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
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "6B.14",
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
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "7C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD13",
      "active": "low",
      "printed": "BD13~",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "7C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD14",
      "active": "low",
      "printed": "BD14~",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "7C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD15",
      "active": "low",
      "printed": "BD15~",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "7C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA0",
      "active": "low",
      "printed": "DA0~",
      "pins": [
        {
          "at": "9A.15",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "18A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA1",
      "active": "low",
      "printed": "DA1~",
      "pins": [
        {
          "at": "9A.5",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        },
        {
          "at": "18A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA2",
      "active": "low",
      "printed": "DA2~",
      "pins": [
        {
          "at": "9A.7",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        },
        {
          "at": "16A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA3",
      "active": "low",
      "printed": "DA3~",
      "pins": [
        {
          "at": "9A.12",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA4",
      "active": "low",
      "printed": "DA4~",
      "pins": [
        {
          "at": "9A.10",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA5",
      "active": "low",
      "printed": "DA5~",
      "pins": [
        {
          "at": "9A.2",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        },
        {
          "at": "18B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA6",
      "active": "low",
      "printed": "DA6~",
      "pins": [
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "16B.12",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA7",
      "active": "low",
      "printed": "DA7~",
      "pins": [
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "16B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA8",
      "active": "low",
      "printed": "DA8~",
      "pins": [
        {
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "14B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA9",
      "active": "low",
      "printed": "DA9~",
      "pins": [
        {
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "14B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA10",
      "active": "low",
      "printed": "DA10~",
      "pins": [
        {
          "at": "6B.7",
          "confidence": "read"
        },
        {
          "at": "14A.12",
          "confidence": "read"
        },
        {
          "at": "14A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA11",
      "active": "low",
      "printed": "DA11~",
      "pins": [
        {
          "at": "6B.15",
          "confidence": "read"
        },
        {
          "at": "14A.4",
          "confidence": "read"
        },
        {
          "at": "14A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA12",
      "active": "low",
      "printed": "DA12~",
      "pins": [
        {
          "at": "7C.2",
          "confidence": "read"
        },
        {
          "at": "14C.12",
          "confidence": "read"
        },
        {
          "at": "14C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA13",
      "active": "low",
      "printed": "DA13~",
      "pins": [
        {
          "at": "7C.5",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "14C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA14",
      "active": "low",
      "printed": "DA14~",
      "pins": [
        {
          "at": "7C.7",
          "confidence": "read"
        },
        {
          "at": "12C.12",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA15",
      "active": "low",
      "printed": "DA15~",
      "pins": [
        {
          "at": "7C.15",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        },
        {
          "at": "12C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA0L",
      "active": "high",
      "pins": [
        {
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA0L",
      "active": "low",
      "printed": "DA0L~",
      "pins": [
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA1L",
      "active": "high",
      "pins": [
        {
          "at": "18A.11",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA1L",
      "active": "low",
      "printed": "DA1L~",
      "pins": [
        {
          "at": "18A.13",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA2L",
      "active": "high",
      "pins": [
        {
          "at": "16A.11",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA2L",
      "active": "low",
      "printed": "DA2L~",
      "pins": [
        {
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA3L",
      "active": "high",
      "pins": [
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA3L",
      "active": "low",
      "printed": "DA3L~",
      "pins": [
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA4L",
      "active": "high",
      "pins": [
        {
          "at": "18B.11",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA4L",
      "active": "low",
      "printed": "DA4L~",
      "pins": [
        {
          "at": "18B.13",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA5L",
      "active": "high",
      "pins": [
        {
          "at": "18B.5",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA5L",
      "active": "low",
      "printed": "DA5L~",
      "pins": [
        {
          "at": "18B.3",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA6L",
      "active": "high",
      "pins": [
        {
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA6L",
      "active": "low",
      "printed": "DA6L~",
      "pins": [
        {
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA7L",
      "active": "high",
      "pins": [
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA7L",
      "active": "low",
      "printed": "DA7L~",
      "pins": [
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA8L",
      "active": "high",
      "pins": [
        {
          "at": "14B.11",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA8L",
      "active": "low",
      "printed": "DA8L~",
      "pins": [
        {
          "at": "14B.13",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA9L",
      "active": "high",
      "pins": [
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA9L",
      "active": "low",
      "printed": "DA9L~",
      "pins": [
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA10L",
      "active": "high",
      "pins": [
        {
          "at": "14A.11",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA10L",
      "active": "low",
      "printed": "DA10L~",
      "pins": [
        {
          "at": "14A.13",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA11L",
      "active": "high",
      "pins": [
        {
          "at": "14A.5",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA11L",
      "active": "low",
      "printed": "DA11L~",
      "pins": [
        {
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA12L",
      "active": "high",
      "pins": [
        {
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA12L",
      "active": "low",
      "printed": "DA12L~",
      "pins": [
        {
          "at": "14C.13",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA13L",
      "active": "high",
      "pins": [
        {
          "at": "14C.5",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA13L",
      "active": "low",
      "printed": "DA13L~",
      "pins": [
        {
          "at": "14C.3",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA14L",
      "active": "high",
      "pins": [
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA14L",
      "active": "low",
      "printed": "DA14L~",
      "pins": [
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA15L",
      "active": "high",
      "pins": [
        {
          "at": "12C.5",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA15L",
      "active": "low",
      "printed": "DA15L~",
      "pins": [
        {
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STROBL",
      "active": "high",
      "pins": [
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STROBL",
      "active": "low",
      "printed": "STROBL~",
      "pins": [
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CWOUTL",
      "active": "high",
      "pins": [
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CWOUTL",
      "active": "low",
      "printed": "CWOUTL~",
      "pins": [
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "P.58",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HD",
      "active": "high",
      "pins": [
        {
          "at": "R-14B-1.1",
          "confidence": "read"
        },
        {
          "at": "18A.7",
          "confidence": "inferred"
        },
        {
          "at": "18A.9",
          "confidence": "inferred"
        },
        {
          "at": "16A.7",
          "confidence": "inferred"
        },
        {
          "at": "16A.9",
          "confidence": "inferred"
        },
        {
          "at": "18B.7",
          "confidence": "inferred"
        },
        {
          "at": "18B.9",
          "confidence": "inferred"
        },
        {
          "at": "16B.7",
          "confidence": "inferred"
        },
        {
          "at": "16B.9",
          "confidence": "inferred"
        },
        {
          "at": "14B.7",
          "confidence": "inferred"
        },
        {
          "at": "14B.9",
          "confidence": "inferred"
        },
        {
          "at": "14A.7",
          "confidence": "inferred"
        },
        {
          "at": "14A.9",
          "confidence": "inferred"
        },
        {
          "at": "14C.7",
          "confidence": "inferred"
        },
        {
          "at": "14C.9",
          "confidence": "inferred"
        },
        {
          "at": "12C.7",
          "confidence": "inferred"
        },
        {
          "at": "12C.9",
          "confidence": "inferred"
        },
        {
          "at": "12A.7",
          "confidence": "inferred"
        },
        {
          "at": "12A.9",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "ERRSL",
      "active": "high",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERRSL",
      "active": "low",
      "printed": "ERRSL~",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "12B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQL",
      "active": "high",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQL",
      "active": "low",
      "printed": "REQL~",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_5",
      "active": "none",
      "pins": [
        {
          "at": "12B.5",
          "confidence": "read"
        },
        {
          "at": "C-12B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_9",
      "active": "none",
      "pins": [
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "C-12B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "R-11D-1.1",
          "confidence": "read"
        },
        {
          "at": "6D.1",
          "confidence": "read"
        },
        {
          "at": "16D.1",
          "confidence": "read"
        },
        {
          "at": "16D.13",
          "confidence": "read"
        },
        {
          "at": "1D.13",
          "confidence": "read"
        },
        {
          "at": "1D.2",
          "confidence": "read"
        },
        {
          "at": "4D.13",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "7C.1",
          "confidence": "read"
        },
        {
          "at": "9A.1",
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
          "at": "6D.2",
          "confidence": "read"
        },
        {
          "at": "8B.15",
          "confidence": "read"
        },
        {
          "at": "8B.7",
          "confidence": "read"
        },
        {
          "at": "9C.10",
          "confidence": "read"
        },
        {
          "at": "9C.11",
          "confidence": "read"
        },
        {
          "at": "9C.12",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "read"
        },
        {
          "at": "9C.14",
          "confidence": "read"
        },
        {
          "at": "9C.15",
          "confidence": "read"
        },
        {
          "at": "9C.7",
          "confidence": "read"
        },
        {
          "at": "13D.3",
          "confidence": "read"
        },
        {
          "at": "13D.15",
          "confidence": "read"
        },
        {
          "at": "4D.2",
          "confidence": "read"
        },
        {
          "at": "2A.15",
          "confidence": "read"
        },
        {
          "at": "6A.15",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "7C.11",
          "confidence": "read"
        },
        {
          "at": "7C.13",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "18A.14",
          "confidence": "read"
        },
        {
          "at": "18A.15",
          "confidence": "read"
        },
        {
          "at": "16A.14",
          "confidence": "read"
        },
        {
          "at": "16A.15",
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
          "at": "18B.14",
          "confidence": "read"
        },
        {
          "at": "18B.15",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        },
        {
          "at": "18B.2",
          "confidence": "read"
        },
        {
          "at": "16B.14",
          "confidence": "read"
        },
        {
          "at": "16B.15",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "14B.14",
          "confidence": "read"
        },
        {
          "at": "14B.15",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "14A.14",
          "confidence": "read"
        },
        {
          "at": "14A.15",
          "confidence": "read"
        },
        {
          "at": "14A.1",
          "confidence": "read"
        },
        {
          "at": "14A.2",
          "confidence": "read"
        },
        {
          "at": "14C.14",
          "confidence": "read"
        },
        {
          "at": "14C.15",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        },
        {
          "at": "14C.2",
          "confidence": "read"
        },
        {
          "at": "12C.14",
          "confidence": "read"
        },
        {
          "at": "12C.15",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "12A.14",
          "confidence": "read"
        },
        {
          "at": "12A.15",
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
          "at": "C-13D-1.2",
          "confidence": "read"
        },
        {
          "at": "C-13D-2.2",
          "confidence": "read"
        },
        {
          "at": "C-12B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-12B-2.2",
          "confidence": "read"
        },
        {
          "at": "C-4B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-4A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-11D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-8B-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-8B-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-9C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-2A-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-4B-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-5C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-5C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-14B-1.2",
          "confidence": "inferred"
        }
      ]
    }
  ],
  "connectors": [
    {
      "ref": "P",
      "catalog": "nord10-io-card-backplane",
      "use": "the circled numbers: bus pins 6-55 (the names printed at them are the bus names of the catalogue file) and the card's own cable pins 56-95 (the 16 data line pairs DA0L-DA15L, ERRSL, CWOUTL, REQL, STROBL)"
    }
  ],
  "board": {
    "number": "1042",
    "partNumber": "322041",
    "title": "16 Bits Digital Output",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "16 bits digital output. Using interrupt level 10. Upto four interface cards can be installed. DIGITAL REGISTER OUTPUT",
    "printVersion": "III",
    "ecoVersion": "_",
    "printVersions": [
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
    "releaseDate": "01. Jan. 1981",
    "switches": [
      {
        "text": "IDENT (position B2), binary value (missing entries are illegal) InterfaceIDENTSW8SW7SW6SW5SW4SW3SW2SW1"
      },
      {
        "text": "First device number (position B10), binary value * 4 (missing entries are illegal) InterfaceDEVNOSW8SW7SW6SW5SW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1042-16-bit-digital-output-register-with-line-files/sources/2A42-p53.png",
      "title": "2A42 16 BIT DIGITAL OUTPUT REGISTER WITH LINEDRIVER (book page 53)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 53,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "1042-16-bit-digital-output-register-with-line-files/photos/322041-component-side-III.jpg",
      "side": "component",
      "version": "III",
      "caption": "Component side, PCB version III",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read",
        "quote": "picture nd-322041-1.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2332,
          "y": 478,
          "width": 134,
          "height": 344,
          "code": "18?",
          "print": "DS8831N (P8830",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2061,
          "y": 509,
          "width": 142,
          "height": 313,
          "code": "16?",
          "print": "DS8831N +B8842",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1560,
          "y": 486,
          "width": 125,
          "height": 341,
          "code": "12?",
          "print": "DS8831N (P8830",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1804,
          "y": 486,
          "width": 142,
          "height": 338,
          "code": "14?",
          "print": "DS8831N (P8830",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 271,
          "y": 489,
          "width": 139,
          "height": 352,
          "code": "2?",
          "print": "SN74157N PORTUGAL 8340A",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 785,
          "y": 492,
          "width": 134,
          "height": 341,
          "code": "6?",
          "print": "DM74367N DM8097N P8736",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 525,
          "y": 495,
          "width": 142,
          "height": 335,
          "code": "4?",
          "print": "DM74367N DM8097N P8736",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1169,
          "y": 495,
          "width": 125,
          "height": 346,
          "code": "9?",
          "print": "SN74174N PORTUGAL 8436B",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1826,
          "y": 953,
          "width": 109,
          "height": 335,
          "code": "14?",
          "print": "DS8831N (P8830",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1558,
          "y": 945,
          "width": 123,
          "height": 324,
          "code": "12?",
          "print": "SN75182N DS8820A TAIWAN 406X",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2321,
          "y": 956,
          "width": 145,
          "height": 335,
          "code": "18?",
          "print": "DS8831N +B8842",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2075,
          "y": 959,
          "width": 125,
          "height": 330,
          "code": "16?",
          "print": "DS8831N (P8830",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 791,
          "y": 965,
          "width": 120,
          "height": 330,
          "code": "6?",
          "print": "SN74174N PORTUGAL 8436B",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 531,
          "y": 967,
          "width": 123,
          "height": 330,
          "code": "4?",
          "print": "DM74367N DM8097N P8736",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1051,
          "y": 967,
          "width": 125,
          "height": 327,
          "code": "8?",
          "print": "DM8160N =B8806A+",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2081,
          "y": 1412,
          "width": 123,
          "height": 335,
          "code": "16?",
          "print": "7400N A V8449 BZ",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2455,
          "y": 1412,
          "width": 148,
          "height": 335,
          "code": "19?",
          "print": "DM7432N (P8616",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 665,
          "y": 1420,
          "width": 114,
          "height": 324,
          "code": "5?",
          "print": "SN7438N PORTUGAL 8826DS",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1818,
          "y": 1434,
          "width": 128,
          "height": 327,
          "code": "14?",
          "print": "DS8831N +B8842",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1174,
          "y": 1437,
          "width": 117,
          "height": 330,
          "code": "9?",
          "print": "DM8160N =B8806A+",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1566,
          "y": 1437,
          "width": 120,
          "height": 324,
          "code": "12?",
          "print": "DS8831N (P8830",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 920,
          "y": 1440,
          "width": 111,
          "height": 321,
          "code": "7?",
          "print": "SN74174N PORTUGAL 8436B",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 125,
          "y": 2022,
          "width": 151,
          "height": 352,
          "code": "1?",
          "print": "SN7474N PORTUGAL 8714CS",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1437,
          "y": 2022,
          "width": 123,
          "height": 332,
          "code": "11?",
          "print": "SN7404N PORTUGAL 8817CS",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2475,
          "y": 2022,
          "width": 131,
          "height": 335,
          "code": "19?",
          "print": "7408PC 8816 V SINGAPORE",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 525,
          "y": 2025,
          "width": 134,
          "height": 332,
          "code": "4?",
          "print": "SN7474N PORTUGAL 8714CS",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2069,
          "y": 2025,
          "width": 142,
          "height": 330,
          "code": "16?",
          "print": "SN7474N PORTUGAL 8714CS",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 788,
          "y": 2044,
          "width": 117,
          "height": 332,
          "code": "6?",
          "print": "SN74155N PORTUGAL 8518AS",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1695,
          "y": 2044,
          "width": 120,
          "height": 324,
          "code": "13?",
          "print": "SN74S157N PORTUGAL 8349D",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1042-16-bit-digital-output-register-with-line-files/photos/322041-solder-side-III.jpg",
      "side": "solder",
      "version": "III",
      "caption": "Solder side, PCB version III",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
        "confidence": "read",
        "quote": "picture nd-322041-2.jpg on the board's page"
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "16 BIT DIGITAL OUTPUT REGISTER WITH LINEDRIVER",
      "source": 1,
      "sheetNumber": "2A42"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1410,
      "y": 839,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "16D",
      "by": "tool",
      "score": 0.457
    },
    {
      "source": 1,
      "x": 1410,
      "y": 483,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "16D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 428,
      "y": 637,
      "width": 93,
      "height": 539,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.403
    },
    {
      "source": 1,
      "x": 1857,
      "y": 629,
      "width": 96,
      "height": 363,
      "kind": "chip",
      "ref": "13D",
      "by": "tool",
      "score": 0.554
    },
    {
      "source": 1,
      "x": 1922,
      "y": 1903,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "ref": "9A",
      "by": "tool",
      "score": 0.894
    },
    {
      "source": 1,
      "x": 2402,
      "y": 1901,
      "width": 94,
      "height": 362,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.487
    },
    {
      "source": 1,
      "x": 2310,
      "y": 1426,
      "width": 95,
      "height": 362,
      "kind": "chip",
      "ref": "7C",
      "by": "tool",
      "score": 0.89
    },
    {
      "source": 1,
      "x": 429,
      "y": 1287,
      "width": 93,
      "height": 541,
      "kind": "chip",
      "ref": "9C",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 1,
      "x": 994,
      "y": 1802,
      "width": 95,
      "height": 363,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.871
    },
    {
      "source": 1,
      "x": 427,
      "y": 220,
      "width": 94,
      "height": 304,
      "kind": "chip",
      "ref": "6D",
      "by": "tool",
      "score": 0.596
    },
    {
      "source": 1,
      "x": 430,
      "y": 1970,
      "width": 65,
      "height": 363,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.73
    },
    {
      "source": 1,
      "x": 904,
      "y": 1079,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0.419
    },
    {
      "source": 1,
      "x": 905,
      "y": 1403,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1204,
      "y": 1907,
      "width": 64,
      "height": 363,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.777
    },
    {
      "source": 1,
      "x": 1561,
      "y": 1905,
      "width": 65,
      "height": 362,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.872
    },
    {
      "source": 1,
      "x": 1920,
      "y": 1502,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "ref": "19D",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.511
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1264,
      "width": 65,
      "height": 67,
      "kind": "gate",
      "ref": "19D",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.484
    },
    {
      "source": 1,
      "x": 1319,
      "y": 394,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "19D",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.464
    },
    {
      "source": 1,
      "x": 1320,
      "y": 751,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "19D",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.557
    },
    {
      "source": 1,
      "x": 2698,
      "y": 567,
      "width": 63,
      "height": 125,
      "kind": "gate",
      "ref": "18B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.314
    },
    {
      "source": 1,
      "x": 2698,
      "y": 776,
      "width": 63,
      "height": 123,
      "kind": "gate",
      "ref": "18B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.399
    },
    {
      "source": 1,
      "x": 2698,
      "y": 357,
      "width": 63,
      "height": 127,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.396
    },
    {
      "source": 1,
      "x": 2698,
      "y": 147,
      "width": 63,
      "height": 126,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.344
    },
    {
      "source": 1,
      "x": 815,
      "y": 1315,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "19C",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.354
    },
    {
      "source": 1,
      "x": 1769,
      "y": 1488,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "19C",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.413
    },
    {
      "source": 1,
      "x": 1529,
      "y": 1696,
      "width": 65,
      "height": 68,
      "kind": "gate",
      "ref": "19C",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.396
    },
    {
      "source": 1,
      "x": 2069,
      "y": 1000,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "ref": "19C",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.323
    },
    {
      "source": 1,
      "x": 2249,
      "y": 359,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "ref": "18A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.388
    },
    {
      "source": 1,
      "x": 2249,
      "y": 149,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "ref": "18A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.372
    },
    {
      "source": 1,
      "x": 2699,
      "y": 1395,
      "width": 65,
      "height": 123,
      "kind": "gate",
      "ref": "14B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.454
    },
    {
      "source": 1,
      "x": 2699,
      "y": 1602,
      "width": 64,
      "height": 124,
      "kind": "gate",
      "ref": "14B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.365
    },
    {
      "source": 1,
      "x": 2698,
      "y": 983,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "ref": "16B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.439
    },
    {
      "source": 1,
      "x": 2698,
      "y": 1188,
      "width": 65,
      "height": 124,
      "kind": "gate",
      "ref": "16B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.446
    },
    {
      "source": 1,
      "x": 2488,
      "y": 748,
      "width": 44,
      "height": 60,
      "kind": "gate",
      "ref": "5C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.629
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1148,
      "width": 59,
      "height": 61,
      "kind": "gate",
      "ref": "5C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.64
    },
    {
      "source": 1,
      "x": 1858,
      "y": 1208,
      "width": 59,
      "height": 61,
      "kind": "gate",
      "ref": "5C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.709
    },
    {
      "source": 1,
      "x": 1858,
      "y": 1297,
      "width": 48,
      "height": 60,
      "kind": "gate",
      "ref": "5C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.813
    },
    {
      "source": 1,
      "x": 3118,
      "y": 1187,
      "width": 64,
      "height": 124,
      "kind": "gate",
      "ref": "12C",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.444
    },
    {
      "source": 1,
      "x": 3117,
      "y": 982,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "ref": "12C",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.34
    },
    {
      "source": 1,
      "x": 3118,
      "y": 1394,
      "width": 64,
      "height": 124,
      "kind": "gate",
      "ref": "12A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.338
    },
    {
      "source": 1,
      "x": 3119,
      "y": 1601,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "ref": "12A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.323
    },
    {
      "source": 1,
      "x": 3117,
      "y": 775,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "ref": "14C",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.467
    },
    {
      "source": 1,
      "x": 3117,
      "y": 565,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "ref": "14C",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.477
    },
    {
      "source": 1,
      "x": 3116,
      "y": 147,
      "width": 65,
      "height": 126,
      "kind": "gate",
      "ref": "14A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.418
    },
    {
      "source": 1,
      "x": 3116,
      "y": 357,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "ref": "14A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.407
    },
    {
      "source": 1,
      "x": 932,
      "y": 216,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "11D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.534
    },
    {
      "source": 1,
      "x": 2069,
      "y": 734,
      "width": 36,
      "height": 70,
      "kind": "gate",
      "ref": "11D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.608
    },
    {
      "source": 1,
      "x": 2068,
      "y": 585,
      "width": 37,
      "height": 66,
      "kind": "gate",
      "ref": "11D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.58
    },
    {
      "source": 1,
      "x": 932,
      "y": 307,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "11D",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.626
    },
    {
      "source": 1,
      "x": 2069,
      "y": 815,
      "width": 34,
      "height": 73,
      "kind": "gate",
      "ref": "11D",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.561
    },
    {
      "source": 1,
      "x": 2041,
      "y": 1207,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "11D",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.59
    },
    {
      "source": 1,
      "x": 1411,
      "y": 1135,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1413,
      "y": 1430,
      "width": 92,
      "height": 184,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1827,
      "y": 152,
      "width": 65,
      "height": 126,
      "kind": "gate",
      "ref": "12B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1827,
      "y": 361,
      "width": 65,
      "height": 126,
      "kind": "gate",
      "ref": "12B",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 53,
        "sheetNumber": "2A42",
        "revision": "1042/III",
        "title": "16 BIT DIGITAL OUTPUT REGISTER WITH LINEDRIVER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322041-1.jpg",
        "catalogueFile": "322041/322041-Component Side - PCB Version III.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322041-2.jpg",
        "catalogueFile": "322041/322041-Solder Side - PCB Version III.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322041.html",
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
        "text": "Cards with only interrupt signal names (level inferred from the name): the drawing shows BINT10 pin 27; the catalogue says level 10",
        "source": "NORD-10 drawings book",
        "confidence": "inferred",
        "status": "level inferred from the interrupt signal name"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 1410,
      "y": 839,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "16D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.457,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of 16D; no type is written in the box, 7474 from the pins and the parts list (3 pk 7474)",
      "found": {
        "x": 1415,
        "y": 776,
        "width": 87,
        "height": 620
      }
    },
    {
      "source": 1,
      "x": 428,
      "y": 637,
      "width": 93,
      "height": 539,
      "kind": "chip",
      "code": "8B",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8160",
      "found": {
        "x": 429,
        "y": 613,
        "width": 90,
        "height": 490
      }
    },
    {
      "source": 1,
      "x": 1857,
      "y": 629,
      "width": 96,
      "height": 363,
      "kind": "chip",
      "code": "13D",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S157",
      "found": {
        "x": 1846,
        "y": 632,
        "width": 128,
        "height": 317
      }
    },
    {
      "source": 1,
      "x": 1922,
      "y": 1903,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "code": "9A",
      "type": "74174",
      "readBy": "a person, 2026-12-24",
      "score": 0.894,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74174",
      "found": {
        "x": 1930,
        "y": 1860,
        "width": 82,
        "height": 468
      }
    },
    {
      "source": 1,
      "x": 2402,
      "y": 1901,
      "width": 94,
      "height": 362,
      "kind": "chip",
      "code": "6B",
      "type": "74174",
      "readBy": "a person, 2026-12-24",
      "score": 0.487,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74174",
      "found": {
        "x": 2389,
        "y": 1915,
        "width": 130,
        "height": 295
      }
    },
    {
      "source": 1,
      "x": 2310,
      "y": 1426,
      "width": 95,
      "height": 362,
      "kind": "chip",
      "code": "7C",
      "type": "74174",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.89,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74174",
      "found": {
        "x": 2313,
        "y": 1400,
        "width": 90,
        "height": 419
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 429,
      "y": 1287,
      "width": 93,
      "height": 541,
      "kind": "chip",
      "code": "9C",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8160",
      "found": {
        "x": 431,
        "y": 1259,
        "width": 87,
        "height": 429
      }
    },
    {
      "source": 1,
      "x": 994,
      "y": 1802,
      "width": 95,
      "height": 363,
      "kind": "chip",
      "code": "2A",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.871,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157",
      "found": {
        "x": 1003,
        "y": 1763,
        "width": 79,
        "height": 438
      }
    },
    {
      "source": 1,
      "x": 427,
      "y": 220,
      "width": 94,
      "height": 304,
      "kind": "chip",
      "code": "6D",
      "type": "74155",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.596,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74155",
      "found": {
        "x": 425,
        "y": 205,
        "width": 90,
        "height": 354
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 430,
      "y": 1970,
      "width": 65,
      "height": 363,
      "kind": "chip",
      "code": "4B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.73,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8097",
      "found": {
        "x": 427,
        "y": 1968,
        "width": 71,
        "height": 373
      }
    },
    {
      "source": 1,
      "x": 904,
      "y": 1079,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "1D",
      "type": "7474",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of 1D; no type is written in the box, 7474 from the pins and the parts list (3 pk 7474)",
      "found": {
        "x": 907,
        "y": 1066,
        "width": 95,
        "height": 209
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1204,
      "y": 1907,
      "width": 64,
      "height": 363,
      "kind": "chip",
      "code": "4A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8097",
      "found": {
        "x": 1206,
        "y": 1944,
        "width": 57,
        "height": 308
      }
    },
    {
      "source": 1,
      "x": 1561,
      "y": 1905,
      "width": 65,
      "height": 362,
      "kind": "chip",
      "code": "6A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.872,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8097",
      "found": {
        "x": 1564,
        "y": 1954,
        "width": 60,
        "height": 280
      }
    },
    {
      "source": 1,
      "x": 1920,
      "y": 1502,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "19D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.511,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with a triangle half (AND); 7408 from the parts list (1 pk 7408)",
      "found": {
        "x": 1921,
        "y": 1497,
        "width": 64,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 2698,
      "y": 567,
      "width": 63,
      "height": 125,
      "kind": "gate",
      "gate": "buffer",
      "code": "18B",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 2694,
        "y": 630,
        "width": 63,
        "height": 64
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2698,
      "y": 357,
      "width": 63,
      "height": 127,
      "kind": "gate",
      "gate": "buffer",
      "code": "16A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 2694,
        "y": 423,
        "width": 64,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 815,
      "y": 1315,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "19C",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); 7432 from the parts list (1 pk 7432)",
      "found": {
        "x": 820,
        "y": 1314,
        "width": 60,
        "height": 64
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1769,
      "y": 1488,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "19C",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); 7432 from the parts list (1 pk 7432)",
      "found": {
        "x": 1771,
        "y": 1493,
        "width": 64,
        "height": 58
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2249,
      "y": 359,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "gate": "buffer",
      "code": "18A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 2246,
        "y": 424,
        "width": 62,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2698,
      "y": 776,
      "width": 63,
      "height": 123,
      "kind": "gate",
      "gate": "buffer",
      "code": "18B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.399,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 2694,
        "y": 841,
        "width": 62,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1264,
      "width": 65,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "19D",
      "type": "7408",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.484,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with a triangle half (AND); 7408 from the parts list (1 pk 7408)",
      "found": {
        "x": 2166,
        "y": 1261,
        "width": 54,
        "height": 66
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2699,
      "y": 1395,
      "width": 65,
      "height": 123,
      "kind": "gate",
      "gate": "buffer",
      "code": "14B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.454,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 2694,
        "y": 1463,
        "width": 65,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1529,
      "y": 1696,
      "width": 65,
      "height": 68,
      "kind": "gate",
      "gate": "or",
      "code": "19C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); 7432 from the parts list (1 pk 7432)",
      "found": {
        "x": 1536,
        "y": 1699,
        "width": 53,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2698,
      "y": 983,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "gate": "buffer",
      "code": "16B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.439,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 2696,
        "y": 1050,
        "width": 58,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2249,
      "y": 149,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "gate": "buffer",
      "code": "18A",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.372,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 2248,
        "y": 218,
        "width": 59,
        "height": 55
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1319,
      "y": 394,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "19D",
      "type": "7408",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.464,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with a triangle half (AND); 7408 from the parts list (1 pk 7408)",
      "found": {
        "x": 1323,
        "y": 400,
        "width": 55,
        "height": 59
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2488,
      "y": 748,
      "width": 44,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "type": "7438",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.629,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input box with a double line and a pointed output (NAND, open collector); 7438 from the parts list (1 pk 7438)",
      "found": {
        "x": 2485,
        "y": 737,
        "width": 42,
        "height": 75
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1148,
      "width": 59,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "type": "7438",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.64,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input box with a double line and a pointed output (NAND, open collector); 7438 from the parts list (1 pk 7438)",
      "found": {
        "x": 2158,
        "y": 1139,
        "width": 40,
        "height": 77
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2069,
      "y": 1000,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "19C",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); 7432 from the parts list (1 pk 7432)",
      "found": {
        "x": 2066,
        "y": 1007,
        "width": 55,
        "height": 54
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2699,
      "y": 1602,
      "width": 64,
      "height": 124,
      "kind": "gate",
      "gate": "buffer",
      "code": "14B",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.365,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 2697,
        "y": 1668,
        "width": 57,
        "height": 52
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2698,
      "y": 1188,
      "width": 65,
      "height": 124,
      "kind": "gate",
      "gate": "buffer",
      "code": "16B",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.446,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 2696,
        "y": 1258,
        "width": 59,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3118,
      "y": 1187,
      "width": 64,
      "height": 124,
      "kind": "gate",
      "gate": "buffer",
      "code": "12C",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.444,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 3113,
        "y": 1258,
        "width": 58,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1858,
      "y": 1208,
      "width": 59,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "type": "7438",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.709,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input box with a double line and a pointed output (NAND, open collector); 7438 from the parts list (1 pk 7438)",
      "found": {
        "x": 1857,
        "y": 1206,
        "width": 42,
        "height": 65
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3118,
      "y": 1394,
      "width": 64,
      "height": 124,
      "kind": "gate",
      "gate": "buffer",
      "code": "12A",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 3122,
        "y": 1398,
        "width": 56,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3119,
      "y": 1601,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "gate": "buffer",
      "code": "12A",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 3116,
        "y": 1674,
        "width": 53,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1200,
      "y": 454,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.522,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the type on the first line of the parts list (1 pk) is not readable in the scan, so the type is left empty",
      "found": {
        "x": 1200,
        "y": 464,
        "width": 43,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1320,
      "y": 751,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "19D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with a triangle half (AND); 7408 from the parts list (1 pk 7408)",
      "found": {
        "x": 1328,
        "y": 749,
        "width": 43,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 3117,
      "y": 775,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "gate": "buffer",
      "code": "14C",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.467,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 3115,
        "y": 847,
        "width": 54,
        "height": 46
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2707,
      "y": 1195,
      "width": 55,
      "height": 45,
      "kind": "gate",
      "gate": "buffer",
      "code": "16B",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 16B; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3117,
      "y": 565,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "gate": "buffer",
      "code": "14C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 3116,
        "y": 639,
        "width": 52,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 3117,
      "y": 982,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "gate": "buffer",
      "code": "12C",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 3123,
        "y": 990,
        "width": 52,
        "height": 47
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3116,
      "y": 147,
      "width": 65,
      "height": 126,
      "kind": "gate",
      "gate": "buffer",
      "code": "14A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.418,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 3116,
        "y": 223,
        "width": 51,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 932,
      "y": 216,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "11D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.534,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (1 pk 7404)",
      "found": {
        "x": 934,
        "y": 215,
        "width": 34,
        "height": 70
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2707,
      "y": 1612,
      "width": 54,
      "height": 43,
      "kind": "gate",
      "gate": "buffer",
      "code": "14B",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 14B; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2705,
      "y": 578,
      "width": 58,
      "height": 40,
      "kind": "gate",
      "gate": "buffer",
      "code": "18B",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 18B; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3124,
      "y": 1194,
      "width": 49,
      "height": 47,
      "kind": "gate",
      "gate": "buffer",
      "code": "12C",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 12C; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3116,
      "y": 1468,
      "width": 52,
      "height": 44,
      "kind": "gate",
      "gate": "buffer",
      "code": "11B",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 12A; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2369,
      "y": 760,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.467,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the type on the first line of the parts list (1 pk) is not readable in the scan, so the type is left empty",
      "found": {
        "x": 2367,
        "y": 771,
        "width": 43,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2707,
      "y": 1405,
      "width": 55,
      "height": 41,
      "kind": "gate",
      "gate": "buffer",
      "code": "14B",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 14B; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2709,
      "y": 787,
      "width": 50,
      "height": 45,
      "kind": "gate",
      "gate": "buffer",
      "code": "18B",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 18B; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3123,
      "y": 784,
      "width": 52,
      "height": 43,
      "kind": "gate",
      "gate": "buffer",
      "code": "14C",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 14C; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3123,
      "y": 158,
      "width": 55,
      "height": 40,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 14A; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3116,
      "y": 357,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "gate": "buffer",
      "code": "14A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 3117,
        "y": 432,
        "width": 50,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 1858,
      "y": 1297,
      "width": 48,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "type": "7438",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.813,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input box with a double line and a pointed output (NAND, open collector); 7438 from the parts list (1 pk 7438)",
      "found": {
        "x": 1858,
        "y": 1302,
        "width": 40,
        "height": 55
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2706,
      "y": 994,
      "width": 56,
      "height": 39,
      "kind": "gate",
      "gate": "buffer",
      "code": "16B",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 16B; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3127,
      "y": 578,
      "width": 54,
      "height": 40,
      "kind": "gate",
      "gate": "buffer",
      "code": "14C",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 14C; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2698,
      "y": 147,
      "width": 63,
      "height": 126,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (9 pk 8831)",
      "found": {
        "x": 2722,
        "y": 207,
        "width": 39,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2256,
      "y": 370,
      "width": 54,
      "height": 39,
      "kind": "gate",
      "gate": "buffer",
      "code": "18A",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 18A; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2069,
      "y": 734,
      "width": 36,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "11D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.608,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (1 pk 7404)",
      "found": {
        "x": 2072,
        "y": 737,
        "width": 36,
        "height": 58
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2257,
      "y": 161,
      "width": 51,
      "height": 40,
      "kind": "gate",
      "gate": "not",
      "code": "18A",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 18A; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2068,
      "y": 585,
      "width": 37,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "11D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (1 pk 7404)",
      "found": {
        "x": 2072,
        "y": 589,
        "width": 35,
        "height": 58
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3123,
      "y": 1607,
      "width": 44,
      "height": 45,
      "kind": "gate",
      "gate": "buffer",
      "code": "12A",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.342,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 12A; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3119,
      "y": 1057,
      "width": 47,
      "height": 42,
      "kind": "gate",
      "gate": "buffer",
      "code": "15E",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 12C; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2706,
      "y": 161,
      "width": 56,
      "height": 35,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 16A; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 932,
      "y": 307,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "11D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.626,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (1 pk 7404)",
      "found": {
        "x": 935,
        "y": 312,
        "width": 37,
        "height": 52
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2069,
      "y": 815,
      "width": 34,
      "height": 73,
      "kind": "gate",
      "gate": "not",
      "code": "11D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.561,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (1 pk 7404)",
      "found": {
        "x": 2072,
        "y": 827,
        "width": 35,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2707,
      "y": 372,
      "width": 52,
      "height": 36,
      "kind": "gate",
      "gate": "buffer",
      "code": "16A",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 16A; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2041,
      "y": 1207,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "11D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.59,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (1 pk 7404)",
      "found": {
        "x": 2043,
        "y": 1213,
        "width": 36,
        "height": 50
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 636,
      "y": 874,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.48,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the type on the first line of the parts list (1 pk) is not readable in the scan, so the type is left empty",
      "found": {
        "x": 637,
        "y": 880,
        "width": 34,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1201,
      "y": 811,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the type on the first line of the parts list (1 pk) is not readable in the scan, so the type is left empty",
      "found": {
        "x": 1202,
        "y": 820,
        "width": 32,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1410,
      "y": 483,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "16D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of 16D; no type is written in the box, 7474 from the pins and the parts list (3 pk 7474)"
    },
    {
      "source": 1,
      "x": 1411,
      "y": 1135,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "code": "4D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of 4D; no type is written in the box, 7474 from the pins and the parts list (3 pk 7474)"
    },
    {
      "source": 1,
      "x": 1413,
      "y": 1430,
      "width": 92,
      "height": 184,
      "kind": "chip",
      "code": "4D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of 4D; no type is written in the box, 7474 from the pins and the parts list (3 pk 7474)"
    },
    {
      "source": 1,
      "x": 905,
      "y": 1403,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "code": "1D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of 1D; no type is written in the box, 7474 from the pins and the parts list (3 pk 7474)"
    },
    {
      "source": 1,
      "x": 1827,
      "y": 152,
      "width": 65,
      "height": 126,
      "kind": "gate",
      "code": "12B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; box with two triangles and one output (line receiver); the parts list has 1 pk 8820A, the catalogue has no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 1827,
      "y": 361,
      "width": 65,
      "height": 126,
      "kind": "gate",
      "code": "12B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; box with two triangles and one output (line receiver); the parts list has 1 pk 8820A, the catalogue has no 8820A file, so the type is left empty"
    }
  ]
}
