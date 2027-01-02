{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:17:16Z"
  },
  "sheet": {
    "id": "2A89",
    "title": "MPM REFRESH",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 100
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: TYPES. Printed at the symbol: 8097 at the foot of 5B, 5A, 7A, 7B, 3A, 1A (the last digit reads 7 at all six); 74193 in 3B and 1B; 7474 in both halves of 9B; 74S74 in both halves of 7C (the S is drawn like a 5, the same way the parts list writes 74S11, 74S20, 74S74).\nsheet 1: TYPES from the parts list (2 pk 74S11, 2 7414, 1 74S20, 1 7474, 1 74S74, 2 74193, 2 74221, 6 8097, 1 8820A, 1 8831, sum 19 pk): 13C and 13B print only \"221\" in the box, written 74221. 1C and 9C are three-input AND boxes with an S under them (pins 1,2,13>12; 3,4,5>6; 9,10,11>8 fit the 7411 file): 74S11. 3C is a four-input NAND box with an S in it (pins 9,10,12,13>8 and 1,2,4,5>6 fit the 7420 file): 74S20. 5C and 11C are inverter boxes with no type (the list has one inverter type, 2 pk 7414; pins fit): 7414. 11B is a driver box with a + and a - output (pins 4,6 in, 3,5 out, 1,2 at the foot fit the 8831 file): 8831. 10A is a receiver box with a + and a - input (pins 3,1 in, 6 out, 4 at the foot fit the 8820 file): 8820A as the list writes it. All nine are on the inferred line.\nsheet 1: LEVEL DIGITS. A level digit 1 on this page is a thin upright stroke (RCL1, REQX1, OKX1, the signal \"1\" itself). A level digit 0 is a small round mark; at many names the scan has filled it in to a round dot (A1 to A5, XEN, YEN, XREQ, YREQ, RESETX, RESETY, most XBA and YBA names). Every round mark, open or filled in, is read as 0. Names with an open round mark: A0 at 7A and 7B, XBA0, XBA6, XBA12, YBA0, YBA6, YBA12, XBMBUSY, YBMBUSY, ALBARX, ALBARY, ALREQXX, ALREQYY, ENABEL.\nsheet 1: PLUG. The circles 0, 1, 98, 99 are printed N.C., 2, 3, 96, 97 go to GND and 50, 51 to +5V; the names at circles 4 to 53 are the card's own (XBA.., YBA..), not the I/O bus names. This does not fit nord10-io-card-backplane, so the plug is written NORD10-CARD-EDGE with no connector line.\nsheet 1: No supply pins of the chips are drawn on this page; none are written. 10A and 11B have no gate line: 11B has two outputs for one input pair and the gate line holds one output.\nsheet 1: XEN wiring: the name XEN with level 0 is printed at the wire into 5B pin 1, at the dot between 5B pin 15 and 7A pin 1, at the dot between 7A pin 15 and 3A pin 1, and at the wire into the foot of 3A.\nsheet 1: 7A: pins 4, 6, 10, 12, 14 are joined by one rail on the left that ends in a ground symbol.\nsheet 1: 3A LINES WITH NO PIN NUMBER (no pin written for any of them): (1) the wire XEN level 0 into the foot of the box; (2) on the left under pin 6 a line to a ground symbol, and across from it on the right the line to circle 45 XBA12 level 0; (3) under those a short stub on the left and a short stub on the right, ending in nothing; (4) at the foot on the left the line named XREQ level 0, and across from it on the right the line to circle 53 XBREFRESH level 0 with the 2,2k mark. Only pins 1, 2, 3, 4, 5, 6, 7 are printed at 3A. So XBA12~ and XBREFRESH~ have no driver pin in this reading. OPEN for a person: the pin numbers of these lines.\nsheet 1: R-3A-1: 2,2k from a bar with the text +5V down to the dot on the 3A pin 3 line.\nsheet 1: R-3A-2, R-3A-3, R-1A-2, R-1A-3: each is drawn as the lower half of a resistor box (open at the top, like a U) on a short lead up from a dot on the line, with a value beside it. The upper end is not drawn, so pin 1 of each is open. R-3A-2 prints \",7k\" with the first digit run together with the box (it looks like 4): written with type R. R-1A-2 prints 4,7k. R-3A-3 and R-1A-3 print 2,2k.\nsheet 1: 3A pin 7 line: from the dot under the resistor mark a wire goes down and right to an open diamond with no name beside it; the line itself goes on to circle 5, named ARX level 0. The diamond is taken as the mark that ARX goes on elsewhere on the page (it is printed again at 9C). Same at 1A pin 7 with ARY.\nsheet 1: H is printed with no level digit at 3A pin 4, 1A pin 4 and 10A pin 4; nothing on the page drives a line named H. The three ends are joined by the name.\nsheet 1: YEN wiring: as XEN, at 5A pin 1, the dot between 5A pin 15 and 7B pin 1, the dot between 7B pin 15 and 1A pin 1, and the wire into 1A pin 15 (printed 15 in a small box at the foot).\nsheet 1: 1A LINES WITH NO PIN NUMBER (no pin written): on the left under pin 6 a line to a ground symbol, and across from it on the right the line to circle 42 YBA12 level 0; under those a short stub on each side ending in nothing. Printed at 1A: 1, 2, 3, 4, 5, 6, 7, 14, 13, 15. So YBA12~ has no driver pin in this reading. OPEN for a person: the pin numbers of these lines.\nsheet 1: 1C pins 1, 2, 13: joined by one column of dots on the left with the 4,7k from +5V on top and circle 19 at the bottom.\nsheet 1: C-3C-1 and C-3C-2 (470pF): one plate on the line into 3C pin 13 (pin 5 for the other), the other plate on a ground symbol drawn on its side (one long bar and shorter bars to the right of it, partly run together), with no text. Read as GND; the two pins are on the inferred line. The title block says \"Kond. C1,C2 paf. verdi (470pF)\", so the board calls them C1 and C2; the drawing does not print which is which, so they are not named C1 and C2 here.\nsheet 1: R-5C-2 and R-5C-4 (4,7k): from the dot on the circle 35 (26) line down to a bar with the text +5V. The lower-left stroke of the inverter symbol touches this lead; every inverter on the page has that stroke, it is part of the symbol.\nsheet 1: The signal \"1\" with level digit 1 is made by the 1k R-3B-1 from +5V (drawn alone to the right of 3B, ending in a diamond named 1). The net is named 1 as printed.\nsheet 1: 3B and 1B top pins: the numbers 5, 4, 11, 14 are printed in a row of small cells on top of the box and four wires come down between them; each number stands to the left of its wire (four numbers, four wires, in order). 3B: 5 = RCL level 1, 4 and 11 = the two branches of the \"1\" line (dot at the branch), 14 = a wire to the right ending in a ground symbol drawn on its side (read as GND, on the inferred line). 1B: 5 = the wire from 3B pin 12; it CROSSES the \"1\" line with no dot; 4 and 11 = \"1\" (dot on the 4 wire); 14 = sideways ground symbol.\nsheet 1: 3B pins 15, 1, 10, 9, 13 and 1B pins 15, 1, 10, 9, 13, 6, 7, 12 are not drawn.\nsheet 1: The four 10k resistors end on the right in a bare upright bar with no text: left open, not put on +5V.\nsheet 1: 13B pin 1 is printed YREQ with level digit 1 (a clear upright stroke), where 13C pin 1 is printed XREQ with level digit 0. Nothing else on the page is named YREQ level 1; the gate 3C pin 6 makes YREQ level 0. Written as printed: the net YREQ holds 13B pin 1 alone. OPEN for a person: whether the 1 is a drawing slip for 0.\nsheet 1: Outputs 13C pin 4, 13C pin 12, 13B pin 4, 13B pin 12 carry a 0 inside the box at the pin. The second half of 13B prints \"100ns\" inside the box. Pins 13 and 5 are not drawn.\nsheet 1: 7C pin 5 and pin 9: numbered short stubs ending in nothing.\nsheet 1: Oscillator: 220 ohm from 11C pin 6 back to pin 5, 0,1uF from pin 5 to a ground symbol; pin 6 goes on to 11C pin 9.\nsheet 1: 11B: pins 4 and 6 are joined by a small bracket on the left of the box, fed from 11C pin 8. Pin 1 has the text GND. Pin 2 is the line named ENABEL level 0 (spelled so), which has a 1k to +5V (text +5V at a bar) and, from a dot, a thick link between two dots with the text STRAP down to a ground symbol. The strap has no name printed; written W-11B-1, pin 1 the ENABEL end, pin 2 the ground end.\nsheet 1: Circles 48 and 46 are joined by one wire with REFCLOCK level 1 printed over it (11B pin 3 to 10A pin 3); circles 49 and 47 by one wire with REFCLOCK level 0 under it (11B pin 5 to 10A pin 1).\nsheet 1: R-11C-2 and R-11C-4 (2,2K) go up from the busy line to a bare bar with no text: left open, not put on +5V.\nsheet 1: Each busy line: circle, dot with the 2,2K, then a 220 ohm with a 1N4148 across it, then a dot with 150pF to a ground symbol, then the 11C inverter. Both diodes are drawn with the bar on the circle side and the triangle on the inverter side: cathode (pin 2) on the busy line, anode (pin 1) on the inverter input line.\nsheet 1: 9B: pins 1 and 13 on top (from 11C pins 2 and 12), pins 3 and 11 with the text GND, pins 4 and 10 at the foot (from 9C pins 12 and 8), outputs 6 and 8 named OKX and OKY level 1. Pins 2, 5, 12, 9 are not drawn; the title block says \"Fjernet forb. til 9B2. 6/2/78\" (connection to 9B pin 2 removed).\nsheet 1: 9C: the three inputs of each gate are joined by a column on the left, fed by the line named ARX (ARY) level 0.\nPins drawn as unconnected stubs: 7C.5 7C.9 P.0 P.1 P.98 P.99\nOPEN, pins not settled from the drawing (left out of every net): R-11C-2.1 R-11C-4.1 R-13B-1.2 R-13B-2.2 R-13C-1.2 R-13C-2.2 R-1A-2.1 R-1A-3.1 R-3A-2.1 R-3A-3.1"
  },
  "parts": [
    {
      "ref": "7B",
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
      "ref": "5A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "74193",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "74193",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "74S74",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "7414",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "7414",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "74221",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "74221",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "74S20",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "74S11",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "74S11",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-11C-1",
      "type": "C",
      "confidence": "read",
      "value": "0.1UF",
      "page": "1"
    },
    {
      "ref": "C-11C-2",
      "type": "C",
      "confidence": "read",
      "value": "150PF",
      "page": "1"
    },
    {
      "ref": "C-11C-3",
      "type": "C",
      "confidence": "read",
      "value": "150PF",
      "page": "1"
    },
    {
      "ref": "C-13B-1",
      "type": "C",
      "confidence": "read",
      "value": "10PF",
      "page": "1"
    },
    {
      "ref": "C-13B-2",
      "type": "C",
      "confidence": "read",
      "value": "10PF",
      "page": "1"
    },
    {
      "ref": "C-13C-1",
      "type": "C",
      "confidence": "read",
      "value": "10PF",
      "page": "1"
    },
    {
      "ref": "C-13C-2",
      "type": "C",
      "confidence": "read",
      "value": "10PF",
      "page": "1"
    },
    {
      "ref": "C-3C-1",
      "type": "C",
      "confidence": "read",
      "value": "470PF",
      "page": "1"
    },
    {
      "ref": "C-3C-2",
      "type": "C",
      "confidence": "read",
      "value": "470PF",
      "page": "1"
    },
    {
      "ref": "D-11C-1",
      "type": "1N4148",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-11C-2",
      "type": "1N4148",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-11B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-11C-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-11C-2",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-11C-3",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-11C-4",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-11C-5",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-13B-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-13B-2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-13C-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-13C-2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-1A-1",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-1A-2",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-1A-3",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-1C-1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-1C-2",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-3A-1",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-3A-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-3A-3",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-3B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-5C-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-5C-2",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-5C-3",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-5C-4",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "W-11B-1",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "1C/12",
      "part": "1C",
      "kind": "and",
      "inputs": [
        1,
        2,
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "1C/6",
      "part": "1C",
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
      "id": "9C/12",
      "part": "9C",
      "kind": "and",
      "inputs": [
        1,
        2,
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "9C/8",
      "part": "9C",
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
      "id": "3C/8",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        13,
        9,
        12,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3C/6",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        5,
        1,
        2,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5C/10",
      "part": "5C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "5C/4",
      "part": "5C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5C/6",
      "part": "5C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5C/12",
      "part": "5C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "5C/8",
      "part": "5C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5C/2",
      "part": "5C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "11C/6",
      "part": "11C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11C/8",
      "part": "11C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11C/2",
      "part": "11C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "11C/12",
      "part": "11C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "GND",
      "active": "none",
      "pins": [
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
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "7A.4",
          "confidence": "read"
        },
        {
          "at": "7A.6",
          "confidence": "read"
        },
        {
          "at": "7A.10",
          "confidence": "read"
        },
        {
          "at": "7A.12",
          "confidence": "read"
        },
        {
          "at": "7A.14",
          "confidence": "read"
        },
        {
          "at": "5A.6",
          "confidence": "read"
        },
        {
          "at": "7B.4",
          "confidence": "read"
        },
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "7B.14",
          "confidence": "read"
        },
        {
          "at": "C-3C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "C-3C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "3B.14",
          "confidence": "inferred"
        },
        {
          "at": "1B.14",
          "confidence": "inferred"
        },
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "13B.9",
          "confidence": "read"
        },
        {
          "at": "7C.2",
          "confidence": "read"
        },
        {
          "at": "7C.12",
          "confidence": "read"
        },
        {
          "at": "C-11C-1.2",
          "confidence": "read"
        },
        {
          "at": "11B.1",
          "confidence": "read"
        },
        {
          "at": "W-11B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-11C-2.2",
          "confidence": "read"
        },
        {
          "at": "9B.3",
          "confidence": "read"
        },
        {
          "at": "C-11C-3.2",
          "confidence": "read"
        },
        {
          "at": "9B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "R-3A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-1A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-1C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-5C-2.1",
          "confidence": "read"
        },
        {
          "at": "R-1C-2.1",
          "confidence": "read"
        },
        {
          "at": "R-5C-4.1",
          "confidence": "read"
        },
        {
          "at": "R-3B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-11B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XEN",
      "active": "low",
      "printed": "XEN~",
      "pins": [
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "5B.15",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        },
        {
          "at": "7A.15",
          "confidence": "read"
        },
        {
          "at": "3A.1",
          "confidence": "read"
        },
        {
          "at": "1C.12",
          "confidence": "read"
        },
        {
          "at": "5C.11",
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
          "at": "5B.4",
          "confidence": "read"
        },
        {
          "at": "5A.4",
          "confidence": "read"
        },
        {
          "at": "3B.2",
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
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "5A.2",
          "confidence": "read"
        },
        {
          "at": "3B.6",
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
          "at": "5B.10",
          "confidence": "read"
        },
        {
          "at": "5A.14",
          "confidence": "read"
        },
        {
          "at": "3B.7",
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
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "5A.12",
          "confidence": "read"
        },
        {
          "at": "1B.3",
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
          "at": "5B.14",
          "confidence": "read"
        },
        {
          "at": "5A.10",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBA0",
      "active": "low",
      "printed": "XBA0~",
      "pins": [
        {
          "at": "5B.3",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBA1",
      "active": "low",
      "printed": "XBA1~",
      "pins": [
        {
          "at": "5B.5",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBA2",
      "active": "low",
      "printed": "XBA2~",
      "pins": [
        {
          "at": "5B.7",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBA3",
      "active": "low",
      "printed": "XBA3~",
      "pins": [
        {
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBA4",
      "active": "low",
      "printed": "XBA4~",
      "pins": [
        {
          "at": "5B.11",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBA5",
      "active": "low",
      "printed": "XBA5~",
      "pins": [
        {
          "at": "5B.13",
          "confidence": "read"
        },
        {
          "at": "P.25",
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
          "at": "7A.2",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "3B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBA6",
      "active": "low",
      "printed": "XBA6~",
      "pins": [
        {
          "at": "7A.3",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBA7",
      "active": "low",
      "printed": "XBA7~",
      "pins": [
        {
          "at": "7A.5",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBA8",
      "active": "low",
      "printed": "XBA8~",
      "pins": [
        {
          "at": "7A.7",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBA9",
      "active": "low",
      "printed": "XBA9~",
      "pins": [
        {
          "at": "7A.9",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBA10",
      "active": "low",
      "printed": "XBA10~",
      "pins": [
        {
          "at": "7A.11",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBA11",
      "active": "low",
      "printed": "XBA11~",
      "pins": [
        {
          "at": "7A.13",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XREQ",
      "active": "low",
      "printed": "XREQ~",
      "pins": [
        {
          "at": "3A.2",
          "confidence": "read"
        },
        {
          "at": "3C.8",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBREQ",
      "active": "low",
      "printed": "XBREQ~",
      "pins": [
        {
          "at": "3A.3",
          "confidence": "read"
        },
        {
          "at": "R-3A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "3A.4",
          "confidence": "read"
        },
        {
          "at": "1A.4",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBWRITE",
      "active": "low",
      "printed": "XBWRITE~",
      "pins": [
        {
          "at": "3A.5",
          "confidence": "read"
        },
        {
          "at": "P.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RESETX",
      "active": "low",
      "printed": "RESETX~",
      "pins": [
        {
          "at": "3A.6",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        },
        {
          "at": "7C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ARX",
      "active": "low",
      "printed": "ARX~",
      "pins": [
        {
          "at": "3A.7",
          "confidence": "read"
        },
        {
          "at": "R-3A-2.2",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "9C.1",
          "confidence": "read"
        },
        {
          "at": "9C.2",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBA12",
      "active": "low",
      "printed": "XBA12~",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBREFRESH",
      "active": "low",
      "printed": "XBREFRESH~",
      "pins": [
        {
          "at": "R-3A-3.2",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YEN",
      "active": "low",
      "printed": "YEN~",
      "pins": [
        {
          "at": "5A.1",
          "confidence": "read"
        },
        {
          "at": "5A.15",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "7B.15",
          "confidence": "read"
        },
        {
          "at": "1A.1",
          "confidence": "read"
        },
        {
          "at": "1A.15",
          "confidence": "read"
        },
        {
          "at": "1C.6",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBA0",
      "active": "low",
      "printed": "YBA0~",
      "pins": [
        {
          "at": "5A.7",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBA1",
      "active": "low",
      "printed": "YBA1~",
      "pins": [
        {
          "at": "5A.5",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBA2",
      "active": "low",
      "printed": "YBA2~",
      "pins": [
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBA3",
      "active": "low",
      "printed": "YBA3~",
      "pins": [
        {
          "at": "5A.13",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBA4",
      "active": "low",
      "printed": "YBA4~",
      "pins": [
        {
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBA5",
      "active": "low",
      "printed": "YBA5~",
      "pins": [
        {
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBA6",
      "active": "low",
      "printed": "YBA6~",
      "pins": [
        {
          "at": "7B.3",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBA7",
      "active": "low",
      "printed": "YBA7~",
      "pins": [
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBA8",
      "active": "low",
      "printed": "YBA8~",
      "pins": [
        {
          "at": "7B.7",
          "confidence": "read"
        },
        {
          "at": "P.32",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBA9",
      "active": "low",
      "printed": "YBA9~",
      "pins": [
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBA10",
      "active": "low",
      "printed": "YBA10~",
      "pins": [
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBA11",
      "active": "low",
      "printed": "YBA11~",
      "pins": [
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YREQ",
      "active": "low",
      "printed": "YREQ~",
      "pins": [
        {
          "at": "1A.2",
          "confidence": "read"
        },
        {
          "at": "1A.14",
          "confidence": "read"
        },
        {
          "at": "3C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBREQ",
      "active": "low",
      "printed": "YBREQ~",
      "pins": [
        {
          "at": "1A.3",
          "confidence": "read"
        },
        {
          "at": "R-1A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBWRITE",
      "active": "low",
      "printed": "YBWRITE~",
      "pins": [
        {
          "at": "1A.5",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RESETY",
      "active": "low",
      "printed": "RESETY~",
      "pins": [
        {
          "at": "1A.6",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        },
        {
          "at": "7C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ARY",
      "active": "low",
      "printed": "ARY~",
      "pins": [
        {
          "at": "1A.7",
          "confidence": "read"
        },
        {
          "at": "R-1A-2.2",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "9C.11",
          "confidence": "read"
        },
        {
          "at": "9C.10",
          "confidence": "read"
        },
        {
          "at": "9C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBA12",
      "active": "low",
      "printed": "YBA12~",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBREFRESH",
      "active": "low",
      "printed": "YBREFRESH~",
      "pins": [
        {
          "at": "1A.13",
          "confidence": "read"
        },
        {
          "at": "R-1A-3.2",
          "confidence": "read"
        },
        {
          "at": "P.44",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALBARX",
      "active": "low",
      "printed": "ALBARX~",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "R-1C-1.2",
          "confidence": "read"
        },
        {
          "at": "1C.1",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        },
        {
          "at": "1C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_10",
      "active": "none",
      "pins": [
        {
          "at": "5C.10",
          "confidence": "read"
        },
        {
          "at": "R-5C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_13",
      "active": "none",
      "pins": [
        {
          "at": "R-5C-1.2",
          "confidence": "read"
        },
        {
          "at": "C-3C-1.1",
          "confidence": "read"
        },
        {
          "at": "3C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQX",
      "active": "high",
      "pins": [
        {
          "at": "3C.9",
          "confidence": "read"
        },
        {
          "at": "7C.6",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OKX",
      "active": "high",
      "pins": [
        {
          "at": "3C.12",
          "confidence": "read"
        },
        {
          "at": "9B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALREQXX",
      "active": "low",
      "printed": "ALREQXX~",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "5C.3",
          "confidence": "read"
        },
        {
          "at": "R-5C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_4",
      "active": "none",
      "pins": [
        {
          "at": "5C.4",
          "confidence": "read"
        },
        {
          "at": "3C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALBARY",
      "active": "low",
      "printed": "ALBARY~",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "R-1C-2.2",
          "confidence": "read"
        },
        {
          "at": "1C.3",
          "confidence": "read"
        },
        {
          "at": "1C.4",
          "confidence": "read"
        },
        {
          "at": "1C.5",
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
          "at": "R-5C-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_5",
      "active": "none",
      "pins": [
        {
          "at": "R-5C-3.2",
          "confidence": "read"
        },
        {
          "at": "C-3C-2.1",
          "confidence": "read"
        },
        {
          "at": "3C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQY",
      "active": "high",
      "pins": [
        {
          "at": "3C.1",
          "confidence": "read"
        },
        {
          "at": "7C.8",
          "confidence": "read"
        },
        {
          "at": "5C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OKY",
      "active": "high",
      "pins": [
        {
          "at": "3C.2",
          "confidence": "read"
        },
        {
          "at": "9B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALREQYY",
      "active": "low",
      "printed": "ALREQYY~",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "5C.13",
          "confidence": "read"
        },
        {
          "at": "R-5C-4.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_12",
      "active": "none",
      "pins": [
        {
          "at": "5C.12",
          "confidence": "read"
        },
        {
          "at": "3C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "R-3B-1.2",
          "confidence": "read"
        },
        {
          "at": "3B.4",
          "confidence": "read"
        },
        {
          "at": "3B.11",
          "confidence": "read"
        },
        {
          "at": "1B.4",
          "confidence": "read"
        },
        {
          "at": "1B.11",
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
          "at": "13C.11",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        },
        {
          "at": "13B.3",
          "confidence": "read"
        },
        {
          "at": "13B.11",
          "confidence": "read"
        },
        {
          "at": "7C.1",
          "confidence": "read"
        },
        {
          "at": "7C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCL",
      "active": "high",
      "pins": [
        {
          "at": "3B.5",
          "confidence": "read"
        },
        {
          "at": "7C.3",
          "confidence": "read"
        },
        {
          "at": "7C.11",
          "confidence": "read"
        },
        {
          "at": "10A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_12",
      "active": "none",
      "pins": [
        {
          "at": "3B.12",
          "confidence": "read"
        },
        {
          "at": "1B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_14",
      "active": "none",
      "pins": [
        {
          "at": "13C.14",
          "confidence": "read"
        },
        {
          "at": "C-13C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_15",
      "active": "none",
      "pins": [
        {
          "at": "13C.15",
          "confidence": "read"
        },
        {
          "at": "C-13C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-13C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_4",
      "active": "none",
      "pins": [
        {
          "at": "13C.4",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_6",
      "active": "none",
      "pins": [
        {
          "at": "13C.6",
          "confidence": "read"
        },
        {
          "at": "C-13C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_7",
      "active": "none",
      "pins": [
        {
          "at": "13C.7",
          "confidence": "read"
        },
        {
          "at": "C-13C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-13C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YREQ",
      "active": "high",
      "pins": [
        {
          "at": "13B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_14",
      "active": "none",
      "pins": [
        {
          "at": "13B.14",
          "confidence": "read"
        },
        {
          "at": "C-13B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_15",
      "active": "none",
      "pins": [
        {
          "at": "13B.15",
          "confidence": "read"
        },
        {
          "at": "C-13B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-13B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_4",
      "active": "none",
      "pins": [
        {
          "at": "13B.4",
          "confidence": "read"
        },
        {
          "at": "13B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_6",
      "active": "none",
      "pins": [
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "C-13B-2.1",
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
        },
        {
          "at": "C-13B-2.2",
          "confidence": "read"
        },
        {
          "at": "R-13B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQRX",
      "active": "low",
      "printed": "REQRX~",
      "pins": [
        {
          "at": "5C.8",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQRY",
      "active": "low",
      "printed": "REQRY~",
      "pins": [
        {
          "at": "5C.2",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_5",
      "active": "none",
      "pins": [
        {
          "at": "11C.5",
          "confidence": "read"
        },
        {
          "at": "R-11C-1.1",
          "confidence": "read"
        },
        {
          "at": "C-11C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_6",
      "active": "none",
      "pins": [
        {
          "at": "11C.6",
          "confidence": "read"
        },
        {
          "at": "R-11C-1.2",
          "confidence": "read"
        },
        {
          "at": "11C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_8",
      "active": "none",
      "pins": [
        {
          "at": "11C.8",
          "confidence": "read"
        },
        {
          "at": "11B.4",
          "confidence": "read"
        },
        {
          "at": "11B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENABEL",
      "active": "low",
      "printed": "ENABEL~",
      "pins": [
        {
          "at": "R-11B-1.2",
          "confidence": "read"
        },
        {
          "at": "W-11B-1.1",
          "confidence": "read"
        },
        {
          "at": "11B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REFCLOCK",
      "active": "high",
      "pins": [
        {
          "at": "11B.3",
          "confidence": "read"
        },
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REFCLOCK",
      "active": "low",
      "printed": "REFCLOCK~",
      "pins": [
        {
          "at": "11B.5",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBMBUSY",
      "active": "low",
      "printed": "XBMBUSY~",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "R-11C-2.2",
          "confidence": "read"
        },
        {
          "at": "D-11C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-11C-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_1",
      "active": "none",
      "pins": [
        {
          "at": "D-11C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-11C-3.2",
          "confidence": "read"
        },
        {
          "at": "C-11C-2.1",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_2",
      "active": "none",
      "pins": [
        {
          "at": "11C.2",
          "confidence": "read"
        },
        {
          "at": "9B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9C_12",
      "active": "none",
      "pins": [
        {
          "at": "9C.12",
          "confidence": "read"
        },
        {
          "at": "9B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBMBUSY",
      "active": "low",
      "printed": "YBMBUSY~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "R-11C-4.2",
          "confidence": "read"
        },
        {
          "at": "D-11C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-11C-5.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_13",
      "active": "none",
      "pins": [
        {
          "at": "D-11C-2.1",
          "confidence": "read"
        },
        {
          "at": "R-11C-5.2",
          "confidence": "read"
        },
        {
          "at": "C-11C-3.1",
          "confidence": "read"
        },
        {
          "at": "11C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_12",
      "active": "none",
      "pins": [
        {
          "at": "11C.12",
          "confidence": "read"
        },
        {
          "at": "9B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9C_8",
      "active": "none",
      "pins": [
        {
          "at": "9C.8",
          "confidence": "read"
        },
        {
          "at": "9B.10",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1089",
    "partNumber": "322170",
    "title": "MPM Refresh",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "MPM refresh logic.",
    "printVersion": "V",
    "ecoVersion": "1",
    "printVersions": [
      {
        "print": "II",
        "eco": "6"
      },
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
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322170.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322170.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322170.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322170.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322170.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322170.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322170.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322170.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322170.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322170.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322170.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322170.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322170.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1089-mpm-refresh-files/sources/2A89-p100.png",
      "title": "2A89 MPM REFRESH (book page 100)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 100,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "MPM REFRESH",
      "source": 1,
      "sheetNumber": "2A89"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 987,
      "y": 657,
      "width": 64,
      "height": 358,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0.857
    },
    {
      "source": 1,
      "x": 394,
      "y": 215,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0.857
    },
    {
      "source": 1,
      "x": 989,
      "y": 214,
      "width": 64,
      "height": 358,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.87
    },
    {
      "source": 1,
      "x": 1639,
      "y": 1013,
      "width": 153,
      "height": 151,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0.5
    },
    {
      "source": 1,
      "x": 1639,
      "y": 1278,
      "width": 152,
      "height": 151,
      "kind": "chip",
      "ref": "1B",
      "by": "tool",
      "score": 0.632
    },
    {
      "source": 1,
      "x": 391,
      "y": 1098,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "ref": "3A",
      "by": "tool",
      "score": 0.368
    },
    {
      "source": 1,
      "x": 1725,
      "y": 2071,
      "width": 93,
      "height": 180,
      "kind": "chip",
      "ref": "7C",
      "by": "tool",
      "score": 0.336
    },
    {
      "source": 1,
      "x": 1280,
      "y": 2070,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "ref": "7C",
      "by": "tool",
      "score": 0.504
    },
    {
      "source": 1,
      "x": 387,
      "y": 2067,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "ref": "9B",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 834,
      "y": 2069,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "ref": "9B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 986,
      "y": 1099,
      "width": 64,
      "height": 357,
      "kind": "chip",
      "ref": "1A",
      "by": "tool",
      "score": 0.365
    },
    {
      "source": 1,
      "x": 392,
      "y": 656,
      "width": 64,
      "height": 358,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.762
    },
    {
      "source": 1,
      "x": 1903,
      "y": 2072,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "5C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 1788,
      "y": 233,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "5C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.454
    },
    {
      "source": 1,
      "x": 1789,
      "y": 587,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "5C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.469
    },
    {
      "source": 1,
      "x": 1459,
      "y": 2071,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "5C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.489
    },
    {
      "source": 1,
      "x": 1936,
      "y": 322,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "5C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.521
    },
    {
      "source": 1,
      "x": 1934,
      "y": 675,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "5C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.586
    },
    {
      "source": 1,
      "x": 656,
      "y": 1598,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "ref": "11B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.466
    },
    {
      "source": 1,
      "x": 389,
      "y": 1626,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "11C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.535
    },
    {
      "source": 1,
      "x": 537,
      "y": 1629,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "11C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 362,
      "y": 1948,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "ref": "11C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.492
    },
    {
      "source": 1,
      "x": 803,
      "y": 1953,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "ref": "11C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.526
    },
    {
      "source": 1,
      "x": 1488,
      "y": 1659,
      "width": 94,
      "height": 180,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1727,
      "y": 1659,
      "width": 91,
      "height": 180,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2110,
      "y": 1662,
      "width": 91,
      "height": 178,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2346,
      "y": 1661,
      "width": 91,
      "height": 180,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2115,
      "y": 248,
      "width": 32,
      "height": 123,
      "kind": "gate",
      "ref": "3C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.402
    },
    {
      "source": 1,
      "x": 2112,
      "y": 602,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "ref": "3C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.311
    },
    {
      "source": 1,
      "x": 269,
      "y": 2229,
      "width": 62,
      "height": 95,
      "kind": "gate",
      "ref": "9C",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.319
    },
    {
      "source": 1,
      "x": 715,
      "y": 2231,
      "width": 63,
      "height": 95,
      "kind": "gate",
      "ref": "9C",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.353
    },
    {
      "source": 1,
      "x": 1641,
      "y": 572,
      "width": 64,
      "height": 94,
      "kind": "gate",
      "ref": "1C",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.301
    },
    {
      "source": 1,
      "x": 1642,
      "y": 217,
      "width": 64,
      "height": 95,
      "kind": "gate",
      "ref": "1C",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.313
    },
    {
      "source": 1,
      "x": 1043,
      "y": 1598,
      "width": 64,
      "height": 122,
      "kind": "gate",
      "ref": "10A",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 100,
        "sheetNumber": "2A89",
        "revision": "1089/IV,V,F",
        "title": "MPM REFRESH",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322170-1.jpg",
        "catalogueFile": "322170/322170-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322170-2.jpg",
        "catalogueFile": "322170/322170-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322170-3.jpg",
        "catalogueFile": "322170/322170-Component Side - PCB Version V.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322170-4.jpg",
        "catalogueFile": "322170/322170-Solder Side - PCB Version V.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322170.html",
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
      "x": 987,
      "y": 657,
      "width": 64,
      "height": 358,
      "kind": "chip",
      "code": "7B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.857,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 983,
        "y": 630,
        "width": 72,
        "height": 424
      }
    },
    {
      "source": 1,
      "x": 394,
      "y": 215,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "code": "5B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.857,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 388,
        "y": 201,
        "width": 75,
        "height": 394
      }
    },
    {
      "source": 1,
      "x": 989,
      "y": 214,
      "width": 64,
      "height": 358,
      "kind": "chip",
      "code": "5A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.87,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 990,
        "y": 235,
        "width": 63,
        "height": 343
      }
    },
    {
      "source": 1,
      "x": 1639,
      "y": 1013,
      "width": 153,
      "height": 151,
      "kind": "chip",
      "code": "3B",
      "type": "74193",
      "score": 0.5,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74193 written in the box",
      "found": {
        "x": 1663,
        "y": 988,
        "width": 117,
        "height": 180
      }
    },
    {
      "source": 1,
      "x": 2244,
      "y": 1623,
      "width": 108,
      "height": 190,
      "kind": "chip",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the wires between the two one-shot halves 13B, not a symbol; both halves have their own chip box"
    },
    {
      "source": 1,
      "x": 1639,
      "y": 1278,
      "width": 152,
      "height": 151,
      "kind": "chip",
      "code": "1B",
      "type": "74193",
      "readBy": "a person, 2026-12-24",
      "score": 0.632,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74193 written in the box",
      "found": {
        "x": 1661,
        "y": 1275,
        "width": 114,
        "height": 150
      }
    },
    {
      "source": 1,
      "x": 391,
      "y": 1098,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "code": "3A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 389,
        "y": 1140,
        "width": 67,
        "height": 234
      }
    },
    {
      "source": 1,
      "x": 1725,
      "y": 2071,
      "width": 93,
      "height": 180,
      "kind": "chip",
      "code": "7C",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a dual flip-flop, 74S74 written in the box",
      "found": {
        "x": 1732,
        "y": 2073,
        "width": 84,
        "height": 178
      }
    },
    {
      "source": 1,
      "x": 387,
      "y": 2067,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "code": "9B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a dual flip-flop, 7474 written in the box",
      "found": {
        "x": 393,
        "y": 2075,
        "width": 81,
        "height": 182
      }
    },
    {
      "source": 1,
      "x": 986,
      "y": 1099,
      "width": 64,
      "height": 357,
      "kind": "chip",
      "code": "1A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.365,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 983,
        "y": 1163,
        "width": 69,
        "height": 188
      }
    },
    {
      "source": 1,
      "x": 1280,
      "y": 2070,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "code": "7C",
      "type": "74S74",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a dual flip-flop, 74S74 written in the box",
      "found": {
        "x": 1290,
        "y": 2080,
        "width": 78,
        "height": 165
      }
    },
    {
      "source": 1,
      "x": 392,
      "y": 656,
      "width": 64,
      "height": 358,
      "kind": "chip",
      "code": "7A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.762,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 396,
        "y": 736,
        "width": 58,
        "height": 220
      }
    },
    {
      "source": 1,
      "x": 2115,
      "y": 248,
      "width": 32,
      "height": 123,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "readBy": "a person, 2026-12-24",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate with S for Schottky drawn in the box; type from the parts list (1 pk 74S20); the catalogue has no 74S20 file, type left empty; the outline is faint",
      "found": {
        "x": 2106,
        "y": 264,
        "width": 55,
        "height": 90
      }
    },
    {
      "source": 1,
      "x": 269,
      "y": 2229,
      "width": 62,
      "height": 95,
      "kind": "gate",
      "gate": "and",
      "code": "9C",
      "readBy": "a person, 2026-12-24",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate (box with a triangle half) with S for Schottky drawn below; type from the parts list (2 pk 74S11: 1C, 9C); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 262,
        "y": 2250,
        "width": 64,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 1641,
      "y": 572,
      "width": 64,
      "height": 94,
      "kind": "gate",
      "gate": "and",
      "code": "1C",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate (box with a triangle half) with S for Schottky drawn below; type from the parts list (2 pk 74S11: 1C, 9C); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 1633,
        "y": 596,
        "width": 67,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2112,
      "y": 602,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "readBy": "a person, 2026-12-24",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate with S for Schottky drawn in the box; type from the parts list (1 pk 74S20); the catalogue has no 74S20 file, type left empty",
      "found": {
        "x": 2092,
        "y": 613,
        "width": 52,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 510,
      "y": 1618,
      "width": 41,
      "height": 80,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin number 9 beside inverter 11C, not a symbol; the gate has its own box"
    },
    {
      "source": 1,
      "x": 1903,
      "y": 2072,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (2 pk 7414: 5C, 11C, the only inverter packs)",
      "found": {
        "x": 1913,
        "y": 2074,
        "width": 51,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1642,
      "y": 217,
      "width": 64,
      "height": 95,
      "kind": "gate",
      "gate": "and",
      "code": "1C",
      "readBy": "a person, 2026-12-24",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate (box with a triangle half) with S for Schottky drawn below; type from the parts list (2 pk 74S11: 1C, 9C); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 1650,
        "y": 232,
        "width": 48,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1760,
      "y": 226,
      "width": 38,
      "height": 74,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin number 11 beside inverter 5C, not a symbol; the gate has its own box"
    },
    {
      "source": 1,
      "x": 715,
      "y": 2231,
      "width": 63,
      "height": 95,
      "kind": "gate",
      "gate": "and",
      "code": "9C",
      "readBy": "a person, 2026-12-24",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate (box with a triangle half) with S for Schottky drawn below; type from the parts list (2 pk 74S11: 1C, 9C); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 725,
        "y": 2242,
        "width": 43,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1788,
      "y": 233,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.454,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (2 pk 7414: 5C, 11C, the only inverter packs)",
      "found": {
        "x": 1789,
        "y": 231,
        "width": 35,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 656,
      "y": 1598,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the one drawn half of a line driver (box with two diagonals, plus and minus outputs); type from the parts list (1 pk 8831)",
      "found": {
        "x": 660,
        "y": 1605,
        "width": 44,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1789,
      "y": 587,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (2 pk 7414: 5C, 11C, the only inverter packs)",
      "found": {
        "x": 1791,
        "y": 590,
        "width": 38,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1459,
      "y": 2071,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (2 pk 7414: 5C, 11C, the only inverter packs)",
      "found": {
        "x": 1461,
        "y": 2073,
        "width": 35,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1936,
      "y": 322,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (2 pk 7414: 5C, 11C, the only inverter packs)",
      "found": {
        "x": 1938,
        "y": 324,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 389,
      "y": 1626,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.535,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (2 pk 7414: 5C, 11C, the only inverter packs)",
      "found": {
        "x": 392,
        "y": 1631,
        "width": 37,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1934,
      "y": 675,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (2 pk 7414: 5C, 11C, the only inverter packs)",
      "found": {
        "x": 1937,
        "y": 678,
        "width": 34,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 537,
      "y": 1629,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (2 pk 7414: 5C, 11C, the only inverter packs)",
      "found": {
        "x": 539,
        "y": 1634,
        "width": 37,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 362,
      "y": 1948,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.492,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (2 pk 7414: 5C, 11C, the only inverter packs)",
      "found": {
        "x": 363,
        "y": 1953,
        "width": 37,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 803,
      "y": 1953,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.526,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (2 pk 7414: 5C, 11C, the only inverter packs)",
      "found": {
        "x": 805,
        "y": 1955,
        "width": 34,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 629,
      "y": 1643,
      "width": 28,
      "height": 40,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin number 6 beside line driver 11B, not a symbol"
    },
    {
      "source": 1,
      "x": 1488,
      "y": 1659,
      "width": 94,
      "height": 180,
      "kind": "chip",
      "code": "13C",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual one-shot, 221 written in the box; type from the parts list (2 pk 74221: 13C, 13B)"
    },
    {
      "source": 1,
      "x": 1727,
      "y": 1659,
      "width": 91,
      "height": 180,
      "kind": "chip",
      "code": "13C",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual one-shot, 221 written in the box; type from the parts list (2 pk 74221: 13C, 13B)"
    },
    {
      "source": 1,
      "x": 2110,
      "y": 1662,
      "width": 91,
      "height": 178,
      "kind": "chip",
      "code": "13B",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual one-shot, 221 written in the box; type from the parts list (2 pk 74221: 13C, 13B)"
    },
    {
      "source": 1,
      "x": 2346,
      "y": 1661,
      "width": 91,
      "height": 180,
      "kind": "chip",
      "code": "13B",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual one-shot, 221 written in the box; type from the parts list (2 pk 74221: 13C, 13B)"
    },
    {
      "source": 1,
      "x": 834,
      "y": 2069,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "code": "9B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual flip-flop, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 1043,
      "y": 1598,
      "width": 64,
      "height": 122,
      "kind": "gate",
      "code": "10A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; the one drawn half of a line receiver (box with two diagonals); type from the parts list (1 pk 8820A); the catalogue has no 8820A file, type left empty"
    }
  ]
}
