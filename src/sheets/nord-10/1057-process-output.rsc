{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 21,
    "modified": "2027-01-02T01:17:05Z"
  },
  "sheet": {
    "id": "2A57",
    "title": "PROCESS-OUTPUT",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 71
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Switches: eight switches are drawn, each from a ground symbol to the B input beside a BA line: 9B pins 6 (BA0), 4 (BA1), 2 (BA2), 10 (BA3), 12 (BA4), 14 (BA5) and 9A pins 4 (BA6), 6 (BA7). All eight are drawn open. The parts list prints \"1 brytere (8 stk.)\", one block of 8 switches. The drawing prints no position code, no lever numbers and no pin numbers for it, so which lever serves which line is NOT read: all 16 pins of S-9B-1 are on the open line, and the eight B-input lines are written without the switch. The name S-9B-1 is made here, not printed.\nsheet 1: 9A pin 10 (beside BA8): the line ends in a contact dot, then a gap with no lever, then a second contact dot to a ground symbol. Drawn as a fixed open place, not a switch. No part is written; 9A pin 10 has nothing else on it but the stub named below.\nsheet 1: 9A pin 12 (beside BA9): the two contact dots are joined by a straight line, to a ground symbol. Written as the link W-9A-1 (a name made here); its two pins carry no printed numbers and are on the inferred line.\nsheet 1: 1k pull-ups: a full 1k resistor to +5V is drawn only on the line of 9B pin 6. The lead of that resistor crosses the BA0 line (9B pin 5) with no dot: not joined. Each of the other nine B-input lines (9B pins 4, 2, 10, 12, 14 and 9A pins 4, 6, 10, 12) has a dot with a short stub upward at the same x and no resistor drawn. OPEN: whether each stub stands for a 1k pull-up of its own. No part is written for them.\nsheet 1: The parts list prints \"1 1k x 15\" among the 12 packs; the drawing shows three 1k resistors (at 9B pin 6, at the DEQL line of 9B pin 9 and 9A pin 9, at 5D pin 14), each with +5V printed at its far end, and gives no position for a pack. OPEN: whether the three (and the nine stubs) are that one pack. They are written as three single resistors.\nsheet 1: 9B pin 7 goes to a ground symbol. 9A pins 2, 15, 14 and 7 are joined on one wire (dots at 15, 14 and 7) to a ground symbol.\nsheet 1: DEQL: 9B pin 9 and 9A pin 9 are joined by one wire (dots at both), with the 1k to +5V at 9B pin 9 and the name DEQL with level digit 1 at a diamond.\nsheet 1: IDENT (circles 7 and 6) and GRANT (circles 9 and 8): each pair joined by one wire with the name on it, nothing else on the card. No level digit printed.\nsheet 1: 5D: pin 1 has the text GND, pin 15 (under the box) the name DEQL with level digit 0. Pins 12 and 11 are short stubs with nothing on them. Pin 14 has a 1k to +5V and nothing else.\nsheet 1: 3A pin 1 and 5A pin 1 are joined by one wire with a dot where the name HMCL (level digit 0) comes in; 5A pin 9 and 7A pin 9 the same with BDEQ (level digit 1). 3A pin 9, 7A pin 1, 3D pin 2 and 3D pin 3 each carry the name at the pin.\nsheet 1: 7A: pins 13 and 14 (inputs) and 12 and 15 (outputs) are short stubs with their numbers printed and nothing on them.\nsheet 1: 3D: no type in the box; 74123 from the parts list (\"1 74123\"), and the printed pins 1, 2, 3, 4, 13, 14, 15 fit one half of the catalogue file (1A, 1B, 1CLR, inverted 1Q, 1Q, 1Cext, 1Rext/Cext). Pin 1 has the text GND. Pin 4 is a short stub with a 0 inside the box. The text \"0,3 sec.\" stands beside the box.\nsheet 1: 3D timing parts: 33 uF from pin 14 to a dotted joint; from the joint a 33k to a bare bar, and the diode 1N4148 down to pin 15 (triangle pointing at pin 15: anode at the joint, cathode at pin 15). The capacitor is drawn with one plate as a thin hollow box (pin 14 side) and one as a line; no plus sign is printed. The bare bar at the far end of the 33k has no text; the same bar carries the text 5V at the optocouplers, so it is placed on +5V as inferred.\nsheet 1: Optocouplers: two are drawn in full, with the bit numbers 0 and 1 inside and the type MCA2-55 over the box; pins 1, 2, 5, 4, 6 are printed at both. Pin 1 has the text 5V at a bar, pin 2 comes from the 100 ohm RA, pin 5 goes to a dot with the zener D and on through RC to the circle with level digit 1, pin 4 goes to a dot with the other end of the zener, RB and the circle with level digit 0, pin 6 goes to RB. The zener is drawn with its bar at the pin 5 wire and its point at the pin 4 wire (cathode at pin 5, anode at pin 4). Pin 3 is not on the drawing.\nsheet 1: The drawing prints NO board position for the two optocouplers drawn in full. They are named MCA0 and MCA1 here after the bit number in the box. OPEN: their positions.\nsheet 1: The other 15 are two dashed boxes: \"8 x MCA2-55, RB, D\" with bit and position 2 18C, 4 18E, 6 15B, 8 15D, 10 12E, 12 12B, 14 12D, SET 9E, and \"7 x MCA2-55, RB, D\" with 3 18D, 5 15A, 7 15C, 9 15E, 11 12A, 13 12C, 15 9D. Per row the drawing shows: one wire in from an RA at the left edge, at the right edge one wire through a resistor to the odd circle (level digit 1) and one wire to the even circle (level digit 0). No pin numbers are printed in the boxes. The pins 1, 2, 4, 5, 6 of these 15, their RB and their zener are placed as in the two drawn in full and are on the inferred line. The wires of bits 1, 3, 5, 7, 9, 11, 13, 15 run across the left dashed box to the right one.\nsheet 1: RA is printed at the first resistor (after 3B pin 6) and at the last (after 7B pin 10); RC at the two optocouplers drawn in full. The others are the same symbol with no text. The parts list prints \"17 stk. MCA2-55, 17 100 ohm RA, 17 RC 1/2 W, 17 680 kohm RB, 17 zener-dioder D 55V, 1 1N4148\". RC has no value on the page: its type is written RC_1/2W. The names R-..-1 (RA), R-..-2 (RB), R-..-3 (RC) and D-..-1 (zener) are made here.\nsheet 1: D0 and D0~ (and so on to D15, SET) are the two ends of one isolated output: the name with level digit 1 at the odd circle (the pin 5 side, after RC), with level digit 0 at the even circle (the pin 4 side). They are two wires, not one signal and its inverse.\nsheet 1: Parts list, chips: \"3 pk 7406 (7416), 1 74123, 3 74174, 1 DM8098, 2 DM8160, 1 1k x 15, 1 brytere (8 stk.), 12 pk.\" The inverters 3B, 5B, 7B have no type at the symbols; 7406 is from the list, and the printed pin pairs 1>2, 3>4, 5>6, 9>8, 11>10, 13>12 fit the catalogue file. 7B has five inverters drawn (no 13>12).\nsheet 1: No supply pins of the TTL chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 3D.4 5D.11 5D.12 7A.12 7A.13 7A.14 7A.15\nOPEN, pins not settled from the drawing (left out of every net): S-9B-1.1 S-9B-1.10 S-9B-1.11 S-9B-1.12 S-9B-1.13 S-9B-1.14 S-9B-1.15 S-9B-1.16 S-9B-1.2 S-9B-1.3 S-9B-1.4 S-9B-1.5 S-9B-1.6 S-9B-1.7 S-9B-1.8 S-9B-1.9"
  },
  "parts": [
    {
      "ref": "5A",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "12E",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "15E",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "18E",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "7406",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "74123",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "7406",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "74174",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "7406",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "8160",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "9E",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-3D-1",
      "type": "C",
      "confidence": "read",
      "value": "33UF",
      "page": "1"
    },
    {
      "ref": "D-12A-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-12B-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-12C-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-12D-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-12E-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-15A-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-15B-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-15C-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-15D-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-15E-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-18C-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-18D-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-18E-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-3D-1",
      "type": "1N4148",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-9D-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-9E-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-MCA0-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-MCA1-1",
      "type": "55V_ZENER",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "MCA0",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "MCA1",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12A-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-12A-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-12A-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12B-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-12B-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-12B-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12C-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-12C-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-12C-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12D-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-12D-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-12D-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12E-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-12E-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-12E-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-15A-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-15A-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-15A-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-15B-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-15B-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-15B-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-15C-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-15C-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-15C-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-15D-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-15D-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-15D-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-15E-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-15E-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-15E-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18C-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-18C-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-18C-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18D-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-18D-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-18D-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18E-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-18E-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-18E-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-3D-1",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-5D-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-9B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-9B-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-9D-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-9D-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-9D-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-9E-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-9E-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-9E-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-MCA0-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-MCA0-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-MCA0-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-MCA1-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-MCA1-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-MCA1-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "S-9B-1",
      "type": "SW-DIP-8",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "W-9A-1",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "3B/6",
      "part": "3B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3B/4",
      "part": "3B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "3B/2",
      "part": "3B",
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
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3B/10",
      "part": "3B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "3B/12",
      "part": "3B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "5B/6",
      "part": "5B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5B/4",
      "part": "5B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5B/2",
      "part": "5B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "5B/8",
      "part": "5B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5B/10",
      "part": "5B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "5B/12",
      "part": "5B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "7B/6",
      "part": "7B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7B/4",
      "part": "7B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "7B/2",
      "part": "7B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "7B/8",
      "part": "7B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7B/10",
      "part": "7B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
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
          "at": "9B.5",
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
          "at": "9B.3",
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
          "at": "9B.1",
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
          "at": "9B.11",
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
          "at": "9B.13",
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
          "at": "9B.15",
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
          "at": "9A.3",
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
          "at": "9A.5",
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
          "at": "9A.11",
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
          "at": "9A.13",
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
          "at": "9A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_6",
      "active": "none",
      "pins": [
        {
          "at": "9B.6",
          "confidence": "read"
        },
        {
          "at": "R-9B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-9B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-9B-2.1",
          "confidence": "read"
        },
        {
          "at": "R-5D-1.1",
          "confidence": "read"
        },
        {
          "at": "R-3D-1.2",
          "confidence": "inferred"
        },
        {
          "at": "MCA0.1",
          "confidence": "read"
        },
        {
          "at": "MCA1.1",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "inferred"
        },
        {
          "at": "18D.1",
          "confidence": "inferred"
        },
        {
          "at": "18E.1",
          "confidence": "inferred"
        },
        {
          "at": "15A.1",
          "confidence": "inferred"
        },
        {
          "at": "15B.1",
          "confidence": "inferred"
        },
        {
          "at": "15C.1",
          "confidence": "inferred"
        },
        {
          "at": "15D.1",
          "confidence": "inferred"
        },
        {
          "at": "15E.1",
          "confidence": "inferred"
        },
        {
          "at": "12E.1",
          "confidence": "inferred"
        },
        {
          "at": "12A.1",
          "confidence": "inferred"
        },
        {
          "at": "12B.1",
          "confidence": "inferred"
        },
        {
          "at": "12C.1",
          "confidence": "inferred"
        },
        {
          "at": "12D.1",
          "confidence": "inferred"
        },
        {
          "at": "9D.1",
          "confidence": "inferred"
        },
        {
          "at": "9E.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "9B_4",
      "active": "none",
      "pins": [
        {
          "at": "9B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_2",
      "active": "none",
      "pins": [
        {
          "at": "9B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_10",
      "active": "none",
      "pins": [
        {
          "at": "9B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_12",
      "active": "none",
      "pins": [
        {
          "at": "9B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_14",
      "active": "none",
      "pins": [
        {
          "at": "9B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_4",
      "active": "none",
      "pins": [
        {
          "at": "9A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_6",
      "active": "none",
      "pins": [
        {
          "at": "9A.6",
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
          "at": "W-9A-1.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "W-9A-1.2",
          "confidence": "inferred"
        },
        {
          "at": "9B.7",
          "confidence": "read"
        },
        {
          "at": "9A.2",
          "confidence": "read"
        },
        {
          "at": "9A.15",
          "confidence": "read"
        },
        {
          "at": "9A.14",
          "confidence": "read"
        },
        {
          "at": "9A.7",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "3D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEQL",
      "active": "high",
      "pins": [
        {
          "at": "9B.9",
          "confidence": "read"
        },
        {
          "at": "9A.9",
          "confidence": "read"
        },
        {
          "at": "R-9B-2.2",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT",
      "active": "high",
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
      "name": "MCL",
      "active": "low",
      "printed": "MCL~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCL",
      "active": "high",
      "pins": [
        {
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HMCL",
      "active": "low",
      "printed": "HMCL~",
      "pins": [
        {
          "at": "5D.3",
          "confidence": "read"
        },
        {
          "at": "3A.1",
          "confidence": "read"
        },
        {
          "at": "5A.1",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        },
        {
          "at": "3D.3",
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
          "at": "5D.5",
          "confidence": "read"
        },
        {
          "at": "5D.6",
          "confidence": "read"
        },
        {
          "at": "5D.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BDEQ",
      "active": "high",
      "pins": [
        {
          "at": "5D.7",
          "confidence": "read"
        },
        {
          "at": "3A.9",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "7A.9",
          "confidence": "read"
        },
        {
          "at": "3D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_14",
      "active": "none",
      "pins": [
        {
          "at": "5D.14",
          "confidence": "read"
        },
        {
          "at": "R-5D-1.2",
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
          "at": "5D.13",
          "confidence": "read"
        },
        {
          "at": "P.23",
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
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "3A.3",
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
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "3A.4",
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
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "3A.6",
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
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "3A.14",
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
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "3A.13",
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
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "3A.11",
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
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "5A.3",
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
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "5A.4",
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
          "at": "5A.6",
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
          "at": "5A.14",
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
          "at": "5A.13",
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
          "at": "5A.11",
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
          "at": "7A.3",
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
          "at": "7A.4",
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
          "at": "7A.6",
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
          "at": "7A.11",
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
          "at": "3B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_5",
      "active": "none",
      "pins": [
        {
          "at": "3A.5",
          "confidence": "read"
        },
        {
          "at": "3B.3",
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
          "at": "3B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_15",
      "active": "none",
      "pins": [
        {
          "at": "3A.15",
          "confidence": "read"
        },
        {
          "at": "3B.9",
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
          "at": "3B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_10",
      "active": "none",
      "pins": [
        {
          "at": "3A.10",
          "confidence": "read"
        },
        {
          "at": "3B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_2",
      "active": "none",
      "pins": [
        {
          "at": "5A.2",
          "confidence": "read"
        },
        {
          "at": "5B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_5",
      "active": "none",
      "pins": [
        {
          "at": "5A.5",
          "confidence": "read"
        },
        {
          "at": "5B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_7",
      "active": "none",
      "pins": [
        {
          "at": "5A.7",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_15",
      "active": "none",
      "pins": [
        {
          "at": "5A.15",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_12",
      "active": "none",
      "pins": [
        {
          "at": "5A.12",
          "confidence": "read"
        },
        {
          "at": "5B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_10",
      "active": "none",
      "pins": [
        {
          "at": "5A.10",
          "confidence": "read"
        },
        {
          "at": "5B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_2",
      "active": "none",
      "pins": [
        {
          "at": "7A.2",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_5",
      "active": "none",
      "pins": [
        {
          "at": "7A.5",
          "confidence": "read"
        },
        {
          "at": "7B.3",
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
          "at": "7B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_10",
      "active": "none",
      "pins": [
        {
          "at": "7A.10",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3D_13",
      "active": "none",
      "pins": [
        {
          "at": "3D.13",
          "confidence": "read"
        },
        {
          "at": "7B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3D_14",
      "active": "none",
      "pins": [
        {
          "at": "3D.14",
          "confidence": "read"
        },
        {
          "at": "C-3D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-3D-1_2",
      "active": "none",
      "pins": [
        {
          "at": "C-3D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-3D-1.1",
          "confidence": "read"
        },
        {
          "at": "D-3D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3D_15",
      "active": "none",
      "pins": [
        {
          "at": "D-3D-1.2",
          "confidence": "read"
        },
        {
          "at": "3D.15",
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
          "at": "R-MCA0-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-MCA0-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-MCA0-1.2",
          "confidence": "read"
        },
        {
          "at": "MCA0.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCA0_5",
      "active": "none",
      "pins": [
        {
          "at": "MCA0.5",
          "confidence": "read"
        },
        {
          "at": "D-MCA0-1.2",
          "confidence": "read"
        },
        {
          "at": "R-MCA0-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D0",
      "active": "high",
      "pins": [
        {
          "at": "R-MCA0-3.2",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D0",
      "active": "low",
      "printed": "D0~",
      "pins": [
        {
          "at": "MCA0.4",
          "confidence": "read"
        },
        {
          "at": "D-MCA0-1.1",
          "confidence": "read"
        },
        {
          "at": "R-MCA0-2.2",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCA0_6",
      "active": "none",
      "pins": [
        {
          "at": "MCA0.6",
          "confidence": "read"
        },
        {
          "at": "R-MCA0-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_4",
      "active": "none",
      "pins": [
        {
          "at": "3B.4",
          "confidence": "read"
        },
        {
          "at": "R-MCA1-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-MCA1-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-MCA1-1.2",
          "confidence": "read"
        },
        {
          "at": "MCA1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCA1_5",
      "active": "none",
      "pins": [
        {
          "at": "MCA1.5",
          "confidence": "read"
        },
        {
          "at": "D-MCA1-1.2",
          "confidence": "read"
        },
        {
          "at": "R-MCA1-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D1",
      "active": "high",
      "pins": [
        {
          "at": "R-MCA1-3.2",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D1",
      "active": "low",
      "printed": "D1~",
      "pins": [
        {
          "at": "MCA1.4",
          "confidence": "read"
        },
        {
          "at": "D-MCA1-1.1",
          "confidence": "read"
        },
        {
          "at": "R-MCA1-2.2",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCA1_6",
      "active": "none",
      "pins": [
        {
          "at": "MCA1.6",
          "confidence": "read"
        },
        {
          "at": "R-MCA1-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_2",
      "active": "none",
      "pins": [
        {
          "at": "3B.2",
          "confidence": "read"
        },
        {
          "at": "R-18C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-18C-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-18C-1.2",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "18C_5",
      "active": "none",
      "pins": [
        {
          "at": "18C.5",
          "confidence": "inferred"
        },
        {
          "at": "D-18C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-18C-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D2",
      "active": "high",
      "pins": [
        {
          "at": "R-18C-3.2",
          "confidence": "read"
        },
        {
          "at": "P.89",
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
          "at": "18C.4",
          "confidence": "inferred"
        },
        {
          "at": "D-18C-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-18C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.88",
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
          "confidence": "inferred"
        },
        {
          "at": "R-18C-2.1",
          "confidence": "inferred"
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
          "at": "R-18D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-18D-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-18D-1.2",
          "confidence": "read"
        },
        {
          "at": "18D.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "18D_5",
      "active": "none",
      "pins": [
        {
          "at": "18D.5",
          "confidence": "inferred"
        },
        {
          "at": "D-18D-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-18D-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D3",
      "active": "high",
      "pins": [
        {
          "at": "R-18D-3.2",
          "confidence": "read"
        },
        {
          "at": "P.87",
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
          "at": "18D.4",
          "confidence": "inferred"
        },
        {
          "at": "D-18D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-18D-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.86",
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
          "at": "R-18D-2.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "3B_10",
      "active": "none",
      "pins": [
        {
          "at": "3B.10",
          "confidence": "read"
        },
        {
          "at": "R-18E-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-18E-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-18E-1.2",
          "confidence": "read"
        },
        {
          "at": "18E.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "18E_5",
      "active": "none",
      "pins": [
        {
          "at": "18E.5",
          "confidence": "inferred"
        },
        {
          "at": "D-18E-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-18E-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D4",
      "active": "high",
      "pins": [
        {
          "at": "R-18E-3.2",
          "confidence": "read"
        },
        {
          "at": "P.85",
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
          "at": "18E.4",
          "confidence": "inferred"
        },
        {
          "at": "D-18E-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-18E-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.84",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18E_6",
      "active": "none",
      "pins": [
        {
          "at": "18E.6",
          "confidence": "inferred"
        },
        {
          "at": "R-18E-2.1",
          "confidence": "inferred"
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
          "at": "R-15A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-15A-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-15A-1.2",
          "confidence": "read"
        },
        {
          "at": "15A.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "15A_5",
      "active": "none",
      "pins": [
        {
          "at": "15A.5",
          "confidence": "inferred"
        },
        {
          "at": "D-15A-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-15A-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D5",
      "active": "high",
      "pins": [
        {
          "at": "R-15A-3.2",
          "confidence": "read"
        },
        {
          "at": "P.83",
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
          "at": "15A.4",
          "confidence": "inferred"
        },
        {
          "at": "D-15A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-15A-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.82",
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
          "confidence": "inferred"
        },
        {
          "at": "R-15A-2.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "5B_6",
      "active": "none",
      "pins": [
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "R-15B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-15B-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-15B-1.2",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "15B_5",
      "active": "none",
      "pins": [
        {
          "at": "15B.5",
          "confidence": "inferred"
        },
        {
          "at": "D-15B-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-15B-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D6",
      "active": "high",
      "pins": [
        {
          "at": "R-15B-3.2",
          "confidence": "read"
        },
        {
          "at": "P.81",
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
          "at": "15B.4",
          "confidence": "inferred"
        },
        {
          "at": "D-15B-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-15B-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.80",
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
          "confidence": "inferred"
        },
        {
          "at": "R-15B-2.1",
          "confidence": "inferred"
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
          "at": "R-15C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-15C-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-15C-1.2",
          "confidence": "read"
        },
        {
          "at": "15C.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "15C_5",
      "active": "none",
      "pins": [
        {
          "at": "15C.5",
          "confidence": "inferred"
        },
        {
          "at": "D-15C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-15C-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D7",
      "active": "high",
      "pins": [
        {
          "at": "R-15C-3.2",
          "confidence": "read"
        },
        {
          "at": "P.79",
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
          "at": "15C.4",
          "confidence": "inferred"
        },
        {
          "at": "D-15C-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-15C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.78",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_6",
      "active": "none",
      "pins": [
        {
          "at": "15C.6",
          "confidence": "inferred"
        },
        {
          "at": "R-15C-2.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "5B_2",
      "active": "none",
      "pins": [
        {
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "R-15D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-15D-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-15D-1.2",
          "confidence": "read"
        },
        {
          "at": "15D.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "15D_5",
      "active": "none",
      "pins": [
        {
          "at": "15D.5",
          "confidence": "inferred"
        },
        {
          "at": "D-15D-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-15D-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D8",
      "active": "high",
      "pins": [
        {
          "at": "R-15D-3.2",
          "confidence": "read"
        },
        {
          "at": "P.77",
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
          "at": "15D.4",
          "confidence": "inferred"
        },
        {
          "at": "D-15D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-15D-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.76",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_6",
      "active": "none",
      "pins": [
        {
          "at": "15D.6",
          "confidence": "inferred"
        },
        {
          "at": "R-15D-2.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "5B_8",
      "active": "none",
      "pins": [
        {
          "at": "5B.8",
          "confidence": "read"
        },
        {
          "at": "R-15E-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-15E-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-15E-1.2",
          "confidence": "read"
        },
        {
          "at": "15E.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "15E_5",
      "active": "none",
      "pins": [
        {
          "at": "15E.5",
          "confidence": "inferred"
        },
        {
          "at": "D-15E-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-15E-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D9",
      "active": "high",
      "pins": [
        {
          "at": "R-15E-3.2",
          "confidence": "read"
        },
        {
          "at": "P.75",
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
          "at": "15E.4",
          "confidence": "inferred"
        },
        {
          "at": "D-15E-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-15E-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.74",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15E_6",
      "active": "none",
      "pins": [
        {
          "at": "15E.6",
          "confidence": "inferred"
        },
        {
          "at": "R-15E-2.1",
          "confidence": "inferred"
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
          "at": "R-12E-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-12E-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-12E-1.2",
          "confidence": "read"
        },
        {
          "at": "12E.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "12E_5",
      "active": "none",
      "pins": [
        {
          "at": "12E.5",
          "confidence": "inferred"
        },
        {
          "at": "D-12E-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-12E-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D10",
      "active": "high",
      "pins": [
        {
          "at": "R-12E-3.2",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D10",
      "active": "low",
      "printed": "D10~",
      "pins": [
        {
          "at": "12E.4",
          "confidence": "inferred"
        },
        {
          "at": "D-12E-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-12E-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.72",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12E_6",
      "active": "none",
      "pins": [
        {
          "at": "12E.6",
          "confidence": "inferred"
        },
        {
          "at": "R-12E-2.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "5B_12",
      "active": "none",
      "pins": [
        {
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "R-12A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-12A-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-12A-1.2",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "12A_5",
      "active": "none",
      "pins": [
        {
          "at": "12A.5",
          "confidence": "inferred"
        },
        {
          "at": "D-12A-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-12A-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D11",
      "active": "high",
      "pins": [
        {
          "at": "R-12A-3.2",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D11",
      "active": "low",
      "printed": "D11~",
      "pins": [
        {
          "at": "12A.4",
          "confidence": "inferred"
        },
        {
          "at": "D-12A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-12A-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.70",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_6",
      "active": "none",
      "pins": [
        {
          "at": "12A.6",
          "confidence": "inferred"
        },
        {
          "at": "R-12A-2.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "7B_6",
      "active": "none",
      "pins": [
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "R-12B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-12B-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-12B-1.2",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "12B_5",
      "active": "none",
      "pins": [
        {
          "at": "12B.5",
          "confidence": "inferred"
        },
        {
          "at": "D-12B-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-12B-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D12",
      "active": "high",
      "pins": [
        {
          "at": "R-12B-3.2",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D12",
      "active": "low",
      "printed": "D12~",
      "pins": [
        {
          "at": "12B.4",
          "confidence": "inferred"
        },
        {
          "at": "D-12B-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-12B-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.68",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_6",
      "active": "none",
      "pins": [
        {
          "at": "12B.6",
          "confidence": "inferred"
        },
        {
          "at": "R-12B-2.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "7B_4",
      "active": "none",
      "pins": [
        {
          "at": "7B.4",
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
          "at": "12C.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "12C_5",
      "active": "none",
      "pins": [
        {
          "at": "12C.5",
          "confidence": "inferred"
        },
        {
          "at": "D-12C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-12C-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D13",
      "active": "high",
      "pins": [
        {
          "at": "R-12C-3.2",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D13",
      "active": "low",
      "printed": "D13~",
      "pins": [
        {
          "at": "12C.4",
          "confidence": "inferred"
        },
        {
          "at": "D-12C-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-12C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.66",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_6",
      "active": "none",
      "pins": [
        {
          "at": "12C.6",
          "confidence": "inferred"
        },
        {
          "at": "R-12C-2.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "7B_2",
      "active": "none",
      "pins": [
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "R-12D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-12D-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-12D-1.2",
          "confidence": "read"
        },
        {
          "at": "12D.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "12D_5",
      "active": "none",
      "pins": [
        {
          "at": "12D.5",
          "confidence": "inferred"
        },
        {
          "at": "D-12D-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-12D-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D14",
      "active": "high",
      "pins": [
        {
          "at": "R-12D-3.2",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D14",
      "active": "low",
      "printed": "D14~",
      "pins": [
        {
          "at": "12D.4",
          "confidence": "inferred"
        },
        {
          "at": "D-12D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-12D-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.64",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_6",
      "active": "none",
      "pins": [
        {
          "at": "12D.6",
          "confidence": "inferred"
        },
        {
          "at": "R-12D-2.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "7B_8",
      "active": "none",
      "pins": [
        {
          "at": "7B.8",
          "confidence": "read"
        },
        {
          "at": "R-9D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-9D-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-9D-1.2",
          "confidence": "read"
        },
        {
          "at": "9D.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "9D_5",
      "active": "none",
      "pins": [
        {
          "at": "9D.5",
          "confidence": "inferred"
        },
        {
          "at": "D-9D-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-9D-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D15",
      "active": "high",
      "pins": [
        {
          "at": "R-9D-3.2",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D15",
      "active": "low",
      "printed": "D15~",
      "pins": [
        {
          "at": "9D.4",
          "confidence": "inferred"
        },
        {
          "at": "D-9D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-9D-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.62",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_6",
      "active": "none",
      "pins": [
        {
          "at": "9D.6",
          "confidence": "inferred"
        },
        {
          "at": "R-9D-2.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "7B_10",
      "active": "none",
      "pins": [
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "R-9E-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-9E-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-9E-1.2",
          "confidence": "read"
        },
        {
          "at": "9E.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "9E_5",
      "active": "none",
      "pins": [
        {
          "at": "9E.5",
          "confidence": "inferred"
        },
        {
          "at": "D-9E-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-9E-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET",
      "active": "high",
      "pins": [
        {
          "at": "R-9E-3.2",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET",
      "active": "low",
      "printed": "SET~",
      "pins": [
        {
          "at": "9E.4",
          "confidence": "inferred"
        },
        {
          "at": "D-9E-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-9E-2.2",
          "confidence": "inferred"
        },
        {
          "at": "P.60",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9E_6",
      "active": "none",
      "pins": [
        {
          "at": "9E.6",
          "confidence": "inferred"
        },
        {
          "at": "R-9E-2.1",
          "confidence": "inferred"
        }
      ]
    }
  ],
  "connectors": [
    {
      "ref": "P",
      "catalog": "nord10-io-card-backplane",
      "use": "the circled numbers: bus pins 6-55 and the card's own plug pins 60-93 (the 17 isolated outputs)"
    }
  ],
  "board": {
    "number": "1057",
    "partNumber": "322056",
    "title": "Process Output",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "16 bits process output. A lot of the MCA255 optocouplers are missing on the PCB version III. The pull up resistor packages have also been replaced. Not connected to any interrupt level. Upto three interface cards can be installed PROCESS OUTPUT",
    "printVersion": "III",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "I",
        "eco": "1"
      },
      {
        "print": "III",
        "eco": "0"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 148
      },
      "layers": 2
    },
    "switches": [
      {
        "text": "First device number (position C3), binary value (missing entries are illegal) InterfaceDEVNOSW8SW7SW6SW5SW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "MCA255",
        "description": "optocouplers x 17 pieces.",
        "url": "http://sintran.com/library/libother/extern/MCA230_to_MCA255.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1057-process-output-files/sources/2A57-p71.png",
      "title": "2A57 PROCESS-OUTPUT (book page 71)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 71,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "1057-process-output-files/photos/322056-component-side-I.jpg",
      "side": "component",
      "version": "I",
      "caption": "Component side, PCB version I",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read",
        "quote": "picture nd-322056-1.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2367,
          "y": 811,
          "width": 117,
          "height": 192,
          "code": "18?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "optocoupler, print worn - Claude, 2026-12-23"
        },
        {
          "x": 1598,
          "y": 822,
          "width": 103,
          "height": 189,
          "code": "12?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1985,
          "y": 822,
          "width": 108,
          "height": 189,
          "code": "15?",
          "print": "MCA255",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "optocoupler, print worn - Claude, 2026-12-23"
        },
        {
          "x": 700,
          "y": 990,
          "width": 100,
          "height": 331,
          "code": "5?",
          "print": "SN7406N 7349",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 962,
          "y": 995,
          "width": 97,
          "height": 326,
          "code": "7?",
          "print": "SN7406N 7410",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2370,
          "y": 1160,
          "width": 120,
          "height": 195,
          "code": "18?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 435,
          "y": 1000,
          "width": 110,
          "height": 325,
          "code": "3?",
          "print": "SN7406N 7410",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box was the lower half only - Claude, 2026-12-23"
        },
        {
          "x": 1595,
          "y": 1165,
          "width": 110,
          "height": 190,
          "code": "12?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1983,
          "y": 1165,
          "width": 108,
          "height": 189,
          "code": "15?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1988,
          "y": 1500,
          "width": 105,
          "height": 186,
          "code": "15?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 2370,
          "y": 1510,
          "width": 120,
          "height": 195,
          "code": "18?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1598,
          "y": 1511,
          "width": 111,
          "height": 186,
          "code": "12?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 697,
          "y": 1634,
          "width": 119,
          "height": 284,
          "code": "5?",
          "state": "rejected",
          "comment": "row of glass diodes, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 959,
          "y": 1784,
          "width": 108,
          "height": 125,
          "code": "7?",
          "state": "rejected",
          "comment": "row of glass diodes, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 2375,
          "y": 1855,
          "width": 115,
          "height": 190,
          "code": "18?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1975,
          "y": 1855,
          "width": 110,
          "height": 200,
          "code": "15?",
          "print": "MCA230 7345",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1213,
          "y": 1843,
          "width": 105,
          "height": 192,
          "code": "9?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1606,
          "y": 1851,
          "width": 105,
          "height": 195,
          "code": "12?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 695,
          "y": 2080,
          "width": 110,
          "height": 375,
          "code": "5?",
          "print": "DM8098N 414",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 440,
          "y": 2097,
          "width": 103,
          "height": 334,
          "code": "3?",
          "print": "SN74123N 7345",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2375,
          "y": 2195,
          "width": 115,
          "height": 195,
          "code": "18?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1598,
          "y": 2192,
          "width": 114,
          "height": 186,
          "code": "12?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1991,
          "y": 2192,
          "width": 114,
          "height": 195,
          "code": "15?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1216,
          "y": 2194,
          "width": 105,
          "height": 189,
          "code": "9?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 420,
          "y": 460,
          "width": 115,
          "height": 330,
          "print": "SN74174N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 690,
          "y": 460,
          "width": 110,
          "height": 330,
          "print": "SN74174N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 945,
          "y": 460,
          "width": 110,
          "height": 330,
          "print": "SN74174N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1205,
          "y": 435,
          "width": 105,
          "height": 370,
          "print": "DM8160N 312",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1210,
          "y": 995,
          "width": 105,
          "height": 365,
          "print": "DM8160N 312",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1057-process-output-files/photos/322056-solder-side-I.jpg",
      "side": "solder",
      "version": "I",
      "caption": "Solder side, PCB version I",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read",
        "quote": "picture nd-322056-2.jpg on the board's page"
      }
    },
    {
      "file": "1057-process-output-files/photos/322056-component-side-III.jpg",
      "side": "component",
      "version": "III",
      "caption": "Component side, PCB version III",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read",
        "quote": "picture nd-322056-3.jpg on the board's page"
      },
      "chips": [
        {
          "x": 665,
          "y": 430,
          "width": 110,
          "height": 325,
          "code": "6?",
          "print": "F 74174PC 7748 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1175,
          "y": 410,
          "width": 110,
          "height": 375,
          "code": "9?",
          "print": "DM8160N 7901",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1175,
          "y": 965,
          "width": 110,
          "height": 365,
          "code": "10?",
          "print": "DM8160N 7901",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 405,
          "y": 430,
          "width": 115,
          "height": 325,
          "code": "4?",
          "print": "F 74174PC 7748 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2334,
          "y": 590,
          "width": 131,
          "height": 192,
          "code": "18?",
          "state": "rejected",
          "comment": "bare board above an optocoupler, the chip is box 6 - Claude, 2026-12-23"
        },
        {
          "x": 2280,
          "y": 805,
          "width": 185,
          "height": 145,
          "code": "18?",
          "print": "MCA255 M7725H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 2219,
          "y": 1035,
          "width": 216,
          "height": 96,
          "code": "18?",
          "state": "rejected",
          "comment": "transistor and bare board, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 2167,
          "y": 1164,
          "width": 151,
          "height": 153,
          "code": "17?",
          "state": "rejected",
          "comment": "half-chip box, the same optocoupler as box 9 - Claude, 2026-12-23"
        },
        {
          "x": 2280,
          "y": 1145,
          "width": 190,
          "height": 145,
          "code": "18?",
          "print": "MCA255 M7724H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1900,
          "y": 805,
          "width": 175,
          "height": 145,
          "code": "15?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1530,
          "y": 805,
          "width": 160,
          "height": 145,
          "code": "12?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 410,
          "y": 965,
          "width": 110,
          "height": 320,
          "code": "3?",
          "print": "F 7406PC 7822 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 670,
          "y": 965,
          "width": 105,
          "height": 320,
          "code": "6?",
          "print": "F 7406PC INDONESIA",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "date code hidden - Claude, 2026-12-23"
        },
        {
          "x": 1900,
          "y": 1145,
          "width": 175,
          "height": 145,
          "code": "15?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1518,
          "y": 1142,
          "width": 184,
          "height": 140,
          "code": "12?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "optocoupler, print worn - Claude, 2026-12-23"
        },
        {
          "x": 2280,
          "y": 1500,
          "width": 190,
          "height": 145,
          "code": "18?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1900,
          "y": 1500,
          "width": 180,
          "height": 145,
          "code": "15?",
          "print": "MCA255 M7725H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 549,
          "y": 1494,
          "width": 112,
          "height": 216,
          "code": "4?",
          "state": "rejected",
          "comment": "bare board between a switch block and a resistor pack - Claude, 2026-12-23"
        },
        {
          "x": 777,
          "y": 1529,
          "width": 140,
          "height": 104,
          "code": "6?",
          "state": "rejected",
          "comment": "edge of a resistor pack, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 1520,
          "y": 1500,
          "width": 175,
          "height": 145,
          "code": "12?",
          "print": "MCA255 M7724H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1178,
          "y": 1488,
          "width": 98,
          "height": 252,
          "code": "9?",
          "state": "rejected",
          "comment": "bare board, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 1900,
          "y": 1840,
          "width": 180,
          "height": 150,
          "code": "15?",
          "print": "MCA255 M7725H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 2280,
          "y": 1840,
          "width": 190,
          "height": 150,
          "code": "18?",
          "print": "MCA255",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler, date code unclear - Claude, 2026-12-23"
        },
        {
          "x": 1524,
          "y": 1837,
          "width": 178,
          "height": 153,
          "code": "12?",
          "print": "MCA255 M7724H",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1140,
          "y": 1820,
          "width": 160,
          "height": 170,
          "code": "9?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler, print worn - Claude, 2026-12-23"
        },
        {
          "x": 655,
          "y": 2050,
          "width": 125,
          "height": 335,
          "code": "5?",
          "print": "SN74368AN F 7840",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 395,
          "y": 2050,
          "width": 125,
          "height": 335,
          "code": "3?",
          "print": "SN74123N UK 7823",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2280,
          "y": 2175,
          "width": 190,
          "height": 155,
          "code": "18?",
          "print": "MCA255",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler, date code unclear - Claude, 2026-12-23"
        },
        {
          "x": 1140,
          "y": 2170,
          "width": 160,
          "height": 170,
          "code": "9?",
          "print": "MCA255 M7725H",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler, print worn - Claude, 2026-12-23"
        },
        {
          "x": 1900,
          "y": 2175,
          "width": 180,
          "height": 155,
          "code": "15?",
          "print": "MCA255 M7724H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1521,
          "y": 2178,
          "width": 178,
          "height": 156,
          "code": "12?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 920,
          "y": 430,
          "width": 110,
          "height": 325,
          "print": "F 74174PC 7748 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 920,
          "y": 965,
          "width": 110,
          "height": 320,
          "print": "F 7406PC 7822 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1057-process-output-files/photos/322056-solder-side-III.jpg",
      "side": "solder",
      "version": "III",
      "caption": "Solder side, PCB version III",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read",
        "quote": "picture nd-322056-4.jpg on the board's page"
      }
    },
    {
      "file": "1057-process-output-files/photos/322056-component-side-III-defect.jpg",
      "side": "component",
      "version": "III",
      "variant": "defect",
      "caption": "Component side, PCB version III, defect",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read",
        "quote": "picture nd-322056-5.jpg on the board's page"
      },
      "chips": [
        {
          "x": 103,
          "y": 663,
          "width": 148,
          "height": 436,
          "code": "1?",
          "state": "rejected",
          "comment": "capacitor and board edge, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 97,
          "y": 1130,
          "width": 243,
          "height": 431,
          "code": "1?",
          "state": "rejected",
          "comment": "board edge and pins, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 97,
          "y": 1970,
          "width": 243,
          "height": 268,
          "code": "1?",
          "state": "rejected",
          "comment": "resistor pack and board edge, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 467,
          "y": 288,
          "width": 442,
          "height": 1287,
          "code": "5?",
          "state": "rejected",
          "comment": "one box over several chips - Claude, 2026-12-23"
        },
        {
          "x": 909,
          "y": 288,
          "width": 218,
          "height": 1111,
          "code": "7?",
          "state": "rejected",
          "comment": "one box over several chips - Claude, 2026-12-23"
        },
        {
          "x": 909,
          "y": 1399,
          "width": 218,
          "height": 179,
          "code": "7?",
          "state": "rejected",
          "comment": "bare board and pins, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 1128,
          "y": 473,
          "width": 1500,
          "height": 1377,
          "code": "14?",
          "state": "rejected",
          "comment": "one box over half the board - Claude, 2026-12-23"
        },
        {
          "x": 341,
          "y": 1922,
          "width": 221,
          "height": 201,
          "code": "3?",
          "state": "rejected",
          "comment": "switch block, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 1130,
          "y": 1894,
          "width": 151,
          "height": 229,
          "code": "9?",
          "state": "rejected",
          "comment": "empty socket, no chip in it - Claude, 2026-12-23"
        },
        {
          "x": 1530,
          "y": 1905,
          "width": 175,
          "height": 145,
          "code": "12?",
          "print": "MCA255 M7725H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 2295,
          "y": 1905,
          "width": 190,
          "height": 145,
          "code": "17?",
          "print": "MCA255 M7724H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box covered an empty socket too - Claude, 2026-12-23"
        },
        {
          "x": 385,
          "y": 2135,
          "width": 115,
          "height": 330,
          "code": "3?",
          "print": "SN74123N F 7836",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 645,
          "y": 2125,
          "width": 130,
          "height": 330,
          "code": "5?",
          "print": "SN74368AN G7836",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "date code faint - Claude, 2026-12-23"
        },
        {
          "x": 1530,
          "y": 2250,
          "width": 175,
          "height": 160,
          "code": "12?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1910,
          "y": 2250,
          "width": 185,
          "height": 160,
          "code": "16?",
          "print": "MCA255 M7725H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box spanned two optocouplers - Claude, 2026-12-23"
        },
        {
          "x": 395,
          "y": 475,
          "width": 110,
          "height": 330,
          "print": "SN74174N F7818",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 655,
          "y": 475,
          "width": 110,
          "height": 330,
          "print": "SN74174N F7818",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 915,
          "y": 480,
          "width": 110,
          "height": 325,
          "print": "SN74174N F7818",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1175,
          "y": 460,
          "width": 110,
          "height": 380,
          "print": "DM8160N 837",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, print faint - Claude, 2026-12-23"
        },
        {
          "x": 395,
          "y": 1020,
          "width": 110,
          "height": 325,
          "print": "no print visible",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, blank top - Claude, 2026-12-23"
        },
        {
          "x": 660,
          "y": 1020,
          "width": 110,
          "height": 330,
          "print": "no print visible",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, blank top - Claude, 2026-12-23"
        },
        {
          "x": 920,
          "y": 1025,
          "width": 105,
          "height": 325,
          "print": "F 7406PC 7322 INDONESIA",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, print faint - Claude, 2026-12-23"
        },
        {
          "x": 1175,
          "y": 1025,
          "width": 110,
          "height": 370,
          "print": "DM8160N 837",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1140,
          "y": 2265,
          "width": 170,
          "height": 140,
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 2295,
          "y": 1565,
          "width": 190,
          "height": 140,
          "print": "MCA255 M7724H",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 2300,
          "y": 2250,
          "width": 190,
          "height": 160,
          "print": "MCA255 M7724H",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, optocoupler - Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1057-process-output-files/photos/322056-solder-side-III-defect.jpg",
      "side": "solder",
      "version": "III",
      "variant": "defect",
      "caption": "Solder side, PCB version III, defect",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read",
        "quote": "picture nd-322056-6.jpg on the board's page"
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "PROCESS-OUTPUT",
      "source": 1,
      "sheetNumber": "2A57"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1042,
      "y": 783,
      "width": 91,
      "height": 342,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.948
    },
    {
      "source": 1,
      "x": 500,
      "y": 927,
      "width": 93,
      "height": 524,
      "kind": "chip",
      "ref": "9A",
      "by": "tool",
      "score": 0.431
    },
    {
      "source": 1,
      "x": 1043,
      "y": 304,
      "width": 84,
      "height": 349,
      "kind": "chip",
      "ref": "3A",
      "by": "tool",
      "score": 0.926
    },
    {
      "source": 1,
      "x": 510,
      "y": 1667,
      "width": 49,
      "height": 353,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0.774
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 71,
        "sheetNumber": "2A57",
        "revision": "1057/III",
        "title": "PROCESS-OUTPUT",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-1.jpg",
        "catalogueFile": "322056/322056-Component Side - PCB Version I.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-2.jpg",
        "catalogueFile": "322056/322056-Solder Side - PCB Version I.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-3.jpg",
        "catalogueFile": "322056/322056-Component Side - PCB Version III.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-4.jpg",
        "catalogueFile": "322056/322056-Solder Side - PCB Version III.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-5.jpg",
        "catalogueFile": "322056/322056-Component Side - PCB Version III defect.jpg",
        "side": "component",
        "version": "III",
        "variant": "defect",
        "caption": "Component side, PCB version III, defect"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-6.jpg",
        "catalogueFile": "322056/322056-Solder Side - PCB Version III defect.jpg",
        "side": "solder",
        "version": "III",
        "variant": "defect",
        "caption": "Solder side, PCB version III, defect"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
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
        "text": "No interrupt: 1057 PROCESS-OUTPUT: the IDENT chain (pin 7 -> 6) and GRANT chain (pin 9 -> 8) are wired straight through, so the card takes no part in interrupts (proven from the drawing, p71; catalogue agrees).",
        "source": "NORD-10 drawings book or ND-06.012.01, as the text says",
        "confidence": "proven"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 1042,
      "y": 783,
      "width": 91,
      "height": 342,
      "kind": "chip",
      "code": "5A",
      "type": "74174",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.948,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1042,
        "y": 715,
        "width": 88,
        "height": 494
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 500,
      "y": 927,
      "width": 93,
      "height": 524,
      "kind": "chip",
      "code": "9A",
      "type": "8160",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 500,
        "y": 1033,
        "width": 91,
        "height": 458
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 501,
      "y": 292,
      "width": 91,
      "height": 445,
      "kind": "chip",
      "code": "9B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1048,
      "y": 1256,
      "width": 82,
      "height": 339,
      "kind": "chip",
      "code": "7A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.939,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1039,
        "y": 1224,
        "width": 94,
        "height": 404
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1043,
      "y": 304,
      "width": 84,
      "height": 349,
      "kind": "chip",
      "code": "3A",
      "type": "74174",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.926,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1043,
        "y": 269,
        "width": 85,
        "height": 443
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 510,
      "y": 1667,
      "width": 49,
      "height": 353,
      "kind": "chip",
      "code": "5D",
      "type": "8098",
      "readBy": "a person, 2026-12-10",
      "score": 0.774,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 499,
        "y": 1697,
        "width": 69,
        "height": 283
      }
    },
    {
      "source": 1,
      "x": 500,
      "y": 1721,
      "width": 67,
      "height": 57,
      "kind": "gate",
      "gate": "buffer",
      "code": "5D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.522,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1302,
      "y": 1532,
      "width": 57,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.467,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1302,
        "y": 1532,
        "width": 57,
        "height": 61
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1210,
      "y": 1352,
      "width": 50,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.406,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1212,
      "y": 888,
      "width": 51,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1207,
      "y": 527,
      "width": 55,
      "height": 74,
      "kind": "gate",
      "gate": "and",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.432,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1207,
        "y": 527,
        "width": 55,
        "height": 62
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1212,
      "y": 762,
      "width": 52,
      "height": 73,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1212,
        "y": 762,
        "width": 53,
        "height": 63
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1210,
      "y": 1000,
      "width": 49,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.39,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1303,
      "y": 1299,
      "width": 54,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.409,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1303,
        "y": 1299,
        "width": 53,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1298,
      "y": 351,
      "width": 57,
      "height": 72,
      "kind": "gate",
      "gate": "and",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.421,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1298,
        "y": 351,
        "width": 57,
        "height": 54
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1302,
      "y": 1416,
      "width": 57,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.429,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1302,
        "y": 1416,
        "width": 57,
        "height": 52
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1303,
      "y": 590,
      "width": 51,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.482,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1303,
        "y": 590,
        "width": 53,
        "height": 54
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1305,
      "y": 946,
      "width": 49,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.43,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1305,
        "y": 946,
        "width": 50,
        "height": 55
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1218,
      "y": 297,
      "width": 49,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.461,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1218,
        "y": 297,
        "width": 47,
        "height": 58
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1212,
      "y": 416,
      "width": 50,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1212,
        "y": 416,
        "width": 45,
        "height": 59
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1303,
      "y": 1066,
      "width": 52,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1303,
        "y": 1066,
        "width": 47,
        "height": 55
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1304,
      "y": 476,
      "width": 49,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.463,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1304,
        "y": 476,
        "width": 45,
        "height": 52
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1215,
      "y": 1242,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.68,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1217,
        "y": 1249,
        "width": 42,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1304,
      "y": 828,
      "width": 50,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.422,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1306,
        "y": 838,
        "width": 40,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    }
  ]
}
