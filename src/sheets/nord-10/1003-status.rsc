{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 12,
    "modified": "2027-01-02T01:16:33Z"
  },
  "sheet": {
    "id": "2A03",
    "title": "STATUS",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 6
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Title block: STATUS 1003/II, A/S NORSK DATA-ELEKTRONIKK. Change rows: \"Ajourfort 19.10.73 B.S/BBO\", \"7 motstander fjernet 15.8.73 BBO\", \"Div. rettelser 14.6.73 BBO\". Drawn BBO 27.4.73, checked B.S.\nsheet 1: Parts list on the page: 1 pk 7400, 1 pk 74S00, 1 pk 7402, 1 pk 7404, 1 pk 7410, 2 pk 74H51, 2 pk 7475, 1 pk 74S86, 2 pk 8599, 2 pk 74151, 4 pk 74S151, 2 pk 74153, 2 pk 74S157, 1 pk 74157, 1 pk 74S175, 2 pk 74191, 2 pk DM8831; \"28 pk  76 Term\"; \"12 Resistors of 680 ohm ea.\".\nsheet 1: 4A and 7B: the box text is \"DM 8831\".\nsheet 1: P: the names at the circled numbers are this card's own (BSUM, MIR, SHC, STS, IB ...), not the names of the I/O bus, so the part is the plain card edge and no connector line is given.\nsheet 1: Gate chip types: none of the gate symbols carries a type. 1A (three-input gates, pins 13,2,1>12 / 5,4,3>6 / 9,10,11>8) fits the one 7410 of the parts list; 1B (one input, 1>2 3>4 5>6 9>8 11>10 13>12) the one 7404; 12B (crossed box, 2,3>1 6,5>4 9,8>10 12,11>13) the one 7402; 5B (12,13>11 4,5>6 9,10>8 2,1>3) the one 7400; 19C (same shape with a small S under the symbol, 1,2>3 5,4>6 9,10>8 12,13>11) the one 74S00; 16C and 19B (divided box with a crossed box, a small H under it) the two 74H51; 12D (box with a plus, small S under it) the one 74S86. Kind of 12D written as other because the format has no exclusive-OR kind.\nsheet 1: R1 to R5: no value is printed at the resistors. 680OHM is from the parts list line \"12 Resistors of 680 ohm ea.\"; the change row says 7 resistors were removed, and 5 are drawn.\nsheet 1: 9A: pins 1, 10 and 9 are joined by dots to the BSUM5~ line. Pin 6 of 9A has no wire drawn.\nsheet 1: 1A gate 9,10,11>8: the three inputs are joined by a bracket to 9A pin 7; the number 9 is a blot above the top box.\nsheet 1: 12B gate 2,3>1: the 2 is smudged; read with the 3 and the 1 of the same symbol.\nsheet 1: The SHCKL wire down to 7A pin 14 crosses the WSHC~ line with no dot: not joined.\nsheet 1: Net names 1-1, 1-2, 1-3: the page writes a 1 with a small index 1, 2 or 3 (the diamonds under R1, R2, R3 and the same mark at the chip pins). The names here are that 1 and its index with a dash between.\nsheet 1: OPEN R2.1, R3.1, R4.1: +5V is printed at R1 and at R5. R2, R3 and R4 end in a bare bar with no text, so their upper ends are not placed on any net. The same bar shape carries the +5V text at R1 and R5.\nsheet 1: The top bar of R5 touches the wire from 12D pin 11 to 12B pin 8 that runs just under it; read as two things drawn close together, not a joint (no dot).\nsheet 1: At 5D pins 6, 4, 12 and 1C pin 4 the index of the 1 is a small squiggle, read as 3.\nsheet 1: OPEN 12D.1: the line carries a 1 whose small index runs into the text TERM under it and cannot be read, so it is not known which of the three logic-1 lines it is.\nsheet 1: 12D gate 13,12>11: the upper input number can be read as 11 or 13; 11 is the number printed at the output of the same symbol, so 13.\nsheet 1: 19B gate 5,4,2,3>6: the 4 is a blot; pins 2 and 3 are joined to TG.\nsheet 1: INFERRED 19D.13, 19D.14, 19D.15: the wire from 12B pin 4 runs to the pin 13 line; the wire up from 12B pin 10 ends in a corner on the pin 14 line; the wire up from 19B pin 6 ends in a corner on the pin 15 line. Where those two upright wires cross the lines below their own there are small blots like dots. The same kind of blot is at plain crossings elsewhere on the page (near 12C), so they are read as crossings and the three wires as three nets. If the blots are joints, three gate outputs would be tied together.\nsheet 1: MIR31~ at 19C pin 10 is a name at a wire end with no source drawn on the page. Edge pin 90 is named BMIR31~ and has a diamond with no name beside it; the two names differ, so they are kept as two nets.\nsheet 1: 16C gate 2,3,4,5>6: the 2 is a blot; pins 4 and 5 are joined to CRSEL0~.\nsheet 1: 14A: pins 4 and 5 (the first data input and its output) have no number and no wire on the drawing. Inside the box a 0 is written at each input and a 1 at each output. The wire at the bottom left of the box comes from the text GND and its number looks like a 7, but 7 is printed at an output on the right side of the same box. Nothing printed settles which pin it is (the catalogue file 8599 has ground on pin 8, enable on pin 2), so no pin of 14A is placed on GND for this wire.\nsheet 1: 16C_8: the name printed at edge pin 67 is Z with a small 0, the same name as the diamond on 12A pin 14. The drawing shows no wire between the two and both are outputs, so they are two nets here: Z~ is the 12A pin 14 net, and the net to pin 67 has the plain name 16C_8.\nsheet 1: INFERRED 16C.10 and 16C.13: the wire from 12A pin 15 reaches pin 9 through a dot; a bracket runs on down to two more inputs. Their numbers are smudged: the one in the upper half is taken as 10 (the other pin of that pair), the one in the lower half looks like 13. The bracket is broken in the scan between the two.\nsheet 1: 16C gate to pin 8: a fourth input stub under the 13 has no number and a free end. It is not given a pin here.\nsheet 1: 16A: the same as on 14A: the wire at the bottom left comes from the text GND and its number looks like a 7, while 7 is printed at an output on the right side. No pin of 16A is placed on GND for this wire.\nsheet 1: O~ is the letter O with a small 0 (the diamond on 16B pin 11 and the name at 9B pin 6).\nsheet 1: INFERRED 12D.5: the line from pin 5 runs left and ends free about 6 pixels under the dot of the 16D pin 14 net; taken as a gap in the scan and placed on that net.\nsheet 1: INFERRED 12C.14: the number at this wire is a blot; it sits between the printed 15 and 13.\nsheet 1: The wires between 16D, 12D and 12C cross many times; every four-way meeting there is read as a crossing, the joints are the T joints with a dot.\nsheet 1: OPEN 1C.12: the line carries a 1 with no index that can be seen, so it is not known which logic-1 line it is.\nsheet 1: INFERRED 5C.11: the number at the wire from 5D pin 9 is a blot; 11 is the one input of that half of 5C with no other wire.\nsheet 1: 5C_9: the name at edge pin 47 is smudged; it starts with ASH and ends with a small 0, the letters between cannot be read.\nsheet 1: INFERRED 9D.4, 9D.3, 9D.2, 9D.1: the wire from 1C pin 9 ends at a column of three dots beside pins 3 and 2, with brackets up to pin 4 and down to pin 1. There are small gaps in the scan between the dots, so the four pins are placed on the one net by the shape of the bracket.\nsheet 1: No supply pin of any chip is drawn on this page.\nOPEN, pins not settled from the drawing (left out of every net): 12D.1 1C.12 R2.1 R3.1 R4.1"
  },
  "parts": [
    {
      "ref": "14A",
      "type": "8599",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "74151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "74S175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "8599",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "7475",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19A",
      "type": "74151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "7475",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "74S00",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "74S151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "74S151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "74S151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19D",
      "type": "74S151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "74H51",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19B",
      "type": "74H51",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "74S86",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "R1",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "680OHM",
      "page": "1"
    },
    {
      "ref": "R2",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "680OHM",
      "page": "1"
    },
    {
      "ref": "R3",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "680OHM",
      "page": "1"
    },
    {
      "ref": "R4",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "680OHM",
      "page": "1"
    },
    {
      "ref": "R5",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "680OHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "1A/12",
      "part": "1A",
      "kind": "nand",
      "inputs": [
        13,
        2,
        1
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "1A/6",
      "part": "1A",
      "kind": "nand",
      "inputs": [
        5,
        4,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1A/8",
      "part": "1A",
      "kind": "nand",
      "inputs": [
        9,
        10,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12B/1",
      "part": "12B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "12B/4",
      "part": "12B",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "12B/10",
      "part": "12B",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "12B/13",
      "part": "12B",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "1B/4",
      "part": "1B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "1B/6",
      "part": "1B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1B/8",
      "part": "1B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1B/2",
      "part": "1B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "1B/10",
      "part": "1B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "1B/12",
      "part": "1B",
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
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5B/11",
      "part": "5B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5B/8",
      "part": "5B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5B/3",
      "part": "5B",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "19C/3",
      "part": "19C",
      "kind": "nand",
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
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19C/11",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "19C/6",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12D/3",
      "part": "12D",
      "kind": "other",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12D/11",
      "part": "12D",
      "kind": "other",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12D/8",
      "part": "12D",
      "kind": "other",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12D/6",
      "part": "12D",
      "kind": "other",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16C/6",
      "part": "16C",
      "kind": "and-or-invert",
      "inputs": [
        2,
        3,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16C/8",
      "part": "16C",
      "kind": "and-or-invert",
      "inputs": [
        9,
        10,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19B/6",
      "part": "19B",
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
      "id": "19B/8",
      "part": "19B",
      "kind": "and-or-invert",
      "inputs": [
        9,
        10,
        1,
        13
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "BSUM0",
      "active": "low",
      "printed": "BSUM0~",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "7A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSUM1",
      "active": "low",
      "printed": "BSUM1~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        },
        {
          "at": "19D.4",
          "confidence": "read"
        },
        {
          "at": "19D.3",
          "confidence": "read"
        },
        {
          "at": "19D.2",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSUM2",
      "active": "low",
      "printed": "BSUM2~",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "7A.10",
          "confidence": "read"
        },
        {
          "at": "9C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSUM3",
      "active": "low",
      "printed": "BSUM3~",
      "pins": [
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "7A.9",
          "confidence": "read"
        },
        {
          "at": "9C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSUM4",
      "active": "low",
      "printed": "BSUM4~",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "9A.15",
          "confidence": "read"
        },
        {
          "at": "9B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSUM5",
      "active": "low",
      "printed": "BSUM5~",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "9A.1",
          "confidence": "read"
        },
        {
          "at": "9A.10",
          "confidence": "read"
        },
        {
          "at": "9A.9",
          "confidence": "read"
        },
        {
          "at": "9B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WSHC",
      "active": "low",
      "printed": "WSHC~",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        },
        {
          "at": "9A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHCKL",
      "active": "high",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "7A.14",
          "confidence": "read"
        },
        {
          "at": "9A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_6",
      "active": "none",
      "pins": [
        {
          "at": "1D.6",
          "confidence": "read"
        },
        {
          "at": "7A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_13",
      "active": "none",
      "pins": [
        {
          "at": "7A.13",
          "confidence": "read"
        },
        {
          "at": "9A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHC0",
      "active": "low",
      "printed": "SHC0~",
      "pins": [
        {
          "at": "7A.3",
          "confidence": "read"
        },
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "1A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHC1",
      "active": "low",
      "printed": "SHC1~",
      "pins": [
        {
          "at": "7A.2",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "1A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHC2",
      "active": "low",
      "printed": "SHC2~",
      "pins": [
        {
          "at": "7A.6",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "1A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHC3",
      "active": "low",
      "printed": "SHC3~",
      "pins": [
        {
          "at": "7A.7",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "1A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHC4",
      "active": "low",
      "printed": "SHC4~",
      "pins": [
        {
          "at": "9A.3",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "1A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHC5",
      "active": "low",
      "printed": "SHC5~",
      "pins": [
        {
          "at": "9A.2",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "1A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_7",
      "active": "none",
      "pins": [
        {
          "at": "9A.7",
          "confidence": "read"
        },
        {
          "at": "1A.9",
          "confidence": "read"
        },
        {
          "at": "1A.10",
          "confidence": "read"
        },
        {
          "at": "1A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_8",
      "active": "none",
      "pins": [
        {
          "at": "1A.8",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "read"
        },
        {
          "at": "9A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_12",
      "active": "none",
      "pins": [
        {
          "at": "1A.12",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_6",
      "active": "none",
      "pins": [
        {
          "at": "1A.6",
          "confidence": "read"
        },
        {
          "at": "12B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_1",
      "active": "none",
      "pins": [
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "1D.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR3",
      "active": "high",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "1D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR2",
      "active": "high",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TERM",
      "active": "low",
      "printed": "TERM~",
      "pins": [
        {
          "at": "1D.5",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R1.1",
          "confidence": "read"
        },
        {
          "at": "R5.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1-1",
      "active": "high",
      "pins": [
        {
          "at": "R1.2",
          "confidence": "read"
        },
        {
          "at": "1D.4",
          "confidence": "read"
        },
        {
          "at": "1D.3",
          "confidence": "read"
        },
        {
          "at": "1D.14",
          "confidence": "read"
        },
        {
          "at": "1C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1-2",
      "active": "high",
      "pins": [
        {
          "at": "R2.2",
          "confidence": "read"
        },
        {
          "at": "9D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1-3",
      "active": "high",
      "pins": [
        {
          "at": "R3.2",
          "confidence": "read"
        },
        {
          "at": "12D.13",
          "confidence": "read"
        },
        {
          "at": "16D.1",
          "confidence": "read"
        },
        {
          "at": "5D.6",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        },
        {
          "at": "5D.12",
          "confidence": "read"
        },
        {
          "at": "1C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ASH0",
      "active": "low",
      "printed": "ASH0~",
      "pins": [
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "5D.11",
          "confidence": "read"
        },
        {
          "at": "5C.3",
          "confidence": "read"
        },
        {
          "at": "9D.15",
          "confidence": "read"
        },
        {
          "at": "9D.12",
          "confidence": "read"
        },
        {
          "at": "19A.1",
          "confidence": "read"
        },
        {
          "at": "12D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_3",
      "active": "none",
      "pins": [
        {
          "at": "12D.3",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACO",
      "active": "low",
      "printed": "ACO~",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "12D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_11",
      "active": "none",
      "pins": [
        {
          "at": "12D.11",
          "confidence": "read"
        },
        {
          "at": "12B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TG",
      "active": "high",
      "pins": [
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "19B.2",
          "confidence": "read"
        },
        {
          "at": "19B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_4",
      "active": "none",
      "pins": [
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "19D.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "12B_10",
      "active": "none",
      "pins": [
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "19D.14",
          "confidence": "inferred"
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
          "at": "19D.15",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "AZRO",
      "active": "high",
      "pins": [
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "19B.5",
          "confidence": "read"
        },
        {
          "at": "R5.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BZRO",
      "active": "high",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "19B.4",
          "confidence": "read"
        },
        {
          "at": "R4.2",
          "confidence": "read"
        },
        {
          "at": "16D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WSTS",
      "active": "low",
      "printed": "WSTS~",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "19D.9",
          "confidence": "read"
        },
        {
          "at": "9B.1",
          "confidence": "read"
        },
        {
          "at": "9C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TGSEL1",
      "active": "high",
      "pins": [
        {
          "at": "5B.11",
          "confidence": "read"
        },
        {
          "at": "19D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TGSEL0",
      "active": "high",
      "pins": [
        {
          "at": "19C.3",
          "confidence": "read"
        },
        {
          "at": "19D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TG",
      "active": "low",
      "printed": "TG~",
      "pins": [
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "19D.12",
          "confidence": "read"
        },
        {
          "at": "4A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_5",
      "active": "none",
      "pins": [
        {
          "at": "19D.5",
          "confidence": "read"
        },
        {
          "at": "14A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSUM15",
      "active": "low",
      "printed": "BSUM15~",
      "pins": [
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "16D.13",
          "confidence": "read"
        },
        {
          "at": "14B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A15",
      "active": "low",
      "printed": "A15~",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B15",
      "active": "low",
      "printed": "B15~",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "14B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S1",
      "active": "low",
      "printed": "S1~",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "14B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_4",
      "active": "none",
      "pins": [
        {
          "at": "1B.4",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S0",
      "active": "low",
      "printed": "S0~",
      "pins": [
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "1B.5",
          "confidence": "read"
        },
        {
          "at": "14B.14",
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
          "at": "14B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ARM",
      "active": "high",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "14B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OFL",
      "active": "low",
      "printed": "OFL~",
      "pins": [
        {
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "16D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR8",
      "active": "high",
      "pins": [
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "19C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMIR31",
      "active": "low",
      "printed": "BMIR31~",
      "pins": [
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "1B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR31",
      "active": "high",
      "pins": [
        {
          "at": "1B.8",
          "confidence": "read"
        },
        {
          "at": "19C.2",
          "confidence": "read"
        },
        {
          "at": "19C.12",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "5B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR31",
      "active": "low",
      "printed": "MIR31~",
      "pins": [
        {
          "at": "19C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACRO",
      "active": "high",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "19C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACR16",
      "active": "high",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "19C.13",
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
          "at": "19C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_11",
      "active": "none",
      "pins": [
        {
          "at": "19C.11",
          "confidence": "read"
        },
        {
          "at": "19C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCRO",
      "active": "high",
      "pins": [
        {
          "at": "19C.6",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CRSEL1",
      "active": "low",
      "printed": "CRSEL1~",
      "pins": [
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CRSEL0",
      "active": "low",
      "printed": "CRSEL0~",
      "pins": [
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "16C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR19",
      "active": "high",
      "pins": [
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        },
        {
          "at": "19B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR19",
      "active": "low",
      "printed": "MIR19~",
      "pins": [
        {
          "at": "1B.2",
          "confidence": "read"
        },
        {
          "at": "19B.10",
          "confidence": "read"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "5B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STSKL",
      "active": "low",
      "printed": "STSKL~",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "1B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_10",
      "active": "none",
      "pins": [
        {
          "at": "1B.10",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "16B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BAKL",
      "active": "high",
      "pins": [
        {
          "at": "1B.12",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C",
      "active": "high",
      "pins": [
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "19B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCR16",
      "active": "high",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "19B.13",
          "confidence": "read"
        },
        {
          "at": "16D.4",
          "confidence": "read"
        },
        {
          "at": "9D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_8",
      "active": "none",
      "pins": [
        {
          "at": "19B.8",
          "confidence": "read"
        },
        {
          "at": "9C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR9",
      "active": "high",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "5B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR15",
      "active": "high",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "5B.4",
          "confidence": "read"
        },
        {
          "at": "5B.5",
          "confidence": "read"
        },
        {
          "at": "19A.10",
          "confidence": "read"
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
          "at": "12C.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "Q",
      "active": "high",
      "pins": [
        {
          "at": "16B.16",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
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
          "at": "9B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR10",
      "active": "high",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_3",
      "active": "none",
      "pins": [
        {
          "at": "5B.3",
          "confidence": "read"
        },
        {
          "at": "19A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEV3",
      "active": "low",
      "printed": "LEV3~",
      "pins": [
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "14A.13",
          "confidence": "read"
        },
        {
          "at": "16A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEV2",
      "active": "low",
      "printed": "LEV2~",
      "pins": [
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "14A.14",
          "confidence": "read"
        },
        {
          "at": "16A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEV1",
      "active": "low",
      "printed": "LEV1~",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "14A.15",
          "confidence": "read"
        },
        {
          "at": "16A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEV0",
      "active": "low",
      "printed": "LEV0~",
      "pins": [
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "14A.1",
          "confidence": "read"
        },
        {
          "at": "16A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DST2",
      "active": "low",
      "printed": "DST2~",
      "pins": [
        {
          "at": "9C.9",
          "confidence": "read"
        },
        {
          "at": "14A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DST3",
      "active": "low",
      "printed": "DST3~",
      "pins": [
        {
          "at": "9C.12",
          "confidence": "read"
        },
        {
          "at": "14A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS1",
      "active": "high",
      "pins": [
        {
          "at": "14A.7",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS2",
      "active": "high",
      "pins": [
        {
          "at": "14A.9",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "12A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS3",
      "active": "high",
      "pins": [
        {
          "at": "14A.11",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SKL",
      "active": "low",
      "printed": "SKL~",
      "pins": [
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "16A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_1",
      "active": "none",
      "pins": [
        {
          "at": "12A.1",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "K",
      "active": "low",
      "printed": "K~",
      "pins": [
        {
          "at": "12A.8",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "9C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "Z",
      "active": "low",
      "printed": "Z~",
      "pins": [
        {
          "at": "12A.14",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_15",
      "active": "none",
      "pins": [
        {
          "at": "12A.15",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "inferred"
        },
        {
          "at": "16C.13",
          "confidence": "inferred"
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
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STSRD",
      "active": "low",
      "printed": "STSRD~",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "4A.15",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "7B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB0",
      "active": "low",
      "printed": "IB0~",
      "pins": [
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB1",
      "active": "low",
      "printed": "IB1~",
      "pins": [
        {
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB2",
      "active": "low",
      "printed": "IB2~",
      "pins": [
        {
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB3",
      "active": "low",
      "printed": "IB3~",
      "pins": [
        {
          "at": "4A.13",
          "confidence": "read"
        },
        {
          "at": "P.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSUM6",
      "active": "low",
      "printed": "BSUM6~",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "9C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSUM7",
      "active": "low",
      "printed": "BSUM7~",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "9C.5",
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
        },
        {
          "at": "9B.15",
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
          "at": "9C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_9",
      "active": "none",
      "pins": [
        {
          "at": "9B.9",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_7",
      "active": "none",
      "pins": [
        {
          "at": "9B.7",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9C_4",
      "active": "none",
      "pins": [
        {
          "at": "9C.4",
          "confidence": "read"
        },
        {
          "at": "16A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9C_7",
      "active": "none",
      "pins": [
        {
          "at": "9C.7",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS4",
      "active": "high",
      "pins": [
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS5",
      "active": "high",
      "pins": [
        {
          "at": "16A.7",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "16B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS6",
      "active": "high",
      "pins": [
        {
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "16B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS7",
      "active": "high",
      "pins": [
        {
          "at": "16A.11",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "16B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_1",
      "active": "none",
      "pins": [
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "7B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "O",
      "active": "low",
      "printed": "O~",
      "pins": [
        {
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "9B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C",
      "active": "low",
      "printed": "C~",
      "pins": [
        {
          "at": "16B.8",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "1D.2",
          "confidence": "read"
        },
        {
          "at": "1D.1",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M",
      "active": "low",
      "printed": "M~",
      "pins": [
        {
          "at": "16B.14",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "5D.3",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "read"
        },
        {
          "at": "1C.3",
          "confidence": "read"
        },
        {
          "at": "1C.13",
          "confidence": "read"
        },
        {
          "at": "19A.15",
          "confidence": "read"
        },
        {
          "at": "19A.14",
          "confidence": "read"
        },
        {
          "at": "19A.13",
          "confidence": "read"
        },
        {
          "at": "19A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB4",
      "active": "low",
      "printed": "IB4~",
      "pins": [
        {
          "at": "7B.3",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB5",
      "active": "low",
      "printed": "IB5~",
      "pins": [
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB6",
      "active": "low",
      "printed": "IB6~",
      "pins": [
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB7",
      "active": "low",
      "printed": "IB7~",
      "pins": [
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "P.32",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCKL",
      "active": "high",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "16D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PCR32",
      "active": "high",
      "pins": [
        {
          "at": "16D.3",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_2",
      "active": "none",
      "pins": [
        {
          "at": "16D.2",
          "confidence": "read"
        },
        {
          "at": "12C.12",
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
          "at": "12D.9",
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
          "at": "12D.4",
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
          "at": "12D.10",
          "confidence": "read"
        },
        {
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "12D.5",
          "confidence": "inferred"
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
          "at": "12C.14",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "16D_11",
      "active": "none",
      "pins": [
        {
          "at": "16D.11",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_10",
      "active": "none",
      "pins": [
        {
          "at": "16D.10",
          "confidence": "read"
        },
        {
          "at": "12C.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_8",
      "active": "none",
      "pins": [
        {
          "at": "12D.8",
          "confidence": "read"
        },
        {
          "at": "12C.2",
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
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR14",
      "active": "high",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        },
        {
          "at": "12C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR13",
      "active": "high",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "5D.14",
          "confidence": "read"
        },
        {
          "at": "1C.14",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR12",
      "active": "high",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "5C.1",
          "confidence": "read"
        },
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "19A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRUE",
      "active": "high",
      "pins": [
        {
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSH15",
      "active": "low",
      "printed": "BSH15~",
      "pins": [
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "5D.5",
          "confidence": "read"
        },
        {
          "at": "5C.6",
          "confidence": "read"
        },
        {
          "at": "1C.6",
          "confidence": "read"
        },
        {
          "at": "19A.4",
          "confidence": "read"
        },
        {
          "at": "19A.3",
          "confidence": "read"
        },
        {
          "at": "1D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ASH15",
      "active": "low",
      "printed": "ASH15~",
      "pins": [
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "read"
        },
        {
          "at": "5C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSH0",
      "active": "low",
      "printed": "BSH0~",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "5C.10",
          "confidence": "read"
        },
        {
          "at": "5C.2",
          "confidence": "read"
        },
        {
          "at": "19A.2",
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
          "at": "5C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_9",
      "active": "none",
      "pins": [
        {
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "5C.11",
          "confidence": "inferred"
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
          "at": "1C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_7",
      "active": "none",
      "pins": [
        {
          "at": "5C.7",
          "confidence": "read"
        },
        {
          "at": "1C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSHX",
      "active": "low",
      "printed": "BSHX~",
      "pins": [
        {
          "at": "5C.12",
          "confidence": "read"
        },
        {
          "at": "P.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_9",
      "active": "none",
      "pins": [
        {
          "at": "5C.9",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSHM",
      "active": "low",
      "printed": "BSHM~",
      "pins": [
        {
          "at": "1C.7",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_9",
      "active": "none",
      "pins": [
        {
          "at": "1C.9",
          "confidence": "read"
        },
        {
          "at": "9D.4",
          "confidence": "inferred"
        },
        {
          "at": "9D.3",
          "confidence": "inferred"
        },
        {
          "at": "9D.2",
          "confidence": "inferred"
        },
        {
          "at": "9D.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "MIR1",
      "active": "high",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "9D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC15",
      "active": "low",
      "printed": "BC15~",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "9D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ASHX",
      "active": "low",
      "printed": "ASHX~",
      "pins": [
        {
          "at": "9D.5",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "1D.15",
          "confidence": "read"
        },
        {
          "at": "19D.7",
          "confidence": "read"
        },
        {
          "at": "14B.4",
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
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "4A.7",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "4A.14",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "7B.7",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "7B.14",
          "confidence": "read"
        },
        {
          "at": "9C.15",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "5D.15",
          "confidence": "read"
        },
        {
          "at": "5C.15",
          "confidence": "read"
        },
        {
          "at": "1C.1",
          "confidence": "read"
        },
        {
          "at": "1C.15",
          "confidence": "read"
        },
        {
          "at": "9D.14",
          "confidence": "read"
        },
        {
          "at": "9D.7",
          "confidence": "read"
        },
        {
          "at": "19A.7",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1003",
    "partNumber": "322002",
    "title": "Status",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "NORD-10 status register. Holds the status register (status register bits 0..7) for all 16 levels. Using two RAM chips as the register storage, 16 x 4 bits x 2 pieces (total 16 bytes or 16 status registers of 8 bits each).",
    "printVersion": "III",
    "ecoVersion": "3",
    "printVersions": [
      {
        "print": "II",
        "eco": "3"
      },
      {
        "print": "III",
        "eco": "3"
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
        "name": "DM8599",
        "description": "RAM x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/DM8599.pdf"
      },
      {
        "name": "SN74189",
        "description": "RAM x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74189.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1003-status-files/sources/2A03-p6.png",
      "title": "2A03/II STATUS (book page 6)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 6,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "STATUS",
      "source": 1,
      "sheetNumber": "2A03"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2338,
      "y": 357,
      "width": 133,
      "height": 210,
      "kind": "chip",
      "ref": "14A",
      "by": "tool",
      "score": 0.543
    },
    {
      "source": 1,
      "x": 1372,
      "y": 388,
      "width": 109,
      "height": 239,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0.337
    },
    {
      "source": 1,
      "x": 1159,
      "y": 1262,
      "width": 80,
      "height": 315,
      "kind": "chip",
      "ref": "16D",
      "by": "tool",
      "score": 0.914
    },
    {
      "source": 1,
      "x": 2418,
      "y": 1174,
      "width": 133,
      "height": 211,
      "kind": "chip",
      "ref": "16A",
      "by": "tool",
      "score": 0.546
    },
    {
      "source": 1,
      "x": 1132,
      "y": 1792,
      "width": 81,
      "height": 267,
      "kind": "chip",
      "ref": "1C",
      "by": "tool",
      "score": 0.305
    },
    {
      "source": 1,
      "x": 2180,
      "y": 977,
      "width": 79,
      "height": 317,
      "kind": "chip",
      "ref": "9B",
      "by": "tool",
      "score": 0.504
    },
    {
      "source": 1,
      "x": 838,
      "y": 1739,
      "width": 80,
      "height": 322,
      "kind": "chip",
      "ref": "5C",
      "by": "tool",
      "score": 0.651
    },
    {
      "source": 1,
      "x": 2181,
      "y": 1412,
      "width": 79,
      "height": 320,
      "kind": "chip",
      "ref": "9C",
      "by": "tool",
      "score": 0.728
    },
    {
      "source": 1,
      "x": 2682,
      "y": 303,
      "width": 82,
      "height": 317,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.704
    },
    {
      "source": 1,
      "x": 2019,
      "y": 1944,
      "width": 108,
      "height": 242,
      "kind": "chip",
      "ref": "19A",
      "by": "tool",
      "score": 0.679
    },
    {
      "source": 1,
      "x": 2737,
      "y": 1122,
      "width": 81,
      "height": 313,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.787
    },
    {
      "source": 1,
      "x": 3003,
      "y": 1147,
      "width": 80,
      "height": 288,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0.689
    },
    {
      "source": 1,
      "x": 677,
      "y": 340,
      "width": 105,
      "height": 208,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.5
    },
    {
      "source": 1,
      "x": 3003,
      "y": 330,
      "width": 80,
      "height": 290,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.574
    },
    {
      "source": 1,
      "x": 677,
      "y": 707,
      "width": 105,
      "height": 206,
      "kind": "chip",
      "ref": "9A",
      "by": "tool",
      "score": 0.456
    },
    {
      "source": 1,
      "x": 468,
      "y": 1796,
      "width": 79,
      "height": 266,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0.671
    },
    {
      "source": 1,
      "x": 1018,
      "y": 677,
      "width": 38,
      "height": 75,
      "kind": "gate",
      "ref": "1A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.413
    },
    {
      "source": 1,
      "x": 885,
      "y": 865,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "1A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.345
    },
    {
      "source": 1,
      "x": 1022,
      "y": 409,
      "width": 30,
      "height": 74,
      "kind": "gate",
      "ref": "1A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.637
    },
    {
      "source": 1,
      "x": 460,
      "y": 1530,
      "width": 38,
      "height": 64,
      "kind": "gate",
      "ref": "1B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.322
    },
    {
      "source": 1,
      "x": 2734,
      "y": 1499,
      "width": 34,
      "height": 55,
      "kind": "gate",
      "ref": "1B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.363
    },
    {
      "source": 1,
      "x": 1183,
      "y": 891,
      "width": 31,
      "height": 55,
      "kind": "gate",
      "ref": "1B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.746
    },
    {
      "source": 1,
      "x": 1183,
      "y": 996,
      "width": 32,
      "height": 53,
      "kind": "gate",
      "ref": "1B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.656
    },
    {
      "source": 1,
      "x": 1804,
      "y": 1471,
      "width": 35,
      "height": 46,
      "kind": "gate",
      "ref": "1B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.682
    },
    {
      "source": 1,
      "x": 2735,
      "y": 1601,
      "width": 36,
      "height": 42,
      "kind": "gate",
      "ref": "1B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.623
    },
    {
      "source": 1,
      "x": 1801,
      "y": 591,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.837
    },
    {
      "source": 1,
      "x": 2128,
      "y": 1302,
      "width": 29,
      "height": 67,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.724
    },
    {
      "source": 1,
      "x": 1157,
      "y": 669,
      "width": 33,
      "height": 49,
      "kind": "gate",
      "ref": "12B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.56
    },
    {
      "source": 1,
      "x": 1805,
      "y": 441,
      "width": 27,
      "height": 51,
      "kind": "gate",
      "ref": "12B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.648
    },
    {
      "source": 1,
      "x": 1562,
      "y": 1576,
      "width": 31,
      "height": 51,
      "kind": "gate",
      "ref": "5B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.639
    },
    {
      "source": 1,
      "x": 2790,
      "y": 780,
      "width": 29,
      "height": 51,
      "kind": "gate",
      "ref": "5B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.768
    },
    {
      "source": 1,
      "x": 2018,
      "y": 1165,
      "width": 30,
      "height": 49,
      "kind": "gate",
      "ref": "5B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.736
    },
    {
      "source": 1,
      "x": 1778,
      "y": 1899,
      "width": 29,
      "height": 45,
      "kind": "gate",
      "ref": "5B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.695
    },
    {
      "source": 1,
      "x": 597,
      "y": 1257,
      "width": 31,
      "height": 43,
      "kind": "gate",
      "ref": "19C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.584
    },
    {
      "source": 1,
      "x": 601,
      "y": 1399,
      "width": 26,
      "height": 46,
      "kind": "gate",
      "ref": "19C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.698
    },
    {
      "source": 1,
      "x": 1671,
      "y": 1016,
      "width": 30,
      "height": 37,
      "kind": "gate",
      "ref": "19C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.719
    },
    {
      "source": 1,
      "x": 705,
      "y": 1335,
      "width": 28,
      "height": 39,
      "kind": "gate",
      "ref": "19C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.741
    },
    {
      "source": 1,
      "x": 1374,
      "y": 837,
      "width": 108,
      "height": 238,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.441
    },
    {
      "source": 1,
      "x": 1564,
      "y": 1284,
      "width": 107,
      "height": 238,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.489
    },
    {
      "source": 1,
      "x": 1510,
      "y": 1922,
      "width": 107,
      "height": 238,
      "kind": "chip",
      "ref": "9D",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 2017,
      "y": 305,
      "width": 107,
      "height": 238,
      "kind": "chip",
      "ref": "19D",
      "by": "tool",
      "score": 0.413
    },
    {
      "source": 1,
      "x": 458,
      "y": 1095,
      "width": 64,
      "height": 109,
      "kind": "gate",
      "ref": "16C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.323
    },
    {
      "source": 1,
      "x": 3112,
      "y": 713,
      "width": 52,
      "height": 113,
      "kind": "gate",
      "ref": "16C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.319
    },
    {
      "source": 1,
      "x": 1914,
      "y": 1494,
      "width": 53,
      "height": 106,
      "kind": "gate",
      "ref": "19B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.518
    },
    {
      "source": 1,
      "x": 1802,
      "y": 711,
      "width": 40,
      "height": 92,
      "kind": "gate",
      "ref": "19B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.718
    },
    {
      "source": 1,
      "x": 1671,
      "y": 455,
      "width": 53,
      "height": 50,
      "kind": "gate",
      "ref": "12D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1646,
      "y": 612,
      "width": 53,
      "height": 53,
      "kind": "gate",
      "ref": "12D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1347,
      "y": 1340,
      "width": 54,
      "height": 52,
      "kind": "gate",
      "ref": "12D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1347,
      "y": 1444,
      "width": 54,
      "height": 53,
      "kind": "gate",
      "ref": "12D",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 6,
        "sheetNumber": "2A03/II",
        "revision": "1003/II",
        "title": "STATUS",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322002-1.jpg",
        "catalogueFile": "322002/322002-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322002-2.jpg",
        "catalogueFile": "322002/322002-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322002-3.jpg",
        "catalogueFile": "322002/322002-Component Side - PCB Version III.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322002-4.jpg",
        "catalogueFile": "322002/322002-Solder Side - PCB Version III.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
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
      "x": 1374,
      "y": 837,
      "width": 108,
      "height": 238,
      "kind": "chip",
      "code": "14B",
      "readBy": "a person, 2026-12-24",
      "score": 0.441,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S151; the chip catalogue has no 74S151 file, so the type is left empty",
      "found": {
        "x": 1367,
        "y": 741,
        "width": 118,
        "height": 361
      }
    },
    {
      "source": 1,
      "x": 2338,
      "y": 357,
      "width": 133,
      "height": 210,
      "kind": "chip",
      "code": "14A",
      "type": "8599",
      "readBy": "a person, 2026-12-24",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2336,
        "y": 291,
        "width": 139,
        "height": 302
      }
    },
    {
      "source": 1,
      "x": 1372,
      "y": 388,
      "width": 109,
      "height": 239,
      "kind": "chip",
      "code": "1D",
      "type": "74151",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1375,
        "y": 290,
        "width": 117,
        "height": 352
      }
    },
    {
      "source": 1,
      "x": 1159,
      "y": 1262,
      "width": 80,
      "height": 315,
      "kind": "chip",
      "code": "16D",
      "type": "74S175",
      "readBy": "a person, 2026-12-24",
      "score": 0.914,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1159,
        "y": 1213,
        "width": 86,
        "height": 419
      }
    },
    {
      "source": 1,
      "x": 1564,
      "y": 1284,
      "width": 107,
      "height": 238,
      "kind": "chip",
      "code": "12C",
      "readBy": "a person, 2026-12-24",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S151; the chip catalogue has no 74S151 file, so the type is left empty",
      "found": {
        "x": 1558,
        "y": 1220,
        "width": 112,
        "height": 316
      }
    },
    {
      "source": 1,
      "x": 2418,
      "y": 1174,
      "width": 133,
      "height": 211,
      "kind": "chip",
      "code": "16A",
      "type": "8599",
      "readBy": "a person, 2026-12-24",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2425,
        "y": 1127,
        "width": 129,
        "height": 271
      }
    },
    {
      "source": 1,
      "x": 1132,
      "y": 1792,
      "width": 81,
      "height": 267,
      "kind": "chip",
      "code": "1C",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1128,
        "y": 1702,
        "width": 92,
        "height": 328
      }
    },
    {
      "source": 1,
      "x": 1510,
      "y": 1922,
      "width": 107,
      "height": 238,
      "kind": "chip",
      "code": "9D",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S151; the chip catalogue has no 74S151 file, so the type is left empty",
      "found": {
        "x": 1510,
        "y": 1864,
        "width": 97,
        "height": 299
      }
    },
    {
      "source": 1,
      "x": 2180,
      "y": 977,
      "width": 79,
      "height": 317,
      "kind": "chip",
      "code": "9B",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2179,
        "y": 968,
        "width": 85,
        "height": 341
      }
    },
    {
      "source": 1,
      "x": 838,
      "y": 1739,
      "width": 80,
      "height": 322,
      "kind": "chip",
      "code": "5C",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 839,
        "y": 1727,
        "width": 77,
        "height": 359
      }
    },
    {
      "source": 1,
      "x": 2017,
      "y": 305,
      "width": 107,
      "height": 238,
      "kind": "chip",
      "code": "19D",
      "readBy": "a person, 2026-12-24",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S151; the chip catalogue has no 74S151 file, so the type is left empty",
      "found": {
        "x": 2018,
        "y": 250,
        "width": 104,
        "height": 265
      }
    },
    {
      "source": 1,
      "x": 2181,
      "y": 1412,
      "width": 79,
      "height": 320,
      "kind": "chip",
      "code": "9C",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2184,
        "y": 1396,
        "width": 75,
        "height": 349
      }
    },
    {
      "source": 1,
      "x": 2682,
      "y": 303,
      "width": 82,
      "height": 317,
      "kind": "chip",
      "code": "12A",
      "type": "7475",
      "readBy": "a person, 2026-12-24",
      "score": 0.704,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2685,
        "y": 285,
        "width": 75,
        "height": 345
      }
    },
    {
      "source": 1,
      "x": 2019,
      "y": 1944,
      "width": 108,
      "height": 242,
      "kind": "chip",
      "code": "19A",
      "type": "74151",
      "readBy": "a person, 2026-12-24",
      "score": 0.679,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2025,
        "y": 1924,
        "width": 99,
        "height": 244
      }
    },
    {
      "source": 1,
      "x": 2737,
      "y": 1122,
      "width": 81,
      "height": 313,
      "kind": "chip",
      "code": "16B",
      "type": "7475",
      "readBy": "a person, 2026-12-24",
      "score": 0.787,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2740,
        "y": 1130,
        "width": 76,
        "height": 289
      }
    },
    {
      "source": 1,
      "x": 3003,
      "y": 1147,
      "width": 80,
      "height": 288,
      "kind": "chip",
      "code": "7B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.689,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 3004,
        "y": 1154,
        "width": 76,
        "height": 280
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 340,
      "width": 105,
      "height": 208,
      "kind": "chip",
      "code": "7A",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.5,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 679,
        "y": 342,
        "width": 102,
        "height": 207
      }
    },
    {
      "source": 1,
      "x": 3003,
      "y": 330,
      "width": 80,
      "height": 290,
      "kind": "chip",
      "code": "4A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.574,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 3005,
        "y": 308,
        "width": 75,
        "height": 261
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 707,
      "width": 105,
      "height": 206,
      "kind": "chip",
      "code": "9A",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 681,
        "y": 676,
        "width": 91,
        "height": 212
      }
    },
    {
      "source": 1,
      "x": 468,
      "y": 1796,
      "width": 79,
      "height": 266,
      "kind": "chip",
      "code": "5D",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.671,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 467,
        "y": 1790,
        "width": 78,
        "height": 233
      }
    },
    {
      "source": 1,
      "x": 2175,
      "y": 996,
      "width": 87,
      "height": 172,
      "kind": "gate",
      "gate": "other",
      "code": "9B",
      "type": "74S157",
      "readBy": "carried from chip box 9 at 9B, settled by a person",
      "score": 0.496,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: the upper half of chip 9B (74S157), box 9"
    },
    {
      "source": 1,
      "x": 458,
      "y": 1095,
      "width": 64,
      "height": 109,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "the first digit of the code is written over; 16C is the only code on the 1-19 grid that fits, and its other half (pins 9,10,13,1 to 8) is drawn as 16C. AND-OR-INVERT with H under it: 74H51 (2 in the parts list); the chip catalogue has no 74H51 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 3112,
      "y": 713,
      "width": 52,
      "height": 113,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "16C",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "AND-OR-INVERT with H under it: 74H51 (2 in the parts list); the chip catalogue has no 74H51 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 1914,
      "y": 1494,
      "width": 53,
      "height": 106,
      "kind": "gate",
      "gate": "nand",
      "code": "19B",
      "readBy": "a person, 2026-12-24",
      "score": 0.518,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with H under it: 74H51 (2 in the parts list); the chip catalogue has no 74H51 file, so the type is left empty",
      "found": {
        "x": 1907,
        "y": 1494,
        "width": 45,
        "height": 111
      }
    },
    {
      "source": 1,
      "x": 1802,
      "y": 711,
      "width": 40,
      "height": 92,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "19B",
      "score": 0.718,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "AND-OR-INVERT with H under it: 74H51 (2 in the parts list); the chip catalogue has no 74H51 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 1935,
      "y": 1506,
      "width": 37,
      "height": 80,
      "kind": "gate",
      "gate": "nor",
      "code": "19A",
      "type": "74151",
      "readBy": "carried from chip box 14 at 19A, settled by a person",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the right half (the NOR cross) of the 19B AND-OR-INVERT in box 24"
    },
    {
      "source": 1,
      "x": 1018,
      "y": 677,
      "width": 38,
      "height": 75,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 460,
      "y": 1530,
      "width": 38,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "1B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 885,
      "y": 865,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.345,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1022,
      "y": 409,
      "width": 30,
      "height": 74,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.637,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1801,
      "y": 591,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "12B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.837,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2128,
      "y": 1302,
      "width": 29,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "12B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.724,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2734,
      "y": 1499,
      "width": 34,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "1B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1183,
      "y": 891,
      "width": 31,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "1B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.746,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1183,
      "y": 996,
      "width": 32,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "1B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.656,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1157,
      "y": 669,
      "width": 33,
      "height": 49,
      "kind": "gate",
      "gate": "nor",
      "code": "12B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1804,
      "y": 1471,
      "width": 35,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "code": "1B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.682,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1562,
      "y": 1576,
      "width": 31,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "code": "5B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2735,
      "y": 1601,
      "width": 36,
      "height": 42,
      "kind": "gate",
      "gate": "not",
      "code": "1B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.623,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2790,
      "y": 780,
      "width": 29,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "code": "5B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.768,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2018,
      "y": 1165,
      "width": 30,
      "height": 49,
      "kind": "gate",
      "gate": "nand",
      "code": "5B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.736,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1805,
      "y": 441,
      "width": 27,
      "height": 51,
      "kind": "gate",
      "gate": "nor",
      "code": "12B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.648,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 597,
      "y": 1257,
      "width": 31,
      "height": 43,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.584,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "plain NAND with S under it: 74S00 (1 in the parts list)"
    },
    {
      "source": 1,
      "x": 1778,
      "y": 1899,
      "width": 29,
      "height": 45,
      "kind": "gate",
      "gate": "nand",
      "code": "5B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.695,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 601,
      "y": 1399,
      "width": 26,
      "height": 46,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.698,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "plain NAND with S under it: 74S00 (1 in the parts list)"
    },
    {
      "source": 1,
      "x": 1671,
      "y": 1016,
      "width": 30,
      "height": 37,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.719,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "plain NAND with S under it: 74S00 (1 in the parts list)"
    },
    {
      "source": 1,
      "x": 705,
      "y": 1335,
      "width": 28,
      "height": 39,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.741,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "plain NAND with S under it: 74S00 (1 in the parts list)"
    },
    {
      "source": 1,
      "x": 1671,
      "y": 455,
      "width": 53,
      "height": 50,
      "kind": "gate",
      "code": "12D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; exclusive-OR (box with +) with S under two of them: 74S86 (1 pk in the parts list); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 1646,
      "y": 612,
      "width": 53,
      "height": 53,
      "kind": "gate",
      "code": "12D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; exclusive-OR (box with +) with S under two of them: 74S86 (1 pk in the parts list); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 1347,
      "y": 1340,
      "width": 54,
      "height": 52,
      "kind": "gate",
      "code": "12D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; exclusive-OR (box with +) with S under two of them: 74S86 (1 pk in the parts list); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 1347,
      "y": 1444,
      "width": 54,
      "height": 53,
      "kind": "gate",
      "code": "12D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; exclusive-OR (box with +) with S under two of them: 74S86 (1 pk in the parts list); the chip catalogue has no 74S86 file, so the type is left empty"
    }
  ]
}
