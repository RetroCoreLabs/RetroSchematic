{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:16:42Z"
  },
  "sheet": {
    "id": "2A12",
    "title": "RACK DRIVER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 15
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 1 pk 7402, 1 7404, 1 7437, 1 7483, 2 7485, 1 74S158, 2 74175, 1 DM8123, 1 DM8551, 1 DM8599, 9 DM8820A, 13 DM8831; 34 pk; 80 term. Above it: \"1 of 1K resistor package\". The reading has the same 34 chips and 80 circled plug pins.\nsheet 1: Types printed in the box: 8831 in 6A, 6B, 8A, 8B; 7483 in 8C; 74S158 in 8D; 8599 in 4D; 8551 in 4C; 74175 in 2B and 4B; 7485 in 4A and 2A; 8123 in 2D.\nsheet 1: Types NOT printed at the symbol, taken from the parts list (on the inferred line). Each kind of symbol with no type is drawn at exactly as many positions as one line of the list, and the pin numbers printed at every one fit the catalogue file. Receiver boxes (two inputs marked - and +, a third pin between them, one output, one pin under the box) at 12C, 16C, 14C, 18C, 12A, 16A, 14A, 18A, 10A: 9 = DM8820A, written 8820A as the list prints it (pins 1, 2, 3, 4, 6 and 13, 12, 11, 10, 8). Driver boxes (one input on two pins, two outputs, two pins under the box) at 12D, 16D, 14D, 18D, 12B, 16B, 14B, 18B, 10B: with the four boxes that print 8831 these make 13 = DM8831 (pins 4, 6, 5, 3, 2, 1 and 10, 12, 11, 13, 14, 15). The four two-input gates marked 2C: 7437 (pins 9,10>8 4,5>6 1,2>3 12,13>11). The six boxes with one diagonal marked 10C: 7404 (pins 13>12 1>2 3>4 9>8 5>6 11>10). The four boxes with a cross marked 10D: 7402 (pins 2,3>1 5,6>4 8,9>10 11,12>13).\nsheet 1: The 8831 and 8820A boxes have no gate lines; their pins are in the nets.\nsheet 1: No supply pins of the chips (+5V and ground of the package) are drawn on this page; none are written.\nsheet 1: The circled numbers are written as pins of P with no connector file: the names printed at the circles are this card's own (BD0 at 20, BD1 at 22, BA0 at 40, RBR at 36, EDE at 32, BDE at 34), not the bus names the file nord10-io-card-backplane gives those pin numbers (BD7 at 20, BD9 at 22, BA6 at 40, BA3 at 36, BA0 at 32, BA2 at 34), and no supply circle is drawn. 80 circles are read, the same number as the 80 term. of the parts list.\nsheet 1: 6C: an empty box at the left edge with 6C in it and the text \"13 - 1K RESISTORS\" above it; the parts list prints \"1 of 1K resistor package\". No pin numbers of the package are printed anywhere, so the package is not written as a part. Each resistor of it that is drawn carries a small number from 1 to 13; it is written as the single resistor R-6C-<that number>. Pin 1 is the supply end, pin 2 the end on the signal line (the drawing prints no pin numbers for them).\nsheet 1: Drawn as a full resistor box: number 12 (on the ID8 line at circle 53, no value printed at it), 9 \"1k\" (BD0 line), 13 \"1k\" (circle 55 line), 3 \"1k\" (BA0 line), 7 \"1k\" (the joined pins 1, 3, 8, 10 of 8C), 1 \"1k\" (to the flag with the Greek letter gamma). The supply end of 7 and of 1 carries the text +5V. The supply end of 12, 9, 13 and 3 is a bare bar with no text: those four pins are OPEN.\nsheet 1: Drawn only as a dot on the line with a short stem to a small U-shaped mark and a number beside it: 5 (BD1 line), 4 (BD2 line), 8 (BD3 line), 10 (BA1 line), 11 (BA2 line; the number is small and reads like an M), 2 (BA3 line). They are written as resistors of the package 6C because the number is one of the same series 1-13; that they are 1k resistors is worked out, not printed at them (inferred line). Their other end is not drawn: OPEN. Number 6 of the series is not found on the page.\nsheet 1: R-6C-12: the value is not printed at it; 1k comes from the text \"13 - 1K RESISTORS\" at 6C (inferred line).\nsheet 1: R-4D-1: a resistor box with the text 10k and no number, from a bar with the text +5V to the wire of 4D pin 1 (circle 47, BA11). The change list prints \"10k i forb. m. 4D1 tegn. 13.11.73\" (10k in connection with 4D1 drawn in).\nsheet 1: Each receiver: the - input and the pin between the inputs (2 or 12) are joined by a dot and a branch on the line with level 1 (MD0L to 12C pins 1 and 2, and so on); the + input is on the line with level 0.\nsheet 1: The line of circle 68 (MD0L) has a dot at 12C pin 1 and runs down to a dot on the wire from 10B pin 11 to 12D pin 5; the line of circle 69 (MD0L~) runs down to a dot on the wire from 10B pin 13 to 12D pin 3. So the outputs 13 and 11 of the left half of 10B are on the MD0L pair together with the outputs 3 and 5 of 12D, as drawn.\nsheet 1: 10B left half: inputs 12 and 10 are joined by a dot and go to a ground symbol (change list: \"10B12,10 til GND istf.\" the gamma flag, 1.10.73). Pins 14 and 15 under the box are joined by a dot and go to the line of circle 53.\nsheet 1: Circle 53: the name reads ID8 with level 0 (the first letter is a bare stroke, I or 1).\nsheet 1: 12D pin 1 goes down and left to the output 12 of the 10C inverter; that wire crosses the MD1L and MD1L~ lines with no dot. 12D pin 2 is on the MIN~ wire that comes down from 12C pins 4 and 10 (dots).\nsheet 1: 16D pin 14 runs left and down to 16C pins 4 and 10 (dots) and the name EIN, level 1; 16D pin 2 carries the name EIN (level 1) only.\nsheet 1: 18D pin 13: its wire runs right and up and ends in a dot on the line of circle 94 (ED3L, level 1), beside the dot of the wire from 18D pin 11 on the same line; it crosses the line of circle 95 (ED3L, level 0) with no dot. As drawn the two outputs 11 and 13 of the pair would be tied together on ED3L and circle 95 would have no driver. At the seven other pairs of the page the second output is on the level 0 line (16D pin 13 on circle 91, 18B pin 13 on circle 85). The pin is left OPEN and not put on either line.\nsheet 1: 6A, 6B, 8A, 8B: pins 7 and 9 are joined by a dot and go to a ground symbol. The numbers of the pins above and below a box stand to the left of their own wire.\nsheet 1: Each BD line (circles 20, 22, 24, 26) has a dot with a branch to an open diamond with no name; the inputs of 6A carry the names BD0 ... BD3 (level 0).\nsheet 1: LA0, LA1, LA2, LA3 (level 1): each 2C output goes to its circle (8, 9, 14, 15) and to an open diamond.\nsheet 1: The MAE~ wire to 14B pin 2 crosses the MA2L and MA2L~ lines with no dot.\nsheet 1: 8B stands in a dashed frame with the text \"Removed on card for bits 12-15 (B4)\".\nsheet 1: 8A pin 10: the name reads BA3 with a 3 drawn like a 5 or an S; it is the fourth of the row BA0, BA1, BA2 and no BA5 is on the page. Written BA3~, inferred.\nsheet 1: The LA0~ vertical ends in a dot on the wire from 8A pin 13 to 8B pin 10, the LA1~ vertical in a dot on the wire from 8A pin 3 to 8B pin 6. The LA2~ vertical starts at 2C pins 1 and 2 below them; it is a different wire.\nsheet 1: Circles 76, 77, 54, 55, 56, 57 and 48 have no name printed; their nets are named after a pin. 10B pins 1 and 2 are joined by a dot on the wire of circle 48.\nsheet 1: 8C: pins 1, 3, 8 and 10 are joined by dots on one vertical wire that goes through the 1k resistor numbered 7 to a bar with the text +5V.\nsheet 1: 4C pin 15: a wire up and to the right that ends in a bold plus sign with no text. No voltage or name is printed: OPEN.\nsheet 1: 4C pins 1 and 2 are joined by a dot on the wire of circle 23 (ME, level 0); pins 9 and 10 are joined by a dot and go to a ground symbol. 4D pin 2 goes to a ground symbol.\nsheet 1: The outputs of 4C end in open diamonds LA3 ... LA0 (level 0), the same names as the LA lines between 8A and 8B.\nsheet 1: GAMMA: the 1k resistor numbered 1 goes from a bar with the text +5V to an open diamond with the Greek letter gamma; no other end on the page carries that letter (the change list says 10B pins 12 and 10 went to ground in its place).\nsheet 1: RBR~ (circle 36), BDE~ (circle 34) and BAE~ (circle 49) each have a branch to an open diamond with no name.\nsheet 1: 10D pins 8 and 9 are joined by a dot on the output of 10D pin 4.\nOPEN, pins not settled from the drawing (left out of every net): 18D.13 4C.15 R-6C-10.1 R-6C-11.1 R-6C-12.1 R-6C-13.1 R-6C-2.1 R-6C-3.1 R-6C-4.1 R-6C-5.1 R-6C-8.1 R-6C-9.1"
  },
  "parts": [
    {
      "ref": "4C",
      "type": "8551",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "8599",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7485",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "8123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7483",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "7485",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "8831",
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
      "ref": "6A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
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
      "ref": "10B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "8831",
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
      "ref": "14D",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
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
      "ref": "18B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7404",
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
      "ref": "18D",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "74S158",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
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
      "ref": "12A",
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
      "ref": "14A",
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
      "ref": "16A",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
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
      "ref": "18C",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "R-4D-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-10",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-11",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-12",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-13",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-2",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-3",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-4",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-5",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-7",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-8",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-9",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "2C/8",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2C/6",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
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
    },
    {
      "id": "2C/11",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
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
      "id": "10D/10",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10D/13",
      "part": "10D",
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
      "name": "MD0L",
      "active": "high",
      "pins": [
        {
          "at": "P.68",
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
          "at": "12D.5",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD0L",
      "active": "low",
      "printed": "MD0L~",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "12D.3",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD1L",
      "active": "high",
      "pins": [
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "12C.12",
          "confidence": "read"
        },
        {
          "at": "12D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD1L",
      "active": "low",
      "printed": "MD1L~",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "12D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD0",
      "active": "low",
      "printed": "LD0~",
      "pins": [
        {
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "16D.4",
          "confidence": "read"
        },
        {
          "at": "16D.6",
          "confidence": "read"
        },
        {
          "at": "12D.4",
          "confidence": "read"
        },
        {
          "at": "12D.6",
          "confidence": "read"
        },
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "8D.11",
          "confidence": "read"
        },
        {
          "at": "2B.13",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "2D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD1",
      "active": "low",
      "printed": "LD1~",
      "pins": [
        {
          "at": "12C.8",
          "confidence": "read"
        },
        {
          "at": "16D.12",
          "confidence": "read"
        },
        {
          "at": "16D.10",
          "confidence": "read"
        },
        {
          "at": "12D.12",
          "confidence": "read"
        },
        {
          "at": "12D.10",
          "confidence": "read"
        },
        {
          "at": "16C.8",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        },
        {
          "at": "8D.5",
          "confidence": "read"
        },
        {
          "at": "2B.12",
          "confidence": "read"
        },
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "2D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIN",
      "active": "low",
      "printed": "MIN~",
      "pins": [
        {
          "at": "12C.4",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "12D.2",
          "confidence": "read"
        },
        {
          "at": "12D.14",
          "confidence": "read"
        },
        {
          "at": "14D.2",
          "confidence": "read"
        },
        {
          "at": "14D.14",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "14C.10",
          "confidence": "read"
        },
        {
          "at": "10D.13",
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
          "at": "12D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED0L",
      "active": "high",
      "pins": [
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "16D.5",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED0L",
      "active": "low",
      "printed": "ED0L~",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "16D.3",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED1L",
      "active": "high",
      "pins": [
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "16D.11",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED1L",
      "active": "low",
      "printed": "ED1L~",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "16D.13",
          "confidence": "read"
        },
        {
          "at": "16C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIN",
      "active": "high",
      "pins": [
        {
          "at": "16D.2",
          "confidence": "read"
        },
        {
          "at": "16D.14",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "18C.10",
          "confidence": "read"
        },
        {
          "at": "18D.2",
          "confidence": "read"
        },
        {
          "at": "18D.14",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "10D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "16D.1",
          "confidence": "read"
        },
        {
          "at": "16D.15",
          "confidence": "read"
        },
        {
          "at": "12D.15",
          "confidence": "read"
        },
        {
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "14D.1",
          "confidence": "read"
        },
        {
          "at": "14D.15",
          "confidence": "read"
        },
        {
          "at": "18D.1",
          "confidence": "read"
        },
        {
          "at": "18D.15",
          "confidence": "read"
        },
        {
          "at": "6A.7",
          "confidence": "read"
        },
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "6B.7",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "6B.15",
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
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "16B.15",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "14B.15",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        },
        {
          "at": "18B.15",
          "confidence": "read"
        },
        {
          "at": "8A.7",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "8A.15",
          "confidence": "read"
        },
        {
          "at": "8B.7",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "8B.15",
          "confidence": "read"
        },
        {
          "at": "8D.15",
          "confidence": "read"
        },
        {
          "at": "4D.2",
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
      "name": "ID8",
      "active": "low",
      "printed": "ID8~",
      "pins": [
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "R-6C-12.2",
          "confidence": "read"
        },
        {
          "at": "10B.14",
          "confidence": "read"
        },
        {
          "at": "10B.15",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD2L",
      "active": "high",
      "pins": [
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "14D.5",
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
      "name": "MD2L",
      "active": "low",
      "printed": "MD2L~",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "14D.3",
          "confidence": "read"
        },
        {
          "at": "14C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD3L",
      "active": "high",
      "pins": [
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "14D.11",
          "confidence": "read"
        },
        {
          "at": "14C.13",
          "confidence": "read"
        },
        {
          "at": "14C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD3L",
      "active": "low",
      "printed": "MD3L~",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "14D.13",
          "confidence": "read"
        },
        {
          "at": "14C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD2",
      "active": "low",
      "printed": "LD2~",
      "pins": [
        {
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "6B.6",
          "confidence": "read"
        },
        {
          "at": "14D.6",
          "confidence": "read"
        },
        {
          "at": "14D.4",
          "confidence": "read"
        },
        {
          "at": "18C.6",
          "confidence": "read"
        },
        {
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "18D.6",
          "confidence": "read"
        },
        {
          "at": "18D.4",
          "confidence": "read"
        },
        {
          "at": "8D.2",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        },
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "2D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD3",
      "active": "low",
      "printed": "LD3~",
      "pins": [
        {
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "14D.10",
          "confidence": "read"
        },
        {
          "at": "14D.12",
          "confidence": "read"
        },
        {
          "at": "18C.8",
          "confidence": "read"
        },
        {
          "at": "14C.8",
          "confidence": "read"
        },
        {
          "at": "18D.10",
          "confidence": "read"
        },
        {
          "at": "18D.12",
          "confidence": "read"
        },
        {
          "at": "8D.14",
          "confidence": "read"
        },
        {
          "at": "2B.4",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "2D.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED2L",
      "active": "high",
      "pins": [
        {
          "at": "P.92",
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
          "at": "18D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED2L",
      "active": "low",
      "printed": "ED2L~",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "18C.3",
          "confidence": "read"
        },
        {
          "at": "18D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED3L",
      "active": "high",
      "pins": [
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        },
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "18D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED3L",
      "active": "low",
      "printed": "ED3L~",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "18C.11",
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
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "R-6C-9.2",
          "confidence": "read"
        },
        {
          "at": "6A.10",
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
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "R-6C-5.2",
          "confidence": "read"
        },
        {
          "at": "6A.6",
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
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "R-6C-4.2",
          "confidence": "read"
        },
        {
          "at": "6A.4",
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
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "R-6C-8.2",
          "confidence": "read"
        },
        {
          "at": "6A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBR",
      "active": "high",
      "pins": [
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "6A.14",
          "confidence": "read"
        },
        {
          "at": "10D.1",
          "confidence": "read"
        },
        {
          "at": "10D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BDE",
      "active": "low",
      "printed": "BDE~",
      "pins": [
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "6A.15",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "10C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BIN",
      "active": "high",
      "pins": [
        {
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "6B.14",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "10D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA0L",
      "active": "high",
      "pins": [
        {
          "at": "P.58",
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
          "at": "12B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA0L",
      "active": "low",
      "printed": "MA0L~",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "12B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA1L",
      "active": "high",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA1L",
      "active": "low",
      "printed": "MA1L~",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MAE",
      "active": "low",
      "printed": "MAE~",
      "pins": [
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "12B.14",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "14B.14",
          "confidence": "read"
        },
        {
          "at": "14A.4",
          "confidence": "read"
        },
        {
          "at": "14A.10",
          "confidence": "read"
        },
        {
          "at": "10C.8",
          "confidence": "read"
        },
        {
          "at": "P.50",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA0",
      "active": "low",
      "printed": "LA0~",
      "pins": [
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "16B.6",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "2C.9",
          "confidence": "read"
        },
        {
          "at": "2C.10",
          "confidence": "read"
        },
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "4C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA1",
      "active": "low",
      "printed": "LA1~",
      "pins": [
        {
          "at": "12A.8",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "16B.12",
          "confidence": "read"
        },
        {
          "at": "2C.5",
          "confidence": "read"
        },
        {
          "at": "2C.4",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "16A.8",
          "confidence": "read"
        },
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "8C.7",
          "confidence": "read"
        },
        {
          "at": "4C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA0",
      "active": "high",
      "pins": [
        {
          "at": "2C.8",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA1",
      "active": "high",
      "pins": [
        {
          "at": "2C.6",
          "confidence": "read"
        },
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "2A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA0L",
      "active": "high",
      "pins": [
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "16B.5",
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
      "name": "EA0L",
      "active": "low",
      "printed": "EA0L~",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "16A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA1L",
      "active": "high",
      "pins": [
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "16B.11",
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
      "name": "EA1L",
      "active": "low",
      "printed": "EA1L~",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "16A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EAE",
      "active": "high",
      "pins": [
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "16B.14",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "16A.10",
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
          "at": "18B.2",
          "confidence": "read"
        },
        {
          "at": "18B.14",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA2L",
      "active": "high",
      "pins": [
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "14B.5",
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
      "name": "MA2L",
      "active": "low",
      "printed": "MA2L~",
      "pins": [
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA3L",
      "active": "high",
      "pins": [
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "14B.11",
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
      "name": "MA3L",
      "active": "low",
      "printed": "MA3L~",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA2",
      "active": "low",
      "printed": "LA2~",
      "pins": [
        {
          "at": "8A.5",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "2C.2",
          "confidence": "read"
        },
        {
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "18A.6",
          "confidence": "read"
        },
        {
          "at": "14A.6",
          "confidence": "read"
        },
        {
          "at": "18B.6",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "4C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA3",
      "active": "low",
      "printed": "LA3~",
      "pins": [
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "2C.12",
          "confidence": "read"
        },
        {
          "at": "2C.13",
          "confidence": "read"
        },
        {
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "18A.8",
          "confidence": "read"
        },
        {
          "at": "14A.8",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        },
        {
          "at": "8C.16",
          "confidence": "read"
        },
        {
          "at": "4C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA2",
      "active": "high",
      "pins": [
        {
          "at": "2C.3",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "4A.14",
          "confidence": "read"
        },
        {
          "at": "2A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA3",
      "active": "high",
      "pins": [
        {
          "at": "2C.11",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA2L",
      "active": "high",
      "pins": [
        {
          "at": "P.82",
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
          "at": "18B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA2L",
      "active": "low",
      "printed": "EA2L~",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "18B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA3L",
      "active": "high",
      "pins": [
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA3L",
      "active": "low",
      "printed": "EA3L~",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "18A.11",
          "confidence": "read"
        },
        {
          "at": "18B.13",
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
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "R-6C-3.2",
          "confidence": "read"
        },
        {
          "at": "8A.12",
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
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "R-6C-10.2",
          "confidence": "read"
        },
        {
          "at": "8A.4",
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
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "R-6C-11.2",
          "confidence": "read"
        },
        {
          "at": "8A.6",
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
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "R-6C-2.2",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "BAE",
      "active": "low",
      "printed": "BAE~",
      "pins": [
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "8A.14",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "10C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BAE",
      "active": "high",
      "pins": [
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "8B.14",
          "confidence": "read"
        },
        {
          "at": "10C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_13",
      "active": "none",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_11",
      "active": "none",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "10A.11",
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
          "at": "P.54",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_6",
      "active": "none",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "R-6C-13.2",
          "confidence": "read"
        },
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_5",
      "active": "none",
      "pins": [
        {
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "P.56",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_3",
      "active": "none",
      "pins": [
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_1",
      "active": "none",
      "pins": [
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_1",
      "active": "none",
      "pins": [
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "8C.8",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "R-6C-7.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-6C-7.1",
          "confidence": "read"
        },
        {
          "at": "R-4D-1.1",
          "confidence": "read"
        },
        {
          "at": "R-6C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CY4",
      "active": "low",
      "printed": "CY4~",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "8C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CY0",
      "active": "low",
      "printed": "CY0~",
      "pins": [
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "8C.13",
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
          "at": "8D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_2",
      "active": "none",
      "pins": [
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "8D.3",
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
          "at": "8D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_9",
      "active": "none",
      "pins": [
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "8D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SD",
      "active": "low",
      "printed": "SD~",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_12",
      "active": "none",
      "pins": [
        {
          "at": "8D.12",
          "confidence": "read"
        },
        {
          "at": "4D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_4",
      "active": "none",
      "pins": [
        {
          "at": "8D.4",
          "confidence": "read"
        },
        {
          "at": "4D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_7",
      "active": "none",
      "pins": [
        {
          "at": "8D.7",
          "confidence": "read"
        },
        {
          "at": "4D.4",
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
          "at": "4D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WE",
      "active": "low",
      "printed": "WE~",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "4D.3",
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
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "read"
        },
        {
          "at": "R-4D-1.2",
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
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "4D.15",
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
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "4D.14",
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
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "4D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CA3",
      "active": "low",
      "printed": "CA3~",
      "pins": [
        {
          "at": "4D.9",
          "confidence": "read"
        },
        {
          "at": "4C.14",
          "confidence": "read"
        },
        {
          "at": "2D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CA2",
      "active": "low",
      "printed": "CA2~",
      "pins": [
        {
          "at": "4D.11",
          "confidence": "read"
        },
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "2D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CA1",
      "active": "low",
      "printed": "CA1~",
      "pins": [
        {
          "at": "4D.5",
          "confidence": "read"
        },
        {
          "at": "4C.12",
          "confidence": "read"
        },
        {
          "at": "2D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CA0",
      "active": "low",
      "printed": "CA0~",
      "pins": [
        {
          "at": "4D.7",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "2D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ME",
      "active": "low",
      "printed": "ME~",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SH",
      "active": "low",
      "printed": "SH~",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "4C.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UP0",
      "active": "high",
      "pins": [
        {
          "at": "2B.14",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UP0",
      "active": "low",
      "printed": "UP0~",
      "pins": [
        {
          "at": "2B.15",
          "confidence": "read"
        },
        {
          "at": "2D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UP1",
      "active": "high",
      "pins": [
        {
          "at": "2B.11",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UP1",
      "active": "low",
      "printed": "UP1~",
      "pins": [
        {
          "at": "2B.10",
          "confidence": "read"
        },
        {
          "at": "2D.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UP2",
      "active": "high",
      "pins": [
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "2A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UP2",
      "active": "low",
      "printed": "UP2~",
      "pins": [
        {
          "at": "2B.7",
          "confidence": "read"
        },
        {
          "at": "2D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UP3",
      "active": "high",
      "pins": [
        {
          "at": "2B.3",
          "confidence": "read"
        },
        {
          "at": "2A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UP3",
      "active": "low",
      "printed": "UP3~",
      "pins": [
        {
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "2D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UPW",
      "active": "low",
      "printed": "UPW~",
      "pins": [
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "2B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LP0",
      "active": "high",
      "pins": [
        {
          "at": "4B.14",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LP1",
      "active": "high",
      "pins": [
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LP2",
      "active": "high",
      "pins": [
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LP3",
      "active": "high",
      "pins": [
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "4A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LPW",
      "active": "low",
      "printed": "LPW~",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LLA4",
      "active": "high",
      "pins": [
        {
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEA4",
      "active": "high",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEA0",
      "active": "high",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LLA0",
      "active": "high",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UEA4",
      "active": "high",
      "pins": [
        {
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UGA4",
      "active": "high",
      "pins": [
        {
          "at": "2A.7",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UGA0",
      "active": "high",
      "pins": [
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UEA0",
      "active": "high",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "2A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PSEL",
      "active": "low",
      "printed": "PSEL~",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "2D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBR",
      "active": "low",
      "printed": "RBR~",
      "pins": [
        {
          "at": "2D.15",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "10D.2",
          "confidence": "read"
        },
        {
          "at": "10D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EDE",
      "active": "low",
      "printed": "EDE~",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "10C.1",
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
          "at": "10D.8",
          "confidence": "read"
        },
        {
          "at": "10D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_10",
      "active": "none",
      "pins": [
        {
          "at": "10D.10",
          "confidence": "read"
        },
        {
          "at": "10D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MAE",
      "active": "high",
      "pins": [
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EAE",
      "active": "low",
      "printed": "EAE~",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "10C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GAMMA",
      "active": "high",
      "pins": [
        {
          "at": "R-6C-1.2",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1012",
    "partNumber": "322011",
    "title": "Rack Driver",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "The rack driver.",
    "printVersion": "II",
    "ecoVersion": "2",
    "printVersions": [
      {
        "print": "I",
        "eco": "2"
      },
      {
        "print": "II",
        "eco": "2"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322011.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322011.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322011.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322011.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322011.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322011.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322011.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322011.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322011.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322011.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322011.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322011.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1012-rack-driver-files/sources/2A12-p15.png",
      "title": "2A12/II RACK DRIVER (book page 15)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 15,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "RACK DRIVER",
      "source": 1,
      "sheetNumber": "2A12"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 3092,
      "y": 447,
      "width": 151,
      "height": 446,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 2763,
      "y": 447,
      "width": 150,
      "height": 446,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0.438
    },
    {
      "source": 1,
      "x": 2350,
      "y": 1068,
      "width": 90,
      "height": 350,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0.959
    },
    {
      "source": 1,
      "x": 2350,
      "y": 1508,
      "width": 90,
      "height": 357,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.926
    },
    {
      "source": 1,
      "x": 2737,
      "y": 1123,
      "width": 90,
      "height": 357,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.902
    },
    {
      "source": 1,
      "x": 2440,
      "y": 1985,
      "width": 90,
      "height": 358,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0.864
    },
    {
      "source": 1,
      "x": 2200,
      "y": 447,
      "width": 90,
      "height": 446,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.453
    },
    {
      "source": 1,
      "x": 3213,
      "y": 1123,
      "width": 90,
      "height": 357,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.895
    },
    {
      "source": 1,
      "x": 1787,
      "y": 1066,
      "width": 88,
      "height": 325,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.728
    },
    {
      "source": 1,
      "x": 1400,
      "y": 1066,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.769
    },
    {
      "source": 1,
      "x": 775,
      "y": 1066,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.53
    },
    {
      "source": 1,
      "x": 476,
      "y": 1066,
      "width": 91,
      "height": 325,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.76
    },
    {
      "source": 1,
      "x": 1430,
      "y": 1570,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "ref": "14B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.355
    },
    {
      "source": 1,
      "x": 1430,
      "y": 1778,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "ref": "14B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.318
    },
    {
      "source": 1,
      "x": 210,
      "y": 555,
      "width": 60,
      "height": 120,
      "kind": "gate",
      "ref": "10B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.313
    },
    {
      "source": 1,
      "x": 2738,
      "y": 113,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "ref": "10B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.348
    },
    {
      "source": 1,
      "x": 507,
      "y": 557,
      "width": 60,
      "height": 116,
      "kind": "gate",
      "ref": "12D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.333
    },
    {
      "source": 1,
      "x": 507,
      "y": 765,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "ref": "12D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.342
    },
    {
      "source": 1,
      "x": 3140,
      "y": 1805,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "ref": "10D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 2810,
      "y": 1670,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "ref": "10D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.339
    },
    {
      "source": 1,
      "x": 3052,
      "y": 1696,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "10D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.56
    },
    {
      "source": 1,
      "x": 2932,
      "y": 1717,
      "width": 29,
      "height": 58,
      "kind": "gate",
      "ref": "10D",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.558
    },
    {
      "source": 1,
      "x": 507,
      "y": 1778,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "ref": "14D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.385
    },
    {
      "source": 1,
      "x": 507,
      "y": 1570,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "ref": "14D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.458
    },
    {
      "source": 1,
      "x": 1575,
      "y": 1195,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "ref": "2C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.493
    },
    {
      "source": 1,
      "x": 1580,
      "y": 245,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "ref": "2C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.555
    },
    {
      "source": 1,
      "x": 1610,
      "y": 395,
      "width": 50,
      "height": 58,
      "kind": "gate",
      "ref": "2C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.418
    },
    {
      "source": 1,
      "x": 1607,
      "y": 1465,
      "width": 50,
      "height": 58,
      "kind": "gate",
      "ref": "2C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.45
    },
    {
      "source": 1,
      "x": 1430,
      "y": 765,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "ref": "12B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.35
    },
    {
      "source": 1,
      "x": 1430,
      "y": 557,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "ref": "12B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.403
    },
    {
      "source": 1,
      "x": 1787,
      "y": 2223,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "ref": "18B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.368
    },
    {
      "source": 1,
      "x": 1787,
      "y": 2017,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "ref": "18B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.379
    },
    {
      "source": 1,
      "x": 775,
      "y": 113,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "ref": "16D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.346
    },
    {
      "source": 1,
      "x": 775,
      "y": 320,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "ref": "16D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2810,
      "y": 1760,
      "width": 38,
      "height": 59,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.609
    },
    {
      "source": 1,
      "x": 2141,
      "y": 2249,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "10C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.532
    },
    {
      "source": 1,
      "x": 238,
      "y": 768,
      "width": 39,
      "height": 53,
      "kind": "gate",
      "ref": "10C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.54
    },
    {
      "source": 1,
      "x": 2143,
      "y": 2132,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "ref": "10C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.562
    },
    {
      "source": 1,
      "x": 2142,
      "y": 2016,
      "width": 33,
      "height": 59,
      "kind": "gate",
      "ref": "10C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.633
    },
    {
      "source": 1,
      "x": 3020,
      "y": 1821,
      "width": 36,
      "height": 52,
      "kind": "gate",
      "ref": "10C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.602
    },
    {
      "source": 1,
      "x": 1787,
      "y": 113,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "ref": "16B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.396
    },
    {
      "source": 1,
      "x": 1787,
      "y": 320,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "ref": "16B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.306
    },
    {
      "source": 1,
      "x": 775,
      "y": 2017,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "ref": "18D",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.385
    },
    {
      "source": 1,
      "x": 775,
      "y": 2223,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "ref": "18D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.339
    },
    {
      "source": 1,
      "x": 2495,
      "y": 447,
      "width": 90,
      "height": 448,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0.725
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 15,
        "sheetNumber": "2A12/II",
        "revision": "1012/II",
        "title": "RACK DRIVER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322011-1.jpg",
        "catalogueFile": "322011/322011-Component Side - PCB Version I.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322011-2.jpg",
        "catalogueFile": "322011/322011-Solder Side - PCB Version I.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322011-3.jpg",
        "catalogueFile": "322011/322011-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322011-4.jpg",
        "catalogueFile": "322011/322011-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322011.html",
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
      "x": 3092,
      "y": 447,
      "width": 151,
      "height": 446,
      "kind": "chip",
      "code": "4C",
      "type": "8551",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 3094,
        "y": 445,
        "width": 144,
        "height": 435
      }
    },
    {
      "source": 1,
      "x": 2763,
      "y": 447,
      "width": 150,
      "height": 446,
      "kind": "chip",
      "code": "4D",
      "type": "8599",
      "readBy": "a person, 2026-12-24",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2776,
        "y": 477,
        "width": 131,
        "height": 370
      }
    },
    {
      "source": 1,
      "x": 2350,
      "y": 1068,
      "width": 90,
      "height": 350,
      "kind": "chip",
      "code": "2B",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.959,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2343,
        "y": 1006,
        "width": 100,
        "height": 481
      }
    },
    {
      "source": 1,
      "x": 2350,
      "y": 1508,
      "width": 90,
      "height": 357,
      "kind": "chip",
      "code": "4B",
      "type": "74175",
      "score": 0.926,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2346,
        "y": 1445,
        "width": 96,
        "height": 499
      }
    },
    {
      "source": 1,
      "x": 2737,
      "y": 1123,
      "width": 90,
      "height": 357,
      "kind": "chip",
      "code": "4A",
      "type": "7485",
      "score": 0.902,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2735,
        "y": 1063,
        "width": 93,
        "height": 486
      }
    },
    {
      "source": 1,
      "x": 2440,
      "y": 1985,
      "width": 90,
      "height": 358,
      "kind": "chip",
      "code": "2D",
      "type": "8123",
      "score": 0.864,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2438,
        "y": 1969,
        "width": 95,
        "height": 393
      }
    },
    {
      "source": 1,
      "x": 2200,
      "y": 447,
      "width": 90,
      "height": 446,
      "kind": "chip",
      "code": "8C",
      "type": "7483",
      "readBy": "a person, 2026-12-24",
      "score": 0.453,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2191,
        "y": 466,
        "width": 108,
        "height": 320
      }
    },
    {
      "source": 1,
      "x": 3213,
      "y": 1123,
      "width": 90,
      "height": 357,
      "kind": "chip",
      "code": "2A",
      "type": "7485",
      "score": 0.895,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 3215,
        "y": 1121,
        "width": 86,
        "height": 386
      }
    },
    {
      "source": 1,
      "x": 2495,
      "y": 447,
      "width": 90,
      "height": 448,
      "kind": "chip",
      "code": "8D",
      "score": 0.725,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S158; the chip catalogue has no 74S158 file, so the type is left empty",
      "found": {
        "x": 2500,
        "y": 465,
        "width": 83,
        "height": 394
      }
    },
    {
      "source": 1,
      "x": 1787,
      "y": 1066,
      "width": 88,
      "height": 325,
      "kind": "chip",
      "code": "8B",
      "type": "8831",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831; a dashed frame says: removed on card for bits 12-15 (B4)",
      "found": {
        "x": 1791,
        "y": 1066,
        "width": 78,
        "height": 385
      }
    },
    {
      "source": 1,
      "x": 1400,
      "y": 1066,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "code": "8A",
      "type": "8831",
      "score": 0.769,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 1401,
        "y": 1042,
        "width": 83,
        "height": 360
      }
    },
    {
      "source": 1,
      "x": 775,
      "y": 1066,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "code": "6B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 775,
        "y": 1074,
        "width": 88,
        "height": 304
      }
    },
    {
      "source": 1,
      "x": 476,
      "y": 1066,
      "width": 91,
      "height": 325,
      "kind": "chip",
      "code": "6A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.76,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 479,
        "y": 1084,
        "width": 87,
        "height": 278
      }
    },
    {
      "source": 1,
      "x": 147,
      "y": 1107,
      "width": 90,
      "height": 240,
      "kind": "chip",
      "code": "6C",
      "score": 0.411,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "no chip: the package of 13 resistors of 1 k at position 6C (parts list: 1 of 1K resistor package); it has no chip type",
      "found": {
        "x": 144,
        "y": 1108,
        "width": 94,
        "height": 236
      }
    },
    {
      "source": 1,
      "x": 1430,
      "y": 1570,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "gate": "not",
      "code": "14B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 1417,
        "y": 1565,
        "width": 73,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 210,
      "y": 555,
      "width": 60,
      "height": 120,
      "kind": "gate",
      "gate": "not",
      "code": "10B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 208,
        "y": 602,
        "width": 67,
        "height": 88
      }
    },
    {
      "source": 1,
      "x": 1430,
      "y": 1778,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "gate": "not",
      "code": "14B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 1423,
        "y": 1780,
        "width": 70,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 507,
      "y": 557,
      "width": 60,
      "height": 116,
      "kind": "gate",
      "gate": "not",
      "code": "12D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 494,
        "y": 564,
        "width": 71,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1787,
      "y": 1778,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "gate": "not",
      "code": "18A",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty",
      "found": {
        "x": 1806,
        "y": 1757,
        "width": 47,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 3140,
      "y": 1805,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NOR: 7402 (1 pk in the parts list: 10D)",
      "found": {
        "x": 3099,
        "y": 1812,
        "width": 55,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 507,
      "y": 1778,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "gate": "not",
      "code": "14D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.385,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 527,
        "y": 1761,
        "width": 46,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 1575,
      "y": 1195,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.493,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND driver: 7437 (1 pk in the parts list: 2C)",
      "found": {
        "x": 1568,
        "y": 1202,
        "width": 58,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1420,
      "y": 1840,
      "width": 62,
      "height": 53,
      "kind": "gate",
      "gate": "buffer",
      "code": "1D",
      "score": 0.462,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: part of the symbol in box 17"
    },
    {
      "source": 1,
      "x": 506,
      "y": 1838,
      "width": 56,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "score": 0.3,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: part of the symbol in box 21"
    },
    {
      "source": 1,
      "x": 1580,
      "y": 245,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.555,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND driver: 7437 (1 pk in the parts list: 2C)",
      "found": {
        "x": 1568,
        "y": 254,
        "width": 59,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1787,
      "y": 177,
      "width": 53,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "score": 0.376,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: part of the symbol in box 45"
    },
    {
      "source": 1,
      "x": 1430,
      "y": 765,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 1426,
        "y": 827,
        "width": 55,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1787,
      "y": 2223,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "gate": "buffer",
      "code": "18B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 1788,
        "y": 2226,
        "width": 60,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 1610,
      "y": 395,
      "width": 50,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.418,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND driver: 7437 (1 pk in the parts list: 2C)",
      "found": {
        "x": 1601,
        "y": 405,
        "width": 57,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1430,
      "y": 557,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 1454,
        "y": 548,
        "width": 40,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 507,
      "y": 1626,
      "width": 46,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: part of the symbol in box 52"
    },
    {
      "source": 1,
      "x": 2810,
      "y": 1670,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NOR: 7402 (1 pk in the parts list: 10D)",
      "found": {
        "x": 2793,
        "y": 1664,
        "width": 43,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1607,
      "y": 1465,
      "width": 50,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND driver: 7437 (1 pk in the parts list: 2C)",
      "found": {
        "x": 1602,
        "y": 1463,
        "width": 46,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1783,
      "y": 2288,
      "width": 53,
      "height": 46,
      "kind": "gate",
      "gate": "buffer",
      "code": "1D",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: part of the symbol in box 28"
    },
    {
      "source": 1,
      "x": 775,
      "y": 113,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "gate": "not",
      "code": "16D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 799,
        "y": 119,
        "width": 38,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 3052,
      "y": 1696,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input NOR: 7402 (1 pk in the parts list: 10D)"
    },
    {
      "source": 1,
      "x": 1426,
      "y": 1630,
      "width": 49,
      "height": 47,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: part of the symbol in box 15"
    },
    {
      "source": 1,
      "x": 1429,
      "y": 624,
      "width": 51,
      "height": 44,
      "kind": "gate",
      "gate": "not",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: part of the symbol in box 30"
    },
    {
      "source": 1,
      "x": 2810,
      "y": 1760,
      "width": 38,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.609,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 10C)"
    },
    {
      "source": 1,
      "x": 2141,
      "y": 2249,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.532,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 10C)"
    },
    {
      "source": 1,
      "x": 1810,
      "y": 375,
      "width": 40,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "score": 0.369,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: part of the symbol in box 53"
    },
    {
      "source": 1,
      "x": 507,
      "y": 765,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "gate": "not",
      "code": "12D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.342,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 506,
        "y": 831,
        "width": 48,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 238,
      "y": 768,
      "width": 39,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.54,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 10C)"
    },
    {
      "source": 1,
      "x": 1787,
      "y": 1570,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "gate": "not",
      "code": "18A",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty",
      "found": {
        "x": 1812,
        "y": 1563,
        "width": 35,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1787,
      "y": 113,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "gate": "buffer",
      "code": "16B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 1793,
        "y": 125,
        "width": 57,
        "height": 35
      }
    },
    {
      "source": 1,
      "x": 2143,
      "y": 2132,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.562,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 10C)"
    },
    {
      "source": 1,
      "x": 2142,
      "y": 2016,
      "width": 33,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 10C)"
    },
    {
      "source": 1,
      "x": 775,
      "y": 2017,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "gate": "buffer",
      "code": "18D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.385,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 784,
        "y": 2027,
        "width": 52,
        "height": 37
      }
    },
    {
      "source": 1,
      "x": 2738,
      "y": 113,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "gate": "buffer",
      "code": "10B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 2738,
        "y": 122,
        "width": 46,
        "height": 41
      }
    },
    {
      "source": 1,
      "x": 3020,
      "y": 1821,
      "width": 36,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 10C)"
    },
    {
      "source": 1,
      "x": 775,
      "y": 2223,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "gate": "not",
      "code": "18D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 776,
        "y": 2293,
        "width": 44,
        "height": 42
      }
    },
    {
      "source": 1,
      "x": 507,
      "y": 1570,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "gate": "not",
      "code": "14D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.458,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 536,
        "y": 1564,
        "width": 35,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1787,
      "y": 320,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "gate": "buffer",
      "code": "16B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 1783,
        "y": 326,
        "width": 46,
        "height": 38
      }
    },
    {
      "source": 1,
      "x": 2932,
      "y": 1717,
      "width": 29,
      "height": 58,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input NOR: 7402 (1 pk in the parts list: 10D)"
    },
    {
      "source": 1,
      "x": 1455,
      "y": 764,
      "width": 36,
      "height": 45,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "score": 0.442,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: part of the symbol in box 27"
    },
    {
      "source": 1,
      "x": 1787,
      "y": 765,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty",
      "found": {
        "x": 1813,
        "y": 768,
        "width": 33,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 1787,
      "y": 2017,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.379,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)",
      "found": {
        "x": 1812,
        "y": 2077,
        "width": 36,
        "height": 35
      }
    },
    {
      "source": 1,
      "x": 507,
      "y": 113,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "12C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 507,
      "y": 320,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "12C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 775,
      "y": 557,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 775,
      "y": 765,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 1430,
      "y": 113,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 1430,
      "y": 320,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 1787,
      "y": 557,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2350,
      "y": 113,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "10A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 775,
      "y": 1570,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 775,
      "y": 1778,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 507,
      "y": 2017,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "14C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 507,
      "y": 2223,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "14C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 1430,
      "y": 2017,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "14A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 1430,
      "y": 2223,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "14A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (9 pk in the parts list); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 775,
      "y": 320,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "16D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: buffer; half of a DM8831 line driver, drawn as a small square (13 pk DM8831 in the parts list: 4 drawn as chips, 9 as two halves each)"
    }
  ]
}
