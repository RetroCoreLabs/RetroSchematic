{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:17:06Z"
  },
  "sheet": {
    "id": "2A60",
    "title": "4K RAM",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 73
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: 6C: the box prints \"+5V: 11\", \"GND: 22\" and \"INTEL 2107A OR TI TMS 4030\"; the parts list prints \"18 - TMS 4030\" and no 2107A, so the type is written TMS4030. The other 17 memory boxes hold only a star and their position; their type comes from the parts list and the same drawn shape (they are on the inferred line).\nsheet 1: 6C is the only memory chip with pin numbers at every wire. The other 17 print one number only, 7 at the data output. Their twelve address lines (a brace marked A, dotted between the first and the last line), their two top wires and their four bottom wires (data in, WRITE~, GND, chip enable) carry no pin numbers: no pins are written for those lines.\nsheet 1: Lines with no pin number, by name. Data in: DI1 6D, DI2 4C, DI3 4D, DI4 2C, DI5 2D, DI6 8D, DI7 8C, DI8 10D, DI9 12C, DI10 12D, DI11 10C, DI12 16C, DI13 14C, DI14 14D, DI15 18C, DI16 16D, DI17 18D (first bottom wire of each). WRITE~ (second bottom wire) and GND (third bottom wire) of all 17. Chip enable (fourth bottom wire): CE1 to 4C, 2C, 8C, 10D, 12D, 10C, 16C, 14C, 18C; CE2 to 6D, 4D, 2D, 8D, 12C, 14D, 16D, 18D. Address: the brace A at each of the 17. Top wires: two short wires up from each of the 17, ending with no text.\nsheet 1: 6C pin 1: the wire goes up to the text VBB. 6C pin 18: a short wire up with no text at its end: open.\nsheet 1: 6C pin 11 is printed \"+5V: 11\" in a box that carries the star; the page says \"* REFERED TO STANBY Vcc (SB Vcc)\". It is written on SBVCC as worked out. 6C pin 22 is printed \"GND: 22\".\nsheet 1: 6C address pins as drawn: A0~ 8, A1~ 9, A2~ 10, A3~ 15, A4~ 14, A5~ 13, A6~ 2, A7~ 3, A8~ 4, A9~ 21, A10~ 20, A11~ 19.\nsheet 1: 11B: drawn as two boxes (pins 1, 2-10 and pins 12-15). The type in the upper box is smudged and reads 8093 or 8098; the parts list prints \"4 - DM 8098\" and no 8093, and 3B, 9B, 15B are the other three. Written 8098, on the inferred line.\nsheet 1: 5A: the box prints 8097 with (95) above it.\nsheet 1: 19B: drawn as two boxes; each prints 221 (and 300ns / 150 ns). The parts list prints \"1 - 74221\". Written 74221, on the inferred line.\nsheet 1: 15A: the first gate (pins 2, 1, 3) has S132 printed under it. The parts list prints \"1 - 74132\" (the list writes the S of the other types: 74S00, 74S74, 74S112). The two disagree. The type is 74132: the print on the chip at 15A was read on three board photos (norsk-data.com nd-322141-5, a board marked 4K RAM 1060 VII: SN74132N F 7614; nd-322141-3: SN74132N 7731; nd-322141-1: SN74132 with the last letter not clear), cut-outs in board-photo, and Ronny said yes to the plain 74132 on 2026-12-26. The S132 at the gate is the page's print and is not followed.\nsheet 1: 19A: the first gate (pins 2, 1, 3) has S printed under it; the parts list prints \"1 pk. 74S00\". On the inferred line.\nsheet 1: 13A: four boxes with a cross, no type printed; the parts list prints \"1 - 7402\" and the pins 2,3-1 5,6-4 8,9-10 11,12-13 fit. On the inferred line.\nsheet 1: 16B-C: the box prints 16 B/C inside and 75361 under it. The drawing uses pins 1, 2, 3 (inputs), 5 (+13V), 6, 7 (outputs), 8 (+5V with a star). The maker's page (TI Interface Circuits Data Book 1974, printed 5-15) draws two cases: 14 pins (J or N) and 8 pins (P: 1A on 1, E on 2, 2A on 3, GND 4, VCC2 5, 2Y 6, 1Y 7, VCC1 8). The pins drawn here are the 8-pin case's, so the part is written 75361P, the type with the maker's letter for that case; the P is worked out from the pin numbers, the drawing prints 75361 only.\nsheet 1: 17A and 17B are each drawn as two boxes (one flip-flop each).\nsheet 1: No connector line: the names printed at circles 51, 53, 54, 56, 57 (DRY~, BSMRQ, BRMRQ~, BA16~, BA17~) are not the names the I/O card file gives those pins, and the supplies are on 59-69, 88-95.\nsheet 1: Parts with no printed name are named after the chip position they are drawn at. Z is the printed name of the zener.\nsheet 1: Z: the page's table prints \"Z: 5V Zener WHEN 2107A, 3V Zener WHEN 4030\". With the memory type TMS4030 it is written 3V_ZENER, on the inferred line. Drawn with the triangle end (pin 1) on VBB and the bar end (pin 2) on ground.\nsheet 1: Transistor pins are written 1 = emitter, 2 = base, 3 = collector; the drawing prints no pin numbers.\nsheet 1: Q-13B-1 and Q-13B-2: two transistors drawn one under the other, each with its base wired to its collector; 2N4921 is printed once, between them. Q-13B-2 is on the inferred line for its type.\nsheet 1: C-13B-3: one capacitor drawn dashed with the text \"9x 10nF\". One part is written.\nsheet 1: C-19B-3 (10uF), C-19B-4 (no value), C-13B-1 (2,2uF) and C-13B-2 (47uF) are drawn as polarised capacitors; pin 1 is the end away from ground, pin 2 the ground end.\nsheet 1: The right margin prints \"1 stk. 3,3k + 6 stk. 1k erstattet av 1 stk. 899-1-R2,2k. 6.3.75\" and the table prints \"R2: 390 ohm WHEN 2107A, 1K ohm WHEN 4030\".\nsheet 1: +12V is printed \"+12V (VDD)\" at the lower transistor's emitter.\nsheet 1: Star marks: the page prints \"* REFERED TO STANBY Vcc (SB Vcc)\". A supply bar or supply text with a star (5V*, +5V*, a bar with a star at the 19B timing resistors, 1*) is written on SBVCC, on the inferred line. A bare bar with no star and no text is open.\nsheet 1: Small U-shaped fork marks standing on a line, with no resistor box: none is written as a part. They are at: 11A pin 15, 13, 11, 1, 3, 5 lines (each with 2,2k printed beside it); 11A pin 12 line (1k beside it); READ~ at 11B pin 3 and WRITE~ at 11B pin 9 (each with 390 ohm and a star); A0~ to A5~ at 7A pins 3, 5, 7, 13, 11, 9 (each with a star, R2 printed over the top one); A6~ to A11~ at 9A pins 3, 5, 7, 13, 11, 9 (each with a star, 390 ohm printed over the top one); DI0 to DI5 at 3B, DI6 to DI11 at 9B, DI12 to DI17 at 15B (R2 printed at the top one of each six).\nsheet 1: Each output of 1B, 7B, 13B has a dot with one branch to the circle and one to a diamond with no text. For bits 0-15 the name DBn~ is printed at the circle, which is on the same wire.\nsheet 1: Bits 16 and 17: the wire from 13B pin 7 (and pin 11) ends at a small circle, then a gap, then a second small circle on the wire to plug circle 27 (31). The gap is an open link: 13B pin 7 is not joined to circle 27, nor pin 11 to circle 31. The names DB16~ and DB17~ are printed at circles 27 and 31. The diamonds at 13B pins 7 and 11 carry no text. 15B pins 6 and 12 carry the names DB16~ and DB17~ only; whether they are on the 13B side or the circle side of the gap is not drawn, so they are open.\nsheet 1: Circles 57 (BA17~) and 56 (BA16~): each wire ends at a small circle, then a gap, then a second small circle on the wire to 11A pin 14 (pin 12). The gap is an open link: the circles are not joined to 11A.\nsheet 1: R-11A-1 (1k, on the 11A pin 14 line) and R-11A-2 (390 ohm, on EQL1) go up to a bare bar with no text and no star: those ends are open.\nsheet 1: Circles 69, 67, 65, 63, 61, 59 are joined by one wire that ends in a ground symbol.\nsheet 1: The printed name EQL1 has level digit 1.\nsheet 1: 11B: the wire from circle 15 has a dot before pin 2 and goes down to pin 4; it crosses the pin 10 wire with no dot. Pin 10 comes from the dot at the 390 ohm resistor to ground, which is also the end of the wire from pin 5.\nsheet 1: IDENT~ (circles 7 and 6) and GRANT~ (circles 9 and 8): each pair joined by one wire, nothing else on the card.\nsheet 1: 3A and 1A pins 15, 1, 10, 9: each wire ends in a crossed circle; the page prints \"crossed circle = FREE PINS\".\nsheet 1: 3A and 1A pins 4 and 11 come from the text \"1*\" (1 with a star). They are written on the signal 1 (made by the 1k resistor from 5V*), on the inferred line. At 1A the wire from 3A pin 12 down to pin 5 crosses the 1* wire with no dot: not joined.\nsheet 1: 3A and 1A pin 14: a wire to a ground symbol drawn on its side.\nsheet 1: BSMRQ is printed with level digit 1 at circle 53.\nsheet 1: MI~ is printed at two wires: at circle 70 and at the diamond on the emitter of the 2N3904. 19A pin 1 carries the name MI~ only, so it is open. The wire of circle 70 is named P_70.\nsheet 1: The 2N3904 has +5V (no star) printed at the bar over its collector.\nsheet 1: R-17A-1 (1k) goes from a bar with the text 5V* to the diamond named 1.\nsheet 1: 17A pin 5: the wire goes to a dot, then to 13A pin 11 and up to 13A pin 8. The name BUS1 is printed at the separate wire into 13A pin 12.\nsheet 1: 13A pin 9 and pin 10 (the gate above): short wires that end with no text.\nsheet 1: 17B pin 3: the wire comes from the dot under the 2,2nF capacitor, on the wire to the ground symbol.\nsheet 1: R-19B-1 (2,7k) and R-19B-2 (2,2k) each end at a bar with a star under the resistor.\nsheet 1: 16B-C: the wire from 19A pin 8 has a dot, goes up to pin 1 and down to a dot at pin 3, then down and right to a dot under pin 2 and on to the diamond SRQ~.\nsheet 1: 16B-C pin 8 goes up to a bar with the text +5V*.\nsheet 1: Circles 95 and 94 carry the text -5V; 89 and 88 \"+5V St.by\" with the diamond SB Vcc; 93, 92, 91, 90 each 13V, with the diamond +13V.\nsheet 1: No supply pins of the TTL chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 13A.10 13A.9 17A.6 17B.7 19B.13 1A.1 1A.10 1A.12 1A.13 1A.15 1A.6 1A.7 1A.9 3A.1 3A.10 3A.13 3A.15 3A.9\nOPEN, pins not settled from the drawing (left out of every net): 15B.12 15B.6 19A.1 6C.18 R-11A-1.1 R-11A-2.1"
  },
  "parts": [
    {
      "ref": "17B",
      "type": "74S112",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14D",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "8095",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "8095",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "8095",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "8095",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "8095",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "74S74",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "8098",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "74132",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19A",
      "type": "74S00",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "TMS4030",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "TMS4030",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19B",
      "type": "74221",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "74L193",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "74L193",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B-C",
      "type": "75361P",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-11B-1",
      "type": "C",
      "confidence": "read",
      "value": "220PF",
      "page": "1"
    },
    {
      "ref": "C-13B-1",
      "type": "C",
      "confidence": "read",
      "value": "2.2UF",
      "page": "1"
    },
    {
      "ref": "C-13B-2",
      "type": "C",
      "confidence": "read",
      "value": "47UF",
      "page": "1"
    },
    {
      "ref": "C-13B-3",
      "type": "C",
      "confidence": "read",
      "value": "10NF",
      "page": "1"
    },
    {
      "ref": "C-15A-1",
      "type": "C",
      "confidence": "read",
      "value": "0.1UF",
      "page": "1"
    },
    {
      "ref": "C-17B-1",
      "type": "C",
      "confidence": "read",
      "value": "2.2NF",
      "page": "1"
    },
    {
      "ref": "C-19B-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-19B-2",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-19B-3",
      "type": "C",
      "confidence": "read",
      "value": "10UF",
      "page": "1"
    },
    {
      "ref": "C-19B-4",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "Q-13B-1",
      "type": "2N4921",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "Q-13B-2",
      "type": "2N4921",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "Q-17B-1",
      "type": "2N3904",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-11A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-11A-2",
      "type": "R",
      "confidence": "read",
      "value": "390OHM",
      "page": "1"
    },
    {
      "ref": "R-11B-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-11B-2",
      "type": "R",
      "confidence": "read",
      "value": "390OHM",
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
      "ref": "R-16B-C-1",
      "type": "R",
      "confidence": "read",
      "value": "10OHM",
      "page": "1"
    },
    {
      "ref": "R-16B-C-2",
      "type": "R",
      "confidence": "read",
      "value": "10OHM",
      "page": "1"
    },
    {
      "ref": "R-17A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-17B-1",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-17B-2",
      "type": "R",
      "confidence": "read",
      "value": "3.3KOHM",
      "page": "1"
    },
    {
      "ref": "R-17B-3",
      "type": "R",
      "confidence": "read",
      "value": "180OHM",
      "page": "1"
    },
    {
      "ref": "R-19B-1",
      "type": "R",
      "confidence": "read",
      "value": "2.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-19B-2",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-19B-3",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "Z",
      "type": "3V_ZENER",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "15A/3",
      "part": "15A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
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
      "id": "19A/3",
      "part": "19A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "19A/6",
      "part": "19A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "19A/8",
      "part": "19A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19A/11",
      "part": "19A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "13A/1",
      "part": "13A",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "13A/4",
      "part": "13A",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "13A/10",
      "part": "13A",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "13A/13",
      "part": "13A",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "A0",
      "active": "low",
      "printed": "A0~",
      "pins": [
        {
          "at": "6C.8",
          "confidence": "read"
        },
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "7A.3",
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
          "at": "6C.9",
          "confidence": "read"
        },
        {
          "at": "5A.5",
          "confidence": "read"
        },
        {
          "at": "7A.5",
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
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "5A.7",
          "confidence": "read"
        },
        {
          "at": "7A.7",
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
          "at": "6C.15",
          "confidence": "read"
        },
        {
          "at": "5A.13",
          "confidence": "read"
        },
        {
          "at": "7A.13",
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
          "at": "6C.14",
          "confidence": "read"
        },
        {
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "7A.11",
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
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "7A.9",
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
          "at": "6C.2",
          "confidence": "read"
        },
        {
          "at": "9A.3",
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
          "at": "6C.3",
          "confidence": "read"
        },
        {
          "at": "9A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A8",
      "active": "low",
      "printed": "A8~",
      "pins": [
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "9A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A9",
      "active": "low",
      "printed": "A9~",
      "pins": [
        {
          "at": "6C.21",
          "confidence": "read"
        },
        {
          "at": "9A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A10",
      "active": "low",
      "printed": "A10~",
      "pins": [
        {
          "at": "6C.20",
          "confidence": "read"
        },
        {
          "at": "9A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A11",
      "active": "low",
      "printed": "A11~",
      "pins": [
        {
          "at": "6C.19",
          "confidence": "read"
        },
        {
          "at": "9A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI0",
      "active": "high",
      "pins": [
        {
          "at": "6C.6",
          "confidence": "read"
        },
        {
          "at": "3B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE",
      "active": "low",
      "printed": "WRITE~",
      "pins": [
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "11B.9",
          "confidence": "read"
        },
        {
          "at": "3B.15",
          "confidence": "read"
        },
        {
          "at": "3B.1",
          "confidence": "read"
        },
        {
          "at": "9B.15",
          "confidence": "read"
        },
        {
          "at": "9B.1",
          "confidence": "read"
        },
        {
          "at": "15B.15",
          "confidence": "read"
        },
        {
          "at": "15B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "6C.5",
          "confidence": "read"
        },
        {
          "at": "6C.22",
          "confidence": "read"
        },
        {
          "at": "11A.7",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "C-11B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-11B-2.1",
          "confidence": "read"
        },
        {
          "at": "11B.15",
          "confidence": "read"
        },
        {
          "at": "3A.14",
          "confidence": "read"
        },
        {
          "at": "1A.14",
          "confidence": "read"
        },
        {
          "at": "17B.11",
          "confidence": "read"
        },
        {
          "at": "R-17B-3.2",
          "confidence": "read"
        },
        {
          "at": "C-15A-1.2",
          "confidence": "read"
        },
        {
          "at": "17A.2",
          "confidence": "read"
        },
        {
          "at": "C-17B-1.2",
          "confidence": "read"
        },
        {
          "at": "17B.3",
          "confidence": "read"
        },
        {
          "at": "Z.2",
          "confidence": "read"
        },
        {
          "at": "C-19B-3.2",
          "confidence": "read"
        },
        {
          "at": "C-19B-4.2",
          "confidence": "read"
        },
        {
          "at": "C-13B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-13B-2.2",
          "confidence": "read"
        },
        {
          "at": "C-13B-3.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CE1",
      "active": "high",
      "pins": [
        {
          "at": "6C.17",
          "confidence": "read"
        },
        {
          "at": "R-16B-C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VBB",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "6C.1",
          "confidence": "read"
        },
        {
          "at": "R-19B-3.2",
          "confidence": "read"
        },
        {
          "at": "Z.1",
          "confidence": "read"
        },
        {
          "at": "C-19B-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SBVCC",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "6C.11",
          "confidence": "inferred"
        },
        {
          "at": "R-17A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-19B-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-19B-2.2",
          "confidence": "inferred"
        },
        {
          "at": "16B-C.8",
          "confidence": "inferred"
        },
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "C-19B-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO0",
      "active": "low",
      "printed": "DO0~",
      "pins": [
        {
          "at": "6C.7",
          "confidence": "read"
        },
        {
          "at": "1B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO1",
      "active": "low",
      "printed": "DO1~",
      "pins": [
        {
          "at": "6D.7",
          "confidence": "read"
        },
        {
          "at": "1B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO2",
      "active": "low",
      "printed": "DO2~",
      "pins": [
        {
          "at": "4C.7",
          "confidence": "read"
        },
        {
          "at": "1B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO3",
      "active": "low",
      "printed": "DO3~",
      "pins": [
        {
          "at": "4D.7",
          "confidence": "read"
        },
        {
          "at": "1B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO4",
      "active": "low",
      "printed": "DO4~",
      "pins": [
        {
          "at": "2C.7",
          "confidence": "read"
        },
        {
          "at": "1B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO5",
      "active": "low",
      "printed": "DO5~",
      "pins": [
        {
          "at": "2D.7",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO6",
      "active": "low",
      "printed": "DO6~",
      "pins": [
        {
          "at": "8D.7",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO7",
      "active": "low",
      "printed": "DO7~",
      "pins": [
        {
          "at": "8C.7",
          "confidence": "read"
        },
        {
          "at": "7B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO8",
      "active": "low",
      "printed": "DO8~",
      "pins": [
        {
          "at": "10D.7",
          "confidence": "read"
        },
        {
          "at": "7B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO9",
      "active": "low",
      "printed": "DO9~",
      "pins": [
        {
          "at": "12C.7",
          "confidence": "read"
        },
        {
          "at": "7B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO10",
      "active": "low",
      "printed": "DO10~",
      "pins": [
        {
          "at": "12D.7",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO11",
      "active": "low",
      "printed": "DO11~",
      "pins": [
        {
          "at": "10C.7",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO12",
      "active": "low",
      "printed": "DO12~",
      "pins": [
        {
          "at": "16C.7",
          "confidence": "read"
        },
        {
          "at": "13B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO13",
      "active": "low",
      "printed": "DO13~",
      "pins": [
        {
          "at": "14C.7",
          "confidence": "read"
        },
        {
          "at": "13B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO14",
      "active": "low",
      "printed": "DO14~",
      "pins": [
        {
          "at": "14D.7",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO15",
      "active": "low",
      "printed": "DO15~",
      "pins": [
        {
          "at": "18C.7",
          "confidence": "read"
        },
        {
          "at": "13B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO16",
      "active": "low",
      "printed": "DO16~",
      "pins": [
        {
          "at": "16D.7",
          "confidence": "read"
        },
        {
          "at": "13B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DO17",
      "active": "low",
      "printed": "DO17~",
      "pins": [
        {
          "at": "18D.7",
          "confidence": "read"
        },
        {
          "at": "13B.12",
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
          "at": "17A.9",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ",
      "active": "low",
      "printed": "READ~",
      "pins": [
        {
          "at": "11B.3",
          "confidence": "read"
        },
        {
          "at": "19B.2",
          "confidence": "read"
        },
        {
          "at": "1B.15",
          "confidence": "read"
        },
        {
          "at": "7B.15",
          "confidence": "read"
        },
        {
          "at": "13B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB0",
      "active": "low",
      "printed": "DB0~",
      "pins": [
        {
          "at": "1B.13",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "3B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB1",
      "active": "low",
      "printed": "DB1~",
      "pins": [
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "3B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB2",
      "active": "low",
      "printed": "DB2~",
      "pins": [
        {
          "at": "1B.9",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "3B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB3",
      "active": "low",
      "printed": "DB3~",
      "pins": [
        {
          "at": "1B.7",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "3B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB4",
      "active": "low",
      "printed": "DB4~",
      "pins": [
        {
          "at": "1B.5",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "3B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB5",
      "active": "low",
      "printed": "DB5~",
      "pins": [
        {
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "3B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB6",
      "active": "low",
      "printed": "DB6~",
      "pins": [
        {
          "at": "7B.3",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "9B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB7",
      "active": "low",
      "printed": "DB7~",
      "pins": [
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "9B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB8",
      "active": "low",
      "printed": "DB8~",
      "pins": [
        {
          "at": "7B.7",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "9B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB9",
      "active": "low",
      "printed": "DB9~",
      "pins": [
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "9B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB10",
      "active": "low",
      "printed": "DB10~",
      "pins": [
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "9B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB11",
      "active": "low",
      "printed": "DB11~",
      "pins": [
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "9B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB12",
      "active": "low",
      "printed": "DB12~",
      "pins": [
        {
          "at": "13B.9",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB13",
      "active": "low",
      "printed": "DB13~",
      "pins": [
        {
          "at": "13B.5",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "15B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB14",
      "active": "low",
      "printed": "DB14~",
      "pins": [
        {
          "at": "13B.3",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB15",
      "active": "low",
      "printed": "DB15~",
      "pins": [
        {
          "at": "13B.13",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "15B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_7",
      "active": "none",
      "pins": [
        {
          "at": "13B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_11",
      "active": "none",
      "pins": [
        {
          "at": "13B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB16",
      "active": "low",
      "printed": "DB16~",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DB17",
      "active": "low",
      "printed": "DB17~",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI1",
      "active": "high",
      "pins": [
        {
          "at": "3B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI2",
      "active": "high",
      "pins": [
        {
          "at": "3B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI3",
      "active": "high",
      "pins": [
        {
          "at": "3B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI4",
      "active": "high",
      "pins": [
        {
          "at": "3B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI5",
      "active": "high",
      "pins": [
        {
          "at": "3B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI6",
      "active": "high",
      "pins": [
        {
          "at": "9B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI7",
      "active": "high",
      "pins": [
        {
          "at": "9B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI8",
      "active": "high",
      "pins": [
        {
          "at": "9B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI9",
      "active": "high",
      "pins": [
        {
          "at": "9B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI10",
      "active": "high",
      "pins": [
        {
          "at": "9B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI11",
      "active": "high",
      "pins": [
        {
          "at": "9B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI12",
      "active": "high",
      "pins": [
        {
          "at": "15B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI13",
      "active": "high",
      "pins": [
        {
          "at": "15B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI14",
      "active": "high",
      "pins": [
        {
          "at": "15B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI15",
      "active": "high",
      "pins": [
        {
          "at": "15B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI16",
      "active": "high",
      "pins": [
        {
          "at": "15B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DI17",
      "active": "high",
      "pins": [
        {
          "at": "15B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA17",
      "active": "low",
      "printed": "BA17~",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA16",
      "active": "low",
      "printed": "BA16~",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11A_14",
      "active": "none",
      "pins": [
        {
          "at": "11A.14",
          "confidence": "read"
        },
        {
          "at": "R-11A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11A_12",
      "active": "none",
      "pins": [
        {
          "at": "11A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S17",
      "active": "low",
      "printed": "S17~",
      "pins": [
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "11A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S16",
      "active": "low",
      "printed": "S16~",
      "pins": [
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "11A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA15",
      "active": "low",
      "printed": "BA15~",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "11A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S15",
      "active": "low",
      "printed": "S15~",
      "pins": [
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "11A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA14",
      "active": "low",
      "printed": "BA14~",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "11A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S14",
      "active": "low",
      "printed": "S14~",
      "pins": [
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "11A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA13",
      "active": "low",
      "printed": "BA13~",
      "pins": [
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "11A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S13",
      "active": "low",
      "printed": "S13~",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "11A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA12",
      "active": "low",
      "printed": "BA12~",
      "pins": [
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "11A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S12",
      "active": "low",
      "printed": "S12~",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "11A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EQL1",
      "active": "high",
      "pins": [
        {
          "at": "11A.9",
          "confidence": "read"
        },
        {
          "at": "R-11A-2.2",
          "confidence": "read"
        },
        {
          "at": "19A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SELBUS",
      "active": "low",
      "printed": "SELBUS~",
      "pins": [
        {
          "at": "19A.6",
          "confidence": "read"
        },
        {
          "at": "11B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRY1",
      "active": "high",
      "pins": [
        {
          "at": "17A.8",
          "confidence": "read"
        },
        {
          "at": "R-11B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_6",
      "active": "none",
      "pins": [
        {
          "at": "R-11B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-11B-1.1",
          "confidence": "read"
        },
        {
          "at": "11B.6",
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
          "at": "11B.7",
          "confidence": "read"
        },
        {
          "at": "P.51",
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
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "11B.2",
          "confidence": "read"
        },
        {
          "at": "11B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_5",
      "active": "none",
      "pins": [
        {
          "at": "11B.5",
          "confidence": "read"
        },
        {
          "at": "11B.10",
          "confidence": "read"
        },
        {
          "at": "R-11B-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BRMRQ",
      "active": "low",
      "printed": "BRMRQ~",
      "pins": [
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "11B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLBUS1",
      "active": "high",
      "pins": [
        {
          "at": "11B.13",
          "confidence": "read"
        },
        {
          "at": "11B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLBUS",
      "active": "low",
      "printed": "CLBUS~",
      "pins": [
        {
          "at": "11B.11",
          "confidence": "read"
        },
        {
          "at": "17B.14",
          "confidence": "read"
        },
        {
          "at": "17A.10",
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
      "name": "RFRQ",
      "active": "low",
      "printed": "RFRQ~",
      "pins": [
        {
          "at": "17B.6",
          "confidence": "read"
        },
        {
          "at": "3A.5",
          "confidence": "read"
        },
        {
          "at": "5A.15",
          "confidence": "read"
        },
        {
          "at": "5A.1",
          "confidence": "read"
        },
        {
          "at": "17B.12",
          "confidence": "read"
        },
        {
          "at": "17A.4",
          "confidence": "read"
        },
        {
          "at": "19A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "R-17A-1.2",
          "confidence": "read"
        },
        {
          "at": "15A.1",
          "confidence": "read"
        },
        {
          "at": "17A.1",
          "confidence": "read"
        },
        {
          "at": "17A.13",
          "confidence": "read"
        },
        {
          "at": "19B.10",
          "confidence": "read"
        },
        {
          "at": "19B.11",
          "confidence": "read"
        },
        {
          "at": "19B.3",
          "confidence": "read"
        },
        {
          "at": "3A.4",
          "confidence": "inferred"
        },
        {
          "at": "3A.11",
          "confidence": "inferred"
        },
        {
          "at": "1A.4",
          "confidence": "inferred"
        },
        {
          "at": "1A.11",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "3A_3",
      "active": "none",
      "pins": [
        {
          "at": "3A.3",
          "confidence": "read"
        },
        {
          "at": "5A.2",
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
          "at": "5A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_6",
      "active": "none",
      "pins": [
        {
          "at": "3A.6",
          "confidence": "read"
        },
        {
          "at": "5A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_7",
      "active": "none",
      "pins": [
        {
          "at": "3A.7",
          "confidence": "read"
        },
        {
          "at": "5A.14",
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
          "at": "1A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_3",
      "active": "none",
      "pins": [
        {
          "at": "1A.3",
          "confidence": "read"
        },
        {
          "at": "5A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_2",
      "active": "none",
      "pins": [
        {
          "at": "1A.2",
          "confidence": "read"
        },
        {
          "at": "5A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RFRQ1",
      "active": "high",
      "pins": [
        {
          "at": "17B.5",
          "confidence": "read"
        },
        {
          "at": "7A.15",
          "confidence": "read"
        },
        {
          "at": "9A.1",
          "confidence": "read"
        },
        {
          "at": "13A.6",
          "confidence": "read"
        },
        {
          "at": "17A.12",
          "confidence": "read"
        },
        {
          "at": "17B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENADDR",
      "active": "low",
      "printed": "ENADDR~",
      "pins": [
        {
          "at": "19A.11",
          "confidence": "read"
        },
        {
          "at": "13A.3",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        },
        {
          "at": "9A.15",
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
          "at": "7A.2",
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
          "at": "7A.4",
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
          "at": "7A.6",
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
          "at": "7A.14",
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
          "at": "7A.12",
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
          "at": "7A.10",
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
          "at": "9A.2",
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
          "at": "9A.4",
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
          "at": "9A.6",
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
          "at": "9A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA10",
      "active": "low",
      "printed": "BA10~",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "9A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA11",
      "active": "low",
      "printed": "BA11~",
      "pins": [
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "9A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSMRQ",
      "active": "high",
      "pins": [
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "15A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_3",
      "active": "none",
      "pins": [
        {
          "at": "15A.3",
          "confidence": "read"
        },
        {
          "at": "19A.2",
          "confidence": "read"
        },
        {
          "at": "13A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_3",
      "active": "none",
      "pins": [
        {
          "at": "19A.3",
          "confidence": "read"
        },
        {
          "at": "17B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OFFDLY",
      "active": "low",
      "printed": "OFFDLY~",
      "pins": [
        {
          "at": "19B.4",
          "confidence": "read"
        },
        {
          "at": "17B.13",
          "confidence": "read"
        },
        {
          "at": "17B.1",
          "confidence": "read"
        },
        {
          "at": "19A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BUS1",
      "active": "high",
      "pins": [
        {
          "at": "17B.9",
          "confidence": "read"
        },
        {
          "at": "19A.13",
          "confidence": "read"
        },
        {
          "at": "13A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BUSRQ1",
      "active": "high",
      "pins": [
        {
          "at": "13A.1",
          "confidence": "read"
        },
        {
          "at": "13A.5",
          "confidence": "read"
        },
        {
          "at": "19A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RQ",
      "active": "low",
      "printed": "RQ~",
      "pins": [
        {
          "at": "13A.4",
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
          "at": "15A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RQ1",
      "active": "high",
      "pins": [
        {
          "at": "15A.8",
          "confidence": "read"
        },
        {
          "at": "19A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACCDLY",
      "active": "low",
      "printed": "ACCDLY~",
      "pins": [
        {
          "at": "19B.12",
          "confidence": "read"
        },
        {
          "at": "17A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_70",
      "active": "none",
      "pins": [
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "R-17B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-17B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-17B-1.2",
          "confidence": "read"
        },
        {
          "at": "Q-17B-1.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "Q-17B-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-17B-2.2",
          "confidence": "read"
        },
        {
          "at": "Q-17B-1.2",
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
          "at": "Q-17B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-17B-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_4",
      "active": "none",
      "pins": [
        {
          "at": "15A.4",
          "confidence": "read"
        },
        {
          "at": "15A.5",
          "confidence": "read"
        },
        {
          "at": "R-15A-1.1",
          "confidence": "read"
        },
        {
          "at": "C-15A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLRF",
      "active": "low",
      "printed": "CLRF~",
      "pins": [
        {
          "at": "15A.6",
          "confidence": "read"
        },
        {
          "at": "R-15A-1.2",
          "confidence": "read"
        },
        {
          "at": "17A.3",
          "confidence": "read"
        },
        {
          "at": "17B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17A_5",
      "active": "none",
      "pins": [
        {
          "at": "17A.5",
          "confidence": "read"
        },
        {
          "at": "13A.8",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_13",
      "active": "none",
      "pins": [
        {
          "at": "13A.13",
          "confidence": "read"
        },
        {
          "at": "C-17B-1.1",
          "confidence": "read"
        },
        {
          "at": "15A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_11",
      "active": "none",
      "pins": [
        {
          "at": "15A.11",
          "confidence": "read"
        },
        {
          "at": "17B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SRQ",
      "active": "low",
      "printed": "SRQ~",
      "pins": [
        {
          "at": "19A.8",
          "confidence": "read"
        },
        {
          "at": "16B-C.1",
          "confidence": "read"
        },
        {
          "at": "16B-C.3",
          "confidence": "read"
        },
        {
          "at": "16B-C.2",
          "confidence": "read"
        },
        {
          "at": "19B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_5",
      "active": "none",
      "pins": [
        {
          "at": "19B.5",
          "confidence": "read"
        },
        {
          "at": "19B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_6",
      "active": "none",
      "pins": [
        {
          "at": "19B.6",
          "confidence": "read"
        },
        {
          "at": "C-19B-1.1",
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
          "at": "C-19B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-19B-1.1",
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
          "at": "C-19B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_15",
      "active": "none",
      "pins": [
        {
          "at": "19B.15",
          "confidence": "read"
        },
        {
          "at": "C-19B-2.2",
          "confidence": "read"
        },
        {
          "at": "R-19B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+13V",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "16B-C.5",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "C-13B-1.1",
          "confidence": "read"
        },
        {
          "at": "Q-13B-1.3",
          "confidence": "read"
        },
        {
          "at": "Q-13B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B-C_6",
      "active": "none",
      "pins": [
        {
          "at": "16B-C.6",
          "confidence": "read"
        },
        {
          "at": "R-16B-C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B-C_7",
      "active": "none",
      "pins": [
        {
          "at": "16B-C.7",
          "confidence": "read"
        },
        {
          "at": "R-16B-C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CE2",
      "active": "high",
      "pins": [
        {
          "at": "R-16B-C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "-5V",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "R-19B-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "Q-13B-1_1",
      "active": "none",
      "pins": [
        {
          "at": "Q-13B-1.1",
          "confidence": "read"
        },
        {
          "at": "Q-13B-2.3",
          "confidence": "read"
        },
        {
          "at": "Q-13B-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+12V",
      "active": "none",
      "pins": [
        {
          "at": "Q-13B-2.1",
          "confidence": "read"
        },
        {
          "at": "C-13B-2.1",
          "confidence": "read"
        },
        {
          "at": "C-13B-3.1",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1060",
    "partNumber": "322141",
    "title": "4K RAM",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "4K with dynamic memory (18 bits each, 16 bits NORD-10 word + 2 parity bits). Using 18 pieces of high speed MOS DRAM chips, 4096 x 1 bit x 18 pieces (total 9 KB). The memory card without components are used as a dummy card. It is inserted in the IO crate (in the place where an IO-card is removed), to not break the interrupt lines.",
    "printVersion": "VII",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "V",
        "eco": "4"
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
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "2107",
        "description": "DRAM x 18 pieces",
        "url": "http://sintran.com/library/libother/extern/D2107.pdf"
      },
      {
        "name": "TMS4060",
        "description": "DRAM x 18 pieces",
        "url": "http://sintran.com/library/libother/extern/TMS4060.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1060-4k-ram-files/sources/2A60-p73.png",
      "title": "2A60 4K RAM (book page 73)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 73,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "4K RAM",
      "source": 1,
      "sheetNumber": "2A60"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1773,
      "y": 942,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "ref": "17B",
      "by": "tool",
      "score": 0.476
    },
    {
      "source": 1,
      "x": 2187,
      "y": 1438,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "17B",
      "by": "tool",
      "score": 0.567
    },
    {
      "source": 1,
      "x": 1027,
      "y": 1531,
      "width": 155,
      "height": 244,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0.562
    },
    {
      "source": 1,
      "x": 1028,
      "y": 705,
      "width": 154,
      "height": 245,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.464
    },
    {
      "source": 1,
      "x": 490,
      "y": 1533,
      "width": 155,
      "height": 243,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.381
    },
    {
      "source": 1,
      "x": 758,
      "y": 1533,
      "width": 155,
      "height": 243,
      "kind": "chip",
      "ref": "14D",
      "by": "tool",
      "score": 0.5
    },
    {
      "source": 1,
      "x": 1565,
      "y": 1530,
      "width": 152,
      "height": 242,
      "kind": "chip",
      "ref": "18D",
      "by": "tool",
      "score": 0.308
    },
    {
      "source": 1,
      "x": 219,
      "y": 708,
      "width": 155,
      "height": 245,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.452
    },
    {
      "source": 1,
      "x": 219,
      "y": 1123,
      "width": 155,
      "height": 241,
      "kind": "chip",
      "ref": "10D",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 490,
      "y": 1121,
      "width": 155,
      "height": 241,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.43
    },
    {
      "source": 1,
      "x": 1295,
      "y": 1533,
      "width": 157,
      "height": 240,
      "kind": "chip",
      "ref": "16D",
      "by": "tool",
      "score": 0.551
    },
    {
      "source": 1,
      "x": 759,
      "y": 1121,
      "width": 154,
      "height": 240,
      "kind": "chip",
      "ref": "12D",
      "by": "tool",
      "score": 0.525
    },
    {
      "source": 1,
      "x": 1861,
      "y": 139,
      "width": 94,
      "height": 541,
      "kind": "chip",
      "ref": "11A",
      "by": "tool",
      "score": 0.531
    },
    {
      "source": 1,
      "x": 490,
      "y": 707,
      "width": 156,
      "height": 244,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0.41
    },
    {
      "source": 1,
      "x": 1027,
      "y": 1120,
      "width": 154,
      "height": 240,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0.621
    },
    {
      "source": 1,
      "x": 760,
      "y": 707,
      "width": 153,
      "height": 244,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0.664
    },
    {
      "source": 1,
      "x": 640,
      "y": 1978,
      "width": 65,
      "height": 364,
      "kind": "chip",
      "ref": "9B",
      "by": "tool",
      "score": 0.903
    },
    {
      "source": 1,
      "x": 1058,
      "y": 1977,
      "width": 64,
      "height": 363,
      "kind": "chip",
      "ref": "15B",
      "by": "tool",
      "score": 0.913
    },
    {
      "source": 1,
      "x": 1950,
      "y": 1973,
      "width": 64,
      "height": 364,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0.81
    },
    {
      "source": 1,
      "x": 3116,
      "y": 223,
      "width": 65,
      "height": 365,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.919
    },
    {
      "source": 1,
      "x": 220,
      "y": 1980,
      "width": 63,
      "height": 364,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0.815
    },
    {
      "source": 1,
      "x": 3115,
      "y": 1143,
      "width": 65,
      "height": 358,
      "kind": "chip",
      "ref": "9A",
      "by": "tool",
      "score": 0.939
    },
    {
      "source": 1,
      "x": 2366,
      "y": 1973,
      "width": 64,
      "height": 364,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0.393
    },
    {
      "source": 1,
      "x": 1534,
      "y": 1975,
      "width": 65,
      "height": 363,
      "kind": "chip",
      "ref": "1B",
      "by": "tool",
      "score": 0.726
    },
    {
      "source": 1,
      "x": 3116,
      "y": 699,
      "width": 65,
      "height": 363,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.391
    },
    {
      "source": 1,
      "x": 2633,
      "y": 878,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "ref": "17A",
      "by": "tool",
      "score": 0.596
    },
    {
      "source": 1,
      "x": 1773,
      "y": 1235,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "ref": "17A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2366,
      "y": 137,
      "width": 64,
      "height": 278,
      "kind": "chip",
      "ref": "11B",
      "by": "tool",
      "score": 0.808
    },
    {
      "source": 1,
      "x": 2365,
      "y": 495,
      "width": 65,
      "height": 124,
      "kind": "chip",
      "ref": "11B",
      "by": "tool",
      "score": 0.396
    },
    {
      "source": 1,
      "x": 1625,
      "y": 1295,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "15A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.317
    },
    {
      "source": 1,
      "x": 2569,
      "y": 715,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "15A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.303
    },
    {
      "source": 1,
      "x": 1565,
      "y": 839,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "15A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.393
    },
    {
      "source": 1,
      "x": 2128,
      "y": 1352,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "15A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.364
    },
    {
      "source": 1,
      "x": 1980,
      "y": 882,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "19A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.639
    },
    {
      "source": 1,
      "x": 2129,
      "y": 1146,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "19A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.773
    },
    {
      "source": 1,
      "x": 1713,
      "y": 853,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "19A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.72
    },
    {
      "source": 1,
      "x": 1890,
      "y": 1765,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "19A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.53
    },
    {
      "source": 1,
      "x": 2099,
      "y": 867,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "13A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.691
    },
    {
      "source": 1,
      "x": 1979,
      "y": 1258,
      "width": 38,
      "height": 60,
      "kind": "gate",
      "ref": "13A",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.653
    },
    {
      "source": 1,
      "x": 1980,
      "y": 1367,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "13A",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.568
    },
    {
      "source": 1,
      "x": 2454,
      "y": 732,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "13A",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.691
    },
    {
      "source": 1,
      "x": 220,
      "y": 144,
      "width": 154,
      "height": 393,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 491,
      "y": 142,
      "width": 155,
      "height": 393,
      "kind": "chip",
      "ref": "6D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 759,
      "y": 142,
      "width": 155,
      "height": 392,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1028,
      "y": 142,
      "width": 155,
      "height": 392,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 218,
      "y": 1535,
      "width": 156,
      "height": 243,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2423,
      "y": 1203,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "19B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2663,
      "y": 1203,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "ref": "19B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2814,
      "y": 224,
      "width": 157,
      "height": 156,
      "kind": "chip",
      "ref": "3A",
      "by": "tool",
      "score": 0.311
    },
    {
      "source": 1,
      "x": 2813,
      "y": 493,
      "width": 157,
      "height": 155,
      "kind": "chip",
      "ref": "1A",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 73,
        "sheetNumber": "2A60",
        "revision": "1060/IV",
        "title": "4K RAM",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-1.jpg",
        "catalogueFile": "322141/322141-Component Side - PCB Version V.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-2.jpg",
        "catalogueFile": "322141/322141-Solder Side - PCB Version V.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-3.jpg",
        "catalogueFile": "322141/322141-Component Side - PCB Version VII old.jpg",
        "side": "component",
        "version": "VII",
        "variant": "old",
        "caption": "Component side, PCB version VII, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-4.jpg",
        "catalogueFile": "322141/322141-Solder Side - PCB Version VII old.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "old",
        "caption": "Solder side, PCB version VII, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-5.jpg",
        "catalogueFile": "322141/322141-Component Side - PCB Version VII new.jpg",
        "side": "component",
        "version": "VII",
        "variant": "new",
        "caption": "Component side, PCB version VII, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-6.jpg",
        "catalogueFile": "322141/322141-Solder Side - PCB Version VII new.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "new",
        "caption": "Solder side, PCB version VII, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-7.jpg",
        "catalogueFile": "322141/322141-Solder Side - PCB Version VII dummy card.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "dummy card",
        "caption": "Solder side, PCB version VII, dummy card"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-8.jpg",
        "catalogueFile": "322141/322141-Solder Side - PCB Version VII dummy card (nd-322141-8).jpg",
        "side": "solder",
        "version": "VII",
        "variant": "dummy card",
        "caption": "Solder side, PCB version VII, dummy card"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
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
      "x": 1773,
      "y": 942,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "code": "17B",
      "type": "74S112",
      "readBy": "a person, 2026-12-24",
      "score": 0.476,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74S112, 74S112 written in the box",
      "found": {
        "x": 1774,
        "y": 904,
        "width": 88,
        "height": 572
      }
    },
    {
      "source": 1,
      "x": 1027,
      "y": 1531,
      "width": 155,
      "height": 244,
      "kind": "chip",
      "code": "18C",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0.562,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030",
      "found": {
        "x": 1055,
        "y": 1501,
        "width": 126,
        "height": 329
      }
    },
    {
      "source": 1,
      "x": 1028,
      "y": 705,
      "width": 154,
      "height": 245,
      "kind": "chip",
      "code": "8C",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0.464,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030",
      "found": {
        "x": 1043,
        "y": 690,
        "width": 134,
        "height": 304
      }
    },
    {
      "source": 1,
      "x": 490,
      "y": 1533,
      "width": 155,
      "height": 243,
      "kind": "chip",
      "code": "14C",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0.381,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030",
      "found": {
        "x": 509,
        "y": 1520,
        "width": 131,
        "height": 299
      }
    },
    {
      "source": 1,
      "x": 758,
      "y": 1533,
      "width": 155,
      "height": 243,
      "kind": "chip",
      "code": "14D",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0.5,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030",
      "found": {
        "x": 775,
        "y": 1524,
        "width": 133,
        "height": 293
      }
    },
    {
      "source": 1,
      "x": 1565,
      "y": 1530,
      "width": 152,
      "height": 242,
      "kind": "chip",
      "code": "18D",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030",
      "found": {
        "x": 1595,
        "y": 1500,
        "width": 117,
        "height": 331
      }
    },
    {
      "source": 1,
      "x": 219,
      "y": 708,
      "width": 155,
      "height": 245,
      "kind": "chip",
      "code": "2C",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030",
      "found": {
        "x": 229,
        "y": 703,
        "width": 138,
        "height": 278
      }
    },
    {
      "source": 1,
      "x": 219,
      "y": 1123,
      "width": 155,
      "height": 241,
      "kind": "chip",
      "code": "10D",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030",
      "found": {
        "x": 236,
        "y": 1114,
        "width": 132,
        "height": 288
      }
    },
    {
      "source": 1,
      "x": 490,
      "y": 1121,
      "width": 155,
      "height": 241,
      "kind": "chip",
      "code": "12C",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0.43,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030",
      "found": {
        "x": 507,
        "y": 1113,
        "width": 133,
        "height": 282
      }
    },
    {
      "source": 1,
      "x": 1295,
      "y": 1533,
      "width": 157,
      "height": 240,
      "kind": "chip",
      "code": "16D",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0.551,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030",
      "found": {
        "x": 1322,
        "y": 1523,
        "width": 127,
        "height": 286
      }
    },
    {
      "source": 1,
      "x": 759,
      "y": 1121,
      "width": 154,
      "height": 240,
      "kind": "chip",
      "code": "12D",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030",
      "found": {
        "x": 787,
        "y": 1104,
        "width": 126,
        "height": 284
      }
    },
    {
      "source": 1,
      "x": 1861,
      "y": 139,
      "width": 94,
      "height": 541,
      "kind": "chip",
      "code": "11A",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0.531,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "DM 8160 written in the box",
      "found": {
        "x": 1864,
        "y": 245,
        "width": 85,
        "height": 417
      }
    },
    {
      "source": 1,
      "x": 490,
      "y": 707,
      "width": 156,
      "height": 244,
      "kind": "chip",
      "code": "2D",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030",
      "found": {
        "x": 507,
        "y": 708,
        "width": 135,
        "height": 252
      }
    },
    {
      "source": 1,
      "x": 1027,
      "y": 1120,
      "width": 154,
      "height": 240,
      "kind": "chip",
      "code": "10C",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0.621,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030",
      "found": {
        "x": 1047,
        "y": 1117,
        "width": 126,
        "height": 266
      }
    },
    {
      "source": 1,
      "x": 760,
      "y": 707,
      "width": 153,
      "height": 244,
      "kind": "chip",
      "code": "8D",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0.664,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030",
      "found": {
        "x": 784,
        "y": 713,
        "width": 124,
        "height": 257
      }
    },
    {
      "source": 1,
      "x": 640,
      "y": 1978,
      "width": 65,
      "height": 364,
      "kind": "chip",
      "code": "9B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.903,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8098 written in the box",
      "found": {
        "x": 639,
        "y": 1936,
        "width": 71,
        "height": 444
      }
    },
    {
      "source": 1,
      "x": 1058,
      "y": 1977,
      "width": 64,
      "height": 363,
      "kind": "chip",
      "code": "15B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.913,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8098 written in the box",
      "found": {
        "x": 1058,
        "y": 1968,
        "width": 63,
        "height": 388
      }
    },
    {
      "source": 1,
      "x": 1950,
      "y": 1973,
      "width": 64,
      "height": 364,
      "kind": "chip",
      "code": "7B",
      "type": "8095",
      "readBy": "a person, 2026-12-24",
      "score": 0.81,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8095 written in the box",
      "found": {
        "x": 1948,
        "y": 1982,
        "width": 69,
        "height": 344
      }
    },
    {
      "source": 1,
      "x": 2187,
      "y": 1438,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "17B",
      "type": "74S112",
      "score": 0.567,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74S112, 74S112 written in the box",
      "found": {
        "x": 2189,
        "y": 1414,
        "width": 97,
        "height": 240
      }
    },
    {
      "source": 1,
      "x": 3116,
      "y": 223,
      "width": 65,
      "height": 365,
      "kind": "chip",
      "code": "5A",
      "type": "8097",
      "score": 0.919,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8097 written in the box, with (95) above it",
      "found": {
        "x": 3120,
        "y": 247,
        "width": 61,
        "height": 336
      }
    },
    {
      "source": 1,
      "x": 220,
      "y": 1980,
      "width": 63,
      "height": 364,
      "kind": "chip",
      "code": "3B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.815,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8098 written in the box",
      "found": {
        "x": 218,
        "y": 2010,
        "width": 69,
        "height": 297
      }
    },
    {
      "source": 1,
      "x": 3115,
      "y": 1143,
      "width": 65,
      "height": 358,
      "kind": "chip",
      "code": "9A",
      "type": "8095",
      "score": 0.939,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8095 written in the box",
      "found": {
        "x": 3119,
        "y": 1160,
        "width": 60,
        "height": 340
      }
    },
    {
      "source": 1,
      "x": 2814,
      "y": 224,
      "width": 157,
      "height": 156,
      "kind": "chip",
      "code": "3A",
      "readBy": "a person, 2026-12-24",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74L193 written in the box; the catalogue has no 74L193 file, type left empty",
      "found": {
        "x": 2843,
        "y": 234,
        "width": 126,
        "height": 161
      }
    },
    {
      "source": 1,
      "x": 2366,
      "y": 1973,
      "width": 64,
      "height": 364,
      "kind": "chip",
      "code": "13B",
      "type": "8095",
      "readBy": "a person, 2026-12-24",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8095 written in the box",
      "found": {
        "x": 2362,
        "y": 2013,
        "width": 79,
        "height": 234
      }
    },
    {
      "source": 1,
      "x": 1534,
      "y": 1975,
      "width": 65,
      "height": 363,
      "kind": "chip",
      "code": "1B",
      "type": "8095",
      "readBy": "a person, 2026-12-24",
      "score": 0.726,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8095 written in the box",
      "found": {
        "x": 1534,
        "y": 2028,
        "width": 70,
        "height": 252
      }
    },
    {
      "source": 1,
      "x": 3116,
      "y": 699,
      "width": 65,
      "height": 363,
      "kind": "chip",
      "code": "7A",
      "type": "8095",
      "readBy": "a person, 2026-12-24",
      "score": 0.391,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8095 written in the box",
      "found": {
        "x": 3107,
        "y": 755,
        "width": 83,
        "height": 206
      }
    },
    {
      "source": 1,
      "x": 2633,
      "y": 878,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "17A",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0.596,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74S74, 74S74 written in the box",
      "found": {
        "x": 2641,
        "y": 889,
        "width": 83,
        "height": 187
      }
    },
    {
      "source": 1,
      "x": 2366,
      "y": 137,
      "width": 64,
      "height": 278,
      "kind": "chip",
      "code": "11B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.808,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "part of a bus driver; the type in the box is smudged (reads 8093), the parts list has 4 pk DM8098 with 3B, 9B and 15B and no other free bus driver type, and the pins 1 and 15 as the two enables fit the 8098",
      "found": {
        "x": 2369,
        "y": 138,
        "width": 64,
        "height": 240
      }
    },
    {
      "source": 1,
      "x": 2365,
      "y": 495,
      "width": 65,
      "height": 124,
      "kind": "chip",
      "code": "11B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "part of a bus driver; the type in the box is smudged (reads 8093), the parts list has 4 pk DM8098 with 3B, 9B and 15B and no other free bus driver type, and the pins 1 and 15 as the two enables fit the 8098",
      "found": {
        "x": 2364,
        "y": 503,
        "width": 58,
        "height": 108
      }
    },
    {
      "source": 1,
      "x": 2375,
      "y": 537,
      "width": 60,
      "height": 96,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "type": "8098",
      "readBy": "carried from chip box 28 at 11B, settled by a person",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "second box on bus driver 11B found as a gate; the driver has its own chip box"
    },
    {
      "source": 1,
      "x": 1979,
      "y": 1797,
      "width": 65,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "type": "75361",
      "readBy": "a person, 2026-12-24",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the 75361 clock driver, a triangle in a shared box; 75361 written under the box; the position code inside the box is crossed by the triangle lines and not readable (16 over 3C or 5C), code left empty",
      "found": {
        "x": 1976,
        "y": 1794,
        "width": 60,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 3118,
      "y": 753,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "type": "8095",
      "readBy": "carried from chip box 26 at 7A, settled by a person",
      "score": 0.406,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 7A found as a gate; the driver has its own chip box"
    },
    {
      "source": 1,
      "x": 3116,
      "y": 1200,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "buffer",
      "code": "9A",
      "type": "8095",
      "readBy": "carried from chip box 22 at 9A, settled by a person",
      "score": 0.398,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 9A found as a gate; the driver has its own chip box"
    },
    {
      "source": 1,
      "x": 1060,
      "y": 2211,
      "width": 59,
      "height": 68,
      "kind": "gate",
      "gate": "buffer",
      "code": "5B",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 15B found as a gate; the driver has its own chip box"
    },
    {
      "source": 1,
      "x": 3117,
      "y": 937,
      "width": 64,
      "height": 58,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "type": "8095",
      "readBy": "carried from chip box 26 at 7A, settled by a person",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 7A found as a gate; the driver has its own chip box"
    },
    {
      "source": 1,
      "x": 641,
      "y": 2040,
      "width": 63,
      "height": 53,
      "kind": "gate",
      "gate": "buffer",
      "code": "9B",
      "type": "8098",
      "readBy": "carried from chip box 16 at 9B, settled by a person",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 9B found as a gate; the driver has its own chip box"
    },
    {
      "source": 1,
      "x": 1979,
      "y": 1736,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "buffer",
      "type": "75361",
      "readBy": "a person, 2026-12-24",
      "score": 0.534,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the 75361 clock driver, a triangle in a shared box; 75361 written under the box; the position code inside the box is crossed by the triangle lines and not readable (16 over 3C or 5C), code left empty",
      "found": {
        "x": 1978,
        "y": 1738,
        "width": 57,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1625,
      "y": 1295,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate, S132 written under the first one; type from the parts list (1 pk 74132)",
      "found": {
        "x": 1614,
        "y": 1269,
        "width": 49,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2370,
      "y": 498,
      "width": 55,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "type": "8098",
      "readBy": "carried from chip box 28 at 11B, settled by a person",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "second box on bus driver 11B found as a gate; the driver has its own chip box"
    },
    {
      "source": 1,
      "x": 2569,
      "y": 715,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate, S132 written under the first one; type from the parts list (1 pk 74132)",
      "found": {
        "x": 2552,
        "y": 706,
        "width": 44,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1980,
      "y": 882,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "19A",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate, S written under the first one; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 1980,
        "y": 879,
        "width": 35,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2099,
      "y": 867,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.691,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2100,
        "y": 863,
        "width": 34,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1979,
      "y": 1258,
      "width": 38,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.653,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1981,
        "y": 1254,
        "width": 34,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1565,
      "y": 839,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate, S132 written under the first one; type from the parts list (1 pk 74132)",
      "found": {
        "x": 1568,
        "y": 838,
        "width": 34,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1980,
      "y": 1367,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1982,
        "y": 1364,
        "width": 32,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2129,
      "y": 1146,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "19A",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.773,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate, S written under the first one; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 2131,
        "y": 1144,
        "width": 32,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1713,
      "y": 853,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "19A",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.72,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate, S written under the first one; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 1714,
        "y": 855,
        "width": 33,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2454,
      "y": 732,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.691,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2457,
        "y": 733,
        "width": 32,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1890,
      "y": 1765,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "19A",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate, S written under the first one; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 1891,
        "y": 1772,
        "width": 32,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2128,
      "y": 1352,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate, S132 written under the first one; type from the parts list (1 pk 74132)",
      "found": {
        "x": 2129,
        "y": 1360,
        "width": 34,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 220,
      "y": 144,
      "width": 154,
      "height": 393,
      "kind": "chip",
      "code": "6C",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "INTEL 2107A OR TI TMS 4030 written in the box; the parts list has 18 pk TMS 4030"
    },
    {
      "source": 1,
      "x": 491,
      "y": 142,
      "width": 155,
      "height": 393,
      "kind": "chip",
      "code": "6D",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030"
    },
    {
      "source": 1,
      "x": 759,
      "y": 142,
      "width": 155,
      "height": 392,
      "kind": "chip",
      "code": "4C",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030"
    },
    {
      "source": 1,
      "x": 1028,
      "y": 142,
      "width": 155,
      "height": 392,
      "kind": "chip",
      "code": "4D",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030"
    },
    {
      "source": 1,
      "x": 218,
      "y": 1535,
      "width": 156,
      "height": 243,
      "kind": "chip",
      "code": "16C",
      "type": "TMS4030",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "4K RAM, only a star in the box; 6C carries INTEL 2107A OR TI TMS 4030 and the parts list has 18 pk TMS 4030"
    },
    {
      "source": 1,
      "x": 2813,
      "y": 493,
      "width": 157,
      "height": 155,
      "kind": "chip",
      "code": "1A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "74L193 written in the box; the catalogue has no 74L193 file, type left empty"
    },
    {
      "source": 1,
      "x": 1773,
      "y": 1235,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "code": "17A",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74S74, 74S74 written in the box"
    },
    {
      "source": 1,
      "x": 2423,
      "y": 1203,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "19B",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a one-shot with its resistor and capacitor, 221 written in the box"
    },
    {
      "source": 1,
      "x": 2663,
      "y": 1203,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "code": "19B",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a one-shot with its resistor and capacitor, 221 written in the box"
    }
  ]
}
