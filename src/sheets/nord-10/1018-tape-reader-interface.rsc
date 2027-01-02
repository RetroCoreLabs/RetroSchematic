{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 17,
    "modified": "2027-01-02T01:16:45Z"
  },
  "sheet": {
    "id": "2A18",
    "title": "TAPE READER INTERFACE",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 22
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 1 pk 7400, 1 7402, 2 7404, 1 7408, 1 7413, 1 7420, 1 7425, 1 7430, 1 7432, 1 7438, 3 7474, 1 7486, 1 74123, 2 74153, 1 74155, 1 74157, 1 74S157, 2 74191, 3 DM8831, 1 SWITCH; Totalt 27 pk; 50 term. The reading has the same counts: 7400 10C; 7402 4C; 7404 8B 2B; 7408 14C; 7413 18A; 7420 18C; 7425 16A; 7430 10A; 7432 4A; 7438 2C; 7474 12C 16C 18B; 7486 8A; 74123 18D; 74153 12B 10B; 74155 8C; 74157 14B; 74S157 2A; 74191 12A 14A; DM8831 6C 4B 6B; switch 15E.\nsheet 1: Types printed in the box: 74155 (8C), 74S157 (2A), 74157 (14B), 74191 (12A, 14A), 74153 (12B, 10B), DM8831 (6C, 4B, 6B; written 8831).\nsheet 1: Types NOT printed at the symbol, taken from the parts list by the kind of symbol, each checked against the catalogue pinout with the drawn pin numbers: flip-flop boxes 12C, 16C, 18B = 7474 (the list has 3; pins 1-6 and 8-13 fit); one-shot box 18D with a capacitor and resistor on pins 14 and 15 = 74123 (1 in the list); box with an equals sign 8A = 7486; four-input boxes with a cross and a fifth pin below (11, 3) 16A = 7425; eight-input box 10A = 7430; box with a cross and a triangle half 4A = 7432; box with a triangle half 14C = 7408; plain two-input box 10C = 7400; two-input box with a cross 4C = 7402 (pins 2,3>1 5,6>4 8,9>10 11,12>13); pointed buffer box 2C = 7438; plain four-input box 18C = 7420; the two four-input boxes 18A drawn with the top line run on to the right and the bottom line to the left (Schmitt mark) = 7413; inverter boxes 8B and 2B = 7404 (the list has 2).\nsheet 1: 15E: drawn as four levers numbered 2, 3, 4, 1 (top to bottom) with the position 15E; the list prints 1 SWITCH and no type. Written SW-DIP-4. The drawing prints lever numbers only, no pin numbers. The pins are placed by the catalogue rule (lever k = pin k and pin 9-k), pin k on the left end; which end of a lever is which pin is NOT read. All eight pins are on the inferred line. All four levers are drawn open.\nsheet 1: 8A is the exclusive-OR (7486), written kind other. 16A is the 7425 NOR with strobe: the four inputs on the left, the strobe drawn below the box (pin 11 of the upper gate, pin 3 of the lower gate), written kind other with the strobe as the last input.\nsheet 1: Flip-flop boxes: the outputs are marked 0 and 1 inside the box. 12C: only the 1 output has a wire (pin 6). 18B right half (text RFT in the box): only the 1 output has a wire (pin 8). 18B left half: pins 1 (top), 4 (bottom) and 6 only. 16C: upper output pin 6 = ACTIV~ and pin 9 = TEST~, lower output pin 5 = ACTIV and pin 8 = TEST. 18D: output marked 0 is pin 4; the output marked 1 has no wire.\nsheet 1: No supply pins of the chips are drawn on this page; none are written. Plug pins 0-3 and 96-99 are not on the page.\nsheet 1: Connector: the names printed at circles 6-55 are the bus names of catalog/connectors/nord10-io-card-backplane.json for those pins (OUT IDENT 6, IDENT 7, OUTGRANT 8, GRANT 9, BD0-BD7 on 10, 12, 13, 14, 16, 17, 18, 20, BIOXE 11, BINPUT 15, BCON 23, BA0-BA9 on 32-34, 36-38, 40-42, 44, BINT12 35, BMCL 55), so that file is used. Circles 74-95 are the card's own cable pins to the tape reader.\nsheet 1: 8C: pins 3 and 13 enter at the top (the number stands left of its wire: BA1~ from circle 33 = pin 3, BA0~ from circle 32 = pin 13). Outputs 11, 7, 5 and 4 are short stubs.\nsheet 1: C-14C-1: a capacitor from the DRIDR~ wire (dot just right of 14C pin 6) to a ground symbol; no value printed.\nsheet 1: RDEN, RDN0, RDN1, RDN2 (8A pins 5, 2, 9, 12): each is a wire that ends open on the left with the name and, in brackets before it, the text (GND). They are written as named signals and NOT joined to GND; what the bracket stands for (a strap to ground on this card) is for the owner to decide.\nsheet 1: BA9~ from circle 44 goes to 10A pin 3 and, from a dot on that wire, down and across to pin 4.\nsheet 1: DB4~ at 4A pin 13 is printed with the letters in that order (D, B, 4, level digit 0). No other end on the page carries that name. Circle 16 (BD4, level 0) has a signal diamond with no text on its wire at 6B pin 3, as circles 10, 13 and 14 (BD0, BD2, BD3) have, and BD0~, BD2~, BD3~ are used at 12C, 4A and 16C. DB4~ is NOT joined to BD4~ here: the two names differ as printed.\nsheet 1: R-12C-1: the 1k resistor drawn alone at the lower left, from a bar with the text +5V to a signal diamond H. It has no name and stands at no chip; it is named after 12C, the nearest chip on the page, whose pin 1 is on H.\nsheet 1: 12C: pin 4 enters at the top, pin 1 at the bottom. 16C upper half: pin 1 at the top, pin 4 at the bottom. 16C lower half: pin 10 at the top, pin 13 at the bottom.\nsheet 1: 18D pin 3: its wire leaves the bottom of the box, turns left and ends about 45 px on with no name, no dot and no part. Where it goes is not on the drawing, so the pin is open.\nsheet 1: SPROCKET (circle 91) goes through 100 ohm to a node with 22 uF to a ground symbol, and from the node to all four inputs of the upper 18A gate (pins 9, 10, 12, 13 on one bracket). No polarity mark was read at the 22 uF.\nsheet 1: 18D: 0,1 uF between pins 14 and 15; 10K from pin 15 to a bare bar with no text. R-16A-1: 1k from the strobe line of the lower 16A gate (pin 3) to a bare bar with no text. The page draws +5V as a bar with the text +5V at the 1k resistor of H; the two bare bars are placed on +5V as inferred.\nsheet 1: 15E as drawn: the left ends of all four levers are on one rail to a ground symbol. Right end of lever 2 to the RDAT5 wire (16A pin 1), lever 3 to RDAT6 (16A pin 4), lever 4 to RDAT7 (16A pin 5), lever 1 to the strobe line of 16A pin 3 with the 1k resistor.\nsheet 1: The feedback wire from 18A pin 8 goes up and over to 18B pin 1 (top of the left 18B box) and down to 18A pins 1 and 2. 18A pin 6 goes to 18B pin 4 (bottom of the left box). 18B pin 6 goes to pin 11 of the right 18B box.\nsheet 1: IDENT1 and GRANT1: printed IDENT 1 at circle 7 and GRANT 1 at circle 9, the 1 as large as the letters. Circle 6 is printed OUT IDENT, circle 8 OUTGRANT. Circle 9 and circle 8 are joined by one wire with nothing else on it; the net takes the name at circle 9.\nsheet 1: The name IDENT 1 is printed twice on the page for two different wires: at circle 7 (the wire to 2A pin 1 and 4A pin 1) and, with (H) in brackets before it, at 12B pin 13 among the ident code bits IDENT0-IDENT7. They are kept apart: the code bit is named 12B_13.\nsheet 1: DERINH~ (2B pin 2, with 1000 pF to a ground symbol) is printed with H as the last letter. At 4B pins 2 and 15 the name is printed DERINN~, with N as the last letter (both places). DERINH~ has no other end and DERINN~ has no driver on the page. They are NOT joined here: the names differ as printed.\nsheet 1: 6C: pins 1 and 2 enter at the top and are joined by a wire that runs left and down to a dot on the RCON~ wire at pin 4. Pin 7 is joined by a bracket to the GND wire of pin 9. Pins 12 and 13 are short stubs.\nsheet 1: RFT, INTRFT, RINT, DRSR are printed with no level digit at some ends (RFT at 16C, 10C, 12A, 14A, 10B; INTRFT at 10C, 12B) and with digit 1 at the driver (RFT at 18B pin 8, INTRFT at 12C pin 6); they are the same names without a tilde.\nsheet 1: Circles 74, 76, 78, 80 are on one rail to a ground symbol, and circles 82, 84, 86, 88 on another. Each RDAT wire at 12A and 14A has a signal diamond with no text; the names RDAT0-RDAT7 stand at the circles and again at the 16A inputs.\nsheet 1: 12A: pins 4 (TEST~) and 5 (GND) enter at the bottom. 14A: pin 4 enters at the top from 12A pin 13, pin 5 (GND) at the bottom.\nsheet 1: IDENT0, IDENT2, IDENT3, IDENT4, IDENT5, IDENT6, IDENT7 (12B pin 3, 10B pins 3 and 13, 14B pins 3, 6, 13, 10): each is a wire that ends open with the name and (GND) in brackets before it. 12B pin 13 is printed (H) IDENT 1. They are written as named signals and NOT joined to GND or H; what the bracket stands for is for the owner to decide.\nsheet 1: 12B and 10B: pins 2 and 14 enter at the top (DR~ = pin 2, SR~ = pin 14), pins 1 and 15 at the bottom on one GND wire. Pins 6 and 10 are short stubs. 14B: pin 1 (DR~) and pin 15 (GND) at the bottom.\nsheet 1: 4B and 6B: pins 1 and 2 enter at the top (GND = pin 1, the enable name = pin 2), pins 14 (GND) and 15 (the enable name) at the bottom. Pin 7 is on H and joined by a bracket to pin 9.\nPins drawn as unconnected stubs: 10B.10 10B.6 12A.12 12B.10 12B.6 14A.12 14A.13 6C.12 6C.13 8C.11 8C.4 8C.5 8C.7\nOPEN, pins not settled from the drawing (left out of every net): 18D.3"
  },
  "parts": [
    {
      "ref": "14B",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "74155",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "7413",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15E",
      "type": "SW-DIP-4",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-14C-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-18A-1",
      "type": "C",
      "confidence": "read",
      "value": "22UF",
      "page": "1"
    },
    {
      "ref": "C-18D-1",
      "type": "C",
      "confidence": "read",
      "value": "0.1UF",
      "page": "1"
    },
    {
      "ref": "C-2A-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-2A-2",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-2B-1",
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
      "ref": "R-16A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-18A-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-18D-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "8B/2",
      "part": "8B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "8B/10",
      "part": "8B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "8B/8",
      "part": "8B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8B/12",
      "part": "8B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "8B/4",
      "part": "8B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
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
      "id": "10C/6",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10C/11",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10C/8",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14C/6",
      "part": "14C",
      "kind": "and",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14C/11",
      "part": "14C",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "14C/3",
      "part": "14C",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "14C/8",
      "part": "14C",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4A/6",
      "part": "4A",
      "kind": "or",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4A/11",
      "part": "4A",
      "kind": "or",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "4A/8",
      "part": "4A",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4A/3",
      "part": "4A",
      "kind": "or",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4C/13",
      "part": "4C",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "4C/10",
      "part": "4C",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "4C/4",
      "part": "4C",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "4C/1",
      "part": "4C",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8A/3",
      "part": "8A",
      "kind": "other",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
      "kind": "other",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/11",
      "part": "8A",
      "kind": "other",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10A/8",
      "part": "10A",
      "kind": "nand",
      "inputs": [
        5,
        12,
        6,
        11,
        2,
        1,
        3,
        4
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16A/8",
      "part": "16A",
      "kind": "other",
      "inputs": [
        12,
        13,
        10,
        9,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16A/6",
      "part": "16A",
      "kind": "other",
      "inputs": [
        2,
        1,
        4,
        5,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18A/8",
      "part": "18A",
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
      "id": "18A/6",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        1,
        2,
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
        12,
        13,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2C/3",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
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
          "at": "8C.13",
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
          "at": "8C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "8C.15",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "C-14C-1.2",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "C-18A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "15E.1",
          "confidence": "inferred"
        },
        {
          "at": "15E.2",
          "confidence": "inferred"
        },
        {
          "at": "15E.3",
          "confidence": "inferred"
        },
        {
          "at": "15E.4",
          "confidence": "inferred"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        },
        {
          "at": "18D.1",
          "confidence": "read"
        },
        {
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "2A.15",
          "confidence": "read"
        },
        {
          "at": "C-2A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-2B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-2A-2.2",
          "confidence": "read"
        },
        {
          "at": "6C.7",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "14A.5",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "14B.15",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "12B.15",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "10B.15",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "4B.14",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "6B.14",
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
          "at": "8C.14",
          "confidence": "read"
        },
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "R-12C-1.2",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "16A.11",
          "confidence": "read"
        },
        {
          "at": "4B.7",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "6B.7",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CW",
      "active": "low",
      "printed": "CW~",
      "pins": [
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "12A.14",
          "confidence": "read"
        },
        {
          "at": "14A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CW",
      "active": "high",
      "pins": [
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "16C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR",
      "active": "low",
      "printed": "SR~",
      "pins": [
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "12B.14",
          "confidence": "read"
        },
        {
          "at": "10B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DR",
      "active": "low",
      "printed": "DR~",
      "pins": [
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "14C.5",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "10B.2",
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
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "4C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRSR",
      "active": "high",
      "pins": [
        {
          "at": "10C.6",
          "confidence": "read"
        },
        {
          "at": "2A.6",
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
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        },
        {
          "at": "2B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRIDR",
      "active": "low",
      "printed": "DRIDR~",
      "pins": [
        {
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "C-14C-1.1",
          "confidence": "read"
        },
        {
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "6B.15",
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
          "at": "8A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDEN",
      "active": "high",
      "pins": [
        {
          "at": "8A.5",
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
          "at": "10A.5",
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
          "at": "8A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDN0",
      "active": "high",
      "pins": [
        {
          "at": "8A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_3",
      "active": "none",
      "pins": [
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "10A.12",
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
          "at": "8A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDN1",
      "active": "high",
      "pins": [
        {
          "at": "8A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_8",
      "active": "none",
      "pins": [
        {
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "10A.6",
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
          "at": "8A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDN2",
      "active": "high",
      "pins": [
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
          "at": "10A.11",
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
          "at": "10A.2",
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
      "name": "BA9",
      "active": "low",
      "printed": "BA9~",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "10A.4",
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
          "at": "4C.12",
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
          "at": "4A.5",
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
          "at": "4A.4",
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
          "at": "4C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEQL",
      "active": "high",
      "pins": [
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        },
        {
          "at": "2A.13",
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
          "at": "4A.13",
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
          "at": "14C.12",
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
          "at": "14C.13",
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
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "14C.2",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "14C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_3",
      "active": "none",
      "pins": [
        {
          "at": "14C.3",
          "confidence": "read"
        },
        {
          "at": "12C.4",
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
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INTRFT",
      "active": "high",
      "pins": [
        {
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-12C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-16A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-18D-1.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "RFT",
      "active": "high",
      "pins": [
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "18B.8",
          "confidence": "read"
        },
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        },
        {
          "at": "10B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACTIV",
      "active": "low",
      "printed": "ACTIV~",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "4C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACTIV",
      "active": "high",
      "pins": [
        {
          "at": "16C.5",
          "confidence": "read"
        },
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "18D.2",
          "confidence": "read"
        },
        {
          "at": "10B.4",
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
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "P.13",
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
          "at": "4A.8",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "14C.9",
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
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "P.14",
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
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "16C.8",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "18C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "START",
      "active": "high",
      "pins": [
        {
          "at": "4C.10",
          "confidence": "read"
        },
        {
          "at": "4C.5",
          "confidence": "read"
        },
        {
          "at": "4C.6",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STOP",
      "active": "high",
      "pins": [
        {
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SPROCKET",
      "active": "high",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "R-18A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-18A-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-18A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-18A-1.1",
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
          "at": "18A.12",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_8",
      "active": "none",
      "pins": [
        {
          "at": "18A.8",
          "confidence": "read"
        },
        {
          "at": "18B.1",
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
      "name": "RDAT0",
      "active": "high",
      "pins": [
        {
          "at": "16A.12",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "12A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDAT1",
      "active": "high",
      "pins": [
        {
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDAT2",
      "active": "high",
      "pins": [
        {
          "at": "16A.10",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDAT3",
      "active": "high",
      "pins": [
        {
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "12A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_8",
      "active": "none",
      "pins": [
        {
          "at": "16A.8",
          "confidence": "read"
        },
        {
          "at": "18A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDAT4",
      "active": "high",
      "pins": [
        {
          "at": "16A.2",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "14A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDAT5",
      "active": "high",
      "pins": [
        {
          "at": "16A.1",
          "confidence": "read"
        },
        {
          "at": "15E.7",
          "confidence": "inferred"
        },
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "14A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDAT6",
      "active": "high",
      "pins": [
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "15E.6",
          "confidence": "inferred"
        },
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "14A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDAT7",
      "active": "high",
      "pins": [
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "15E.5",
          "confidence": "inferred"
        },
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "14A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_3",
      "active": "none",
      "pins": [
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "15E.8",
          "confidence": "inferred"
        },
        {
          "at": "R-16A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_6",
      "active": "none",
      "pins": [
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_6",
      "active": "none",
      "pins": [
        {
          "at": "18A.6",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_6",
      "active": "none",
      "pins": [
        {
          "at": "18B.6",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_8",
      "active": "none",
      "pins": [
        {
          "at": "14C.8",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_4",
      "active": "none",
      "pins": [
        {
          "at": "18D.4",
          "confidence": "read"
        },
        {
          "at": "18C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_8",
      "active": "none",
      "pins": [
        {
          "at": "18C.8",
          "confidence": "read"
        },
        {
          "at": "18B.13",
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
          "at": "C-18D-1.1",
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
          "at": "C-18D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-18D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_11",
      "active": "none",
      "pins": [
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_8",
      "active": "none",
      "pins": [
        {
          "at": "10C.8",
          "confidence": "read"
        },
        {
          "at": "2C.2",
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
          "at": "2C.3",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_1",
      "active": "none",
      "pins": [
        {
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RINT",
      "active": "high",
      "pins": [
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        },
        {
          "at": "2A.14",
          "confidence": "read"
        },
        {
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT1",
      "active": "high",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OUTIDENT",
      "active": "high",
      "pins": [
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GRANT1",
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
      "name": "2A_4",
      "active": "none",
      "pins": [
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "C-2A-1.1",
          "confidence": "read"
        },
        {
          "at": "2B.3",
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
          "at": "2B.1",
          "confidence": "read"
        },
        {
          "at": "2B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DERINH",
      "active": "low",
      "printed": "DERINH~",
      "pins": [
        {
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "C-2B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RINHP",
      "active": "low",
      "printed": "RINHP~",
      "pins": [
        {
          "at": "2B.10",
          "confidence": "read"
        },
        {
          "at": "6C.6",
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
          "at": "C-2A-2.1",
          "confidence": "read"
        },
        {
          "at": "2B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCON",
      "active": "low",
      "printed": "RCON~",
      "pins": [
        {
          "at": "2B.12",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        },
        {
          "at": "6C.2",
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
          "at": "6C.3",
          "confidence": "read"
        },
        {
          "at": "P.23",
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
          "at": "6C.5",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA0",
      "active": "high",
      "pins": [
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA1",
      "active": "high",
      "pins": [
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA2",
      "active": "high",
      "pins": [
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "10B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA3",
      "active": "high",
      "pins": [
        {
          "at": "12A.7",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_13",
      "active": "none",
      "pins": [
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "14A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA4",
      "active": "high",
      "pins": [
        {
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA5",
      "active": "high",
      "pins": [
        {
          "at": "14A.2",
          "confidence": "read"
        },
        {
          "at": "14B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA6",
      "active": "high",
      "pins": [
        {
          "at": "14A.6",
          "confidence": "read"
        },
        {
          "at": "14B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA7",
      "active": "high",
      "pins": [
        {
          "at": "14A.7",
          "confidence": "read"
        },
        {
          "at": "14B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT4",
      "active": "high",
      "pins": [
        {
          "at": "14B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT5",
      "active": "high",
      "pins": [
        {
          "at": "14B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT6",
      "active": "high",
      "pins": [
        {
          "at": "14B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT7",
      "active": "high",
      "pins": [
        {
          "at": "14B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA4",
      "active": "high",
      "pins": [
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA5",
      "active": "high",
      "pins": [
        {
          "at": "14B.7",
          "confidence": "read"
        },
        {
          "at": "6B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA6",
      "active": "high",
      "pins": [
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA7",
      "active": "high",
      "pins": [
        {
          "at": "14B.9",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT0",
      "active": "high",
      "pins": [
        {
          "at": "12B.3",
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
        }
      ]
    },
    {
      "name": "SDA0",
      "active": "high",
      "pins": [
        {
          "at": "12B.7",
          "confidence": "read"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA1",
      "active": "high",
      "pins": [
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "4B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT2",
      "active": "high",
      "pins": [
        {
          "at": "10B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT3",
      "active": "high",
      "pins": [
        {
          "at": "10B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA2",
      "active": "high",
      "pins": [
        {
          "at": "10B.7",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA3",
      "active": "high",
      "pins": [
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_10",
      "active": "none",
      "pins": [
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "4B.4",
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
          "at": "4B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DERINN",
      "active": "low",
      "printed": "DERINN~",
      "pins": [
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "4B.15",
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
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_12",
      "active": "none",
      "pins": [
        {
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_4",
      "active": "none",
      "pins": [
        {
          "at": "8B.4",
          "confidence": "read"
        },
        {
          "at": "6B.12",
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
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "P.16",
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
          "at": "6B.5",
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
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "P.18",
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
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        }
      ]
    }
  ],
  "connectors": [
    {
      "ref": "P",
      "catalog": "nord10-io-card-backplane",
      "use": "the circled numbers: bus pins 6-55 and the card's own cable pins 74-95 (tape reader)"
    }
  ],
  "board": {
    "number": "1018",
    "partNumber": "322017",
    "title": "Tape Reader Interface",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Tape reader interface. Using interrupt level 12. Upto two interface cards can be installed, cards without IDENT switch can only be used a Interface 1. PAPER TAPE READER",
    "printVersion": "VII",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "V",
        "eco": "_"
      },
      {
        "print": "VI",
        "eco": "_"
      },
      {
        "print": "VII",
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
        "text": "IDENT (position E15), binary value * 2 (missing entries are illegal) InterfaceIDENTSW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1018-tape-reader-interface-files/sources/2A18-p22.png",
      "title": "2A18 TAPE READER INTERFACE (book page 22)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 22,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "1018-tape-reader-interface-files/photos/322017-component-side-V-old.jpg",
      "side": "component",
      "version": "V",
      "variant": "old",
      "caption": "Component side, PCB version V, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-5.jpg on the board's page"
      },
      "chips": [
        {
          "x": 364,
          "y": 212,
          "width": 139,
          "height": 125,
          "code": "2?",
          "state": "rejected",
          "comment": "capacitor and bare board at the top corner - Claude, 2026-12-23"
        },
        {
          "x": 1930,
          "y": 490,
          "width": 100,
          "height": 385,
          "code": "14?",
          "print": "SN74191N 7344",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2145,
          "y": 212,
          "width": 341,
          "height": 192,
          "code": "16?",
          "state": "rejected",
          "comment": "transistor and resistors, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 2210,
          "y": 490,
          "width": 92,
          "height": 350,
          "code": "17?",
          "print": "SN74125N 7339",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box covered this chip and the SN7413N beside it - Claude, 2026-12-23"
        },
        {
          "x": 2290,
          "y": 871,
          "width": 136,
          "height": 186,
          "code": "17?",
          "state": "rejected",
          "comment": "resistor and board - Claude, 2026-12-23"
        },
        {
          "x": 2460,
          "y": 1075,
          "width": 110,
          "height": 345,
          "code": "17?",
          "print": "SN7474N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2185,
          "y": 1568,
          "width": 273,
          "height": 343,
          "code": "16?",
          "state": "rejected",
          "comment": "transistor, wire link and board - Claude, 2026-12-23"
        },
        {
          "x": 2440,
          "y": 1580,
          "width": 130,
          "height": 335,
          "code": "18?",
          "print": "SN7420N 7345",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2460,
          "y": 1980,
          "width": 110,
          "height": 385,
          "code": "18?",
          "print": "FLK 121 123 7312",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "16-pin, print partly hidden by a sticker - Claude, 2026-12-23"
        },
        {
          "x": 2570,
          "y": 539,
          "width": 160,
          "height": 273,
          "code": "19?",
          "state": "rejected",
          "comment": "capacitor and resistor at the edge - Claude, 2026-12-23"
        },
        {
          "x": 2570,
          "y": 1107,
          "width": 160,
          "height": 303,
          "code": "19?",
          "state": "rejected",
          "comment": "bare board at the edge - Claude, 2026-12-23"
        },
        {
          "x": 2570,
          "y": 1594,
          "width": 160,
          "height": 134,
          "code": "19?",
          "state": "rejected",
          "comment": "resistor at the edge - Claude, 2026-12-23"
        },
        {
          "x": 290,
          "y": 500,
          "width": 120,
          "height": 340,
          "code": "2?",
          "print": "SN74S157N 7340",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 565,
          "y": 480,
          "width": 135,
          "height": 350,
          "code": "3?",
          "print": "SN7432N 7340",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 291,
          "y": 947,
          "width": 160,
          "height": 110,
          "code": "2?",
          "state": "rejected",
          "comment": "red capacitor - Claude, 2026-12-23"
        },
        {
          "x": 737,
          "y": 1151,
          "width": 107,
          "height": 157,
          "code": "5?",
          "state": "rejected",
          "comment": "board between the two DM8831N - Claude, 2026-12-23"
        },
        {
          "x": 845,
          "y": 1075,
          "width": 110,
          "height": 415,
          "code": "6?",
          "print": "NS 321 DM8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 824,
          "y": 1308,
          "width": 125,
          "height": 206,
          "code": "6?",
          "state": "rejected",
          "comment": "lower half of the DM8831N, which chip 17 now covers - Claude, 2026-12-23"
        },
        {
          "x": 565,
          "y": 1075,
          "width": 125,
          "height": 415,
          "code": "3?",
          "print": "NS 321 DM8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1390,
          "y": 1080,
          "width": 100,
          "height": 380,
          "code": "10?",
          "print": "SN74153N 7348",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1655,
          "y": 1081,
          "width": 104,
          "height": 378,
          "code": "12?",
          "print": "SN74153N 7348",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1760,
          "y": 1081,
          "width": 142,
          "height": 378,
          "code": "13?",
          "state": "rejected",
          "comment": "board and tracks between two chips - Claude, 2026-12-23"
        },
        {
          "x": 1930,
          "y": 1080,
          "width": 105,
          "height": 375,
          "code": "14?",
          "print": "SN74157N 7405",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1655,
          "y": 1710,
          "width": 105,
          "height": 340,
          "code": "12?",
          "print": "SN74174N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1655,
          "y": 1839,
          "width": 102,
          "height": 209,
          "code": "12?",
          "state": "rejected",
          "comment": "lower half of the SN74174N, which chip 24 now covers - Claude, 2026-12-23"
        },
        {
          "x": 1390,
          "y": 1715,
          "width": 100,
          "height": 340,
          "code": "10?",
          "print": "SN7400N 7406",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 813,
          "y": 1710,
          "width": 154,
          "height": 99,
          "code": "6?",
          "state": "rejected",
          "comment": "top edge of the DM8831N, which chip 28 now covers - Claude, 2026-12-23"
        },
        {
          "x": 840,
          "y": 1715,
          "width": 115,
          "height": 380,
          "code": "6?",
          "print": "NS 321 DM8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1925,
          "y": 1710,
          "width": 105,
          "height": 340,
          "code": "14?",
          "print": "SN7408N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1850,
          "y": 1903,
          "width": 192,
          "height": 192,
          "code": "14?",
          "state": "rejected",
          "comment": "lower half of the SN7408N and board, chip 29 now covers it - Claude, 2026-12-23"
        },
        {
          "x": 570,
          "y": 1715,
          "width": 130,
          "height": 345,
          "code": "4?",
          "print": "SN7402N 74 06",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 290,
          "y": 1715,
          "width": 120,
          "height": 345,
          "code": "2?",
          "print": "SN7438AN 74 06",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1115,
          "y": 1715,
          "width": 110,
          "height": 380,
          "code": "8?",
          "print": "SN74155N 7244",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1115,
          "y": 490,
          "width": 110,
          "height": 345,
          "print": "SN7486N 7331",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1385,
          "y": 490,
          "width": 105,
          "height": 345,
          "print": "SN7430N 7051",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1660,
          "y": 490,
          "width": 100,
          "height": 380,
          "print": "SN74191N 7344",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2480,
          "y": 500,
          "width": 100,
          "height": 325,
          "print": "SN7413N 7245",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 295,
          "y": 1080,
          "width": 115,
          "height": 335,
          "print": "SN7404N 7404",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1120,
          "y": 1085,
          "width": 105,
          "height": 330,
          "print": "SN7404N 7404",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2205,
          "y": 1710,
          "width": 95,
          "height": 340,
          "print": "SN74174N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-solder-side-V-old.jpg",
      "side": "solder",
      "version": "V",
      "variant": "old",
      "caption": "Solder side, PCB version V, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-6.jpg on the board's page"
      }
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-component-side-VI-old.jpg",
      "side": "component",
      "version": "VI",
      "variant": "old",
      "caption": "Component side, PCB version VI, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-7.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2811,
          "y": 1127,
          "width": 120,
          "height": 532,
          "code": "19?",
          "state": "rejected",
          "comment": "resistor and board strip at the right edge - Claude, 2026-12-23"
        },
        {
          "x": 2300,
          "y": 1730,
          "width": 125,
          "height": 365,
          "code": "16?",
          "print": "NS 511 DM5474J",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2580,
          "y": 1595,
          "width": 115,
          "height": 355,
          "code": "18?",
          "print": "SN7420N F7540",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2276,
          "y": 2004,
          "width": 154,
          "height": 145,
          "code": "16?",
          "state": "rejected",
          "comment": "capacitor and wires - Claude, 2026-12-23"
        },
        {
          "x": 2580,
          "y": 2035,
          "width": 120,
          "height": 360,
          "code": "18?",
          "print": "SN74123N F 7532",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2580,
          "y": 470,
          "width": 120,
          "height": 360,
          "code": "18?",
          "print": "SN7413N 7345",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2300,
          "y": 475,
          "width": 115,
          "height": 385,
          "code": "16?",
          "print": "SN74125N 7449",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 630,
          "y": 470,
          "width": 120,
          "height": 355,
          "code": "4?",
          "print": "NS 415 DM7432N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1470,
          "y": 475,
          "width": 115,
          "height": 365,
          "code": "10?",
          "print": "S7441 N7430A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1200,
          "y": 475,
          "width": 105,
          "height": 360,
          "code": "8?",
          "print": "9N86/7486 PCF7519",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 350,
          "y": 490,
          "width": 120,
          "height": 340,
          "code": "2?",
          "print": "SN74S157N 7549",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1745,
          "y": 500,
          "width": 115,
          "height": 350,
          "code": "12?",
          "print": "SN74191N 7537",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2013,
          "y": 501,
          "width": 123,
          "height": 374,
          "code": "14?",
          "print": "SN74191N 7537",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 915,
          "y": 1080,
          "width": 115,
          "height": 395,
          "code": "6?",
          "print": "NS 535 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1200,
          "y": 1080,
          "width": 105,
          "height": 350,
          "code": "8?",
          "print": "9N04/7404 PCF7424",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 350,
          "y": 1075,
          "width": 120,
          "height": 355,
          "code": "2?",
          "print": "9N04/7404 PCF7424",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2580,
          "y": 1075,
          "width": 120,
          "height": 360,
          "code": "18?",
          "print": "NS 509 DM5474J",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 635,
          "y": 1080,
          "width": 115,
          "height": 395,
          "code": "4?",
          "print": "NS 535 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1472,
          "y": 1076,
          "width": 111,
          "height": 396,
          "code": "10?",
          "print": "NS 536 DM74153N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1741,
          "y": 1079,
          "width": 120,
          "height": 393,
          "code": "12?",
          "print": "NS 536 DM74153N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2020,
          "y": 1080,
          "width": 115,
          "height": 395,
          "code": "14?",
          "print": "NS 523 DM74157N 9322",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1465,
          "y": 1730,
          "width": 115,
          "height": 355,
          "code": "10?",
          "print": "9N00/7400 PCF7519",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2020,
          "y": 1735,
          "width": 115,
          "height": 350,
          "code": "14?",
          "print": "SN7408N F7545",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 910,
          "y": 1735,
          "width": 120,
          "height": 395,
          "code": "6?",
          "print": "NS 535 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 630,
          "y": 1730,
          "width": 115,
          "height": 355,
          "code": "4?",
          "print": "9N02/7402 PCF7512",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 345,
          "y": 1735,
          "width": 125,
          "height": 350,
          "code": "2?",
          "print": "NS 415 DM7438N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1185,
          "y": 1741,
          "width": 120,
          "height": 362,
          "code": "8?",
          "print": "SN74155N 7521",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1745,
          "y": 1730,
          "width": 115,
          "height": 365,
          "code": "12?",
          "print": "NS 509 DM5474J",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-solder-side-VI-old.jpg",
      "side": "solder",
      "version": "VI",
      "variant": "old",
      "caption": "Solder side, PCB version VI, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-8.jpg on the board's page"
      }
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-component-side-VII-old.jpg",
      "side": "component",
      "version": "VII",
      "variant": "old",
      "caption": "Component side, PCB version VII, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-1.jpg on the board's page"
      },
      "chips": [
        {
          "x": 1260,
          "y": 855,
          "width": 88,
          "height": 295,
          "code": "12?",
          "print": "NS 704 DM74153N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1460,
          "y": 855,
          "width": 95,
          "height": 295,
          "code": "14?",
          "print": "NS 722 DM74157N 9322",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 850,
          "y": 855,
          "width": 85,
          "height": 260,
          "code": "8?",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "print not readable on the photo - Claude, 2026-12-23"
        },
        {
          "x": 1055,
          "y": 855,
          "width": 88,
          "height": 295,
          "code": "10?",
          "print": "NS 704 DM74153N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1880,
          "y": 1230,
          "width": 90,
          "height": 270,
          "code": "18?",
          "print": "NS 611 DM7420N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1260,
          "y": 1335,
          "width": 88,
          "height": 264,
          "code": "12?",
          "print": "NS 727 DM7474N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1053,
          "y": 1337,
          "width": 88,
          "height": 259,
          "code": "10?",
          "print": "NS 704 DM7400N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1675,
          "y": 1337,
          "width": 88,
          "height": 257,
          "code": "16?",
          "print": "NS 727 DM7474N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 641,
          "y": 1340,
          "width": 86,
          "height": 292,
          "code": "6?",
          "print": "NS 721 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 854,
          "y": 1340,
          "width": 82,
          "height": 292,
          "code": "8?",
          "print": "NS 720 DM74155N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1466,
          "y": 1340,
          "width": 88,
          "height": 255,
          "code": "14?",
          "print": "NS 722 DM7408N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1877,
          "y": 1544,
          "width": 95,
          "height": 297,
          "code": "18?",
          "print": "NS 733 DM74123N",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 225,
          "y": 400,
          "width": 95,
          "height": 300,
          "print": "NS 703 DM74157N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 435,
          "y": 405,
          "width": 90,
          "height": 265,
          "print": "NS 720 DM7432N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 850,
          "y": 405,
          "width": 85,
          "height": 270,
          "print": "SN7486N 7727",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1055,
          "y": 405,
          "width": 90,
          "height": 265,
          "print": "SN7430N 7649",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1260,
          "y": 405,
          "width": 90,
          "height": 295,
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "NS chip, print not readable - Claude, 2026-12-23"
        },
        {
          "x": 1460,
          "y": 400,
          "width": 95,
          "height": 300,
          "print": "NS 722 DM74191N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1670,
          "y": 400,
          "width": 90,
          "height": 270,
          "print": "SN7425N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1880,
          "y": 400,
          "width": 90,
          "height": 265,
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "print not readable - Claude, 2026-12-23"
        },
        {
          "x": 225,
          "y": 855,
          "width": 95,
          "height": 260,
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "print not readable - Claude, 2026-12-23"
        },
        {
          "x": 435,
          "y": 855,
          "width": 90,
          "height": 295,
          "print": "NS 721 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 645,
          "y": 855,
          "width": 85,
          "height": 295,
          "print": "NS 721 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1880,
          "y": 850,
          "width": 90,
          "height": 260,
          "print": "NS 727 DM7474N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 225,
          "y": 1340,
          "width": 90,
          "height": 260,
          "print": "SN7438N 7718",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 435,
          "y": 1340,
          "width": 85,
          "height": 260,
          "print": "NS 626 DM7402N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-solder-side-VII-old.jpg",
      "side": "solder",
      "version": "VII",
      "variant": "old",
      "caption": "Solder side, PCB version VII, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-2.jpg on the board's page"
      }
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-component-side-VII-old-without-IDENT-switch.jpg",
      "side": "component",
      "version": "VII",
      "variant": "old, without IDENT switch",
      "caption": "Component side, PCB version VII, old, without IDENT switch",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-9.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2265,
          "y": 500,
          "width": 120,
          "height": 360,
          "code": "16?",
          "print": "SN74125N 7740",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2540,
          "y": 500,
          "width": 120,
          "height": 350,
          "code": "18?",
          "print": "SN7413N",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 345,
          "y": 490,
          "width": 125,
          "height": 395,
          "code": "2?",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "print not readable - Claude, 2026-12-23"
        },
        {
          "x": 1180,
          "y": 1095,
          "width": 115,
          "height": 345,
          "code": "8?",
          "print": "SN7404N M7705",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 350,
          "y": 1090,
          "width": 120,
          "height": 350,
          "code": "2?",
          "print": "SN7404N M7706",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2542,
          "y": 1093,
          "width": 115,
          "height": 347,
          "code": "18?",
          "print": "SN7474N M7714",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 905,
          "y": 1095,
          "width": 115,
          "height": 415,
          "code": "6?",
          "print": "NS 721 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2000,
          "y": 1100,
          "width": 110,
          "height": 385,
          "code": "14?",
          "print": "NS 720 DM74157N 9322",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1715,
          "y": 1115,
          "width": 120,
          "height": 345,
          "code": "12?",
          "print": "SN74153N 7714",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1455,
          "y": 1115,
          "width": 110,
          "height": 345,
          "code": "10?",
          "print": "SN74153N 7714",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2536,
          "y": 1598,
          "width": 121,
          "height": 344,
          "code": "18?",
          "print": "SN7420N M7710",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2000,
          "y": 1735,
          "width": 110,
          "height": 345,
          "code": "14?",
          "print": "SN7408N M7701",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1455,
          "y": 1730,
          "width": 110,
          "height": 345,
          "code": "10?",
          "print": "SN7400N 7718",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1725,
          "y": 1728,
          "width": 112,
          "height": 347,
          "code": "12?",
          "print": "SN7474N M7714",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 632,
          "y": 1731,
          "width": 112,
          "height": 341,
          "code": "4?",
          "print": "SN7402N F7627",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2260,
          "y": 1731,
          "width": 124,
          "height": 356,
          "code": "16?",
          "print": "SN7474N M7714",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 903,
          "y": 1734,
          "width": 112,
          "height": 386,
          "code": "6?",
          "print": "NS 721 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1173,
          "y": 1737,
          "width": 115,
          "height": 386,
          "code": "8?",
          "print": "NS 726 DM74155N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2539,
          "y": 2026,
          "width": 124,
          "height": 356,
          "code": "18?",
          "print": "SN74123N 7740",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 625,
          "y": 495,
          "width": 125,
          "height": 345,
          "print": "SN7432N 7731",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1180,
          "y": 500,
          "width": 120,
          "height": 355,
          "print": "SN7486N 7734",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1455,
          "y": 500,
          "width": 110,
          "height": 355,
          "print": "SN7430N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1705,
          "y": 500,
          "width": 135,
          "height": 390,
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "print not readable - Claude, 2026-12-23"
        },
        {
          "x": 2000,
          "y": 500,
          "width": 110,
          "height": 400,
          "print": "NS 722 DM74191N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 625,
          "y": 1095,
          "width": 120,
          "height": 415,
          "print": "NS 721 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 345,
          "y": 1730,
          "width": 120,
          "height": 355,
          "print": "SN7438N 7736",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-solder-side-VII-old-without-IDENT-switch.jpg",
      "side": "solder",
      "version": "VII",
      "variant": "old, without IDENT switch",
      "caption": "Solder side, PCB version VII, old, without IDENT switch",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-10.jpg on the board's page"
      }
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-component-side-VII-new.jpg",
      "side": "component",
      "version": "VII",
      "variant": "new",
      "caption": "Component side, PCB version VII, new",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-3.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2385,
          "y": 500,
          "width": 110,
          "height": 355,
          "code": "18?",
          "print": "SN7413N EL SALVADOR",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 545,
          "y": 510,
          "width": 110,
          "height": 345,
          "code": "4?",
          "print": "SN7432N EL SALVADOR 8022X",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2396,
          "y": 915,
          "width": 99,
          "height": 164,
          "code": "18?",
          "state": "rejected",
          "comment": "bare board - Claude, 2026-12-23"
        },
        {
          "x": 2385,
          "y": 1100,
          "width": 110,
          "height": 360,
          "code": "18?",
          "print": "F 7474PC",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2495,
          "y": 1161,
          "width": 152,
          "height": 271,
          "code": "19?",
          "state": "rejected",
          "comment": "bare board at the right edge - Claude, 2026-12-23"
        },
        {
          "x": 805,
          "y": 1100,
          "width": 110,
          "height": 380,
          "code": "6?",
          "print": "NS 7841 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2501,
          "y": 2379,
          "width": 175,
          "height": 130,
          "code": "19?",
          "state": "rejected",
          "comment": "resistor - Claude, 2026-12-23"
        },
        {
          "x": 2461,
          "y": 2510,
          "width": 215,
          "height": 144,
          "code": "19?",
          "state": "rejected",
          "comment": "bare board - Claude, 2026-12-23"
        },
        {
          "x": 504,
          "y": 2461,
          "width": 277,
          "height": 133,
          "code": "4?",
          "state": "rejected",
          "comment": "bare board - Claude, 2026-12-23"
        },
        {
          "x": 1022,
          "y": 2334,
          "width": 541,
          "height": 186,
          "code": "9?",
          "state": "rejected",
          "comment": "bare board and ND logo - Claude, 2026-12-23"
        },
        {
          "x": 1685,
          "y": 2459,
          "width": 269,
          "height": 107,
          "code": "13?",
          "state": "rejected",
          "comment": "board text, bare board - Claude, 2026-12-23"
        },
        {
          "x": 286,
          "y": 2467,
          "width": 161,
          "height": 104,
          "code": "2?",
          "state": "rejected",
          "comment": "bare board - Claude, 2026-12-23"
        },
        {
          "x": 2116,
          "y": 2444,
          "width": 96,
          "height": 138,
          "code": "16?",
          "state": "rejected",
          "comment": "bare board beside the switch block - Claude, 2026-12-23"
        },
        {
          "x": 2252,
          "y": 2507,
          "width": 99,
          "height": 133,
          "code": "17?",
          "state": "rejected",
          "comment": "bare board - Claude, 2026-12-23"
        },
        {
          "x": 275,
          "y": 525,
          "width": 110,
          "height": 340,
          "print": "F 74S157PC 8005 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1070,
          "y": 515,
          "width": 100,
          "height": 340,
          "print": "SN7486N 7814 UK",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1330,
          "y": 515,
          "width": 110,
          "height": 345,
          "print": "F 7430PC",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1590,
          "y": 530,
          "width": 110,
          "height": 350,
          "print": "SN74191N UK 7823",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1850,
          "y": 530,
          "width": 110,
          "height": 350,
          "print": "F 74191PC",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2120,
          "y": 510,
          "width": 110,
          "height": 340,
          "print": "SN74125N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 285,
          "y": 1100,
          "width": 110,
          "height": 330,
          "print": "SN7404N 8018 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 545,
          "y": 1100,
          "width": 110,
          "height": 370,
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "print not readable - Claude, 2026-12-23"
        },
        {
          "x": 1070,
          "y": 1100,
          "width": 105,
          "height": 330,
          "print": "SN7404N 8018 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1330,
          "y": 1120,
          "width": 110,
          "height": 340,
          "print": "SN74153N 8035 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1590,
          "y": 1120,
          "width": 110,
          "height": 340,
          "print": "SN74153N 8035 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1850,
          "y": 1120,
          "width": 110,
          "height": 340,
          "print": "SN74157N 8009 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 285,
          "y": 1720,
          "width": 100,
          "height": 330,
          "print": "SN7438N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 545,
          "y": 1715,
          "width": 110,
          "height": 335,
          "print": "F 7402PC 7831 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 805,
          "y": 1715,
          "width": 110,
          "height": 385,
          "print": "NS 7841 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1070,
          "y": 1740,
          "width": 105,
          "height": 330,
          "print": "F 74155PC 7948 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1330,
          "y": 1715,
          "width": 110,
          "height": 335,
          "print": "F 7400PC 8001 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1590,
          "y": 1715,
          "width": 110,
          "height": 345,
          "print": "F 7474PC 7818 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1850,
          "y": 1720,
          "width": 110,
          "height": 345,
          "print": "F 7408PC 8001 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2120,
          "y": 1720,
          "width": 110,
          "height": 340,
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "print not readable - Claude, 2026-12-23"
        },
        {
          "x": 2385,
          "y": 1590,
          "width": 110,
          "height": 340,
          "print": "F 7420PC QM 7818 SINGAPORE",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2390,
          "y": 2010,
          "width": 110,
          "height": 340,
          "print": "SN74123N F 7801",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-solder-side-VII-new.jpg",
      "side": "solder",
      "version": "VII",
      "variant": "new",
      "caption": "Solder side, PCB version VII, new",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-4.jpg on the board's page"
      }
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-component-side-VII-new-without-IDENT-switch.jpg",
      "side": "component",
      "version": "VII",
      "variant": "new, without IDENT switch",
      "caption": "Component side, PCB version VII, new, without IDENT switch",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-11.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2460,
          "y": 480,
          "width": 115,
          "height": 340,
          "code": "18?",
          "print": "SN7413N EL SALVADOR 227X",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 300,
          "y": 500,
          "width": 120,
          "height": 340,
          "code": "2?",
          "print": "SN74S157N 7915",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1110,
          "y": 490,
          "width": 120,
          "height": 335,
          "code": "8?",
          "print": "F 7486PC 8040 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1380,
          "y": 500,
          "width": 120,
          "height": 330,
          "code": "10?",
          "print": "NS P8338 DM7430N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1910,
          "y": 510,
          "width": 125,
          "height": 340,
          "code": "14?",
          "print": "SN74191N 8035 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1640,
          "y": 505,
          "width": 120,
          "height": 340,
          "code": "12?",
          "print": "SN74191N 8035 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2190,
          "y": 490,
          "width": 115,
          "height": 340,
          "code": "16?",
          "print": "F 74125PC 11343 SINGAPORE",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 310,
          "y": 1070,
          "width": 120,
          "height": 330,
          "code": "2?",
          "print": "SN7404N 240B ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2460,
          "y": 1070,
          "width": 115,
          "height": 330,
          "code": "18?",
          "print": "F 7474PC 11216 SINGAPORE",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1120,
          "y": 1075,
          "width": 110,
          "height": 330,
          "code": "8?",
          "print": "SN7404N 240B ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 585,
          "y": 1095,
          "width": 115,
          "height": 330,
          "code": "4?",
          "print": "DS8831N MALAYSIA 7945X",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 850,
          "y": 1095,
          "width": 115,
          "height": 335,
          "code": "6?",
          "print": "DS8831N MALAYSIA 7945X",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1646,
          "y": 1091,
          "width": 128,
          "height": 354,
          "code": "12?",
          "print": "SN74153N 8201X ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1385,
          "y": 1100,
          "width": 115,
          "height": 330,
          "code": "10?",
          "print": "SN74153N 8201X ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1382,
          "y": 1227,
          "width": 128,
          "height": 221,
          "code": "10?",
          "state": "rejected",
          "comment": "half-chip box, the same chip as box 14 - Claude, 2026-12-23"
        },
        {
          "x": 1914,
          "y": 1094,
          "width": 133,
          "height": 349,
          "code": "14?",
          "print": "SN74157N 306X ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2447,
          "y": 1562,
          "width": 145,
          "height": 340,
          "code": "18?",
          "print": "SN7420N EL SALVADOR 319A",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1910,
          "y": 1700,
          "width": 120,
          "height": 340,
          "code": "14?",
          "print": "SN7408N EL SALVADOR 245A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 305,
          "y": 1705,
          "width": 115,
          "height": 335,
          "code": "2?",
          "print": "SN7438N PHILIPPINES 406D",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 581,
          "y": 1693,
          "width": 139,
          "height": 337,
          "code": "4?",
          "print": "SN7402N EL SALVADOR 245B",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1643,
          "y": 1693,
          "width": 145,
          "height": 337,
          "code": "12?",
          "print": "F 7474PC 11216 SINGAPORE",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 845,
          "y": 1715,
          "width": 130,
          "height": 345,
          "code": "6?",
          "print": "DS8831N MALAYSIA 7945X",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 849,
          "y": 1899,
          "width": 136,
          "height": 160,
          "code": "6?",
          "state": "rejected",
          "comment": "half-chip box, the same chip as box 22 - Claude, 2026-12-23"
        },
        {
          "x": 2176,
          "y": 1696,
          "width": 139,
          "height": 346,
          "code": "16?",
          "print": "F 7474PC 11216 SINGAPORE",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1117,
          "y": 1722,
          "width": 142,
          "height": 334,
          "code": "8?",
          "print": "SN74155N 8124",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2441,
          "y": 1990,
          "width": 148,
          "height": 369,
          "code": "18?",
          "print": "F 74123PC 8235 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 580,
          "y": 495,
          "width": 115,
          "height": 325,
          "print": "SN7432N 8019",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1380,
          "y": 1700,
          "width": 120,
          "height": 340,
          "print": "SN7400N PORTUGAL 8249B",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-solder-side-VII-new-without-IDENT-switch.jpg",
      "side": "solder",
      "version": "VII",
      "variant": "new, without IDENT switch",
      "caption": "Solder side, PCB version VII, new, without IDENT switch",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-12.jpg on the board's page"
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "TAPE READER INTERFACE",
      "source": 1,
      "sheetNumber": "2A18"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2447,
      "y": 845,
      "width": 86,
      "height": 352,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.919
    },
    {
      "source": 1,
      "x": 2509,
      "y": 258,
      "width": 89,
      "height": 353,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.911
    },
    {
      "source": 1,
      "x": 1978,
      "y": 1663,
      "width": 87,
      "height": 352,
      "kind": "chip",
      "ref": "14A",
      "by": "tool",
      "score": 0.83
    },
    {
      "source": 1,
      "x": 515,
      "y": 269,
      "width": 88,
      "height": 294,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.511
    },
    {
      "source": 1,
      "x": 1982,
      "y": 1163,
      "width": 87,
      "height": 354,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.855
    },
    {
      "source": 1,
      "x": 2443,
      "y": 1373,
      "width": 87,
      "height": 294,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.796
    },
    {
      "source": 1,
      "x": 3130,
      "y": 1353,
      "width": 85,
      "height": 320,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.721
    },
    {
      "source": 1,
      "x": 3128,
      "y": 163,
      "width": 89,
      "height": 327,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0.674
    },
    {
      "source": 1,
      "x": 2439,
      "y": 1810,
      "width": 89,
      "height": 293,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.413
    },
    {
      "source": 1,
      "x": 1245,
      "y": 1393,
      "width": 88,
      "height": 176,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.403
    },
    {
      "source": 1,
      "x": 1242,
      "y": 1803,
      "width": 89,
      "height": 177,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.339
    },
    {
      "source": 1,
      "x": 3132,
      "y": 851,
      "width": 88,
      "height": 322,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.818
    },
    {
      "source": 1,
      "x": 682,
      "y": 1800,
      "width": 88,
      "height": 177,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.376
    },
    {
      "source": 1,
      "x": 510,
      "y": 740,
      "width": 63,
      "height": 60,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.752
    },
    {
      "source": 1,
      "x": 511,
      "y": 1093,
      "width": 60,
      "height": 60,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.748
    },
    {
      "source": 1,
      "x": 511,
      "y": 977,
      "width": 60,
      "height": 58,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.722
    },
    {
      "source": 1,
      "x": 511,
      "y": 860,
      "width": 60,
      "height": 55,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.72
    },
    {
      "source": 1,
      "x": 1371,
      "y": 728,
      "width": 32,
      "height": 119,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.313
    },
    {
      "source": 1,
      "x": 1371,
      "y": 910,
      "width": 32,
      "height": 113,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.362
    },
    {
      "source": 1,
      "x": 745,
      "y": 1067,
      "width": 32,
      "height": 235,
      "kind": "gate",
      "ref": "10A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.461
    },
    {
      "source": 1,
      "x": 1125,
      "y": 1597,
      "width": 62,
      "height": 58,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.424
    },
    {
      "source": 1,
      "x": 508,
      "y": 1447,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.383
    },
    {
      "source": 1,
      "x": 2683,
      "y": 628,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.352
    },
    {
      "source": 1,
      "x": 895,
      "y": 950,
      "width": 58,
      "height": 58,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.301
    },
    {
      "source": 1,
      "x": 683,
      "y": 1521,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "ref": "14C",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.365
    },
    {
      "source": 1,
      "x": 1015,
      "y": 418,
      "width": 60,
      "height": 59,
      "kind": "gate",
      "ref": "14C",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.457
    },
    {
      "source": 1,
      "x": 1819,
      "y": 375,
      "width": 55,
      "height": 62,
      "kind": "gate",
      "ref": "14C",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.494
    },
    {
      "source": 1,
      "x": 507,
      "y": 1710,
      "width": 58,
      "height": 59,
      "kind": "gate",
      "ref": "14C",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.589
    },
    {
      "source": 1,
      "x": 2157,
      "y": 343,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.371
    },
    {
      "source": 1,
      "x": 2275,
      "y": 167,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "ref": "10C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.424
    },
    {
      "source": 1,
      "x": 1017,
      "y": 271,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "ref": "10C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.412
    },
    {
      "source": 1,
      "x": 2273,
      "y": 549,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "ref": "4C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.374
    },
    {
      "source": 1,
      "x": 1460,
      "y": 130,
      "width": 28,
      "height": 65,
      "kind": "gate",
      "ref": "4C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.338
    },
    {
      "source": 1,
      "x": 1549,
      "y": 225,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "ref": "4C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 1010,
      "y": 1138,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "4C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.359
    },
    {
      "source": 1,
      "x": 2422,
      "y": 152,
      "width": 45,
      "height": 60,
      "kind": "gate",
      "ref": "2C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.525
    },
    {
      "source": 1,
      "x": 1845,
      "y": 701,
      "width": 30,
      "height": 119,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 1491,
      "y": 715,
      "width": 32,
      "height": 118,
      "kind": "gate",
      "ref": "18A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 1375,
      "y": 520,
      "width": 30,
      "height": 120,
      "kind": "gate",
      "ref": "18A",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3013,
      "y": 1058,
      "width": 32,
      "height": 57,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.492
    },
    {
      "source": 1,
      "x": 3011,
      "y": 1353,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.608
    },
    {
      "source": 1,
      "x": 693,
      "y": 182,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "ref": "8B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.596
    },
    {
      "source": 1,
      "x": 3013,
      "y": 853,
      "width": 32,
      "height": 54,
      "kind": "gate",
      "ref": "8B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.585
    },
    {
      "source": 1,
      "x": 3010,
      "y": 1557,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "ref": "8B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.566
    },
    {
      "source": 1,
      "x": 2682,
      "y": 453,
      "width": 35,
      "height": 55,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.634
    },
    {
      "source": 1,
      "x": 2851,
      "y": 409,
      "width": 36,
      "height": 60,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.589
    },
    {
      "source": 1,
      "x": 2683,
      "y": 275,
      "width": 34,
      "height": 55,
      "kind": "gate",
      "ref": "2B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.647
    },
    {
      "source": 1,
      "x": 1120,
      "y": 1201,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "ref": "2B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.533
    },
    {
      "source": 1,
      "x": 2851,
      "y": 319,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "ref": "2B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.696
    },
    {
      "source": 1,
      "x": 1581,
      "y": 495,
      "width": 88,
      "height": 175,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1905,
      "y": 495,
      "width": 88,
      "height": 176,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1578,
      "y": 907,
      "width": 89,
      "height": 176,
      "kind": "chip",
      "ref": "18D",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 22,
        "sheetNumber": "2A18",
        "revision": "1018/VII",
        "title": "TAPE READER INTERFACE",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-5.jpg",
        "catalogueFile": "322017/322017-Component Side - PCB Version V old.jpg",
        "side": "component",
        "version": "V",
        "variant": "old",
        "caption": "Component side, PCB version V, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-6.jpg",
        "catalogueFile": "322017/322017-Solder Side - PCB Version V old.jpg",
        "side": "solder",
        "version": "V",
        "variant": "old",
        "caption": "Solder side, PCB version V, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-7.jpg",
        "catalogueFile": "322017/322017-Component Side - PCB Version VI old.jpg",
        "side": "component",
        "version": "VI",
        "variant": "old",
        "caption": "Component side, PCB version VI, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-8.jpg",
        "catalogueFile": "322017/322017-Solder Side - PCB Version VI old.jpg",
        "side": "solder",
        "version": "VI",
        "variant": "old",
        "caption": "Solder side, PCB version VI, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-1.jpg",
        "catalogueFile": "322017/322017-Component Side - PCB Version VII old.jpg",
        "side": "component",
        "version": "VII",
        "variant": "old",
        "caption": "Component side, PCB version VII, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-2.jpg",
        "catalogueFile": "322017/322017-Solder Side - PCB Version VII old.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "old",
        "caption": "Solder side, PCB version VII, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-9.jpg",
        "catalogueFile": "322017/322017-Component Side - PCB Version VII old, without IDENT switch.jpg",
        "side": "component",
        "version": "VII",
        "variant": "old, without IDENT switch",
        "caption": "Component side, PCB version VII, old, without IDENT switch"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-10.jpg",
        "catalogueFile": "322017/322017-Solder Side - PCB Version VII old, without IDENT switch.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "old, without IDENT switch",
        "caption": "Solder side, PCB version VII, old, without IDENT switch"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-3.jpg",
        "catalogueFile": "322017/322017-Component Side - PCB Version VII new.jpg",
        "side": "component",
        "version": "VII",
        "variant": "new",
        "caption": "Component side, PCB version VII, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-4.jpg",
        "catalogueFile": "322017/322017-Solder Side - PCB Version VII new.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "new",
        "caption": "Solder side, PCB version VII, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-11.jpg",
        "catalogueFile": "322017/322017-Component Side - PCB Version VII new, without IDENT switch.jpg",
        "side": "component",
        "version": "VII",
        "variant": "new, without IDENT switch",
        "caption": "Component side, PCB version VII, new, without IDENT switch"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-12.jpg",
        "catalogueFile": "322017/322017-Solder Side - PCB Version VII new, without IDENT switch.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "new, without IDENT switch",
        "caption": "Solder side, PCB version VII, new, without IDENT switch"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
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
        "text": "Cards with only interrupt signal names (level inferred from the name): the drawing shows BINT12 pin 35; the catalogue says level 12",
        "source": "NORD-10 drawings book",
        "confidence": "inferred",
        "status": "level inferred from the interrupt signal name"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 2447,
      "y": 845,
      "width": 86,
      "height": 352,
      "kind": "chip",
      "code": "14B",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.919,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157 (1 pk in the parts list)",
      "found": {
        "x": 2438,
        "y": 724,
        "width": 113,
        "height": 603
      }
    },
    {
      "source": 1,
      "x": 2509,
      "y": 258,
      "width": 89,
      "height": 353,
      "kind": "chip",
      "code": "2A",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.911,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S157 (1 pk in the parts list)",
      "found": {
        "x": 2507,
        "y": 206,
        "width": 93,
        "height": 471
      }
    },
    {
      "source": 1,
      "x": 1978,
      "y": 1663,
      "width": 87,
      "height": 352,
      "kind": "chip",
      "code": "14A",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.83,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74191 (2 pk in the parts list: 12A, 14A)",
      "found": {
        "x": 1978,
        "y": 1620,
        "width": 88,
        "height": 444
      }
    },
    {
      "source": 1,
      "x": 515,
      "y": 269,
      "width": 88,
      "height": 294,
      "kind": "chip",
      "code": "8C",
      "type": "74155",
      "readBy": "a person, 2026-12-24",
      "score": 0.511,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74155 (1 pk in the parts list)",
      "found": {
        "x": 507,
        "y": 237,
        "width": 110,
        "height": 324
      }
    },
    {
      "source": 1,
      "x": 1982,
      "y": 1163,
      "width": 87,
      "height": 354,
      "kind": "chip",
      "code": "12A",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.855,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74191 (2 pk in the parts list: 12A, 14A)",
      "found": {
        "x": 1986,
        "y": 1142,
        "width": 81,
        "height": 431
      }
    },
    {
      "source": 1,
      "x": 2443,
      "y": 1373,
      "width": 87,
      "height": 294,
      "kind": "chip",
      "code": "12B",
      "type": "74153",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.796,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153 (2 pk in the parts list: 12B, 10B)",
      "found": {
        "x": 2442,
        "y": 1327,
        "width": 87,
        "height": 397
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3130,
      "y": 1353,
      "width": 85,
      "height": 320,
      "kind": "chip",
      "code": "6B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.721,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM8831 (3 pk in the parts list: 6C, 4B, 6B)",
      "found": {
        "x": 3127,
        "y": 1346,
        "width": 87,
        "height": 329
      }
    },
    {
      "source": 1,
      "x": 3128,
      "y": 163,
      "width": 89,
      "height": 327,
      "kind": "chip",
      "code": "6C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM8831 (3 pk in the parts list: 6C, 4B, 6B)",
      "found": {
        "x": 3125,
        "y": 169,
        "width": 91,
        "height": 307
      }
    },
    {
      "source": 1,
      "x": 2439,
      "y": 1810,
      "width": 89,
      "height": 293,
      "kind": "chip",
      "code": "10B",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153 (2 pk in the parts list: 12B, 10B)",
      "found": {
        "x": 2441,
        "y": 1786,
        "width": 89,
        "height": 305
      }
    },
    {
      "source": 1,
      "x": 1245,
      "y": 1393,
      "width": 88,
      "height": 176,
      "kind": "chip",
      "code": "16C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7474 (3 pk in the parts list: 18B, 16C, 12C)",
      "found": {
        "x": 1246,
        "y": 1361,
        "width": 88,
        "height": 274
      }
    },
    {
      "source": 1,
      "x": 1242,
      "y": 1803,
      "width": 89,
      "height": 177,
      "kind": "chip",
      "code": "16C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7474 (3 pk in the parts list: 18B, 16C, 12C)",
      "found": {
        "x": 1244,
        "y": 1776,
        "width": 92,
        "height": 259
      }
    },
    {
      "source": 1,
      "x": 3132,
      "y": 851,
      "width": 88,
      "height": 322,
      "kind": "chip",
      "code": "4B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.818,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM8831 (3 pk in the parts list: 6C, 4B, 6B)",
      "found": {
        "x": 3134,
        "y": 877,
        "width": 88,
        "height": 267
      }
    },
    {
      "source": 1,
      "x": 682,
      "y": 1800,
      "width": 88,
      "height": 177,
      "kind": "chip",
      "code": "12C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.376,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7474 (3 pk in the parts list: 18B, 16C, 12C)",
      "found": {
        "x": 685,
        "y": 1790,
        "width": 91,
        "height": 216
      }
    },
    {
      "source": 1,
      "x": 510,
      "y": 740,
      "width": 63,
      "height": 60,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.752,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign, 2 inputs: 7486 exclusive-OR (1 pk in the parts list: 8A)",
      "found": {
        "x": 506,
        "y": 739,
        "width": 69,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1371,
      "y": 728,
      "width": 32,
      "height": 119,
      "kind": "gate",
      "gate": "nor",
      "code": "16A",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input box with a cross: 7425 NOR with strobe (1 pk in the parts list: 16A)",
      "found": {
        "x": 1348,
        "y": 737,
        "width": 52,
        "height": 90
      }
    },
    {
      "source": 1,
      "x": 745,
      "y": 1067,
      "width": 32,
      "height": 235,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.461,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8-input NAND: 7430 (1 pk in the parts list: 10A)",
      "found": {
        "x": 741,
        "y": 1130,
        "width": 40,
        "height": 111
      }
    },
    {
      "source": 1,
      "x": 1125,
      "y": 1597,
      "width": 62,
      "height": 58,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.424,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR (1 pk in the parts list: 4A)",
      "found": {
        "x": 1125,
        "y": 1593,
        "width": 65,
        "height": 66
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1371,
      "y": 910,
      "width": 32,
      "height": 113,
      "kind": "gate",
      "gate": "nor",
      "code": "16A",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.362,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input box with a cross: 7425 NOR with strobe (1 pk in the parts list: 16A)",
      "found": {
        "x": 1369,
        "y": 910,
        "width": 40,
        "height": 105
      }
    },
    {
      "source": 1,
      "x": 508,
      "y": 1447,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.383,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR (1 pk in the parts list: 4A)",
      "found": {
        "x": 506,
        "y": 1447,
        "width": 66,
        "height": 63
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2683,
      "y": 628,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.352,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR (1 pk in the parts list: 4A)",
      "found": {
        "x": 2683,
        "y": 627,
        "width": 62,
        "height": 63
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 683,
      "y": 1521,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "14C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.365,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half, 2 inputs: 7408 AND (1 pk in the parts list: 14C)",
      "found": {
        "x": 669,
        "y": 1528,
        "width": 65,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1015,
      "y": 418,
      "width": 60,
      "height": 59,
      "kind": "gate",
      "gate": "and",
      "code": "14C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.457,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half, 2 inputs: 7408 AND (1 pk in the parts list: 14C)",
      "found": {
        "x": 1015,
        "y": 416,
        "width": 61,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1819,
      "y": 375,
      "width": 55,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "14C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half, 2 inputs: 7408 AND (1 pk in the parts list: 14C)",
      "found": {
        "x": 1820,
        "y": 374,
        "width": 53,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 511,
      "y": 1093,
      "width": 60,
      "height": 60,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.748,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign, 2 inputs: 7486 exclusive-OR (1 pk in the parts list: 8A)",
      "found": {
        "x": 514,
        "y": 1090,
        "width": 50,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2157,
      "y": 343,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (1 pk in the parts list: 10C)",
      "found": {
        "x": 2148,
        "y": 352,
        "width": 51,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2273,
      "y": 549,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 4C)",
      "found": {
        "x": 2250,
        "y": 543,
        "width": 47,
        "height": 61
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1460,
      "y": 130,
      "width": 28,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "4C",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 4C)",
      "found": {
        "x": 1446,
        "y": 123,
        "width": 40,
        "height": 71
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 511,
      "y": 977,
      "width": 60,
      "height": 58,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.722,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign, 2 inputs: 7486 exclusive-OR (1 pk in the parts list: 8A)",
      "found": {
        "x": 516,
        "y": 977,
        "width": 48,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2422,
      "y": 152,
      "width": 45,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a centre line and a pointed end, 2 inputs: 7438 NAND buffer, open collector (1 pk in the parts list: 2C)",
      "found": {
        "x": 2415,
        "y": 152,
        "width": 46,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 507,
      "y": 1710,
      "width": 58,
      "height": 59,
      "kind": "gate",
      "gate": "and",
      "code": "14C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.589,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half, 2 inputs: 7408 AND (1 pk in the parts list: 14C)",
      "found": {
        "x": 508,
        "y": 1712,
        "width": 53,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1549,
      "y": 225,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "4C",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 4C)",
      "found": {
        "x": 1532,
        "y": 221,
        "width": 45,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 895,
      "y": 950,
      "width": 58,
      "height": 58,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR (1 pk in the parts list: 4A)",
      "found": {
        "x": 910,
        "y": 951,
        "width": 54,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1845,
      "y": 701,
      "width": 30,
      "height": 119,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input NAND: 7420 (1 pk in the parts list: 18C; one half drawn)",
      "found": {
        "x": 1844,
        "y": 720,
        "width": 34,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 1010,
      "y": 1138,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "4C",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.359,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 4C)",
      "found": {
        "x": 1008,
        "y": 1135,
        "width": 35,
        "height": 69
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1491,
      "y": 715,
      "width": 32,
      "height": 118,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input Schmitt NAND: 7413 (1 pk in the parts list: 18A)",
      "found": {
        "x": 1488,
        "y": 746,
        "width": 36,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 3013,
      "y": 1058,
      "width": 32,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.492,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 3011,
        "y": 1057,
        "width": 39,
        "height": 59
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2682,
      "y": 453,
      "width": 35,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 2680,
        "y": 453,
        "width": 45,
        "height": 50
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2851,
      "y": 409,
      "width": 36,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.589,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 2851,
        "y": 410,
        "width": 38,
        "height": 58
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2394,
      "y": 95,
      "width": 41,
      "height": 53,
      "kind": "gate",
      "gate": "or",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.3,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: pin number 1 and the code text of the buffer 2C",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2683,
      "y": 275,
      "width": 34,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.647,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 2683,
        "y": 274,
        "width": 38,
        "height": 56
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2275,
      "y": 167,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.424,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (1 pk in the parts list: 10C)",
      "found": {
        "x": 2274,
        "y": 166,
        "width": 32,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 3011,
      "y": 1353,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.608,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 3010,
        "y": 1353,
        "width": 40,
        "height": 51
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 693,
      "y": 182,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.596,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 693,
        "y": 182,
        "width": 34,
        "height": 58
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1120,
      "y": 1201,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 1121,
        "y": 1204,
        "width": 37,
        "height": 53
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 511,
      "y": 860,
      "width": 60,
      "height": 55,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.72,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign, 2 inputs: 7486 exclusive-OR (1 pk in the parts list: 8A)",
      "found": {
        "x": 518,
        "y": 865,
        "width": 45,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 1017,
      "y": 271,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.412,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (1 pk in the parts list: 10C)",
      "found": {
        "x": 1018,
        "y": 271,
        "width": 31,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 3013,
      "y": 853,
      "width": 32,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.585,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 3012,
        "y": 856,
        "width": 42,
        "height": 45
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2851,
      "y": 319,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.696,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 2852,
        "y": 321,
        "width": 37,
        "height": 51
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3010,
      "y": 1557,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.566,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 3011,
        "y": 1557,
        "width": 32,
        "height": 57
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1581,
      "y": 495,
      "width": 88,
      "height": 175,
      "kind": "chip",
      "code": "18B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 7474 (3 pk in the parts list: 18B, 16C, 12C)"
    },
    {
      "source": 1,
      "x": 1905,
      "y": 495,
      "width": 88,
      "height": 176,
      "kind": "chip",
      "code": "18B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 7474 (3 pk in the parts list: 18B, 16C, 12C)"
    },
    {
      "source": 1,
      "x": 1578,
      "y": 907,
      "width": 89,
      "height": 176,
      "kind": "chip",
      "code": "18D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot 74123 (1 pk in the parts list: 18D; one half drawn)"
    },
    {
      "source": 1,
      "x": 1080,
      "y": 928,
      "width": 80,
      "height": 132,
      "kind": "chip",
      "code": "15E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "switch block with 4 levers, counted as 1 pk SWITCH in the parts list; no catalogue file, type left empty"
    },
    {
      "source": 1,
      "x": 1375,
      "y": 520,
      "width": 30,
      "height": 120,
      "kind": "gate",
      "code": "18A",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; 4-input Schmitt NAND: 7413 (1 pk in the parts list: 18A)"
    }
  ]
}
