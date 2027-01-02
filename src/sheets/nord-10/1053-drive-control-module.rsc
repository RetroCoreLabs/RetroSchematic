{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:17:03Z"
  },
  "sheet": {
    "id": "2A53",
    "title": "DRIVE CONTROL MODULE",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 67
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list on the page: 6 pk 7400, 1 7404, 2 7408, 1 7414, 1 7428, 2 7437, 1 7474, 1 7486, 5 74123, 1 74157 = 21 pk. The 21 positions drawn give the same counts.\nsheet 1: Gate types are not printed at the symbols. They are settled by the symbol shape, the printed pin numbers against the catalogue pinout, and the count in the parts list: plain box = 7400 (4A 4B 4C 6A 8A 8B, 24 gates drawn = 6 packs); box with a pointed end = 7437 (18B 18C); box with a crossed field and a pointed end, output on pins 1, 4, 10, 13 = 7428 (18A); box with a triangle in a second field = 7408 (2A 2B); box with the = sign = 7486 (10A); triangle in a box = inverter: 10B has six (1>2, 3>4, 5>6, 9>8, 11>10, 13>12) = the one 7404; 14C has five, each drawn with a line over and under the box, = the one 7414.\nsheet 1: 74123: each half is drawn as its own box marked with the position and 123. 12C has only one half drawn (pins 1, 2, 3, 13, 14, 15); its other half is not on the page. 14C gate 11>10 is not on the page. 6B pin 5 is not on the page.\nsheet 1: Circled numbers 5 to 95 are plug pins. The names printed at them (MODE 0-7, WEN0, CIP0, RDA0, WCD0 ...) are the card's own, not the I/O bus names that catalog/connectors/nord10-io-card-backplane.json gives pins 6-55, and no supply pin is drawn at a circle. So no connector file is named; the pins are written P.<n>.\nsheet 1: Every 50k resistor is drawn with an arrow through it (a variable resistor), two ends only. It is written as a plain 50KOHM resistor.\nsheet 1: R-VB1-1 to R-VB4-1 stand at no chip: they are the four 1k resistors at the bottom of the page from +5V to the lines VB1, VB2, VB3, VB4, and are named after the line each one feeds.\nsheet 1: Resistor pins: pin 1 is the left end as drawn (the upper end of a resistor drawn upright), pin 2 the right or lower end. Capacitor pins: pin 1 the end on the first timing pin (6 or 14), pin 2 the end on the second (7 or 15). The drawing prints no pin numbers for them.\nsheet 1: 10C left box: pins 6, 7 (10nF, 4,7k, 50k, \"~76 us\"), 10, 9, 12, 5 printed. The pin under the box, to VB2, is printed 1. Pin 1 belongs to the other half of a 74123 (it is drawn there, to ground). All other pins of this box are of the second half, whose clear is pin 11, and the same place under the box is printed 11 on 2C, 6C and 8C. So it is written 10C.11, inferred; the printed digit is 1.\nsheet 1: 10C right box: pins 14, 15 (1nF, 22k, \"~8 us\"), 2, 1 (ground), 3 (VB2), 13 printed. The short stub at the upper right has no number; this half's two outputs are 13 and 4, and 13 is printed at the lower right, so the stub is written as 10C.4 not connected.\nsheet 1: 6B upper box (pins 8-12 printed): the wire into the bottom of the box, from the SYSTEM CLEAR line, has no pin number. The lower 6B box prints 1 (clear of the first half) at the same place, and 13 is the only pin of the second half not printed, so it is written 6B.13, inferred.\nsheet 1: 6B pin 8 goes round over the top of the box to pin 12. Its wire crosses the wire of pin 9 with no dot: not joined. A blot sits on the top left corner of the box beside the 12; it is on no wire.\nsheet 1: SYSTEM CLEAR line: circle 17, dot, 10C pin 10; down from the dot to a second dot, right to the bottom pin of 6B, and on down to a diamond with no name.\nsheet 1: BIT CLOCK: the name stands between two ends, the digit 1 at the diamond on 6B pin 9 and the digit 0 at circle 32 (6B pin 8, which also has a diamond with no name).\nsheet 1: WL: 6B pin 6 to a dot with the diamond WL0; from the dot up to a second dot (to 18C pins 12 and 13) and on up and round to 4A pin 12. The line has a short break in the print between the two dots.\nsheet 1: MODE 1: circle 38, dot, 4A pin 1; down to 4A pin 2 (the joint there is drawn as a small ring, with the line to pin 2 starting at it) and on down to 4B pin 1.\nsheet 1: WRITE ACTION1 is printed over the wire from 4B pin 3 with an arrow down onto it. The wire from its dot down to 2A pin 1 crosses the WRITE ENABLED line (10B pin 8) with no dot: not joined.\nsheet 1: The wire to 18A pin 6 (MODE 3 1, from the dot at 18C pin 5) crosses the wire from 8A pin 6 down to 18A pin 3 with no dot: not joined.\nsheet 1: MODE 7 0 is printed twice on wires that are not the same: at circle 36 (into inverter 10B pin 1) and at the diamond on 10B pin 4, two inverters later. The wire at circle 36 is named 10B_1 after its pin so that the two do not merge by name; the name printed at circle 36 is MODE 7 0.\nsheet 1: 4B pin 10 is printed MODE 7 0 with a bare wire end. It is put on the net of the diamond (10B pin 4) and not on circle 36, because a diamond is what marks a wire that goes on elsewhere on this page (circle 25, MODE 3 0, has its own diamond; circle 36 has none). That is worked out, not printed: 4B.10 is inferred.\nsheet 1: MODE 3: circle 25, a dot with a line up to a diamond with no name, a second dot with a line down to 6A pin 12, then 10B pin 5. 10B pin 6 goes to a dot with the diamond MODE3 1 and on down to 6A pin 9; that wire crosses the wire 6A pin 11 - 8B pin 1 with no dot: not joined.\nsheet 1: 12C: 22nF, 4,7k, 50k, \"~126 us\". Pin 13 goes to circle 51 and from a dot down, left and up to pin 1. The stub at the upper right has no number: written 12C.4 not connected, as on 10C.\nsheet 1: Gates with both inputs on one wire (18B 1,2; 18C 1,2; 18C 9,10; 18C 12,13; 18C 4,5; 6A 1,2; 4C 9,10): the wire splits at a dot into two short lines to the two pins, one number over the upper line and one between the lines.\nsheet 1: 16C pins 11 and 10 are printed BEOT0 and BEOT1 with no level digit; the diamonds on 14C pins 2 and 12 are printed BEOT0 1 and BEOT1 1. They are joined as the same signals; 16C.11 and 16C.10 are inferred for the missing digit.\nsheet 1: Line ends at the plug: a 330 ohm resistor up to a supply bar is drawn on the line of circle 75 only, and a 470 ohm resistor down to ground on the line of circle 59 only. The lines of circles 61, 73, 60 and 71 each have the same dot with a short stroke up and down through it, and no resistor drawn. OPEN: whether each stroke stands for a 330 ohm and a 470 ohm resistor of its own (and whether 75 also has the 470 and 59 the 330). No part is written for them.\nsheet 1: DRIVE FAIL 0: 6A pin 3 to a dot, circle 20, and a diamond with no name.\nsheet 1: The upright line at the left of 8A and 18B is two wires. The upper one: 10A pin 13, a dot with the diamond MODE 4 0, down to the dot on the line circle 44 - 8A pin 1, and it ends there. The lower one starts at 8A pin 2 (a gap of about 20 pixels below the dot) and runs down past dots to 8A pin 13 and 18B pin 5 to 10A pin 3.\nsheet 1: That lower wire crosses the line circle 33 - 8A pin 12 and the line circle 35 - 18B pin 4. No dot at 35. At 33 there is a speck about 4 pixels wide on the crossing, less than half the size of the dots on this page (9 to 13 pixels), and the wire is thin and broken there: read as not joined.\nsheet 1: REVERSE, RUN 0, REV, FWD and FST: REVERSE, REV, FWD and FST are printed with no level digit.\nsheet 1: Circle 79 has both resistors drawn: 330 ohm up to a supply bar and 470 ohm down to ground. The lines of circles 63, 77 and 62 have only the dot with a stroke through it (see the note at 16C): OPEN, no part written.\nsheet 1: Circle 87: the line is printed VB4 at its open left end, and RGT0 1 is printed below right of the circle. The net is named VB4 (the driven end, through the 1k resistor from +5V); RGT0 1 is the name at the plug.\nsheet 1: 2C upper box: 100pF, 22k, \"~0,8 us\"; lower box: 100pF, 22k, no time printed. The stub at the lower right of each box has no number: the upper half's outputs are 4 (printed) and 13, the lower half's 12 (printed) and 5, so the stubs are written 2C.13 and 2C.5 not connected.\nsheet 1: 8C left box (pins 6, 7, 10, 9, 11, 5; 10nF, 4,7k, 50k, \"~48 us\"): stub at the upper right = 8C.12. 8C right box (pins 14, 15, 2, 1, 3, 4; 22nF, 4,7k, 50k, \"~126 us\"): stub at the lower right = 8C.13. 6C lower box (pins 14, 15, 2, 1, 3, 13; 47nF, 4,7k, 50k, \"~248 us\"): stub at the upper right = 6C.4. 6C upper box (pins 6, 7, 10, 9, 11, 12; \"~5 ms\"): stub at the lower right = 6C.5. None of the stubs has a printed number; each is the one output of its half that is not printed.\nsheet 1: 4C pins 4,5>6 and 1,2>3 are cross coupled with two slanted lines that cross with no dot: pin 6 to pin 1 (dot with the diamond READ FAIL DETECTED 1) and pin 3 to pin 5.\nsheet 1: D-6C-1 (1N4148): the bar of the symbol is toward 4C pin 8 and the triangle points at it, so pin 2 (cathode) is on 4C pin 8 and pin 1 (anode) on the line of 6C pin 6.\nsheet 1: C-6C-1 (1 uF) is drawn with one plate as a bracket (a polarised capacitor), the bracket on the side of 6C pin 6; no + sign is printed.\nsheet 1: +5V is printed at the bar over the four 1k resistors and at the bar of the 1k resistor on circle 16. The bars at the end of every timing resistor chain and over the two 330 ohm resistors have no text; they are the same bar, so those ends are placed on +5V as inferred.\nsheet 1: VB1 to VB4 are each +5V through 1k; they are written as signals, not supplies. The names are printed VB1-VB4 at the diamonds and with a small B2, B3 at the chips.\nsheet 1: No supply pins of the chips are drawn on this page; none are written. Ground is drawn as a ground symbol at 10C pin 1, 2C pin 9, 6C pin 9, 16C pin 15 and under the two 470 ohm resistors.\nPins drawn as unconnected stubs: 10C.4 12C.4 2C.13 2C.5 6C.4 6C.5 8C.12 8C.13"
  },
  "parts": [
    {
      "ref": "16C",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "74123",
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
      "ref": "6A",
      "type": "7400",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "7486",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "7408",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "7408",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "7400",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7400",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7437",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "7428",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "7400",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "7400",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7400",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "7437",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7404",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "7414",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "C-10C-1",
      "type": "C",
      "confidence": "read",
      "value": "10NF",
      "page": "1"
    },
    {
      "ref": "C-10C-2",
      "type": "C",
      "confidence": "read",
      "value": "1NF",
      "page": "1"
    },
    {
      "ref": "C-12C-1",
      "type": "C",
      "confidence": "read",
      "value": "22NF",
      "page": "1"
    },
    {
      "ref": "C-2C-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-2C-2",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-6C-1",
      "type": "C",
      "confidence": "read",
      "value": "1UF",
      "page": "1"
    },
    {
      "ref": "C-6C-2",
      "type": "C",
      "confidence": "read",
      "value": "47NF",
      "page": "1"
    },
    {
      "ref": "C-8C-1",
      "type": "C",
      "confidence": "read",
      "value": "10NF",
      "page": "1"
    },
    {
      "ref": "C-8C-2",
      "type": "C",
      "confidence": "read",
      "value": "22NF",
      "page": "1"
    },
    {
      "ref": "D-6C-1",
      "type": "1N4148",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-10C-1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-10C-2",
      "type": "R",
      "confidence": "read",
      "value": "50KOHM",
      "page": "1"
    },
    {
      "ref": "R-10C-3",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    },
    {
      "ref": "R-12C-1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-12C-2",
      "type": "R",
      "confidence": "read",
      "value": "50KOHM",
      "page": "1"
    },
    {
      "ref": "R-14C-1",
      "type": "R",
      "confidence": "read",
      "value": "330OHM",
      "page": "1"
    },
    {
      "ref": "R-14C-2",
      "type": "R",
      "confidence": "read",
      "value": "470OHM",
      "page": "1"
    },
    {
      "ref": "R-16C-1",
      "type": "R",
      "confidence": "read",
      "value": "330OHM",
      "page": "1"
    },
    {
      "ref": "R-16C-2",
      "type": "R",
      "confidence": "read",
      "value": "470OHM",
      "page": "1"
    },
    {
      "ref": "R-2C-1",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    },
    {
      "ref": "R-2C-2",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-2",
      "type": "R",
      "confidence": "read",
      "value": "50KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-3",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-4",
      "type": "R",
      "confidence": "read",
      "value": "50KOHM",
      "page": "1"
    },
    {
      "ref": "R-8C-1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-8C-2",
      "type": "R",
      "confidence": "read",
      "value": "50KOHM",
      "page": "1"
    },
    {
      "ref": "R-8C-3",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-8C-4",
      "type": "R",
      "confidence": "read",
      "value": "50KOHM",
      "page": "1"
    },
    {
      "ref": "R-VB1-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-VB2-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-VB3-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-VB4-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "2A/3",
      "part": "2A",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "2A/11",
      "part": "2A",
      "kind": "and",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "2B/3",
      "part": "2B",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "2B/8",
      "part": "2B",
      "kind": "and",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2B/11",
      "part": "2B",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "4A/3",
      "part": "4A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4A/6",
      "part": "4A",
      "kind": "nand",
      "inputs": [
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
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4A/11",
      "part": "4A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "4B/3",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4B/6",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4B/8",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4B/11",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "4C/3",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4C/6",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4C/8",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4C/11",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "6A/3",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6A/6",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6A/8",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6A/11",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8A/3",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/11",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8B/3",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8B/6",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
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
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "10A/6",
      "part": "10A",
      "kind": "other",
      "inputs": [
        5,
        4
      ],
      "output": 6,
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
      "id": "10A/11",
      "part": "10A",
      "kind": "other",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10B/2",
      "part": "10B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "10B/4",
      "part": "10B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10B/6",
      "part": "10B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10B/8",
      "part": "10B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10B/10",
      "part": "10B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10B/12",
      "part": "10B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "14C/2",
      "part": "14C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "14C/4",
      "part": "14C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "14C/6",
      "part": "14C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14C/8",
      "part": "14C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14C/12",
      "part": "14C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "18A/1",
      "part": "18A",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "18A/4",
      "part": "18A",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "18A/10",
      "part": "18A",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "18A/13",
      "part": "18A",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "18B/3",
      "part": "18B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "18B/6",
      "part": "18B",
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
      "id": "18C/6",
      "part": "18C",
      "kind": "nand",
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
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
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
    }
  ],
  "nets": [
    {
      "name": "SYSTEM_CLEAR",
      "active": "low",
      "printed": "SYSTEM_CLEAR~",
      "pins": [
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "inferred"
        },
        {
          "at": "2A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCB",
      "active": "high",
      "pins": [
        {
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        },
        {
          "at": "6B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_12",
      "active": "none",
      "pins": [
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCA",
      "active": "high",
      "pins": [
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "6B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "R-16C-2.2",
          "confidence": "read"
        },
        {
          "at": "16C.15",
          "confidence": "read"
        },
        {
          "at": "R-14C-2.2",
          "confidence": "read"
        },
        {
          "at": "2C.9",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB2",
      "active": "high",
      "pins": [
        {
          "at": "10C.11",
          "confidence": "inferred"
        },
        {
          "at": "10C.3",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        },
        {
          "at": "2C.2",
          "confidence": "read"
        },
        {
          "at": "2C.3",
          "confidence": "read"
        },
        {
          "at": "2C.11",
          "confidence": "read"
        },
        {
          "at": "R-VB2-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_6",
      "active": "none",
      "pins": [
        {
          "at": "10C.6",
          "confidence": "read"
        },
        {
          "at": "C-10C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_7",
      "active": "none",
      "pins": [
        {
          "at": "10C.7",
          "confidence": "read"
        },
        {
          "at": "C-10C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-10C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-10C-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-10C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-10C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-10C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-10C-3.2",
          "confidence": "inferred"
        },
        {
          "at": "R-12C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-16C-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-10B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-14C-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-2C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-2C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-8C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-8C-4.2",
          "confidence": "inferred"
        },
        {
          "at": "R-6C-4.2",
          "confidence": "inferred"
        },
        {
          "at": "R-6C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-VB1-1.1",
          "confidence": "read"
        },
        {
          "at": "R-VB2-1.1",
          "confidence": "read"
        },
        {
          "at": "R-VB3-1.1",
          "confidence": "read"
        },
        {
          "at": "R-VB4-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_14",
      "active": "none",
      "pins": [
        {
          "at": "10C.14",
          "confidence": "read"
        },
        {
          "at": "C-10C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_15",
      "active": "none",
      "pins": [
        {
          "at": "10C.15",
          "confidence": "read"
        },
        {
          "at": "C-10C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-10C-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BIT_CLOCK",
      "active": "high",
      "pins": [
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "4A.13",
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
          "at": "6B.8",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE_BIT",
      "active": "low",
      "printed": "WRITE_BIT~",
      "pins": [
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE4",
      "active": "low",
      "printed": "MODE4~",
      "pins": [
        {
          "at": "10A.4",
          "confidence": "read"
        },
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "10A.13",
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
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL",
      "active": "low",
      "printed": "WL~",
      "pins": [
        {
          "at": "6B.6",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_11",
      "active": "none",
      "pins": [
        {
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_6",
      "active": "none",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_8",
      "active": "none",
      "pins": [
        {
          "at": "4A.8",
          "confidence": "read"
        },
        {
          "at": "6B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_11",
      "active": "none",
      "pins": [
        {
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_3",
      "active": "none",
      "pins": [
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE1",
      "active": "low",
      "printed": "MODE1~",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WDA",
      "active": "high",
      "pins": [
        {
          "at": "18C.11",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE0",
      "active": "low",
      "printed": "MODE0~",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE_ACTION",
      "active": "high",
      "pins": [
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE7",
      "active": "low",
      "printed": "MODE7~",
      "pins": [
        {
          "at": "4B.10",
          "confidence": "inferred"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WES",
      "active": "low",
      "printed": "WES~",
      "pins": [
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_8",
      "active": "none",
      "pins": [
        {
          "at": "4B.8",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE_ENABLED",
      "active": "low",
      "printed": "WRITE_ENABLED~",
      "pins": [
        {
          "at": "10B.8",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE_PROTECT_VIOLATION",
      "active": "low",
      "printed": "WRITE_PROTECT_VIOLATION~",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRIVE_FAIL",
      "active": "low",
      "printed": "DRIVE_FAIL~",
      "pins": [
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_3",
      "active": "none",
      "pins": [
        {
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_6",
      "active": "none",
      "pins": [
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE3",
      "active": "high",
      "pins": [
        {
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "18C.5",
          "confidence": "read"
        },
        {
          "at": "18A.6",
          "confidence": "read"
        },
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        },
        {
          "at": "16C.1",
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
          "at": "18A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WCD0",
      "active": "high",
      "pins": [
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WCD1",
      "active": "high",
      "pins": [
        {
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_1",
      "active": "none",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_2",
      "active": "none",
      "pins": [
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE3",
      "active": "low",
      "printed": "MODE3~",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "18C.9",
          "confidence": "read"
        },
        {
          "at": "18C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READL0",
      "active": "low",
      "printed": "READL0~",
      "pins": [
        {
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "14C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READL1",
      "active": "low",
      "printed": "READL1~",
      "pins": [
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "14C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_11",
      "active": "none",
      "pins": [
        {
          "at": "6A.11",
          "confidence": "read"
        },
        {
          "at": "8B.1",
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
      "name": "8B_3",
      "active": "none",
      "pins": [
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "8B.4",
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
          "at": "8B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_6",
      "active": "none",
      "pins": [
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEVEL",
      "active": "low",
      "printed": "LEVEL~",
      "pins": [
        {
          "at": "8B.8",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "2C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE4",
      "active": "high",
      "pins": [
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ_BIT",
      "active": "low",
      "printed": "READ_BIT~",
      "pins": [
        {
          "at": "10A.8",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRANS",
      "active": "high",
      "pins": [
        {
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "2B.10",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ_BIT_AVAIL",
      "active": "low",
      "printed": "READ_BIT_AVAIL~",
      "pins": [
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB3",
      "active": "high",
      "pins": [
        {
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "8C.3",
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
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "6C.11",
          "confidence": "read"
        },
        {
          "at": "R-VB3-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_14",
      "active": "none",
      "pins": [
        {
          "at": "12C.14",
          "confidence": "read"
        },
        {
          "at": "C-12C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_15",
      "active": "none",
      "pins": [
        {
          "at": "12C.15",
          "confidence": "read"
        },
        {
          "at": "C-12C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-12C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-12C-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-12C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-12C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE2",
      "active": "low",
      "printed": "MODE2~",
      "pins": [
        {
          "at": "P.46",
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
      "name": "LCK",
      "active": "high",
      "pins": [
        {
          "at": "18B.3",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SLT0",
      "active": "high",
      "pins": [
        {
          "at": "18C.3",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SLT1",
      "active": "high",
      "pins": [
        {
          "at": "18C.8",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WEN0",
      "active": "low",
      "printed": "WEN0~",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "R-16C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WEN1",
      "active": "low",
      "printed": "WEN1~",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CIP0",
      "active": "low",
      "printed": "CIP0~",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "16C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CIP1",
      "active": "low",
      "printed": "CIP1~",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "16C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BEOT0",
      "active": "high",
      "pins": [
        {
          "at": "16C.11",
          "confidence": "inferred"
        },
        {
          "at": "14C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BEOT1",
      "active": "high",
      "pins": [
        {
          "at": "16C.10",
          "confidence": "inferred"
        },
        {
          "at": "14C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SIDEA0",
      "active": "low",
      "printed": "SIDEA0~",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "16C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SIDEA1",
      "active": "low",
      "printed": "SIDEA1~",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "R-16C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_7",
      "active": "none",
      "pins": [
        {
          "at": "16C.7",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "6A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_9",
      "active": "none",
      "pins": [
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "14C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BOTS",
      "active": "low",
      "printed": "BOTS~",
      "pins": [
        {
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SIDEA",
      "active": "low",
      "printed": "SIDEA~",
      "pins": [
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB1",
      "active": "high",
      "pins": [
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "R-VB1-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REVERSE",
      "active": "high",
      "pins": [
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE5",
      "active": "low",
      "printed": "MODE5~",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "8A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_11",
      "active": "none",
      "pins": [
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RUN",
      "active": "low",
      "printed": "RUN~",
      "pins": [
        {
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "18A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE6",
      "active": "low",
      "printed": "MODE6~",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FST",
      "active": "high",
      "pins": [
        {
          "at": "18B.6",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MAN_REWIND",
      "active": "low",
      "printed": "MAN_REWIND~",
      "pins": [
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "R-10B-1.2",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_10",
      "active": "none",
      "pins": [
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "10A.1",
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
          "at": "18B.5",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_12",
      "active": "none",
      "pins": [
        {
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "18A.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REV",
      "active": "high",
      "pins": [
        {
          "at": "18A.10",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FWD",
      "active": "high",
      "pins": [
        {
          "at": "18A.13",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BET0",
      "active": "low",
      "printed": "BET0~",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        },
        {
          "at": "R-14C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-14C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BET1",
      "active": "low",
      "printed": "BET1~",
      "pins": [
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "14C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDA0",
      "active": "high",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "14C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDA1",
      "active": "high",
      "pins": [
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "14C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB4",
      "active": "high",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "R-VB4-1.2",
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
          "at": "4B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_12",
      "active": "none",
      "pins": [
        {
          "at": "2C.12",
          "confidence": "read"
        },
        {
          "at": "4B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_6",
      "active": "none",
      "pins": [
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "C-8C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_7",
      "active": "none",
      "pins": [
        {
          "at": "8C.7",
          "confidence": "read"
        },
        {
          "at": "C-8C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-8C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-8C-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-8C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-8C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HALF_MINUS",
      "active": "high",
      "pins": [
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "4B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_14",
      "active": "none",
      "pins": [
        {
          "at": "8C.14",
          "confidence": "read"
        },
        {
          "at": "C-8C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_15",
      "active": "none",
      "pins": [
        {
          "at": "8C.15",
          "confidence": "read"
        },
        {
          "at": "C-8C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-8C-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-8C-3_2",
      "active": "none",
      "pins": [
        {
          "at": "R-8C-3.2",
          "confidence": "read"
        },
        {
          "at": "R-8C-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "THREE_QUART",
      "active": "low",
      "printed": "THREE_QUART~",
      "pins": [
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "2B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_14",
      "active": "none",
      "pins": [
        {
          "at": "6C.14",
          "confidence": "read"
        },
        {
          "at": "C-6C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_15",
      "active": "none",
      "pins": [
        {
          "at": "6C.15",
          "confidence": "read"
        },
        {
          "at": "C-6C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-6C-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-6C-3_2",
      "active": "none",
      "pins": [
        {
          "at": "R-6C-3.2",
          "confidence": "read"
        },
        {
          "at": "R-6C-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FULL_PLUS",
      "active": "high",
      "pins": [
        {
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "2B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_6",
      "active": "none",
      "pins": [
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "2B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_3",
      "active": "none",
      "pins": [
        {
          "at": "2B.3",
          "confidence": "read"
        },
        {
          "at": "2B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_11",
      "active": "none",
      "pins": [
        {
          "at": "2B.11",
          "confidence": "read"
        },
        {
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "4C.12",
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
          "at": "4C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_11",
      "active": "none",
      "pins": [
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ_FAIL_DETECTED",
      "active": "high",
      "pins": [
        {
          "at": "4C.6",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_3",
      "active": "none",
      "pins": [
        {
          "at": "4C.3",
          "confidence": "read"
        },
        {
          "at": "4C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_8",
      "active": "none",
      "pins": [
        {
          "at": "4C.8",
          "confidence": "read"
        },
        {
          "at": "D-6C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_6",
      "active": "none",
      "pins": [
        {
          "at": "6C.6",
          "confidence": "read"
        },
        {
          "at": "D-6C-1.1",
          "confidence": "read"
        },
        {
          "at": "C-6C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_7",
      "active": "none",
      "pins": [
        {
          "at": "6C.7",
          "confidence": "read"
        },
        {
          "at": "C-6C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-6C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-6C-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-6C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-6C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ_FAIL",
      "active": "low",
      "printed": "READ_FAIL~",
      "pins": [
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1053",
    "partNumber": "322052",
    "title": "Drive Control Module",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "SMD drive control module.",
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
    "releaseDate": "01. Jan. 1981",
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1053-drive-control-module-files/sources/2A53-p67.png",
      "title": "2A53 DRIVE CONTROL MODULE (book page 67)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 67,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "DRIVE CONTROL MODULE",
      "source": 1,
      "sheetNumber": "2A53"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 3071,
      "y": 454,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.487
    },
    {
      "source": 1,
      "x": 2062,
      "y": 513,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 394,
      "y": 233,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0.407
    },
    {
      "source": 1,
      "x": 722,
      "y": 233,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 742,
      "y": 708,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.583
    },
    {
      "source": 1,
      "x": 1050,
      "y": 231,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2028,
      "y": 1621,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0.375
    },
    {
      "source": 1,
      "x": 1956,
      "y": 1319,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1330,
      "y": 835,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.346
    },
    {
      "source": 1,
      "x": 1329,
      "y": 1190,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 681,
      "y": 1108,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.367
    },
    {
      "source": 1,
      "x": 1614,
      "y": 457,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "6A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.322
    },
    {
      "source": 1,
      "x": 1764,
      "y": 573,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.336
    },
    {
      "source": 1,
      "x": 3249,
      "y": 558,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "6A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.36
    },
    {
      "source": 1,
      "x": 2561,
      "y": 1253,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.666
    },
    {
      "source": 1,
      "x": 2331,
      "y": 263,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.37
    },
    {
      "source": 1,
      "x": 327,
      "y": 797,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.708
    },
    {
      "source": 1,
      "x": 2439,
      "y": 1725,
      "width": 66,
      "height": 65,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.438
    },
    {
      "source": 1,
      "x": 1838,
      "y": 1102,
      "width": 65,
      "height": 63,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.525
    },
    {
      "source": 1,
      "x": 1839,
      "y": 894,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 1958,
      "y": 983,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "2B",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.462
    },
    {
      "source": 1,
      "x": 624,
      "y": 914,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "2A",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.487
    },
    {
      "source": 1,
      "x": 623,
      "y": 1284,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "2A",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.436
    },
    {
      "source": 1,
      "x": 2166,
      "y": 997,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "4C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 2165,
      "y": 1117,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "ref": "4C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.348
    },
    {
      "source": 1,
      "x": 1836,
      "y": 1229,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "4C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.473
    },
    {
      "source": 1,
      "x": 2077,
      "y": 1159,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.361
    },
    {
      "source": 1,
      "x": 2561,
      "y": 1371,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.335
    },
    {
      "source": 1,
      "x": 2768,
      "y": 1475,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.367
    },
    {
      "source": 1,
      "x": 2561,
      "y": 1490,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "8A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.41
    },
    {
      "source": 1,
      "x": 771,
      "y": 1299,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "8A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.487
    },
    {
      "source": 1,
      "x": 2508,
      "y": 722,
      "width": 45,
      "height": 62,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.388
    },
    {
      "source": 1,
      "x": 2507,
      "y": 901,
      "width": 49,
      "height": 61,
      "kind": "gate",
      "ref": "18C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.699
    },
    {
      "source": 1,
      "x": 773,
      "y": 1418,
      "width": 48,
      "height": 62,
      "kind": "gate",
      "ref": "18C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.71
    },
    {
      "source": 1,
      "x": 954,
      "y": 693,
      "width": 47,
      "height": 63,
      "kind": "gate",
      "ref": "18C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.49
    },
    {
      "source": 1,
      "x": 3130,
      "y": 1076,
      "width": 49,
      "height": 61,
      "kind": "gate",
      "ref": "18A",
      "gate": 1,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.564
    },
    {
      "source": 1,
      "x": 3131,
      "y": 958,
      "width": 46,
      "height": 62,
      "kind": "gate",
      "ref": "18A",
      "gate": 2,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.533
    },
    {
      "source": 1,
      "x": 951,
      "y": 1404,
      "width": 49,
      "height": 60,
      "kind": "gate",
      "ref": "18A",
      "gate": 3,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.636
    },
    {
      "source": 1,
      "x": 951,
      "y": 1316,
      "width": 50,
      "height": 59,
      "kind": "gate",
      "ref": "18A",
      "gate": 4,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.57
    },
    {
      "source": 1,
      "x": 2063,
      "y": 278,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.353
    },
    {
      "source": 1,
      "x": 1884,
      "y": 470,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.32
    },
    {
      "source": 1,
      "x": 1974,
      "y": 204,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "8B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.345
    },
    {
      "source": 1,
      "x": 1973,
      "y": 352,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "8B",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 534,
      "y": 1093,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "4B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 1569,
      "y": 1013,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "4B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.327
    },
    {
      "source": 1,
      "x": 325,
      "y": 1180,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "4B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.315
    },
    {
      "source": 1,
      "x": 1839,
      "y": 998,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.407
    },
    {
      "source": 1,
      "x": 595,
      "y": 709,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.322
    },
    {
      "source": 1,
      "x": 534,
      "y": 1004,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.312
    },
    {
      "source": 1,
      "x": 505,
      "y": 752,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 506,
      "y": 664,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.325
    },
    {
      "source": 1,
      "x": 2562,
      "y": 1608,
      "width": 48,
      "height": 62,
      "kind": "gate",
      "ref": "18B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.617
    },
    {
      "source": 1,
      "x": 2509,
      "y": 515,
      "width": 50,
      "height": 63,
      "kind": "gate",
      "ref": "18B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.654
    },
    {
      "source": 1,
      "x": 1764,
      "y": 337,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "10B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.398
    },
    {
      "source": 1,
      "x": 3010,
      "y": 940,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "10B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.541
    },
    {
      "source": 1,
      "x": 533,
      "y": 1176,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "ref": "10B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.587
    },
    {
      "source": 1,
      "x": 1614,
      "y": 337,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "10B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.611
    },
    {
      "source": 1,
      "x": 2268,
      "y": 1861,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "10B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 1615,
      "y": 219,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "10B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.666
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1337,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "14C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.448
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1574,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "14C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.499
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1221,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "14C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.484
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1457,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "14C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.492
    },
    {
      "source": 1,
      "x": 3249,
      "y": 643,
      "width": 36,
      "height": 69,
      "kind": "gate",
      "ref": "14C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 1188,
      "y": 1623,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1610,
      "y": 1622,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 67,
        "sheetNumber": "2A53",
        "revision": "1053",
        "title": "DRIVE CONTROL MODULE",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322052-1.jpg",
        "catalogueFile": "322052/322052-Component Side - PCB Version A.jpg",
        "side": "component",
        "version": "A",
        "caption": "Component side, PCB version A"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322052-2.jpg",
        "catalogueFile": "322052/322052-Solder Side - PCB Version A.jpg",
        "side": "solder",
        "version": "A",
        "caption": "Solder side, PCB version A"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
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
      "x": 3071,
      "y": 454,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "code": "16C",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.487,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written under the box",
      "found": {
        "x": 3068,
        "y": 446,
        "width": 107,
        "height": 312
      }
    },
    {
      "source": 1,
      "x": 2062,
      "y": 513,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "12C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74123, 123 written in the box",
      "found": {
        "x": 2065,
        "y": 493,
        "width": 90,
        "height": 243
      }
    },
    {
      "source": 1,
      "x": 394,
      "y": 233,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "code": "10C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74123, 123 written in the box",
      "found": {
        "x": 401,
        "y": 220,
        "width": 89,
        "height": 235
      }
    },
    {
      "source": 1,
      "x": 742,
      "y": 708,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "code": "6B",
      "type": "7474",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 746,
        "y": 700,
        "width": 94,
        "height": 204
      }
    },
    {
      "source": 1,
      "x": 2028,
      "y": 1621,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "6C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.375,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74123, 123 written in the box",
      "found": {
        "x": 2032,
        "y": 1624,
        "width": 85,
        "height": 204
      }
    },
    {
      "source": 1,
      "x": 1330,
      "y": 835,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "2C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74123, 123 written in the box",
      "found": {
        "x": 1340,
        "y": 818,
        "width": 75,
        "height": 215
      }
    },
    {
      "source": 1,
      "x": 681,
      "y": 1108,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 664,
        "y": 1063,
        "width": 60,
        "height": 101
      }
    },
    {
      "source": 1,
      "x": 2561,
      "y": 1253,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "10A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.666,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (= in the box); type from the parts list",
      "found": {
        "x": 2560,
        "y": 1244,
        "width": 63,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 1838,
      "y": 1102,
      "width": 65,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "2B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1837,
        "y": 1099,
        "width": 66,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 624,
      "y": 914,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.487,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 621,
        "y": 914,
        "width": 68,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1839,
      "y": 894,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "2B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1839,
        "y": 893,
        "width": 63,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2166,
      "y": 997,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2141,
        "y": 987,
        "width": 57,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2165,
      "y": 1117,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2144,
        "y": 1102,
        "width": 53,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 2561,
      "y": 1371,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.335,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2535,
        "y": 1359,
        "width": 54,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1614,
      "y": 457,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1598,
        "y": 429,
        "width": 57,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2508,
      "y": 722,
      "width": 45,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (2 pk 7437)",
      "found": {
        "x": 2492,
        "y": 692,
        "width": 54,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 3130,
      "y": 1076,
      "width": 49,
      "height": 61,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18A",
      "type": "7428",
      "readBy": "a person, 2026-12-24",
      "score": 0.564,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate with pointed output; type from the parts list (1 pk 7428)",
      "found": {
        "x": 3126,
        "y": 1072,
        "width": 54,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 623,
      "y": 1284,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.436,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 626,
        "y": 1282,
        "width": 56,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2768,
      "y": 1475,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2756,
        "y": 1444,
        "width": 47,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 2507,
      "y": 901,
      "width": 49,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.699,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (2 pk 7437)",
      "found": {
        "x": 2499,
        "y": 906,
        "width": 61,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 3131,
      "y": 958,
      "width": 46,
      "height": 62,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18A",
      "type": "7428",
      "readBy": "a person, 2026-12-24",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate with pointed output; type from the parts list (1 pk 7428)",
      "found": {
        "x": 3129,
        "y": 952,
        "width": 49,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2063,
      "y": 278,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2049,
        "y": 267,
        "width": 43,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 2126,
      "y": 1069,
      "width": 78,
      "height": 42,
      "kind": "gate",
      "gate": "buffer",
      "code": "11B",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the crossing wires between the two 4C gates, not a symbol"
    },
    {
      "source": 1,
      "x": 1958,
      "y": 983,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "2B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.462,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1965,
        "y": 978,
        "width": 51,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 534,
      "y": 1093,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 512,
        "y": 1082,
        "width": 51,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 773,
      "y": 1418,
      "width": 48,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.71,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (2 pk 7437)",
      "found": {
        "x": 764,
        "y": 1427,
        "width": 60,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1764,
      "y": 573,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1751,
        "y": 559,
        "width": 40,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 2331,
      "y": 263,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "10A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (= in the box); type from the parts list",
      "found": {
        "x": 2337,
        "y": 255,
        "width": 51,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1884,
      "y": 470,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1873,
        "y": 458,
        "width": 43,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 954,
      "y": 693,
      "width": 47,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.49,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (2 pk 7437)",
      "found": {
        "x": 950,
        "y": 702,
        "width": 56,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 595,
      "y": 709,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 583,
        "y": 682,
        "width": 48,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 534,
      "y": 1004,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 512,
        "y": 1000,
        "width": 51,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 951,
      "y": 1404,
      "width": 49,
      "height": 60,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18A",
      "type": "7428",
      "readBy": "a person, 2026-12-24",
      "score": 0.636,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate with pointed output; type from the parts list (1 pk 7428)",
      "found": {
        "x": 950,
        "y": 1403,
        "width": 48,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1569,
      "y": 1013,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1557,
        "y": 989,
        "width": 50,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 951,
      "y": 1316,
      "width": 50,
      "height": 59,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18A",
      "type": "7428",
      "readBy": "a person, 2026-12-24",
      "score": 0.57,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate with pointed output; type from the parts list (1 pk 7428)",
      "found": {
        "x": 950,
        "y": 1316,
        "width": 47,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 505,
      "y": 752,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 482,
        "y": 754,
        "width": 49,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 506,
      "y": 664,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 508,
        "y": 654,
        "width": 34,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 2562,
      "y": 1608,
      "width": 48,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.617,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (2 pk 7437)",
      "found": {
        "x": 2558,
        "y": 1619,
        "width": 49,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2509,
      "y": 515,
      "width": 50,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (2 pk 7437)",
      "found": {
        "x": 2506,
        "y": 524,
        "width": 47,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1836,
      "y": 1229,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1838,
        "y": 1238,
        "width": 39,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1764,
      "y": 337,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "10B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.398,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 10B stored as 7404 because 14C takes the cable signals",
      "found": {
        "x": 1766,
        "y": 335,
        "width": 35,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 3224,
      "y": 642,
      "width": 37,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "score": 0.362,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 3 beside inverter 14C, not a symbol"
    },
    {
      "source": 1,
      "x": 325,
      "y": 1180,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 320,
        "y": 1178,
        "width": 43,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2496,
      "y": 493,
      "width": 47,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "second box on a piece of gate 18B; the gate has its own box"
    },
    {
      "source": 1,
      "x": 3249,
      "y": 558,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 3241,
        "y": 542,
        "width": 41,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2561,
      "y": 1490,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2559,
        "y": 1492,
        "width": 38,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2553,
      "y": 1591,
      "width": 42,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "second box on a piece of gate 18B; the gate has its own box"
    },
    {
      "source": 1,
      "x": 3010,
      "y": 940,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "10B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.541,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 10B stored as 7404 because 14C takes the cable signals",
      "found": {
        "x": 3012,
        "y": 943,
        "width": 36,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 327,
      "y": 797,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "10A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.708,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (= in the box); type from the parts list",
      "found": {
        "x": 336,
        "y": 802,
        "width": 44,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1337,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 14C stored as 7414 because its inverters take the terminated cable signals",
      "found": {
        "x": 3218,
        "y": 1339,
        "width": 34,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1974,
      "y": 204,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.345,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1966,
        "y": 188,
        "width": 35,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 533,
      "y": 1176,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "10B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.587,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 10B stored as 7404 because 14C takes the cable signals",
      "found": {
        "x": 536,
        "y": 1182,
        "width": 36,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1574,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 14C stored as 7414 because its inverters take the terminated cable signals",
      "found": {
        "x": 3218,
        "y": 1576,
        "width": 33,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1614,
      "y": 337,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "10B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.611,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 10B stored as 7404 because 14C takes the cable signals",
      "found": {
        "x": 1618,
        "y": 341,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1839,
      "y": 998,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1839,
        "y": 1012,
        "width": 38,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2268,
      "y": 1861,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "10B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 10B stored as 7404 because 14C takes the cable signals",
      "found": {
        "x": 2271,
        "y": 1860,
        "width": 32,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1615,
      "y": 219,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "10B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.666,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 10B stored as 7404 because 14C takes the cable signals",
      "found": {
        "x": 1619,
        "y": 221,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1221,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.484,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 14C stored as 7414 because its inverters take the terminated cable signals",
      "found": {
        "x": 3219,
        "y": 1225,
        "width": 37,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1457,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.492,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 14C stored as 7414 because its inverters take the terminated cable signals",
      "found": {
        "x": 3218,
        "y": 1458,
        "width": 33,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2439,
      "y": 1725,
      "width": 66,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "10A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (= in the box); type from the parts list",
      "found": {
        "x": 2450,
        "y": 1733,
        "width": 43,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 771,
      "y": 1299,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.487,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 772,
        "y": 1303,
        "width": 34,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 3249,
      "y": 643,
      "width": 36,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 14C stored as 7414 because its inverters take the terminated cable signals",
      "found": {
        "x": 3252,
        "y": 654,
        "width": 35,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2077,
      "y": 1159,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2079,
        "y": 1164,
        "width": 30,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 722,
      "y": 233,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "code": "10C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 1329,
      "y": 1190,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "2C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 1956,
      "y": 1319,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "code": "6C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 1188,
      "y": 1623,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "code": "8C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 1610,
      "y": 1622,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "8C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 1050,
      "y": 231,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "code": "6B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 1973,
      "y": 352,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND gate; type from the parts list"
    }
  ]
}
