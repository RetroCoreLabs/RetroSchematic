{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 10,
    "modified": "2026-12-26T00:12:11Z"
  },
  "sheet": {
    "id": "2A41",
    "title": "16 BIT DIGITAL INPUT",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 52
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Title block as printed: 16 BIT DIGITAL INPUT 1041/III, 2A41, A/S NORSK DATA-ELEKTRONIKK. Tegn. BBO 11.9.73, Kontr. EJ. Rows: Rettet 11.9.73 BBO; Pk. pos. og nr pa pk. bein pafort 9.10.73 EJ/BBO; Ajourfort 8.1.74 EJ/BBO. Beside the frame: Pafort II. 17.1.75/TAA, and II til III (ingen rettelser) 10.3.75/TAA.\nsheet 1: Parts list as printed on the page: 1pk 7400, 2pk 7404, 2pk 7408, 1pk 7432, 1pk 7438, 4pk 7474, 1pk 74155, 1pk 74S157, 4pk 8097, 1pk 8123, 2pk 8160, 9pk 8820A, 1pk 8831, sum 30 pk; 16 Brytere; 2 x 13 1K ohm; 2 100pF; 2 470pF. A 1000pF capacitor is drawn (at 18D pin 8) and is not in the list.\nsheet 1: The connector file nord10-io-card-backplane was used: the names printed at circles 6-55 are the bus names it gives those numbers (IDENT 7 and 6, GRANT 9 and 8, BD0-BD15 on 10 12 13 14 16 17 18 20 21 22 24 25 26 28 29 30, BIOXE 11, BINPUT 15, BCON 23, BA0-BA9 on 32 33 34 36 37 38 40 41 42 44, BINT12 35, BMCL 55). No supply pin is drawn as a circle on this page. Circles 62 and 63 carry STROBL here; the connector file gives 62/63 as -12V of another card (2A50) on the cable side, the card's own choice of cable pins.\nsheet 1: 4C, 10C, 8D, 18C: no type is printed at the boxes. The parts list has 4pk 7474; the pin numbers printed at the seven boxes (1 to 6 on one half, 8 to 13 on the other) fit the two halves of a 7474 and no other type in the list. Names printed inside the boxes: 4C DEVICE INT and ERROR INT, 10C CWOUT and ERROR, 8D (none) and RFT, 18C INH.\nsheet 1: Gate types: no type is printed at a gate symbol. From the parts list and the pin numbers at the symbols: 6D four 2-input symbols of one kind = the 1pk 7400; 13D (six) and 2D (four) one-input symbols = the 2pk 7404; 4D and 18D = the 2pk 7408; 16C (symbol with a cross in it) = the 1pk 7432; 10D (four symbols with a slanted front, two of them with outputs wired together onto a 1K resistor) = the 1pk 7438.\nsheet 1: 18A, 18B, 16A, 16B, 14C, 14A, 14B, 12C, 12A: no type is printed at the symbols. The type 8820A is taken from the parts list (9pk 8820A): nine positions, each with two symbols whose pins are 1,2,3,4,6 (12A also 5) and 13,12,11,10,8 (12A also 9). 12B: no type printed; 8831 from the parts list (1pk 8831), two symbols with pins 12,10,11,13,14,15 and 4,6,5,3,1,2.\nsheet 1: The top symbol of the right column (circles 79 and 78, output DA8): its position code is smudged, only a letter that reads C is left. Its pins are printed 13, 12, 11, 8, 10. It is written as the second half of 14C: 14C is the only one of the nine positions whose other half (1,2,3,6,4, circles 77 and 76) has no second symbol on the page, and the list has nine packs. Its five pins are on the inferred line for that reason.\nsheet 1: Resistor and capacitor names are made here, none is printed. Pin 1 is the end on the signal line, pin 2 the other end; the drawing prints no pin numbers for them. R-8A-1: 1K at 8A pin 2. R-8A-2: 1K on the DEQL line at 8A pin 9. R-10A-1: resistor at 10A pin 2, no value printed beside it. R-2A-1: 1K at 2A pin 3. R-3B-1: 1K on the I2 line at 3B. R-10D-1: 1K (printed with an ohm sign) on the joined outputs 10D pin 6 and pin 3. R-10D-2: 1K at 10D pin 11. R-2D-1: 1K ohm between the bar marked 5V and the name H, drawn under 2D. C-15D-1: 100pF at 15D pin 7. C-15D-2: 100pF at 15D pin 9. C-12A-1, C-12A-2: 470pF at 12A pins 5 and 9. C-18D-1: 1000pF at 18D pin 8.\nsheet 1: 12B has no gate line: each of its two symbols has two inputs and two outputs (12,10 > 11,13 with 14,15 at the bottom; 4,6 > 5,3 with 1,2 at the bottom), and a gate line has one output. Its pins are in the nets.\nsheet 1: 6C: pin 11 is printed at a short stub that ends in nothing. Three more stubs on the right side carry no number: one between pin 12 and pin 5, two below pin 5. The 74155 pins not printed on the symbol are 4, 6 and 7; which stub is which is not read, and they are not written.\nsheet 1: The lead of R-8A-1 crosses the BA2 line (8A pin 1) with no dot: not joined. The same for R-10A-1 and the BA7 line (10A pin 1), and for R-2A-1 and the DEIN line (2A).\nsheet 1: Switches: 16 single switches are drawn, each from a ground symbol to one line, all drawn open. Under each a name with level digit 0 is printed: D2 to D9 at the lines to 8A pins 2, 4, 6, 11, 13 and 10A pins 2, 4, 6; I0, I1, I3, I4 at the lines to 2A pins 3, 6, 13, 10; I2, I5, I6, I7 at the four input lines of 3B. The lines are named after these names (D2~ ... D9~, I0~ ... I7~). The parts list prints 16 Brytere. The drawing prints no position code, no lever numbers and no pin numbers for the switches, and not whether they are single switches or blocks: NO switch part is written, and the lines are written without the switch. OPEN.\nsheet 1: 1K pull-ups at the switch lines: a full resistor to a supply bar is drawn on four lines only (D2 with 1K, D7 with no value, I0 with 1K, I2 with 1K). Each of the other twelve switch lines (D3, D4, D5, D6, D8, D9, I1, I3, I4, I5, I6, I7) has a dot with a short stub upward that ends in a small fork, and no resistor drawn. The parts list has 2 x 13 1K ohm. OPEN: whether each fork stands for a 1K pull-up of its own; no part is written for them.\nsheet 1: 10C ERROR half: two pins on the left side both carry a digit that reads 2. The upper one goes to a ground symbol, the lower one to the text GND. The upper is at the place where the other 7474 boxes on the page have their D pin (2 or 12) and is written as pin 2; the lower one, at the place of the clock pin, is written as pin 3 (inferred, the printed digit is not a 3). The lower output on the right side (to ERROR, level 1) has no number printed: written as pin 6, the other output of the half whose pin 5 is printed (inferred).\nsheet 1: TINT: the output 15D pin 12 goes to a name mark TINT with no level digit, and to 16C pin 5. The inputs 15D pin 5 and pin 2 are named TINT, also with no level digit. Written as one net.\nsheet 1: TNIT: the inputs 15D pin 11 and pin 14 are both printed TNIT (letters in that order), no level digit. No other end on the page is named TNIT. Written as a net of its own with only these two pins. OPEN: whether TNIT is a slip of the pen for TINT.\nsheet 1: 16C at circle 6: the output digit of the symbol with inputs 4 (IN-IDENT) and 5 (TINT) reads 5, the same as its upper input. Written as pin 6, the output of the 7432 gate with inputs 4 and 5 (inferred).\nsheet 1: GRANT: circles 9 and 8 are joined by one wire with the name GRANT over it, no level digit.\nsheet 1: C-15D-1 (100pF at 15D pin 7): its other end is a bare stub with no symbol and no name: open. C-15D-2 (100pF at 15D pin 9): its other end is a short bar, the same sign as the bars at the tops of the resistors; written on +5V as inferred (see the supply note).\nsheet 1: 10D pin 11: the output goes to R-10D-2 and on to a small open circle with no number and no name in it. What the circle stands for is not read; nothing is written for it. OPEN.\nsheet 1: H: the name H (no level digit) is made by R-2D-1 from the bar marked 5V. Every end named H is in this one net.\nsheet 1: 2A top left pin: the name at the line is printed DEIN with level digit 0 (letters in that order, not DIEN). The pin digit is cut by the lead of R-2A-1 and cannot be read; written as pin 2, the 8123 input paired with the printed pin 3 for the printed output 4 (inferred). No other end on the page is named DEIN; 4C pin 5 is named DIEN with level digit 0. The net DEIN~ is kept apart from DIEN~. OPEN: whether DEIN is a slip of the pen for DIEN.\nsheet 1: 2A outputs: pins 4, 7, 12, 9 go to name marks DA0, DA1, DA3, DA4, all with level digit 0. The receiver outputs 18A pin 6, 18A pin 8, 18B pin 6, 16A pin 8 go to name marks with the same names and level. Joining them would tie two outputs together, so the 2A outputs are kept apart as 2A_4, 2A_7, 2A_12, 2A_9, and the nets DA0~, DA1~, DA3~, DA4~ hold the receiver output and the input of 4A. OPEN: the drawing itself gives all three ends one name; the catalogue file of the 8123 calls it TRI-STATE, enabled here by RSRID (pin 15).\nsheet 1: 3B (8097): pins 15 and 1 are printed, both on CLINT with level digit 0. Four lines enter on the left from the switches I2 (with R-3B-1), I5, I6, I7 and four lines leave on the right to name marks DA2, DA5, DA6, DA7 (level digit 0). No pin number is printed on any of these eight lines. By their rows they would be 2>3, 4>5, 6>7, 10>9 as on 4A, 5B and 6A, but that is not read: the eight pins are on the open line and the lines are written without them. The four outputs carry the names of the receiver outputs 18B pin 8, 16A pin 6, 16B pin 8, 16B pin 6 (see the note on the 2A outputs).\nsheet 1: Line names: the level digits are printed only at DA0L (1 at circle 95, 0 at circle 94), DA1L (1 at 93, 0 at 92) and DA15L (1 at 65, 0 at 64). At the fourteen pairs between, one name DAnL with no digit is printed between the two circles. They are written the same way as the three pairs with digits: the odd circle (to the two joined inputs) without mark, the even circle with the tilde.\nsheet 1: 18A pin 6 and 18B pin 6: the output digit of these two symbols is not clear, it reads 5 or 6. The other seven symbols of this kind print a clear 6 (pin 5 is drawn only at 12A, at the bottom, to a capacitor). Written as pin 6 (inferred). 14B: the upper input of the symbol at circle 71 prints a digit that reads 3; it is the pin joined to pin 12 on the odd circle, which is 13 on the other symbols of this kind; written as pin 13 (inferred).\nsheet 1: The strobe lines RD1 (left column) and RD2 (right column) run up beside the symbols and cross the circle lines and the output lines with no dot: not joined there.\nsheet 1: 12B: pins 7 and 9 are not drawn.\nsheet 1: Ground: written GND where the text GND is printed at the pin (6C pin 2, 8A pin 15, 10A pins 10 to 15, 15D pin 6, 10C lower left pin, 8D pin 2, 18C pin 2) and where the line ends in a ground symbol (8A pin 7, 10A pin 7, 15D pin 15, 10C pin 2, 12B pins 14+15 and 1+2, the far ends of the 470pF and 1000pF capacitors).\nsheet 1: Supply bars: the bar over R-2D-1 is marked 5V (read). The top ends of R-8A-1, R-8A-2, R-10A-1, R-2A-1, R-3B-1, R-10D-1, R-10D-2 and the far end of C-15D-2 are bare bars with no text. They are written on +5V as inferred: it is the same sign as the bar marked 5V, and no other positive supply is named on the page.\nsheet 1: Supply pins of the chips (14/7, 16/8) are not drawn on this page and are not written.\nPins drawn as unconnected stubs: 6C.11\nOPEN, pins not settled from the drawing (left out of every net): 3B.10 3B.2 3B.3 3B.4 3B.5 3B.6 3B.7 3B.9 C-15D-1.2"
  },
  "parts": [
    {
      "ref": "15D",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "8123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "74155",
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
      "ref": "6A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "7438",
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
      "ref": "13D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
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
      "ref": "4A",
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
      "ref": "4C",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-12A-1",
      "type": "C",
      "value": "470PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-12A-2",
      "type": "C",
      "value": "470PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-15D-1",
      "type": "C",
      "value": "100PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-15D-2",
      "type": "C",
      "value": "100PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-18D-1",
      "type": "C",
      "value": "1000PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10A-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10D-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10D-2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-2A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-2D-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-3B-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-8A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-8A-2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "6D/8",
      "part": "6D",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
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
      "id": "4D/6",
      "part": "4D",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4D/8",
      "part": "4D",
      "kind": "and",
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
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4D/11",
      "part": "4D",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "13D/8",
      "part": "13D",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13D/10",
      "part": "13D",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "13D/2",
      "part": "13D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "13D/4",
      "part": "13D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "13D/6",
      "part": "13D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13D/12",
      "part": "13D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "2D/6",
      "part": "2D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2D/10",
      "part": "2D",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "2D/2",
      "part": "2D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "2D/4",
      "part": "2D",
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
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16C/3",
      "part": "16C",
      "kind": "or",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "16C/11",
      "part": "16C",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18D/3",
      "part": "18D",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "18D/11",
      "part": "18D",
      "kind": "and",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18D/8",
      "part": "18D",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10D/6",
      "part": "10D",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10D/3",
      "part": "10D",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "10D/8",
      "part": "10D",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10D/11",
      "part": "10D",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18A/6",
      "part": "18A",
      "kind": "other",
      "inputs": [
        1,
        2,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18A/8",
      "part": "18A",
      "kind": "other",
      "inputs": [
        13,
        12,
        11,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18B/8",
      "part": "18B",
      "kind": "other",
      "inputs": [
        13,
        12,
        11,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18B/6",
      "part": "18B",
      "kind": "other",
      "inputs": [
        1,
        2,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16A/8",
      "part": "16A",
      "kind": "other",
      "inputs": [
        13,
        12,
        11,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16A/6",
      "part": "16A",
      "kind": "other",
      "inputs": [
        1,
        2,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16B/8",
      "part": "16B",
      "kind": "other",
      "inputs": [
        13,
        12,
        11,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16B/6",
      "part": "16B",
      "kind": "other",
      "inputs": [
        1,
        2,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14C/8",
      "part": "14C",
      "kind": "other",
      "inputs": [
        13,
        12,
        11,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14C/6",
      "part": "14C",
      "kind": "other",
      "inputs": [
        1,
        2,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14A/8",
      "part": "14A",
      "kind": "other",
      "inputs": [
        13,
        12,
        11,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14A/6",
      "part": "14A",
      "kind": "other",
      "inputs": [
        1,
        2,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14B/8",
      "part": "14B",
      "kind": "other",
      "inputs": [
        13,
        12,
        11,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14B/6",
      "part": "14B",
      "kind": "other",
      "inputs": [
        1,
        2,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12C/8",
      "part": "12C",
      "kind": "other",
      "inputs": [
        13,
        12,
        11,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12C/6",
      "part": "12C",
      "kind": "other",
      "inputs": [
        1,
        2,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12A/6",
      "part": "12A",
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
      "id": "12A/8",
      "part": "12A",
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
          "at": "6C.13",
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
          "at": "6C.3",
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
          "at": "8A.1",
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
          "at": "8A.3",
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
          "at": "8A.5",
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
          "at": "8A.10",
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
          "at": "8A.12",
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
          "at": "8A.14",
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
          "at": "10A.1",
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
          "at": "10A.3",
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
          "at": "10A.5",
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
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "R-8A-1.1",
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
          "at": "8A.4",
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
          "at": "8A.6",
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
          "at": "8A.11",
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
          "at": "8A.13",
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
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "R-10A-1.1",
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
          "at": "10A.4",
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
          "at": "10A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEQL",
      "active": "high",
      "pins": [
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "R-8A-2.1",
          "confidence": "read"
        },
        {
          "at": "2D.5",
          "confidence": "read"
        },
        {
          "at": "15D.10",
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
          "at": "2D.6",
          "confidence": "read"
        },
        {
          "at": "6C.15",
          "confidence": "read"
        },
        {
          "at": "6C.14",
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
          "at": "6C.9",
          "confidence": "read"
        },
        {
          "at": "4C.3",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "16C.13",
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
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "2D.1",
          "confidence": "read"
        },
        {
          "at": "2A.1",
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
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "13D.5",
          "confidence": "read"
        },
        {
          "at": "13D.13",
          "confidence": "read"
        },
        {
          "at": "4D.1",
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
          "at": "6C.5",
          "confidence": "read"
        },
        {
          "at": "2D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BAINT",
      "active": "high",
      "pins": [
        {
          "at": "2D.4",
          "confidence": "read"
        },
        {
          "at": "18D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RS",
      "active": "high",
      "pins": [
        {
          "at": "2D.2",
          "confidence": "read"
        },
        {
          "at": "15D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RD2",
      "active": "high",
      "pins": [
        {
          "at": "13D.6",
          "confidence": "read"
        },
        {
          "at": "14C.10",
          "confidence": "inferred"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "14A.10",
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
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RD1",
      "active": "high",
      "pins": [
        {
          "at": "13D.12",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "18A.10",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        },
        {
          "at": "16A.10",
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
          "at": "16B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_8",
      "active": "none",
      "pins": [
        {
          "at": "6D.8",
          "confidence": "read"
        },
        {
          "at": "4D.5",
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
          "at": "4C.4",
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
          "at": "4C.2",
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
          "at": "4C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DIEN",
      "active": "high",
      "pins": [
        {
          "at": "4C.6",
          "confidence": "read"
        },
        {
          "at": "10D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_11",
      "active": "none",
      "pins": [
        {
          "at": "6D.11",
          "confidence": "read"
        },
        {
          "at": "4D.10",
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
          "at": "4C.10",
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
          "at": "4C.12",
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
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIEN",
      "active": "high",
      "pins": [
        {
          "at": "4C.8",
          "confidence": "read"
        },
        {
          "at": "10D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLINT",
      "active": "high",
      "pins": [
        {
          "at": "15D.7",
          "confidence": "read"
        },
        {
          "at": "13D.9",
          "confidence": "read"
        },
        {
          "at": "C-15D-1.1",
          "confidence": "read"
        },
        {
          "at": "6D.9",
          "confidence": "read"
        },
        {
          "at": "6D.12",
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
          "at": "13D.8",
          "confidence": "read"
        },
        {
          "at": "3B.15",
          "confidence": "read"
        },
        {
          "at": "3B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RFT",
      "active": "high",
      "pins": [
        {
          "at": "8D.9",
          "confidence": "read"
        },
        {
          "at": "6D.10",
          "confidence": "read"
        },
        {
          "at": "10D.5",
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
          "at": "8D.8",
          "confidence": "read"
        },
        {
          "at": "2A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERROR",
      "active": "high",
      "pins": [
        {
          "at": "10C.6",
          "confidence": "inferred"
        },
        {
          "at": "6D.13",
          "confidence": "read"
        },
        {
          "at": "10D.1",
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
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "2A.11",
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
          "at": "18D.11",
          "confidence": "read"
        },
        {
          "at": "4D.4",
          "confidence": "read"
        },
        {
          "at": "4D.9",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "18C.4",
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
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "10C.12",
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
          "at": "10C.9",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "12B.6",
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
          "at": "12A.6",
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
          "at": "10C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TINT",
      "active": "high",
      "pins": [
        {
          "at": "15D.12",
          "confidence": "read"
        },
        {
          "at": "15D.5",
          "confidence": "read"
        },
        {
          "at": "15D.2",
          "confidence": "read"
        },
        {
          "at": "16C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TNIT",
      "active": "high",
      "pins": [
        {
          "at": "15D.11",
          "confidence": "read"
        },
        {
          "at": "15D.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INTW",
      "active": "high",
      "pins": [
        {
          "at": "18D.3",
          "confidence": "read"
        },
        {
          "at": "15D.13",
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
          "at": "13D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RSRID",
      "active": "low",
      "printed": "RSRID~",
      "pins": [
        {
          "at": "13D.10",
          "confidence": "read"
        },
        {
          "at": "4D.2",
          "confidence": "read"
        },
        {
          "at": "2A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_9",
      "active": "none",
      "pins": [
        {
          "at": "15D.9",
          "confidence": "read"
        },
        {
          "at": "13D.1",
          "confidence": "read"
        },
        {
          "at": "C-15D-2.1",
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
          "at": "13D.2",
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
      "name": "IN-IDENT",
      "active": "low",
      "printed": "IN-IDENT~",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "15D.1",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OUT-IDENT",
      "active": "low",
      "printed": "OUT-IDENT~",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "inferred"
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
      "name": "2D_11",
      "active": "none",
      "pins": [
        {
          "at": "10D.6",
          "confidence": "read"
        },
        {
          "at": "10D.3",
          "confidence": "read"
        },
        {
          "at": "R-10D-1.1",
          "confidence": "read"
        },
        {
          "at": "2D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_10",
      "active": "none",
      "pins": [
        {
          "at": "2D.10",
          "confidence": "read"
        },
        {
          "at": "10D.9",
          "confidence": "read"
        },
        {
          "at": "10D.10",
          "confidence": "read"
        },
        {
          "at": "18D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINT12",
      "active": "low",
      "printed": "BINT12~",
      "pins": [
        {
          "at": "10D.8",
          "confidence": "read"
        },
        {
          "at": "P.35",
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
          "at": "10D.12",
          "confidence": "read"
        },
        {
          "at": "10D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_11",
      "active": "none",
      "pins": [
        {
          "at": "10D.11",
          "confidence": "read"
        },
        {
          "at": "R-10D-2.1",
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
          "at": "18D.13",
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
          "at": "16C.1",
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
          "at": "18D.12",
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
          "at": "12A.8",
          "confidence": "read"
        },
        {
          "at": "13D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STROB",
      "active": "high",
      "pins": [
        {
          "at": "13D.4",
          "confidence": "read"
        },
        {
          "at": "8D.4",
          "confidence": "read"
        },
        {
          "at": "8D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WACT",
      "active": "low",
      "printed": "WACT~",
      "pins": [
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "18C.3",
          "confidence": "read"
        },
        {
          "at": "4D.12",
          "confidence": "read"
        },
        {
          "at": "8D.3",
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
          "at": "5B.3",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INH",
      "active": "low",
      "printed": "INH~",
      "pins": [
        {
          "at": "18C.6",
          "confidence": "read"
        },
        {
          "at": "4D.13",
          "confidence": "read"
        },
        {
          "at": "6D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_11",
      "active": "none",
      "pins": [
        {
          "at": "4D.11",
          "confidence": "read"
        },
        {
          "at": "8D.13",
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
          "at": "6D.1",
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
          "at": "6D.3",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "12B.10",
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
          "at": "4D.3",
          "confidence": "read"
        },
        {
          "at": "18D.9",
          "confidence": "read"
        },
        {
          "at": "18D.10",
          "confidence": "read"
        },
        {
          "at": "4A.12",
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
          "at": "18D.8",
          "confidence": "read"
        },
        {
          "at": "C-18D-1.1",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "5B.15",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "6A.15",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "R-2D-1.2",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "8D.12",
          "confidence": "read"
        },
        {
          "at": "8D.10",
          "confidence": "read"
        },
        {
          "at": "18C.1",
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
      "name": "DEIN",
      "active": "low",
      "printed": "DEIN~",
      "pins": [
        {
          "at": "2A.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "I0",
      "active": "low",
      "printed": "I0~",
      "pins": [
        {
          "at": "2A.3",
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
          "at": "2A.6",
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
          "at": "2A.13",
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
          "at": "2A.10",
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
          "at": "R-3B-1.1",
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
        }
      ]
    },
    {
      "name": "DA0",
      "active": "low",
      "printed": "DA0~",
      "pins": [
        {
          "at": "18A.6",
          "confidence": "inferred"
        },
        {
          "at": "4A.2",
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
          "at": "18A.8",
          "confidence": "read"
        },
        {
          "at": "4A.4",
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
          "at": "18B.8",
          "confidence": "read"
        },
        {
          "at": "5B.2",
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
          "at": "18B.6",
          "confidence": "inferred"
        },
        {
          "at": "4A.6",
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
          "at": "16A.8",
          "confidence": "read"
        },
        {
          "at": "4A.10",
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
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "5B.4",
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
          "at": "16B.8",
          "confidence": "read"
        },
        {
          "at": "5B.6",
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
          "at": "16B.6",
          "confidence": "read"
        },
        {
          "at": "5B.10",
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
          "at": "14C.8",
          "confidence": "inferred"
        },
        {
          "at": "5B.12",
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
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "5B.14",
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
          "at": "14A.8",
          "confidence": "read"
        },
        {
          "at": "6A.2",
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
          "at": "14A.6",
          "confidence": "read"
        },
        {
          "at": "6A.4",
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
          "at": "14B.8",
          "confidence": "read"
        },
        {
          "at": "6A.6",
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
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "6A.10",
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
          "at": "12C.8",
          "confidence": "read"
        },
        {
          "at": "6A.12",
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
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "6A.14",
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
      "name": "BD5",
      "active": "low",
      "printed": "BD5~",
      "pins": [
        {
          "at": "5B.5",
          "confidence": "read"
        },
        {
          "at": "P.17",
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
          "at": "5B.7",
          "confidence": "read"
        },
        {
          "at": "P.18",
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
          "at": "5B.11",
          "confidence": "read"
        },
        {
          "at": "P.21",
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
          "at": "5B.13",
          "confidence": "read"
        },
        {
          "at": "P.22",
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
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "P.24",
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
          "at": "6A.5",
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
          "at": "6A.7",
          "confidence": "read"
        },
        {
          "at": "P.26",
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
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "P.28",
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
          "at": "6A.11",
          "confidence": "read"
        },
        {
          "at": "P.29",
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
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA0L",
      "active": "high",
      "pins": [
        {
          "at": "P.95",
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
      "name": "DA0L",
      "active": "low",
      "printed": "DA0L~",
      "pins": [
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA1L",
      "active": "high",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        },
        {
          "at": "18A.12",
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
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "18A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA2L",
      "active": "high",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        },
        {
          "at": "18B.12",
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
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA3L",
      "active": "high",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        },
        {
          "at": "18B.2",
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
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "18B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA4L",
      "active": "high",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "16A.12",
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
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "16A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA5L",
      "active": "high",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "16A.1",
          "confidence": "read"
        },
        {
          "at": "16A.2",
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
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "16A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA6L",
      "active": "high",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "16B.12",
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
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "16B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA7L",
      "active": "high",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "16B.2",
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
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "16B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA8L",
      "active": "high",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "14C.13",
          "confidence": "inferred"
        },
        {
          "at": "14C.12",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "DA8L",
      "active": "low",
      "printed": "DA8L~",
      "pins": [
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "14C.11",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "DA9L",
      "active": "high",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        },
        {
          "at": "14C.2",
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
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "14C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA10L",
      "active": "high",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "14A.13",
          "confidence": "read"
        },
        {
          "at": "14A.12",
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
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA11L",
      "active": "high",
      "pins": [
        {
          "at": "P.73",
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
      "name": "DA11L",
      "active": "low",
      "printed": "DA11L~",
      "pins": [
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA12L",
      "active": "high",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "inferred"
        },
        {
          "at": "14B.12",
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
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "14B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA13L",
      "active": "high",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "14B.2",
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
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "14B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA14L",
      "active": "high",
      "pins": [
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "12C.12",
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
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "12C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA15L",
      "active": "high",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "12C.2",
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
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "12C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERRSL",
      "active": "high",
      "pins": [
        {
          "at": "P.59",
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
      "name": "ERRSL",
      "active": "low",
      "printed": "ERRSL~",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STROBL",
      "active": "high",
      "pins": [
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "12A.12",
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
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "12A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_5",
      "active": "none",
      "pins": [
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "C-12A-1.1",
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
          "at": "C-12A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQL",
      "active": "high",
      "pins": [
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "P.61",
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
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CWOUTL",
      "active": "high",
      "pins": [
        {
          "at": "12B.5",
          "confidence": "read"
        },
        {
          "at": "P.57",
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
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "P.56",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "6C.2",
          "confidence": "read"
        },
        {
          "at": "8A.15",
          "confidence": "read"
        },
        {
          "at": "8A.7",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        },
        {
          "at": "10A.14",
          "confidence": "read"
        },
        {
          "at": "10A.15",
          "confidence": "read"
        },
        {
          "at": "10A.7",
          "confidence": "read"
        },
        {
          "at": "15D.6",
          "confidence": "read"
        },
        {
          "at": "15D.15",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "10C.3",
          "confidence": "inferred"
        },
        {
          "at": "8D.2",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        },
        {
          "at": "12B.14",
          "confidence": "read"
        },
        {
          "at": "12B.15",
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
          "at": "C-12A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-12A-2.2",
          "confidence": "read"
        },
        {
          "at": "C-18D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-2D-1.1",
          "confidence": "read"
        },
        {
          "at": "R-8A-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-8A-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-10A-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-2A-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-3B-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-10D-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-10D-2.2",
          "confidence": "inferred"
        },
        {
          "at": "C-15D-2.2",
          "confidence": "inferred"
        }
      ]
    }
  ],
  "board": {
    "number": "1041",
    "title": "16 BIT DIGITAL INPUT",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1041-16-bit-digital-input-files/sources/2A41-p52.png",
      "title": "2A41 16 BIT DIGITAL INPUT (book page 52)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 52,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "16 BIT DIGITAL INPUT",
      "source": 1,
      "sheetNumber": "2A41"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2040,
      "y": 248,
      "width": 94,
      "height": 364,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0.752
    },
    {
      "source": 1,
      "x": 478,
      "y": 1309,
      "width": 93,
      "height": 538,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.381
    },
    {
      "source": 1,
      "x": 480,
      "y": 663,
      "width": 94,
      "height": 537,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.372
    },
    {
      "source": 1,
      "x": 1586,
      "y": 1398,
      "width": 93,
      "height": 362,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.811
    },
    {
      "source": 1,
      "x": 1079,
      "y": 603,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0.311
    },
    {
      "source": 1,
      "x": 1438,
      "y": 604,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 423,
      "y": 247,
      "width": 94,
      "height": 305,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0.514
    },
    {
      "source": 1,
      "x": 1076,
      "y": 1077,
      "width": 94,
      "height": 180,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 1435,
      "y": 1077,
      "width": 95,
      "height": 181,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2419,
      "y": 1902,
      "width": 64,
      "height": 362,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.345
    },
    {
      "source": 1,
      "x": 3164,
      "y": 1578,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "ref": "12B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.607
    },
    {
      "source": 1,
      "x": 3163,
      "y": 1755,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "ref": "12B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.44
    },
    {
      "source": 1,
      "x": 2305,
      "y": 990,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "18D",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.318
    },
    {
      "source": 1,
      "x": 2155,
      "y": 1267,
      "width": 62,
      "height": 67,
      "kind": "gate",
      "ref": "18D",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.439
    },
    {
      "source": 1,
      "x": 1370,
      "y": 1841,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "18D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.518
    },
    {
      "source": 1,
      "x": 1347,
      "y": 129,
      "width": 67,
      "height": 65,
      "kind": "gate",
      "ref": "4D",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.414
    },
    {
      "source": 1,
      "x": 1345,
      "y": 989,
      "width": 66,
      "height": 66,
      "kind": "gate",
      "ref": "4D",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.482
    },
    {
      "source": 1,
      "x": 1677,
      "y": 841,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "4D",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.576
    },
    {
      "source": 1,
      "x": 990,
      "y": 187,
      "width": 65,
      "height": 67,
      "kind": "gate",
      "ref": "4D",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.437
    },
    {
      "source": 1,
      "x": 834,
      "y": 1515,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "ref": "16C",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.348
    },
    {
      "source": 1,
      "x": 2217,
      "y": 605,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "16C",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.343
    },
    {
      "source": 1,
      "x": 2007,
      "y": 1253,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "16C",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.34
    },
    {
      "source": 1,
      "x": 2305,
      "y": 904,
      "width": 43,
      "height": 58,
      "kind": "gate",
      "ref": "10D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.404
    },
    {
      "source": 1,
      "x": 2006,
      "y": 962,
      "width": 41,
      "height": 60,
      "kind": "gate",
      "ref": "10D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.676
    },
    {
      "source": 1,
      "x": 2005,
      "y": 1077,
      "width": 42,
      "height": 61,
      "kind": "gate",
      "ref": "10D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.833
    },
    {
      "source": 1,
      "x": 2303,
      "y": 1136,
      "width": 44,
      "height": 60,
      "kind": "gate",
      "ref": "10D",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.729
    },
    {
      "source": 1,
      "x": 1251,
      "y": 144,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "6D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.728
    },
    {
      "source": 1,
      "x": 1254,
      "y": 1237,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "6D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.728
    },
    {
      "source": 1,
      "x": 901,
      "y": 201,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "ref": "6D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.788
    },
    {
      "source": 1,
      "x": 2185,
      "y": 1137,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "6D",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.755
    },
    {
      "source": 1,
      "x": 2248,
      "y": 353,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "13D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.641
    },
    {
      "source": 1,
      "x": 354,
      "y": 2075,
      "width": 36,
      "height": 69,
      "kind": "gate",
      "ref": "13D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.654
    },
    {
      "source": 1,
      "x": 986,
      "y": 1251,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "13D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.693
    },
    {
      "source": 1,
      "x": 2248,
      "y": 441,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "13D",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.775
    },
    {
      "source": 1,
      "x": 357,
      "y": 1951,
      "width": 33,
      "height": 74,
      "kind": "gate",
      "ref": "13D",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.705
    },
    {
      "source": 1,
      "x": 2217,
      "y": 213,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "ref": "13D",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.82
    },
    {
      "source": 1,
      "x": 2156,
      "y": 960,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "2D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.598
    },
    {
      "source": 1,
      "x": 689,
      "y": 894,
      "width": 34,
      "height": 71,
      "kind": "gate",
      "ref": "2D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.623
    },
    {
      "source": 1,
      "x": 713,
      "y": 1959,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "2D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.761
    },
    {
      "source": 1,
      "x": 713,
      "y": 2066,
      "width": 34,
      "height": 79,
      "kind": "gate",
      "ref": "2D",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.76
    },
    {
      "source": 1,
      "x": 1130,
      "y": 1900,
      "width": 64,
      "height": 364,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1550,
      "y": 1901,
      "width": 66,
      "height": 361,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2001,
      "y": 1901,
      "width": 66,
      "height": 362,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1081,
      "y": 247,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1439,
      "y": 247,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1073,
      "y": 1455,
      "width": 96,
      "height": 185,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2748,
      "y": 1577,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "ref": "12A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.474
    },
    {
      "source": 1,
      "x": 2747,
      "y": 1755,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "ref": "12A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 2754,
      "y": 457,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "ref": "18B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.325
    },
    {
      "source": 1,
      "x": 2753,
      "y": 636,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "ref": "18B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2755,
      "y": 99,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "ref": "18A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.379
    },
    {
      "source": 1,
      "x": 2754,
      "y": 278,
      "width": 65,
      "height": 127,
      "kind": "gate",
      "ref": "18A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.359
    },
    {
      "source": 1,
      "x": 2751,
      "y": 814,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.301
    },
    {
      "source": 1,
      "x": 2750,
      "y": 991,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "ref": "16A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3170,
      "y": 458,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "ref": "14A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.322
    },
    {
      "source": 1,
      "x": 3169,
      "y": 637,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "ref": "14A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2749,
      "y": 1167,
      "width": 66,
      "height": 123,
      "kind": "gate",
      "ref": "16B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2749,
      "y": 1343,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "ref": "16B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3170,
      "y": 279,
      "width": 64,
      "height": 127,
      "kind": "gate",
      "ref": "14C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3167,
      "y": 814,
      "width": 65,
      "height": 126,
      "kind": "gate",
      "ref": "14B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3167,
      "y": 993,
      "width": 64,
      "height": 124,
      "kind": "gate",
      "ref": "14B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3166,
      "y": 1167,
      "width": 64,
      "height": 124,
      "kind": "gate",
      "ref": "12C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3165,
      "y": 1343,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "ref": "12C",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 52,
        "sheetNumber": "2A41",
        "revision": "1041/III",
        "title": "16 BIT DIGITAL INPUT",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the NORD-10 drawings book research; no drawing of ours yet. Catalogue: not in catalogue."
  },
  "io": {
    "facts": [
      {
        "text": "Cards with only interrupt signal names (level inferred from the name): the drawing shows BINT12 pin 35; the catalogue says (not in catalogue)",
        "source": "NORD-10 drawings book",
        "confidence": "inferred",
        "status": "level inferred from the interrupt signal name"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 2040,
      "y": 248,
      "width": 94,
      "height": 364,
      "kind": "chip",
      "code": "15D",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.752,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S157",
      "found": {
        "x": 2041,
        "y": 170,
        "width": 91,
        "height": 520
      }
    },
    {
      "source": 1,
      "x": 478,
      "y": 1309,
      "width": 93,
      "height": 538,
      "kind": "chip",
      "code": "10A",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0.381,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8160",
      "found": {
        "x": 483,
        "y": 1328,
        "width": 86,
        "height": 508
      }
    },
    {
      "source": 1,
      "x": 480,
      "y": 663,
      "width": 94,
      "height": 537,
      "kind": "chip",
      "code": "8A",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0.372,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8160",
      "found": {
        "x": 484,
        "y": 776,
        "width": 84,
        "height": 475
      }
    },
    {
      "source": 1,
      "x": 1586,
      "y": 1398,
      "width": 93,
      "height": 362,
      "kind": "chip",
      "code": "2A",
      "type": "8123",
      "readBy": "a person, 2026-12-24",
      "score": 0.811,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8123",
      "found": {
        "x": 1584,
        "y": 1353,
        "width": 85,
        "height": 465
      }
    },
    {
      "source": 1,
      "x": 1079,
      "y": 603,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "10C",
      "type": "7474",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of 10C; no type is written in the box, 7474 from the pins and the parts list (4 pk 7474)",
      "found": {
        "x": 1073,
        "y": 561,
        "width": 98,
        "height": 266
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 423,
      "y": 247,
      "width": 94,
      "height": 305,
      "kind": "chip",
      "code": "6C",
      "type": "74155",
      "readBy": "a person, 2026-12-24",
      "score": 0.514,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74155",
      "found": {
        "x": 430,
        "y": 206,
        "width": 80,
        "height": 312
      }
    },
    {
      "source": 1,
      "x": 1076,
      "y": 1077,
      "width": 94,
      "height": 180,
      "kind": "chip",
      "code": "8D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of 8D; no type is written in the box, 7474 from the pins and the parts list (4 pk 7474)",
      "found": {
        "x": 1079,
        "y": 1059,
        "width": 85,
        "height": 230
      }
    },
    {
      "source": 1,
      "x": 2419,
      "y": 1902,
      "width": 64,
      "height": 362,
      "kind": "chip",
      "code": "6A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.345,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8097",
      "found": {
        "x": 2418,
        "y": 1871,
        "width": 65,
        "height": 286
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 1346,
      "width": 89,
      "height": 177,
      "kind": "gate",
      "gate": "other",
      "code": "10A",
      "type": "7474",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 10A found as a gate; the chip has its own chip box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1124,
      "y": 1920,
      "width": 75,
      "height": 133,
      "kind": "gate",
      "gate": "other",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 3B found as a gate; the chip has its own chip box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3164,
      "y": 1578,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.607,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (1 pk 8831)",
      "found": {
        "x": 3173,
        "y": 1618,
        "width": 64,
        "height": 95
      }
    },
    {
      "source": 1,
      "x": 2305,
      "y": 990,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "18D",
      "type": "7408",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with a triangle half (AND); 7408 from the parts list (2 pk 7408)",
      "found": {
        "x": 2293,
        "y": 986,
        "width": 73,
        "height": 72
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2748,
      "y": 1577,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0.474,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty",
      "found": {
        "x": 2749,
        "y": 1597,
        "width": 64,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 2747,
      "y": 1755,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty",
      "found": {
        "x": 2751,
        "y": 1776,
        "width": 60,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 1548,
      "y": 2017,
      "width": 69,
      "height": 66,
      "kind": "gate",
      "gate": "buffer",
      "code": "4A",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 4A found as a gate; the chip has its own chip box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1347,
      "y": 129,
      "width": 67,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "4D",
      "type": "7408",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with a triangle half (AND); 7408 from the parts list (2 pk 7408)",
      "found": {
        "x": 1351,
        "y": 126,
        "width": 59,
        "height": 71
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2155,
      "y": 1267,
      "width": 62,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "18D",
      "type": "7408",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.439,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with a triangle half (AND); 7408 from the parts list (2 pk 7408)",
      "found": {
        "x": 2146,
        "y": 1268,
        "width": 63,
        "height": 61
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 834,
      "y": 1515,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "16C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); 7432 from the parts list (1 pk 7432)",
      "found": {
        "x": 838,
        "y": 1519,
        "width": 63,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2754,
      "y": 457,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty",
      "found": {
        "x": 2775,
        "y": 503,
        "width": 45,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 2419,
      "y": 2020,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "gate": "buffer",
      "code": "6A",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 6A found as a gate; the chip has its own chip box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2755,
      "y": 99,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "gate": "not",
      "code": "18A",
      "readBy": "a person, 2026-12-24",
      "score": 0.379,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty",
      "found": {
        "x": 2774,
        "y": 126,
        "width": 56,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2217,
      "y": 605,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "16C",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); 7432 from the parts list (1 pk 7432)",
      "found": {
        "x": 2221,
        "y": 608,
        "width": 60,
        "height": 61
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2007,
      "y": 1253,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "16C",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); 7432 from the parts list (1 pk 7432)",
      "found": {
        "x": 2013,
        "y": 1251,
        "width": 58,
        "height": 62
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1345,
      "y": 989,
      "width": 66,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "4D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.482,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with a triangle half (AND); 7408 from the parts list (2 pk 7408)",
      "found": {
        "x": 1350,
        "y": 987,
        "width": 56,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2754,
      "y": 278,
      "width": 65,
      "height": 127,
      "kind": "gate",
      "gate": "not",
      "code": "18A",
      "readBy": "a person, 2026-12-24",
      "score": 0.359,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty",
      "found": {
        "x": 2776,
        "y": 307,
        "width": 53,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2751,
      "y": 814,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty",
      "found": {
        "x": 2772,
        "y": 842,
        "width": 53,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 3163,
      "y": 1755,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.44,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles and two outputs (line driver); no type is written, 8831 from the parts list (1 pk 8831)",
      "found": {
        "x": 3166,
        "y": 1759,
        "width": 61,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1677,
      "y": 841,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "4D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.576,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with a triangle half (AND); 7408 from the parts list (2 pk 7408)",
      "found": {
        "x": 1684,
        "y": 842,
        "width": 51,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2305,
      "y": 904,
      "width": 43,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "10D",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.404,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input box with a double line and a pointed output (NAND, open collector); 7438 from the parts list (1 pk 7438)",
      "found": {
        "x": 2310,
        "y": 893,
        "width": 47,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2006,
      "y": 962,
      "width": 41,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "10D",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input box with a double line and a pointed output (NAND, open collector); 7438 from the parts list (1 pk 7438)",
      "found": {
        "x": 2004,
        "y": 956,
        "width": 44,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 3172,
      "y": 1580,
      "width": 51,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.482,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 12B; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3182,
      "y": 1811,
      "width": 48,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.599,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers only one triangle of the line driver 12B; the driver has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2005,
      "y": 1077,
      "width": 42,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "10D",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.833,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input box with a double line and a pointed output (NAND, open collector); 7438 from the parts list (1 pk 7438)",
      "found": {
        "x": 2005,
        "y": 1072,
        "width": 43,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 3170,
      "y": 458,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "gate": "buffer",
      "code": "14A",
      "readBy": "a person, 2026-12-24",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty",
      "found": {
        "x": 3174,
        "y": 460,
        "width": 55,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 990,
      "y": 187,
      "width": 65,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "4D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.437,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with a triangle half (AND); 7408 from the parts list (2 pk 7408)",
      "found": {
        "x": 996,
        "y": 191,
        "width": 51,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1251,
      "y": 144,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "6D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); 7400 from the parts list (1 pk 7400)",
      "found": {
        "x": 1251,
        "y": 140,
        "width": 38,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2303,
      "y": 1136,
      "width": 44,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "10D",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.729,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input box with a double line and a pointed output (NAND, open collector); 7438 from the parts list (1 pk 7438)",
      "found": {
        "x": 2301,
        "y": 1136,
        "width": 42,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1254,
      "y": 1237,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); 7400 from the parts list (1 pk 7400)",
      "found": {
        "x": 1257,
        "y": 1238,
        "width": 33,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2248,
      "y": 353,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "13D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.641,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (2 pk 7404)",
      "found": {
        "x": 2250,
        "y": 354,
        "width": 33,
        "height": 63
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2156,
      "y": 960,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.598,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (2 pk 7404)",
      "found": {
        "x": 2158,
        "y": 963,
        "width": 34,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 354,
      "y": 2075,
      "width": 36,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "13D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (2 pk 7404)",
      "found": {
        "x": 357,
        "y": 2087,
        "width": 41,
        "height": 47
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 901,
      "y": 201,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "6D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.788,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); 7400 from the parts list (1 pk 7400)",
      "found": {
        "x": 902,
        "y": 206,
        "width": 32,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 689,
      "y": 894,
      "width": 34,
      "height": 71,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.623,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (2 pk 7404)",
      "found": {
        "x": 689,
        "y": 909,
        "width": 40,
        "height": 44
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2185,
      "y": 1137,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.755,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); 7400 from the parts list (1 pk 7400)",
      "found": {
        "x": 2187,
        "y": 1137,
        "width": 30,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 986,
      "y": 1251,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "13D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.693,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (2 pk 7404)",
      "found": {
        "x": 988,
        "y": 1258,
        "width": 36,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 2248,
      "y": 441,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "13D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.775,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (2 pk 7404)",
      "found": {
        "x": 2251,
        "y": 446,
        "width": 31,
        "height": 55
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 713,
      "y": 1959,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.761,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (2 pk 7404)",
      "found": {
        "x": 715,
        "y": 1967,
        "width": 37,
        "height": 46
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 713,
      "y": 2066,
      "width": 34,
      "height": 79,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.76,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (2 pk 7404)",
      "found": {
        "x": 716,
        "y": 2086,
        "width": 35,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 357,
      "y": 1951,
      "width": 33,
      "height": 74,
      "kind": "gate",
      "gate": "not",
      "code": "13D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.705,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (2 pk 7404)",
      "found": {
        "x": 358,
        "y": 1968,
        "width": 38,
        "height": 44
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2217,
      "y": 213,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "13D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.82,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); 7404 from the parts list (2 pk 7404)",
      "found": {
        "x": 2219,
        "y": 227,
        "width": 36,
        "height": 45
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1370,
      "y": 1841,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "18D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.518,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with a triangle half (AND); 7408 from the parts list (2 pk 7408)",
      "found": {
        "x": 1402,
        "y": 1849,
        "width": 33,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1130,
      "y": 1900,
      "width": 64,
      "height": 364,
      "kind": "chip",
      "code": "3B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "written 8097"
    },
    {
      "source": 1,
      "x": 1550,
      "y": 1901,
      "width": 66,
      "height": 361,
      "kind": "chip",
      "code": "4A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "written 8097"
    },
    {
      "source": 1,
      "x": 2001,
      "y": 1901,
      "width": 66,
      "height": 362,
      "kind": "chip",
      "code": "5B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "written 8097"
    },
    {
      "source": 1,
      "x": 1081,
      "y": 247,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "code": "4C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of 4C; no type is written in the box, 7474 from the pins and the parts list (4 pk 7474)"
    },
    {
      "source": 1,
      "x": 1439,
      "y": 247,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "4C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of 4C; no type is written in the box, 7474 from the pins and the parts list (4 pk 7474)"
    },
    {
      "source": 1,
      "x": 1438,
      "y": 604,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "10C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of 10C; no type is written in the box, 7474 from the pins and the parts list (4 pk 7474)"
    },
    {
      "source": 1,
      "x": 1435,
      "y": 1077,
      "width": 95,
      "height": 181,
      "kind": "chip",
      "code": "8D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of 8D; no type is written in the box, 7474 from the pins and the parts list (4 pk 7474)"
    },
    {
      "source": 1,
      "x": 1073,
      "y": 1455,
      "width": 96,
      "height": 185,
      "kind": "chip",
      "code": "18C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of 18C; no type is written in the box, 7474 from the pins and the parts list (4 pk 7474)"
    },
    {
      "source": 1,
      "x": 2753,
      "y": 636,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "code": "18B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2750,
      "y": 991,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2749,
      "y": 1167,
      "width": 66,
      "height": 123,
      "kind": "gate",
      "code": "16B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2749,
      "y": 1343,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "code": "16B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 3170,
      "y": 279,
      "width": 64,
      "height": 127,
      "kind": "gate",
      "code": "14C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 3169,
      "y": 637,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "code": "14A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 3167,
      "y": 814,
      "width": 65,
      "height": 126,
      "kind": "gate",
      "code": "14B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 3167,
      "y": 993,
      "width": 64,
      "height": 124,
      "kind": "gate",
      "code": "14B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 3166,
      "y": 1167,
      "width": 64,
      "height": 124,
      "kind": "gate",
      "code": "12C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 3165,
      "y": 1343,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "code": "12C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 3171,
      "y": 101,
      "width": 65,
      "height": 126,
      "kind": "gate",
      "score": 0,
      "state": "added",
      "comment": "kind: other; box with two triangles (line receiver); the parts list has 9 pk 8820A, the catalogue has no 8820A file, so the type is left empty; the position code above the symbol is smudged (ends in C) and is left empty"
    }
  ],
  "connectors": [
    {
      "ref": "P",
      "catalog": "nord10-io-card-backplane",
      "use": "the circled numbers: bus pins 6-55 (the names printed at them are the bus names of the catalogue file) and the card's own cable pins 56-95 (the 16 data line pairs DA0L-DA15L, ERRSL, STROBL, REQL, CWOUTL)"
    }
  ]
}
