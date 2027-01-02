{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:17:20Z"
  },
  "sheet": {
    "id": "4A07",
    "title": "DISC SEQUENCE",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 121
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 4 pk 7400, 3 pk 7402, 4 pk 7404, 1 pk 7413, 1 pk 7430, 1 pk 7451, 3 pk 7474, 1 pk 7485, 1 pk 7486, 2 pk 74123, 1 pk 74157, 2 pk 74161, 1 pk 74164, 2 pk 74165, 2 pk 75154, 1 pk 75450, 1 pk DM8097, TOTALT 31 pk. The 31 chip positions read on the page add up to exactly this list.\nsheet 1: Types NOT printed at the symbol, taken from the parts list by the kind of symbol and checked against the catalogue pinout with the drawn pin numbers: plain two-input boxes 3D, 5A, 1B, 8D = 7400; two-input boxes with a cross 1C, 16C, 11D = 7402 (2,3>1 5,6>4 8,9>10 11,12>13); boxes with a triangle half 7B, 19D, 11C, 3C = 7404; the two four-input boxes 19C drawn with the top line run on to the right and the bottom line to the left = 7413; eight-input box 2A = 7430; box cut in two input pairs with the crossed box on its right 5C = 7451 (2,3 and 4,5 to 6); boxes with an equals-like mark 8C = 7486; one-shot boxes 16D and 5D (pins 14,15 / 6,7 with a capacitor or resistor) = 74123; flip-flop boxes 13D and 1D = 7474 (the list has 3; 13C has 7474 printed in both its boxes).\nsheet 1: 14B has 8097 printed in the box; the parts list prints DM8097. 15A and 17A are six triangles with 75154 printed once under the group. 19A is a dashed frame with the text 1/2 75450.\nsheet 1: The names printed at circles 6-55 are this card's own (PH1-PH8, DA0-DA15, CL, READ GATE ...), not the I/O bus names of the catalogue file nord10-io-card-backplane, so no connector line is written: the pins are P.<n> of a connector not known yet. No supply pin of the plug is drawn. Circles 80, 82, 84, 86, 88, 90, 92, 94 go to ground symbols.\nsheet 1: None of these parts has a name printed on the drawing. Each is named after the chip box it stands at. R-11D-1 (printed \"1k x 3\", to VB) and R-11D-2 (1k from +5V to circle 5) stand at no chip, under 13D and 5C; 11D is the nearest gate box. The seven lamps and their 330 ohm resistors stand in two columns right of 5D and 17B, at no chip; each lamp has a number 1-7 printed beside it and that number is used as the running number (L-17B-5 is the lamp printed 5, R-17B-5 its resistor).\nsheet 1: Resistor pin 1 = the supply-bar end, pin 2 = the signal end (R-19C-1: pin 1 = the capacitor end, pin 2 = the 19C pin 6 end). Capacitor pins: C-19C-1 pin 1 = the oscillator line, pin 2 = ground; C-16D-1 pin 1 = 16D pin 14, pin 2 = 16D pin 15; C-16D-2 pin 1 = 16D pin 6, pin 2 = 16D pin 7; C-13A-1 pin 1 = the 13A pin 6 line, pin 2 = ground. Lamp pin 1 = the resistor end, pin 2 = the circle end. No pin numbers and no polarity are printed for them.\nsheet 1: R-11D-1 is drawn as ONE resistor with the text \"1k x 3\" from a supply bar to the diamond VB. OPEN: whether that means three 1k resistors side by side on one VB line or three VB lines of their own. One part is written.\nsheet 1: K-19A-1 is the relay drawn as a dashed frame under 19A with the text MRRQ1BR below it (the sixth letter could be B or 8) and \"500 ohm\" with an arrow to its coil. The pin numbers 5, 1, 3, 7 are printed at the frame: 5 and 1 are the two ends of the contact (drawn open), 3 and 7 the two ends of the coil. It has no position code; the name K-19A-1 is made here after the box it stands under. There is no catalogue file for it.\nsheet 1: Supply bars: the far ends of R-16D-1 (22k), R-16D-2 (47k), R-5D-1 (15k), R-5D-2 (18k), R-19A-2 (100 ohm), R-19A-3 (120 ohm), R-11D-1 (1k x 3) and the seven 330 ohm lamp resistors are bare bars with no text. The same bar has +5V printed over it at R-19A-1 (3,9k) and at R-11D-2 (1k to circle 5) on this page, so the bare ones are placed on +5V as inferred.\nsheet 1: 8C is the exclusive-OR (7486), written kind other because the format has no exclusive-OR kind. 15A and 17A are line receivers drawn as triangles (75154), written kind other. 5C: pins 5 and 4 are one input pair, 2 and 3 the other.\nsheet 1: Oscillator: 19C pins 1, 2 and 4 are on one vertical wire (dots at 1 and 2, corner at 4) that goes up to a dot where the 2,2 uF capacitor (other end on a ground symbol) and the 390 ohm resistor meet; the other end of the 390 ohm goes down to a dot on the wire from 19C pin 6 to 19D pin 1. The text \"1,2 ms ~800 Hz\" stands above it.\nsheet 1: TEST (level digit 1): circle 23, with a dot to 3C pin 9 and 16C pin 9 and a diamond TEST; the name is printed again at 19C pin 5, 1C pin 6 and 5C pin 5.\nsheet 1: 16D first half: pins 14 and 15 with 100 pF between them and 22k from pin 15 to a supply bar; inputs pin 1 (the SCP~ wire, dot) and pin 2 (VB), pin 3 VB; output marked 0 = pin 4 = SC~, output marked 1 = pin 13 = SC. Second half: pins 6 and 7 with 100 pF and 47k; inputs pin 9 (the SCP~ wire, dot) and pin 10 (VB), pin 11 VB; output marked 1 = pin 5 = EXT. SECT; the output marked 0 has no wire and no number (pin 12 is not on the page).\nsheet 1: Circle 32 is printed SECT with level digit 0; it is on the wire of 16D pin 4 (dot), which carries the diamond SC with level digit 0. The net has the name SC~ that the rest of the page uses.\nsheet 1: VB is the name on the diamond below R-11D-1 (1k x 3 from a supply bar): a high level through 1k. Every VB end on the page is joined by that name.\nsheet 1: 14B: pins 1 and 15 are drawn under the box, joined, with a dot on the wire from circle 35.\nsheet 1: 19B: pins 3, 4, 5, 6 are on one vertical wire to a ground symbol. Pin 9 is on the wire from 19D pin 4 (dot) that carries the diamond S23 with level digit 0. Pins 7 and 10 are joined under the box and go to VB.\nsheet 1: 1D: outputs marked 0 (pin 8, TSC4~) and 1 (pin 9, TSC4). The name TSC4 with level digit 0 is printed at pin 12 (the D input) and at 16C pin 11: joined with pin 8 by name.\nsheet 1: 13A pins 2, 3, 4 are three wires on top of the box, each with its number at its left. The wire from 8C pin 11 comes straight down into pin 3. A short wire across the top joins pin 2 (corner) and pin 4 (dot) and runs on to a ground symbol; it crosses the pin 3 wire with no dot: not joined.\nsheet 1: 13A pin 6: the wire goes down to a dot, right to a second dot (3300 pF down to a ground symbol) and on to 5D pin 10, and from the first dot down and right to 3D pin 9.\nsheet 1: 5D second half: 18k from pin 7 to a supply bar; no capacitor and no pin 6 are drawn. Inputs pin 10 (the 13A pin 6 wire) and pin 9 (EXT. SECT), pin 11 VB; output marked by its place only, pin 5.\nsheet 1: LCW~: circle 54 to 13C pin 11, with a dot from which a wire goes up to 13C pin 3. That wire crosses the MDB9 wire (circle 75 to pin 2) with no dot: not joined.\nsheet 1: 8A pin 10 goes to a ground symbol drawn on its side. PH2~ at 10A pin 15 is by name (printed PH2 with level digit 0 under the box).\nsheet 1: 8A pin 1 and 10A pin 1 are one vertical wire with a dot where the PH1E~ name wire meets it; 8A pin 2 and 10A pin 2 are a second vertical wire with a dot where the wire from circle 21 (CL~) ends. The CL~ wire crosses the pin 1 wire with no dot: not joined. 8A pin 9 goes round to 10A pin 10.\nsheet 1: Diamonds without text on DA0-DA4, DA8-DA15, CL~, READ GATE~, B15 and PH1-PH7 only mark that the signal is used elsewhere on the page.\nsheet 1: Circle 27 SB8~ has the text (ADDRESS MISMATCH); circle 25 SB5~ has the text (PROTECT VIOLATION).\nsheet 1: 10B: only pins 1, 9, 2, 7, 10 and 15 are drawn.\nsheet 1: 4B pin 8: the wire from 1C pin 1 enters the left side of the 4B box near its bottom with no pin number printed at the box. Every other signal pin of the 74164 is printed on the page (1, 2, 9, 3, 4, 5, 6, 10, 11, 12, 13); the clock pin 8 is the only one left, so the wire is put on pin 8 as inferred.\nsheet 1: EG (level digit 1): diamond on the wire of 8D pin 8 to 1B pin 13; printed again at 1B pin 10. B15 (circle 29, level digit 1) goes to 1B pin 1 with a dot down to 1B pin 5; printed again at 5A pin 2.\nsheet 1: 19A (half of the 75450): the gate has pin 1 (3,9k to +5V) and pin 2 (MARG~ from 13D pin 6); its output pin 3 is joined by a wire drawn outside the frame to pin 4, the base of the transistor; the collector pin 5 goes to a dot (100 ohm up to a supply bar), a second dot and circle 85; from the second dot a wire goes down to pin 1 of the relay. Pin 6 (emitter) goes to circle 84 with a dot to the ground symbol under pin 7.\nsheet 1: 19A_5 is printed MARG with level digit 0 at circle 85. It is the output of 19A pin 5 and is NOT the same wire as MARG~ inside the card (13D pin 6 to 19A pin 2). It is named after its driver so that the two do not merge by name.\nsheet 1: The wire from the circle 85 line down to relay pin 1 crosses the circle 84 wire with no dot: not joined.\nsheet 1: Relay K-19A-1: pin 5 (one end of the contact) goes to a ground symbol, pin 1 (the other end) to the 19A_5 wire; pin 3 (coil) to circle 81 MI~ with a dot from which 120 ohm goes up to a supply bar; pin 7 (coil) to a ground symbol. Circle 80 goes to a ground symbol of its own.\nsheet 1: Circle 81 is printed MI (letter I) with level digit 0; circle 7 is printed M1 (digit 1) with level digit 0. They are different wires and are kept apart as printed.\nsheet 1: 5D first half: 15k from pin 15 to a supply bar; no capacitor and no pin 14 are drawn. Inputs pin 1 (SCP~) and pin 2 (VB), pin 3 VB; output pin 4.\nsheet 1: The third triangle (circle 91 USB4~, pins 5 and 12) has \"7A\" printed in it, not 17A. The pins 5 and 12 are the one receiver of 17A that the other three triangles marked 17A (7>10, 6>11, 4>13) do not use, 15A uses its own 5>12, and the parts list has two 75154 only: the triangle is written as 17A, its two pins as inferred.\nsheet 1: Circle 33 is printed SB14 with level digit 1; it is on the wire of 5A pin 11 (dot), which carries the diamond ON CYLINDER with level digit 1. The net has the driver's name. Circle 22 is printed \"ON CYL.\" with level digit 0 and is the input 5A pin 13: kept as its own name ON CYL~. Circle 12 has no name of its own; it is on the wire of 7B pin 8 (dot), diamond ON CYLINDER with level digit 0.\nsheet 1: Circle 5 has two names printed, SEL1 and SEL2, both with level digit 1, on one wire with 1k to +5V (printed). The net is written SEL1.\nsheet 1: Lamps (circle with a cross), each from a 330 ohm resistor on a supply bar to a circle: lamp 5 to circle 69 \"OP. IND.\", lamp 6 to 71 \"ERROR IND.\", lamp 7 to 79 \"FORMAT ON\", lamp 2 to 59 \"READ IND.\", lamp 1 to 57 \"WRITE IND.\", lamp 3 to 65 \"PARITY IND.\", lamp 4 to 67 \"COMP. IND\". Only COMP. IND has a level digit (0); the others end in a full stop or nothing and are written with no level mark.\nsheet 1: Toggle switch: under lamp 7 the wire of circle 79 (dot) goes down to a switch drawn with three contacts numbered 1, 2, 3 and the text \"(Toggle switch on card)\". Contact 1 is the circle 79 wire, contact 2 goes to a ground symbol, contact 3 has no wire; the lever is drawn from 2 towards 3. No type and no position are printed, so no part is written for it; the board catalogue lists one switch on this card.\nsheet 1: No supply pins of the chips are drawn on this page; none are written."
  },
  "parts": [
    {
      "ref": "10A",
      "type": "74165",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "74165",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "74164",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "7485",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19B",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "7451",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "75154",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "7413",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "75154",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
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
      "ref": "19A",
      "type": "75450",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "C-13A-1",
      "type": "C",
      "confidence": "read",
      "value": "3300PF",
      "page": "1"
    },
    {
      "ref": "C-16D-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-16D-2",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-19C-1",
      "type": "C",
      "confidence": "read",
      "value": "2.2UF",
      "page": "1"
    },
    {
      "ref": "K-19A-1",
      "type": "MRRQ1BR",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-17B-1",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-17B-2",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-17B-3",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-17B-4",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-17B-5",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-17B-6",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-17B-7",
      "type": "LAMP",
      "confidence": "read",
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
      "ref": "R-11D-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-16D-1",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    },
    {
      "ref": "R-16D-2",
      "type": "R",
      "confidence": "read",
      "value": "47KOHM",
      "page": "1"
    },
    {
      "ref": "R-17B-1",
      "type": "R",
      "confidence": "read",
      "value": "330OHM",
      "page": "1"
    },
    {
      "ref": "R-17B-2",
      "type": "R",
      "confidence": "read",
      "value": "330OHM",
      "page": "1"
    },
    {
      "ref": "R-17B-3",
      "type": "R",
      "confidence": "read",
      "value": "330OHM",
      "page": "1"
    },
    {
      "ref": "R-17B-4",
      "type": "R",
      "confidence": "read",
      "value": "330OHM",
      "page": "1"
    },
    {
      "ref": "R-17B-5",
      "type": "R",
      "confidence": "read",
      "value": "330OHM",
      "page": "1"
    },
    {
      "ref": "R-17B-6",
      "type": "R",
      "confidence": "read",
      "value": "330OHM",
      "page": "1"
    },
    {
      "ref": "R-17B-7",
      "type": "R",
      "confidence": "read",
      "value": "330OHM",
      "page": "1"
    },
    {
      "ref": "R-19A-1",
      "type": "R",
      "confidence": "read",
      "value": "3.9KOHM",
      "page": "1"
    },
    {
      "ref": "R-19A-2",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-19A-3",
      "type": "R",
      "confidence": "read",
      "value": "120OHM",
      "page": "1"
    },
    {
      "ref": "R-19C-1",
      "type": "R",
      "confidence": "read",
      "value": "390OHM",
      "page": "1"
    },
    {
      "ref": "R-5D-1",
      "type": "R",
      "confidence": "read",
      "value": "15KOHM",
      "page": "1"
    },
    {
      "ref": "R-5D-2",
      "type": "R",
      "confidence": "read",
      "value": "18KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "19C/6",
      "part": "19C",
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
      "id": "19C/8",
      "part": "19C",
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
      "id": "19D/2",
      "part": "19D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "19D/4",
      "part": "19D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "19D/12",
      "part": "19D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "16C/4",
      "part": "16C",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "16C/10",
      "part": "16C",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "16C/13",
      "part": "16C",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "16C/1",
      "part": "16C",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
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
      "id": "1C/4",
      "part": "1C",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "1C/13",
      "part": "1C",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "1C/1",
      "part": "1C",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "11D/13",
      "part": "11D",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "11D/10",
      "part": "11D",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "11D/1",
      "part": "11D",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "11D/4",
      "part": "11D",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "8C/11",
      "part": "8C",
      "kind": "other",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8C/3",
      "part": "8C",
      "kind": "other",
      "inputs": [
        2,
        1
      ],
      "output": 3,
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
      "id": "7B/12",
      "part": "7B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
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
      "id": "8D/3",
      "part": "8D",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8D/6",
      "part": "8D",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8D/8",
      "part": "8D",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8D/11",
      "part": "8D",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "1B/11",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "1B/3",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1B/6",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1B/8",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5A/6",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5A/3",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "5A/8",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5A/11",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "2A/8",
      "part": "2A",
      "kind": "nand",
      "inputs": [
        4,
        11,
        1,
        2,
        3,
        5,
        12,
        6
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3D/3",
      "part": "3D",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "3D/8",
      "part": "3D",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3D/11",
      "part": "3D",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "3D/6",
      "part": "3D",
      "kind": "nand",
      "inputs": [
        5,
        4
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
      "id": "11C/10",
      "part": "11C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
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
    },
    {
      "id": "5C/6",
      "part": "5C",
      "kind": "and-or-invert",
      "inputs": [
        5,
        4,
        2,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17A/10",
      "part": "17A",
      "kind": "other",
      "inputs": [
        7
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "17A/11",
      "part": "17A",
      "kind": "other",
      "inputs": [
        6
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "17A/12",
      "part": "17A",
      "kind": "other",
      "inputs": [
        5
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "17A/13",
      "part": "17A",
      "kind": "other",
      "inputs": [
        4
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "15A/12",
      "part": "15A",
      "kind": "other",
      "inputs": [
        5
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "15A/13",
      "part": "15A",
      "kind": "other",
      "inputs": [
        4
      ],
      "output": 13,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "19C_1",
      "active": "none",
      "pins": [
        {
          "at": "19C.1",
          "confidence": "read"
        },
        {
          "at": "19C.2",
          "confidence": "read"
        },
        {
          "at": "19C.4",
          "confidence": "read"
        },
        {
          "at": "C-19C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-19C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "C-19C-1.2",
          "confidence": "read"
        },
        {
          "at": "19B.3",
          "confidence": "read"
        },
        {
          "at": "19B.4",
          "confidence": "read"
        },
        {
          "at": "19B.5",
          "confidence": "read"
        },
        {
          "at": "19B.6",
          "confidence": "read"
        },
        {
          "at": "13A.2",
          "confidence": "read"
        },
        {
          "at": "13A.4",
          "confidence": "read"
        },
        {
          "at": "C-13A-1.2",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "19A.6",
          "confidence": "read"
        },
        {
          "at": "19A.7",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "K-19A-1.5",
          "confidence": "read"
        },
        {
          "at": "K-19A-1.7",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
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
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "17B.15",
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
          "at": "R-19C-1.2",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "3C.9",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "19C.5",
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
      "name": "TEST",
      "active": "low",
      "printed": "TEST~",
      "pins": [
        {
          "at": "3C.8",
          "confidence": "read"
        },
        {
          "at": "5C.2",
          "confidence": "read"
        },
        {
          "at": "17B.1",
          "confidence": "read"
        },
        {
          "at": "5A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_2",
      "active": "none",
      "pins": [
        {
          "at": "19D.2",
          "confidence": "read"
        },
        {
          "at": "16C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SECTOR CLOCK",
      "active": "low",
      "printed": "SECTOR CLOCK~",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "16C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_10",
      "active": "none",
      "pins": [
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "16C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SCP",
      "active": "low",
      "printed": "SCP~",
      "pins": [
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "16D.1",
          "confidence": "read"
        },
        {
          "at": "16D.9",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB",
      "active": "high",
      "pins": [
        {
          "at": "16D.2",
          "confidence": "read"
        },
        {
          "at": "16D.3",
          "confidence": "read"
        },
        {
          "at": "16D.10",
          "confidence": "read"
        },
        {
          "at": "16D.11",
          "confidence": "read"
        },
        {
          "at": "19B.7",
          "confidence": "read"
        },
        {
          "at": "19B.10",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        },
        {
          "at": "5D.11",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "13C.4",
          "confidence": "read"
        },
        {
          "at": "13C.13",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        },
        {
          "at": "13D.1",
          "confidence": "read"
        },
        {
          "at": "13D.4",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "13D.10",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        },
        {
          "at": "5D.3",
          "confidence": "read"
        },
        {
          "at": "R-11D-1.2",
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
          "at": "C-16D-1.1",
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
          "at": "C-16D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-16D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-16D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-16D-2.1",
          "confidence": "inferred"
        },
        {
          "at": "R-5D-2.1",
          "confidence": "inferred"
        },
        {
          "at": "R-19A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-19A-2.1",
          "confidence": "inferred"
        },
        {
          "at": "R-19A-3.1",
          "confidence": "inferred"
        },
        {
          "at": "R-5D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-11D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-11D-2.1",
          "confidence": "read"
        },
        {
          "at": "R-17B-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-17B-2.1",
          "confidence": "inferred"
        },
        {
          "at": "R-17B-3.1",
          "confidence": "inferred"
        },
        {
          "at": "R-17B-4.1",
          "confidence": "inferred"
        },
        {
          "at": "R-17B-5.1",
          "confidence": "inferred"
        },
        {
          "at": "R-17B-6.1",
          "confidence": "inferred"
        },
        {
          "at": "R-17B-7.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "SC",
      "active": "low",
      "printed": "SC~",
      "pins": [
        {
          "at": "16D.4",
          "confidence": "read"
        },
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "19B.2",
          "confidence": "read"
        },
        {
          "at": "11D.12",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "13D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC",
      "active": "high",
      "pins": [
        {
          "at": "16D.13",
          "confidence": "read"
        },
        {
          "at": "1C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_6",
      "active": "none",
      "pins": [
        {
          "at": "16D.6",
          "confidence": "read"
        },
        {
          "at": "C-16D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_7",
      "active": "none",
      "pins": [
        {
          "at": "16D.7",
          "confidence": "read"
        },
        {
          "at": "C-16D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-16D-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EXT. SECT",
      "active": "high",
      "pins": [
        {
          "at": "16D.5",
          "confidence": "read"
        },
        {
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC0",
      "active": "high",
      "pins": [
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "13A.10",
          "confidence": "read"
        },
        {
          "at": "17B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC1",
      "active": "high",
      "pins": [
        {
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "13A.12",
          "confidence": "read"
        },
        {
          "at": "17B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC2",
      "active": "high",
      "pins": [
        {
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "13A.14",
          "confidence": "read"
        },
        {
          "at": "17B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC3",
      "active": "high",
      "pins": [
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        },
        {
          "at": "17B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC4",
      "active": "high",
      "pins": [
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "11C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB0",
      "active": "high",
      "pins": [
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB1",
      "active": "high",
      "pins": [
        {
          "at": "14B.7",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB2",
      "active": "high",
      "pins": [
        {
          "at": "14B.9",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB3",
      "active": "high",
      "pins": [
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB4",
      "active": "high",
      "pins": [
        {
          "at": "14B.11",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RSECT",
      "active": "low",
      "printed": "RSECT~",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "14B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IND",
      "active": "low",
      "printed": "IND~",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "1C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_4",
      "active": "none",
      "pins": [
        {
          "at": "1C.4",
          "confidence": "read"
        },
        {
          "at": "3C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CI",
      "active": "low",
      "printed": "CI~",
      "pins": [
        {
          "at": "3C.6",
          "confidence": "read"
        },
        {
          "at": "19B.1",
          "confidence": "read"
        },
        {
          "at": "1D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TSC0",
      "active": "high",
      "pins": [
        {
          "at": "19B.14",
          "confidence": "read"
        },
        {
          "at": "19C.9",
          "confidence": "read"
        },
        {
          "at": "17B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TSC1",
      "active": "high",
      "pins": [
        {
          "at": "19B.13",
          "confidence": "read"
        },
        {
          "at": "19C.10",
          "confidence": "read"
        },
        {
          "at": "17B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TSC2",
      "active": "high",
      "pins": [
        {
          "at": "19B.12",
          "confidence": "read"
        },
        {
          "at": "19C.12",
          "confidence": "read"
        },
        {
          "at": "17B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TSC3",
      "active": "high",
      "pins": [
        {
          "at": "19B.11",
          "confidence": "read"
        },
        {
          "at": "19D.13",
          "confidence": "read"
        },
        {
          "at": "17B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_12",
      "active": "none",
      "pins": [
        {
          "at": "19D.12",
          "confidence": "read"
        },
        {
          "at": "19C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SS",
      "active": "low",
      "printed": "SS~",
      "pins": [
        {
          "at": "19C.8",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TSC4",
      "active": "low",
      "printed": "TSC4~",
      "pins": [
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "1D.8",
          "confidence": "read"
        },
        {
          "at": "1D.12",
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
          "at": "19D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S23",
      "active": "low",
      "printed": "S23~",
      "pins": [
        {
          "at": "19D.4",
          "confidence": "read"
        },
        {
          "at": "19B.9",
          "confidence": "read"
        },
        {
          "at": "11D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SCC",
      "active": "high",
      "pins": [
        {
          "at": "19B.15",
          "confidence": "read"
        },
        {
          "at": "11D.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_13",
      "active": "none",
      "pins": [
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "11D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_10",
      "active": "none",
      "pins": [
        {
          "at": "11D.10",
          "confidence": "read"
        },
        {
          "at": "1D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TSC4",
      "active": "high",
      "pins": [
        {
          "at": "1D.9",
          "confidence": "read"
        },
        {
          "at": "5C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA4",
      "active": "high",
      "pins": [
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "8A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC4",
      "active": "low",
      "printed": "SC4~",
      "pins": [
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "5C.6",
          "confidence": "read"
        },
        {
          "at": "11C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_11",
      "active": "none",
      "pins": [
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "13A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA0",
      "active": "high",
      "pins": [
        {
          "at": "13A.9",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "8A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA1",
      "active": "high",
      "pins": [
        {
          "at": "13A.11",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "8A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA2",
      "active": "high",
      "pins": [
        {
          "at": "13A.13",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA3",
      "active": "high",
      "pins": [
        {
          "at": "13A.15",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "8A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_6",
      "active": "none",
      "pins": [
        {
          "at": "13A.6",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        },
        {
          "at": "C-13A-1.1",
          "confidence": "read"
        },
        {
          "at": "3D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_7",
      "active": "none",
      "pins": [
        {
          "at": "5D.7",
          "confidence": "read"
        },
        {
          "at": "R-5D-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_5",
      "active": "none",
      "pins": [
        {
          "at": "5D.5",
          "confidence": "read"
        },
        {
          "at": "3D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ON CYLINDER",
      "active": "high",
      "pins": [
        {
          "at": "3D.13",
          "confidence": "read"
        },
        {
          "at": "10B.7",
          "confidence": "read"
        },
        {
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EQUAL",
      "active": "low",
      "printed": "EQUAL~",
      "pins": [
        {
          "at": "3D.11",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ GATE",
      "active": "low",
      "printed": "READ GATE~",
      "pins": [
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "8D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ON CYLINDER",
      "active": "low",
      "printed": "ON CYLINDER~",
      "pins": [
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "7B.8",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_1",
      "active": "none",
      "pins": [
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "3D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "COMPA",
      "active": "low",
      "printed": "COMPA~",
      "pins": [
        {
          "at": "3D.8",
          "confidence": "read"
        },
        {
          "at": "11D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LCW",
      "active": "low",
      "printed": "LCW~",
      "pins": [
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "13C.11",
          "confidence": "read"
        },
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "13D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB9",
      "active": "high",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB9",
      "active": "high",
      "pins": [
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB10",
      "active": "high",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB10",
      "active": "high",
      "pins": [
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH2",
      "active": "high",
      "pins": [
        {
          "at": "3C.13",
          "confidence": "read"
        },
        {
          "at": "8D.12",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH2",
      "active": "low",
      "printed": "PH2~",
      "pins": [
        {
          "at": "3C.12",
          "confidence": "read"
        },
        {
          "at": "8A.15",
          "confidence": "read"
        },
        {
          "at": "10A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA5",
      "active": "high",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA6",
      "active": "high",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA7",
      "active": "high",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "8A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH1E",
      "active": "low",
      "printed": "PH1E~",
      "pins": [
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "2A.11",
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
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "11D.3",
          "confidence": "read"
        },
        {
          "at": "1C.12",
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
          "at": "10A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA8",
      "active": "high",
      "pins": [
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA9",
      "active": "high",
      "pins": [
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA10",
      "active": "high",
      "pins": [
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA11",
      "active": "high",
      "pins": [
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "10A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA12",
      "active": "high",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA13",
      "active": "high",
      "pins": [
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA14",
      "active": "high",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA15",
      "active": "high",
      "pins": [
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "10A.6",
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
          "at": "8C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRD",
      "active": "high",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_3",
      "active": "none",
      "pins": [
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "11D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_1",
      "active": "none",
      "pins": [
        {
          "at": "11D.1",
          "confidence": "read"
        },
        {
          "at": "8D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLA",
      "active": "low",
      "printed": "CLA~",
      "pins": [
        {
          "at": "8D.11",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "11C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB7",
      "active": "high",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "13D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MARG",
      "active": "low",
      "printed": "MARG~",
      "pins": [
        {
          "at": "13D.6",
          "confidence": "read"
        },
        {
          "at": "19A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "E15",
      "active": "high",
      "pins": [
        {
          "at": "10B.15",
          "confidence": "read"
        },
        {
          "at": "13D.12",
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
          "at": "13D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_8",
      "active": "none",
      "pins": [
        {
          "at": "13D.8",
          "confidence": "read"
        },
        {
          "at": "3D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH3",
      "active": "high",
      "pins": [
        {
          "at": "11C.11",
          "confidence": "read"
        },
        {
          "at": "1B.4",
          "confidence": "read"
        },
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_10",
      "active": "none",
      "pins": [
        {
          "at": "11C.10",
          "confidence": "read"
        },
        {
          "at": "11D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_4",
      "active": "none",
      "pins": [
        {
          "at": "11D.4",
          "confidence": "read"
        },
        {
          "at": "3D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB8",
      "active": "low",
      "printed": "SB8~",
      "pins": [
        {
          "at": "3D.3",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B215",
      "active": "low",
      "printed": "B215~",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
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
          "at": "8D.1",
          "confidence": "read"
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
          "at": "8D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ONES CATCH",
      "active": "low",
      "printed": "ONES CATCH~",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "7B.3",
          "confidence": "read"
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
          "at": "8D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_3",
      "active": "none",
      "pins": [
        {
          "at": "8D.3",
          "confidence": "read"
        },
        {
          "at": "8D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_6",
      "active": "none",
      "pins": [
        {
          "at": "8D.6",
          "confidence": "read"
        },
        {
          "at": "8D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EG",
      "active": "high",
      "pins": [
        {
          "at": "8D.8",
          "confidence": "read"
        },
        {
          "at": "1B.13",
          "confidence": "read"
        },
        {
          "at": "1B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH1",
      "active": "high",
      "pins": [
        {
          "at": "1B.12",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B15",
      "active": "high",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        },
        {
          "at": "1B.5",
          "confidence": "read"
        },
        {
          "at": "5A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH4",
      "active": "high",
      "pins": [
        {
          "at": "1B.9",
          "confidence": "read"
        },
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "P.13",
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
          "at": "2A.1",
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
          "at": "2A.2",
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
          "at": "2A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B2047",
      "active": "low",
      "printed": "B2047~",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "7B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_12",
      "active": "none",
      "pins": [
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "5A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH5",
      "active": "high",
      "pins": [
        {
          "at": "5A.5",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_6",
      "active": "none",
      "pins": [
        {
          "at": "5A.6",
          "confidence": "read"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH6",
      "active": "high",
      "pins": [
        {
          "at": "5A.1",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_3",
      "active": "none",
      "pins": [
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B1",
      "active": "low",
      "printed": "B1~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "7B.11",
          "confidence": "read"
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
          "at": "5A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH7",
      "active": "high",
      "pins": [
        {
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_8",
      "active": "none",
      "pins": [
        {
          "at": "5A.8",
          "confidence": "read"
        },
        {
          "at": "2A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_8",
      "active": "none",
      "pins": [
        {
          "at": "2A.8",
          "confidence": "read"
        },
        {
          "at": "3C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLBC",
      "active": "low",
      "printed": "CLBC~",
      "pins": [
        {
          "at": "3C.4",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "1C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_13",
      "active": "none",
      "pins": [
        {
          "at": "1C.13",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_1",
      "active": "none",
      "pins": [
        {
          "at": "1C.1",
          "confidence": "read"
        },
        {
          "at": "4B.8",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "CLP",
      "active": "low",
      "printed": "CLP~",
      "pins": [
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH8",
      "active": "high",
      "pins": [
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "USB16",
      "active": "high",
      "pins": [
        {
          "at": "5C.3",
          "confidence": "read"
        },
        {
          "at": "15A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_1",
      "active": "none",
      "pins": [
        {
          "at": "19A.1",
          "confidence": "read"
        },
        {
          "at": "R-19A-1.2",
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
          "at": "19A.4",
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
          "at": "R-19A-2.2",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "K-19A-1.1",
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
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "R-19A-3.2",
          "confidence": "read"
        },
        {
          "at": "K-19A-1.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_15",
      "active": "none",
      "pins": [
        {
          "at": "5D.15",
          "confidence": "read"
        },
        {
          "at": "R-5D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "USB1",
      "active": "low",
      "printed": "USB1~",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "17A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "USB1",
      "active": "high",
      "pins": [
        {
          "at": "17A.10",
          "confidence": "read"
        },
        {
          "at": "17B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "USB2",
      "active": "low",
      "printed": "USB2~",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "17A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "USB2",
      "active": "high",
      "pins": [
        {
          "at": "17A.11",
          "confidence": "read"
        },
        {
          "at": "17B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "USB4",
      "active": "low",
      "printed": "USB4~",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "17A.5",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "USB4",
      "active": "high",
      "pins": [
        {
          "at": "17A.12",
          "confidence": "inferred"
        },
        {
          "at": "17B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "USB8",
      "active": "low",
      "printed": "USB8~",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "17A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "USB8",
      "active": "high",
      "pins": [
        {
          "at": "17A.13",
          "confidence": "read"
        },
        {
          "at": "17B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "USB16",
      "active": "low",
      "printed": "USB16~",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "15A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WPED",
      "active": "low",
      "printed": "WPED~",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WPED",
      "active": "high",
      "pins": [
        {
          "at": "15A.13",
          "confidence": "read"
        },
        {
          "at": "3D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ON CYL",
      "active": "low",
      "printed": "ON CYL~",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "5A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M1",
      "active": "low",
      "printed": "M1~",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "3C.1",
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
          "at": "3D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB5",
      "active": "low",
      "printed": "SB5~",
      "pins": [
        {
          "at": "3D.6",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEL1",
      "active": "high",
      "pins": [
        {
          "at": "R-11D-2.2",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L-17B-5_1",
      "active": "none",
      "pins": [
        {
          "at": "R-17B-5.2",
          "confidence": "read"
        },
        {
          "at": "L-17B-5.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OP.IND",
      "active": "high",
      "pins": [
        {
          "at": "L-17B-5.2",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L-17B-6_1",
      "active": "none",
      "pins": [
        {
          "at": "R-17B-6.2",
          "confidence": "read"
        },
        {
          "at": "L-17B-6.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERROR IND",
      "active": "high",
      "pins": [
        {
          "at": "L-17B-6.2",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L-17B-7_1",
      "active": "none",
      "pins": [
        {
          "at": "R-17B-7.2",
          "confidence": "read"
        },
        {
          "at": "L-17B-7.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FORMAT ON",
      "active": "high",
      "pins": [
        {
          "at": "L-17B-7.2",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L-17B-2_1",
      "active": "none",
      "pins": [
        {
          "at": "R-17B-2.2",
          "confidence": "read"
        },
        {
          "at": "L-17B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ IND",
      "active": "high",
      "pins": [
        {
          "at": "L-17B-2.2",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L-17B-1_1",
      "active": "none",
      "pins": [
        {
          "at": "R-17B-1.2",
          "confidence": "read"
        },
        {
          "at": "L-17B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE IND",
      "active": "high",
      "pins": [
        {
          "at": "L-17B-1.2",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L-17B-3_1",
      "active": "none",
      "pins": [
        {
          "at": "R-17B-3.2",
          "confidence": "read"
        },
        {
          "at": "L-17B-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PARITY IND",
      "active": "high",
      "pins": [
        {
          "at": "L-17B-3.2",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L-17B-4_1",
      "active": "none",
      "pins": [
        {
          "at": "R-17B-4.2",
          "confidence": "read"
        },
        {
          "at": "L-17B-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "COMP IND",
      "active": "low",
      "printed": "COMP IND~",
      "pins": [
        {
          "at": "L-17B-4.2",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1107",
    "partNumber": "322333",
    "title": "Disc Sequence",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Disc sequencer.",
    "printVersion": "B",
    "ecoVersion": "1",
    "printVersions": [
      {
        "print": "B",
        "eco": "1"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 148
      },
      "layers": 2
    },
    "releaseDate": "01. Jan. 1981",
    "leds": [
      {
        "id": "LD1",
        "color": "red",
        "text": "LD1 (red) -"
      },
      {
        "id": "LD2",
        "color": "red",
        "text": "LD2 (red) -"
      },
      {
        "id": "LD3",
        "color": "red",
        "text": "LD3 (red) -"
      },
      {
        "id": "LD4",
        "color": "red",
        "text": "LD4 (red) -"
      },
      {
        "id": "LD5",
        "color": "red",
        "text": "LD5 (red) -"
      },
      {
        "id": "LD6",
        "color": "red",
        "text": "LD6 (red) -"
      },
      {
        "id": "LD7",
        "color": "red",
        "text": "LD7 (red) -"
      }
    ],
    "switches": [
      {
        "text": "Switch (E3) -"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1107-disc-sequence-files/sources/4A07-p121.png",
      "title": "4A07 DISC SEQUENCE (book page 121)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 121,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "DISC SEQUENCE",
      "source": 1,
      "sheetNumber": "4A07"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1662,
      "y": 928,
      "width": 122,
      "height": 479,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.745
    },
    {
      "source": 1,
      "x": 1665,
      "y": 281,
      "width": 121,
      "height": 474,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.6
    },
    {
      "source": 1,
      "x": 3079,
      "y": 297,
      "width": 123,
      "height": 476,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.805
    },
    {
      "source": 1,
      "x": 508,
      "y": 1669,
      "width": 121,
      "height": 358,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0.877
    },
    {
      "source": 1,
      "x": 1071,
      "y": 1221,
      "width": 92,
      "height": 184,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0.655
    },
    {
      "source": 1,
      "x": 1069,
      "y": 1522,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2453,
      "y": 1790,
      "width": 93,
      "height": 360,
      "kind": "chip",
      "ref": "17B",
      "by": "tool",
      "score": 0.824
    },
    {
      "source": 1,
      "x": 540,
      "y": 807,
      "width": 91,
      "height": 358,
      "kind": "chip",
      "ref": "19B",
      "by": "tool",
      "score": 0.814
    },
    {
      "source": 1,
      "x": 2310,
      "y": 1035,
      "width": 91,
      "height": 359,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.74
    },
    {
      "source": 1,
      "x": 1075,
      "y": 527,
      "width": 61,
      "height": 360,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.736
    },
    {
      "source": 1,
      "x": 719,
      "y": 235,
      "width": 92,
      "height": 177,
      "kind": "chip",
      "ref": "16D",
      "by": "tool",
      "score": 0.433
    },
    {
      "source": 1,
      "x": 1044,
      "y": 234,
      "width": 93,
      "height": 179,
      "kind": "chip",
      "ref": "16D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2692,
      "y": 960,
      "width": 91,
      "height": 182,
      "kind": "chip",
      "ref": "13D",
      "by": "tool",
      "score": 0.52
    },
    {
      "source": 1,
      "x": 2017,
      "y": 985,
      "width": 90,
      "height": 181,
      "kind": "chip",
      "ref": "13D",
      "by": "tool",
      "score": 0.531
    },
    {
      "source": 1,
      "x": 3137,
      "y": 830,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "ref": "5C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.52
    },
    {
      "source": 1,
      "x": 1510,
      "y": 1763,
      "width": 71,
      "height": 54,
      "kind": "gate",
      "ref": "17A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.397
    },
    {
      "source": 1,
      "x": 1510,
      "y": 1882,
      "width": 70,
      "height": 55,
      "kind": "gate",
      "ref": "17A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.31
    },
    {
      "source": 1,
      "x": 1512,
      "y": 1526,
      "width": 71,
      "height": 55,
      "kind": "gate",
      "ref": "17A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1511,
      "y": 1645,
      "width": 72,
      "height": 55,
      "kind": "gate",
      "ref": "17A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 333,
      "y": 306,
      "width": 35,
      "height": 120,
      "kind": "gate",
      "ref": "19C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.332
    },
    {
      "source": 1,
      "x": 923,
      "y": 971,
      "width": 34,
      "height": 122,
      "kind": "gate",
      "ref": "19C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.429
    },
    {
      "source": 1,
      "x": 2960,
      "y": 709,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "1C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.468
    },
    {
      "source": 1,
      "x": 393,
      "y": 719,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "1C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.309
    },
    {
      "source": 1,
      "x": 2841,
      "y": 695,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "1C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.514
    },
    {
      "source": 1,
      "x": 453,
      "y": 452,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "16C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.399
    },
    {
      "source": 1,
      "x": 571,
      "y": 351,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "16C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.306
    },
    {
      "source": 1,
      "x": 303,
      "y": 1073,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "16C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.328
    },
    {
      "source": 1,
      "x": 623,
      "y": 2289,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "16C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.456
    },
    {
      "source": 1,
      "x": 2070,
      "y": 2249,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "3D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.309
    },
    {
      "source": 1,
      "x": 741,
      "y": 2229,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "3D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.386
    },
    {
      "source": 1,
      "x": 948,
      "y": 2068,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "3D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.455
    },
    {
      "source": 1,
      "x": 2869,
      "y": 975,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "3D",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.542
    },
    {
      "source": 1,
      "x": 1897,
      "y": 1359,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "ref": "8C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.557
    },
    {
      "source": 1,
      "x": 390,
      "y": 1579,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "8C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.731
    },
    {
      "source": 1,
      "x": 2458,
      "y": 785,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "5A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 2459,
      "y": 695,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "5A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.568
    },
    {
      "source": 1,
      "x": 1952,
      "y": 2087,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "5A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.337
    },
    {
      "source": 1,
      "x": 2457,
      "y": 872,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "5A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.303
    },
    {
      "source": 1,
      "x": 2460,
      "y": 298,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "1B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.313
    },
    {
      "source": 1,
      "x": 2459,
      "y": 428,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "1B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.311
    },
    {
      "source": 1,
      "x": 2459,
      "y": 607,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "1B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.311
    },
    {
      "source": 1,
      "x": 2459,
      "y": 517,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "1B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.35
    },
    {
      "source": 1,
      "x": 2194,
      "y": 239,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "8D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.486
    },
    {
      "source": 1,
      "x": 2161,
      "y": 1331,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "8D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.405
    },
    {
      "source": 1,
      "x": 2194,
      "y": 326,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "8D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 2312,
      "y": 311,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "8D",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.589
    },
    {
      "source": 1,
      "x": 2635,
      "y": 501,
      "width": 33,
      "height": 241,
      "kind": "gate",
      "ref": "2A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.301
    },
    {
      "source": 1,
      "x": 2310,
      "y": 680,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "7B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.338
    },
    {
      "source": 1,
      "x": 2070,
      "y": 2087,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "7B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.631
    },
    {
      "source": 1,
      "x": 2076,
      "y": 196,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "7B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.603
    },
    {
      "source": 1,
      "x": 2076,
      "y": 311,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "7B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.511
    },
    {
      "source": 1,
      "x": 2076,
      "y": 399,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "7B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.582
    },
    {
      "source": 1,
      "x": 2312,
      "y": 857,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "7B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.587
    },
    {
      "source": 1,
      "x": 421,
      "y": 1073,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "19D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.476
    },
    {
      "source": 1,
      "x": 453,
      "y": 337,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "19D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.599
    },
    {
      "source": 1,
      "x": 746,
      "y": 1045,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "19D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.551
    },
    {
      "source": 1,
      "x": 3256,
      "y": 922,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "11C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.523
    },
    {
      "source": 1,
      "x": 2575,
      "y": 1020,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "11C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.548
    },
    {
      "source": 1,
      "x": 2662,
      "y": 1243,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "11C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.617
    },
    {
      "source": 1,
      "x": 452,
      "y": 542,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "3C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.576
    },
    {
      "source": 1,
      "x": 1606,
      "y": 191,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "3C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.598
    },
    {
      "source": 1,
      "x": 2752,
      "y": 591,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "3C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.542
    },
    {
      "source": 1,
      "x": 1952,
      "y": 2263,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "3C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.655
    },
    {
      "source": 1,
      "x": 511,
      "y": 718,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "3C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.68
    },
    {
      "source": 1,
      "x": 302,
      "y": 1414,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "11D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.579
    },
    {
      "source": 1,
      "x": 2780,
      "y": 1228,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "11D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.621
    },
    {
      "source": 1,
      "x": 2045,
      "y": 1345,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "ref": "11D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.479
    },
    {
      "source": 1,
      "x": 421,
      "y": 1401,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "11D",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.5
    },
    {
      "source": 1,
      "x": 1510,
      "y": 2001,
      "width": 69,
      "height": 55,
      "kind": "gate",
      "ref": "15A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.347
    },
    {
      "source": 1,
      "x": 1509,
      "y": 2117,
      "width": 69,
      "height": 55,
      "kind": "gate",
      "ref": "15A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 741,
      "y": 1966,
      "width": 92,
      "height": 179,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2484,
      "y": 1495,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 538,
      "y": 1342,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1954,
      "y": 1512,
      "width": 239,
      "height": 164,
      "kind": "chip",
      "ref": "19A",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 121,
        "sheetNumber": "4A07",
        "revision": "1107.B,C",
        "title": "DISC SEQUENCE",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322333-1.jpg",
        "catalogueFile": "322333/322333-Component Side - PCB Version B.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322333-2.jpg",
        "catalogueFile": "322333/322333-Solder Side - PCB Version B.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322333.html",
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
      "x": 1662,
      "y": 928,
      "width": 122,
      "height": 479,
      "kind": "chip",
      "code": "10A",
      "type": "74165",
      "readBy": "a person, 2026-12-24",
      "score": 0.745,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "shift register; the type is written in the box",
      "found": {
        "x": 1658,
        "y": 879,
        "width": 136,
        "height": 597
      }
    },
    {
      "source": 1,
      "x": 1665,
      "y": 281,
      "width": 121,
      "height": 474,
      "kind": "chip",
      "code": "8A",
      "type": "74165",
      "score": 0.6,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "shift register; the type is written in the box",
      "found": {
        "x": 1662,
        "y": 250,
        "width": 129,
        "height": 559
      }
    },
    {
      "source": 1,
      "x": 3079,
      "y": 297,
      "width": 123,
      "height": 476,
      "kind": "chip",
      "code": "4B",
      "type": "74164",
      "score": 0.805,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "shift register; the type is written in the box",
      "found": {
        "x": 3080,
        "y": 242,
        "width": 125,
        "height": 575
      }
    },
    {
      "source": 1,
      "x": 508,
      "y": 1669,
      "width": 121,
      "height": 358,
      "kind": "chip",
      "code": "13A",
      "type": "7485",
      "score": 0.877,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "comparator; the type is written in the box",
      "found": {
        "x": 511,
        "y": 1579,
        "width": 118,
        "height": 503
      }
    },
    {
      "source": 1,
      "x": 1071,
      "y": 1221,
      "width": 92,
      "height": 184,
      "kind": "chip",
      "code": "13C",
      "type": "7474",
      "score": 0.655,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual flip-flop; the type is written in the box",
      "found": {
        "x": 1074,
        "y": 1165,
        "width": 81,
        "height": 619
      }
    },
    {
      "source": 1,
      "x": 2453,
      "y": 1790,
      "width": 93,
      "height": 360,
      "kind": "chip",
      "code": "17B",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.824,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "selector; the type is written in the box",
      "found": {
        "x": 2459,
        "y": 1757,
        "width": 86,
        "height": 449
      }
    },
    {
      "source": 1,
      "x": 540,
      "y": 807,
      "width": 91,
      "height": 358,
      "kind": "chip",
      "code": "19B",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.814,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "counter; the type is written in the box",
      "found": {
        "x": 543,
        "y": 744,
        "width": 85,
        "height": 453
      }
    },
    {
      "source": 1,
      "x": 2310,
      "y": 1035,
      "width": 91,
      "height": 359,
      "kind": "chip",
      "code": "10B",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.74,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "counter; the type is written in the box",
      "found": {
        "x": 2318,
        "y": 1003,
        "width": 79,
        "height": 414
      }
    },
    {
      "source": 1,
      "x": 1075,
      "y": 527,
      "width": 61,
      "height": 360,
      "kind": "chip",
      "code": "14B",
      "type": "8097",
      "score": 0.736,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver; the type is written in the box",
      "found": {
        "x": 1073,
        "y": 489,
        "width": 66,
        "height": 426
      }
    },
    {
      "source": 1,
      "x": 719,
      "y": 235,
      "width": 92,
      "height": 177,
      "kind": "chip",
      "code": "16D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.433,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual one-shot; no type written, typed from the parts list (2 pk 74123 for 16D and 5D)",
      "found": {
        "x": 723,
        "y": 191,
        "width": 86,
        "height": 294
      }
    },
    {
      "source": 1,
      "x": 2692,
      "y": 960,
      "width": 91,
      "height": 182,
      "kind": "chip",
      "code": "13D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.52,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual flip-flop; no type written, typed from the parts list (3 pk 7474 for 13C, 13D and 1D)",
      "found": {
        "x": 2696,
        "y": 933,
        "width": 84,
        "height": 258
      }
    },
    {
      "source": 1,
      "x": 2017,
      "y": 985,
      "width": 90,
      "height": 181,
      "kind": "chip",
      "code": "13D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.531,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual flip-flop; no type written, typed from the parts list (3 pk 7474 for 13C, 13D and 1D)",
      "found": {
        "x": 2022,
        "y": 965,
        "width": 80,
        "height": 250
      }
    },
    {
      "source": 1,
      "x": 3137,
      "y": 830,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5C",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.52,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual AND-OR-INVERT gate; no type at the symbol, typed from the parts list (1 pk 7451)",
      "found": {
        "x": 3134,
        "y": 851,
        "width": 49,
        "height": 102
      }
    },
    {
      "source": 1,
      "x": 1510,
      "y": 1763,
      "width": 71,
      "height": 54,
      "kind": "gate",
      "gate": "buffer",
      "code": "17A",
      "type": "75154",
      "readBy": "a person, 2026-12-24",
      "score": 0.397,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line receiver drawn as a triangle; 75154 is written under the group, the parts list says 2 pk 75154 for 17A and 15A",
      "found": {
        "x": 1506,
        "y": 1758,
        "width": 73,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 333,
      "y": 306,
      "width": 35,
      "height": 120,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; no type at the symbol, typed from the parts list (1 pk 7413)",
      "found": {
        "x": 334,
        "y": 314,
        "width": 40,
        "height": 105
      }
    },
    {
      "source": 1,
      "x": 2960,
      "y": 709,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "1C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (3 pk 7402 for 16C, 1C and 11D)",
      "found": {
        "x": 2940,
        "y": 697,
        "width": 53,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 453,
      "y": 452,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "16C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.399,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (3 pk 7402 for 16C, 1C and 11D)",
      "found": {
        "x": 434,
        "y": 440,
        "width": 48,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 2070,
      "y": 2249,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "3D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 2056,
        "y": 2220,
        "width": 52,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1897,
      "y": 1359,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "gate": "other",
      "code": "8C",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol, typed from the parts list (1 pk 7486)",
      "found": {
        "x": 1899,
        "y": 1360,
        "width": 56,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 741,
      "y": 2229,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "3D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 723,
        "y": 2222,
        "width": 45,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 2458,
      "y": 785,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 2444,
        "y": 760,
        "width": 53,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 571,
      "y": 351,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "16C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (3 pk 7402 for 16C, 1C and 11D)",
      "found": {
        "x": 556,
        "y": 343,
        "width": 44,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2459,
      "y": 695,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 2458,
        "y": 684,
        "width": 38,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 1982,
      "y": 1533,
      "width": 40,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the gate drawn inside the dashed frame of driver 19A; the frame has its own chip box"
    },
    {
      "source": 1,
      "x": 390,
      "y": 1579,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "8C",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.731,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol, typed from the parts list (1 pk 7486)",
      "found": {
        "x": 398,
        "y": 1577,
        "width": 48,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1952,
      "y": 2087,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 1944,
        "y": 2066,
        "width": 44,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2460,
      "y": 298,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 2461,
        "y": 299,
        "width": 40,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2459,
      "y": 428,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 2449,
        "y": 418,
        "width": 34,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 2457,
      "y": 872,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 2436,
        "y": 863,
        "width": 43,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2459,
      "y": 607,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 2448,
        "y": 582,
        "width": 38,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 393,
      "y": 719,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "1C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (3 pk 7402 for 16C, 1C and 11D)",
      "found": {
        "x": 381,
        "y": 711,
        "width": 43,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2194,
      "y": 239,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.486,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 2194,
        "y": 240,
        "width": 39,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2635,
      "y": 501,
      "width": 33,
      "height": 241,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input NAND gate; no type at the symbol, typed from the parts list (1 pk 7430)",
      "found": {
        "x": 2634,
        "y": 592,
        "width": 39,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 948,
      "y": 2068,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "3D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.455,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 951,
        "y": 2068,
        "width": 37,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2459,
      "y": 517,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 2464,
        "y": 514,
        "width": 35,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 2161,
      "y": 1331,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "8D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.405,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 2153,
        "y": 1312,
        "width": 42,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2310,
      "y": 680,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 2309,
        "y": 656,
        "width": 36,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2727,
      "y": 586,
      "width": 38,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a pin number beside inverter 3C"
    },
    {
      "source": 1,
      "x": 923,
      "y": 971,
      "width": 34,
      "height": 122,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.429,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; no type at the symbol, typed from the parts list (1 pk 7413)",
      "found": {
        "x": 925,
        "y": 995,
        "width": 33,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2194,
      "y": 326,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 2188,
        "y": 306,
        "width": 36,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 421,
      "y": 1073,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.476,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 421,
        "y": 1075,
        "width": 41,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 3256,
      "y": 922,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.523,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 3257,
        "y": 927,
        "width": 41,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2575,
      "y": 1020,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.548,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 2576,
        "y": 1022,
        "width": 38,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 303,
      "y": 1073,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "16C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (3 pk 7402 for 16C, 1C and 11D)",
      "found": {
        "x": 304,
        "y": 1071,
        "width": 34,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 453,
      "y": 337,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.599,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 454,
        "y": 336,
        "width": 35,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2841,
      "y": 695,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "1C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.514,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (3 pk 7402 for 16C, 1C and 11D)",
      "found": {
        "x": 2841,
        "y": 695,
        "width": 34,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2070,
      "y": 2087,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 2072,
        "y": 2091,
        "width": 38,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2076,
      "y": 196,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.603,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 2078,
        "y": 196,
        "width": 34,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 452,
      "y": 542,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.576,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 454,
        "y": 544,
        "width": 34,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1606,
      "y": 191,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.598,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 1608,
        "y": 197,
        "width": 36,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2076,
      "y": 311,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.511,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 2077,
        "y": 318,
        "width": 41,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 302,
      "y": 1414,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "11D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (3 pk 7402 for 16C, 1C and 11D)",
      "found": {
        "x": 301,
        "y": 1417,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2780,
      "y": 1228,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "11D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.621,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (3 pk 7402 for 16C, 1C and 11D)",
      "found": {
        "x": 2782,
        "y": 1230,
        "width": 32,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2045,
      "y": 1345,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "11D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.479,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (3 pk 7402 for 16C, 1C and 11D)",
      "found": {
        "x": 2046,
        "y": 1346,
        "width": 31,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2869,
      "y": 975,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "3D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.542,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 2873,
        "y": 981,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 3131,
      "y": 816,
      "width": 37,
      "height": 53,
      "kind": "gate",
      "gate": "nand",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of AND-OR-INVERT gate 5C; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 746,
      "y": 1045,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.551,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 748,
        "y": 1048,
        "width": 37,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 421,
      "y": 1401,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "11D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.5,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (3 pk 7402 for 16C, 1C and 11D)",
      "found": {
        "x": 423,
        "y": 1402,
        "width": 31,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2752,
      "y": 591,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.542,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 2756,
        "y": 595,
        "width": 36,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 623,
      "y": 2289,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "16C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (3 pk 7402 for 16C, 1C and 11D)",
      "found": {
        "x": 625,
        "y": 2289,
        "width": 32,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2312,
      "y": 311,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "8D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.589,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (4 pk 7400 for 8D, 1B, 5A and 3D)",
      "found": {
        "x": 2314,
        "y": 313,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1952,
      "y": 2263,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.655,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 1954,
        "y": 2265,
        "width": 33,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 511,
      "y": 718,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.68,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 513,
        "y": 723,
        "width": 34,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2076,
      "y": 399,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.582,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 2077,
        "y": 406,
        "width": 39,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 2312,
      "y": 857,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.587,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 2312,
        "y": 861,
        "width": 35,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2662,
      "y": 1243,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.617,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol, typed from the parts list (4 pk 7404 for 19D, 3C, 7B and 11C)",
      "found": {
        "x": 2664,
        "y": 1249,
        "width": 35,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 594,
      "y": 2309,
      "width": 34,
      "height": 40,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a pin number beside NOR gate 16C"
    },
    {
      "source": 1,
      "x": 1510,
      "y": 1882,
      "width": 70,
      "height": 55,
      "kind": "gate",
      "gate": "buffer",
      "code": "17A",
      "type": "75154",
      "readBy": "a person, 2026-12-24",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line receiver drawn as a triangle; 75154 is written under the group, the parts list says 2 pk 75154 for 17A and 15A",
      "found": {
        "x": 1515,
        "y": 1897,
        "width": 40,
        "height": 26
      }
    },
    {
      "source": 1,
      "x": 1510,
      "y": 2001,
      "width": 69,
      "height": 55,
      "kind": "gate",
      "gate": "buffer",
      "code": "15A",
      "type": "75154",
      "readBy": "a person, 2026-12-24",
      "score": 0.347,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line receiver drawn as a triangle; 75154 is written under the group, the parts list says 2 pk 75154 for 17A and 15A",
      "found": {
        "x": 1517,
        "y": 2017,
        "width": 37,
        "height": 24
      }
    },
    {
      "source": 1,
      "x": 1044,
      "y": 234,
      "width": 93,
      "height": 179,
      "kind": "chip",
      "code": "16D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual one-shot; no type written, typed from the parts list (2 pk 74123 for 16D and 5D)"
    },
    {
      "source": 1,
      "x": 741,
      "y": 1966,
      "width": 92,
      "height": 179,
      "kind": "chip",
      "code": "5D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual one-shot; no type written, typed from the parts list (2 pk 74123 for 16D and 5D)"
    },
    {
      "source": 1,
      "x": 2484,
      "y": 1495,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "code": "5D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual one-shot; no type written, typed from the parts list (2 pk 74123 for 16D and 5D)"
    },
    {
      "source": 1,
      "x": 1069,
      "y": 1522,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "code": "13C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual flip-flop; the type is written in the box"
    },
    {
      "source": 1,
      "x": 538,
      "y": 1342,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "code": "1D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual flip-flop; no type written, typed from the parts list (3 pk 7474 for 13C, 13D and 1D)"
    },
    {
      "source": 1,
      "x": 1954,
      "y": 1512,
      "width": 239,
      "height": 164,
      "kind": "chip",
      "code": "19A",
      "type": "75450",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual driver, drawn as a gate and a transistor inside a dashed frame; 1/2 75450 is written in the frame"
    },
    {
      "source": 1,
      "x": 1512,
      "y": 1526,
      "width": 71,
      "height": 55,
      "kind": "gate",
      "code": "17A",
      "type": "75154",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; line receiver drawn as a triangle; 75154 is written under the group, the parts list says 2 pk 75154 for 17A and 15A"
    },
    {
      "source": 1,
      "x": 1511,
      "y": 1645,
      "width": 72,
      "height": 55,
      "kind": "gate",
      "code": "17A",
      "type": "75154",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; line receiver drawn as a triangle; 75154 is written under the group, the parts list says 2 pk 75154 for 17A and 15A"
    },
    {
      "source": 1,
      "x": 1509,
      "y": 2117,
      "width": 69,
      "height": 55,
      "kind": "gate",
      "code": "15A",
      "type": "75154",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; line receiver drawn as a triangle; 75154 is written under the group, the parts list says 2 pk 75154 for 17A and 15A"
    }
  ]
}
