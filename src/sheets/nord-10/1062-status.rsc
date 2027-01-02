{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:17:09Z"
  },
  "sheet": {
    "id": "2A62",
    "title": "STATUS",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 75
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Title block: STATUS 1062, sheet 2A62, A/S NORSK DATA-ELEKTRONIKK. Change row: \"Pafort nye pk. pos. 26.8.74 B.S.\" (printed with the Norwegian letters). Under the block: \"Erstatter 1003/II\".\nsheet 1: Parts list on the page: 1 pk 7400, 1 pk 74S00, 1 pk 7402, 1 pk 7404, 1 pk 7410, 2 pk 74H51, 2 pk 7475, 1 pk 74S86, 2 pk 8599, 2 pk 74151, 4 pk 74S151, 2 pk 74153, 2 pk 74S157, 2 pk 74157, 1 pk 74S175, 2 pk 74191, 2 pk DM8831; \"29 pk  82 Term.\"; \"5 Resistors of 680 ohm ea.\".\nsheet 1: 1A and 14B: the box text is \"DM 8831\".\nsheet 1: P: the names at the circled numbers are this card's own (BSUM, MIR, SHC, STS, IB ...), not the names of the I/O bus, and no supply pin is drawn at a circle, so the part is the plain card edge and no connector line is given.\nsheet 1: Gate chip types: none of the gate symbols carries a type. 4A (three-input gates, pins 13,2,1>12 / 5,4,3>6 / 9,10,11>8) fits the one 7410 of the parts list; 1C (one input, 1>2 3>4 5>6 9>8 11>10 13>12) the one 7404; 10C (crossed box, 2,3>1 6,5>4 9,8>10 12,11>13) the one 7402; 4C (12,13>11 4,5>6 9,10>8 2,1>3) the one 7400; 1B (same shape with a small S under the symbol, 1,2>3 5,4>6 9,10>8 12,13>11) the one 74S00; 1D and 7C (divided box with a crossed box, a small H under it) the two 74H51; 13C (box with a plus, small S under it) the one 74S86. Kind of 13C written as other because the format has no exclusive-OR kind.\nsheet 1: R1 to R5: the names R1 to R5 are printed, no value is printed at the resistors. 680OHM is from the parts list line \"5 Resistors of 680 ohm ea.\"; five are drawn. Pin 1 is the end at the bar, pin 2 the end at the signal.\nsheet 1: SHCKL: the text at edge pin 45 has lost its first letters in the scan (\"CKL\" with a small 1 is left); the full name SHCKL with a small 1 is printed at the same line above 7B.\nsheet 1: 7B: pins 1, 10 and 9 are joined by dots to the BSUM5~ line. Pin 6 of 7B and pin 12 of 7A and 7B have no wire drawn.\nsheet 1: 4A gate 9,10,11>8: the three inputs are joined by a bracket to 7B pin 7.\nsheet 1: INFERRED 10C.1: the number at the output of the 10C gate with inputs 2 and 3 is a blot; 1 is the output that goes with inputs 2 and 3 on the same symbol kind (the other three gates of 10C print 6,5>4, 9,8>10 and 12,11>13).\nsheet 1: 4B_6: the line from 4B pin 6 runs up and along the top of the page to 7A pin 4; it has white gaps from the scan (about x 1069 to 1129 and x 1262 to 1377 of the page picture) and no other line is near, so it is read as one line.\nsheet 1: The SHCKL wire down to 7A pin 14 and the line from 7A pin 13 up to 7B pin 4 cross other lines with no dot: not joined.\nsheet 1: 4B pin 5 and pin 6: the two numbers on the right side look alike (the lower has a flat top stroke and is read as 5, the upper a round top and is read as 6).\nsheet 1: Net names 1-1, 1-2, 1-3: the page writes a 1 with a small index 1, 2 or 3 (the diamonds under R1, R2, R3 and the same mark at the chip pins). The names here are that 1 and its index with a dash between.\nsheet 1: OPEN R2.1, R3.1, R4.1: +5V is printed at the bar of R1 and at the bar of R5. R2, R3 and R4 end in a bare bar with no text, so their upper ends are not placed on any net. The same bar shape carries the +5V text at R1 and R5.\nsheet 1: At 19D pins 6, 4 and 12 and at 16D pin 10 the index of the 1 is a thin upright stroke, the same shape as the index at 4B pins 4 and 14, read as 1. At 13C pin 1 the index runs into the M of TERM under it; its shape is the same as the 2 at 10D pin 13, read as 2.\nsheet 1: INFERRED 16D.4: the index of the 1 at this line is an upright stroke that runs into the letter M of the label under it, so its lower end cannot be seen; read as 1 from the upright part. If it is another index the pin belongs on 1-2 or 1-3.\nsheet 1: 19B pins 13, 14 and 15: the wires from 10C pin 4, 10C pin 10 and 7C pin 6 cross each other left of 19B with no dots; each ends in a corner on its own pin line. Read as three nets.\nsheet 1: 7C gate 5,4,2,3>6: pins 2 and 3 are joined to TG. A small diamond with no name hangs on the BZRO line.\nsheet 1: MIR31~ at 1B pin 10 is a name at a wire end with no source drawn on the page. Edge pin 90 is named BMIR31~ and has a diamond with no name beside it; the two names differ, so they are kept as two nets.\nsheet 1: INFERRED 1D.2: the number at the top input of the 1D gate with output 6 is a blot; the other three inputs print 3, 4 and 5, and 2 is the one input left of that half. Pins 4 and 5 are joined to CRSEL0~.\nsheet 1: 19A and 16A: inside the box a 0 is written at each input and a 1 at each output. The four LEV names at the top of 19A are partly lost in the scan (the name at pin 1 reads \"LEVC\"); the same four lines carry the full names at 16A and at edge pins 86, 88, 41 and 39.\nsheet 1: 9B_16: edge pin 68 has no name printed. The line from 9B pin 16 to it crosses the PM~ line with no dot.\nsheet 1: 1D_8: the name printed at edge pin 67 is Z with a small 0, the same name as the diamond on 9B pin 11. The drawing shows no wire between the two and both are outputs, so they are two nets here: Z~ is the 9B pin 11 net, and the net to pin 67 has the plain name 1D_8.\nsheet 1: 1D gate to pin 8: pins 9, 10 and 13 are joined by a bracket to 9B pin 10. A fourth input stub under the 13 has no number and a free end. It is not given a pin here.\nsheet 1: OPEN 1A.1: the line from 1A pin 1 runs up and ends free under edge pin 44 (STSRD~). The scan is damaged there: the line that should leave the circle 44 towards the diamond right of it is gone. 14B pin 1 is drawn to STSRD~, but nothing left on the page joins 1A pin 1 to it, so the pin is left open.\nsheet 1: O~ is the letter O with a small 0 (the diamond on 16B pin 11 and the name at 13A pin 6).\nsheet 1: 13A: only pins 1, 15, 11, 10, 5, 6, 9 and 7 are drawn. 12B: only pins 1, 15, 2, 3 and 4 are drawn. 16B pins 10 and 15 and 9B pin 9 have no wire drawn.\nsheet 1: INFERRED 16C.6: the number at the third output from the top on the right side of 16C looks like a 5, but 5 is printed at an input on the left side of the same box; the outputs around it print 3, 2, 7, 14, 15, 11 and 10, which leaves 6.\nsheet 1: The wires between 16C, 13C and 19C cross many times; every four-way meeting there is read as a crossing, the joints are the T joints with a dot. Where the line from 13C pin 6 crosses the upright line from 16C pin 11 to 19C pin 4 (about x 1447, y 1428 of the page picture) the blot is 9 pixels wide, between a plain crossing and a dot; it is read as a crossing, because a joint there would tie two outputs together.\nsheet 1: OPEN 16D.12: the line carries a 1 whose small index runs into the letter M of the label under it and cannot be read, so it is not known which of the three logic-1 lines it is.\nsheet 1: INFERRED 4B.11: the name at the line to 4B pin 11 has lost its upper half in the scan. The lower halves left fit BSH15 with a small 0 (a first letter closed at the bottom, then S, H, 15 and the 0); read as BSH15~.\nsheet 1: 10D pins 4, 3, 2 and 1 are joined by a bracket with dots to the wire from 16D pin 9. 7D pins 15, 14, 13 and 12 are joined by a bracket with dots to M~; 7D pins 4 and 3 to BSH15~.\nsheet 1: The lines from 13D pin 9 to edge pin 47 and from 13D pin 12 to edge pin 19 cross the GND line under 13D with no dot: not joined.\nsheet 1: No supply pin of any chip is drawn on this page.\nOPEN, pins not settled from the drawing (left out of every net): 16D.12 1A.1 R2.1 R3.1 R4.1"
  },
  "parts": [
    {
      "ref": "16C",
      "type": "74S175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19D",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "74151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19A",
      "type": "8599",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "74S157",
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
      "ref": "14B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "8831",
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
      "ref": "9B",
      "type": "7475",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7D",
      "type": "74151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "74S00",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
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
      "ref": "4D",
      "type": "74S151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "74S151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "74S151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19B",
      "type": "74S151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "74H51",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "74H51",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13C",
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
      "id": "4A/12",
      "part": "4A",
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
      "id": "4A/6",
      "part": "4A",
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
      "id": "4A/8",
      "part": "4A",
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
      "id": "10C/1",
      "part": "10C",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "10C/4",
      "part": "10C",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10C/10",
      "part": "10C",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10C/13",
      "part": "10C",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "1C/4",
      "part": "1C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "1C/6",
      "part": "1C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1C/8",
      "part": "1C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1C/2",
      "part": "1C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "1C/10",
      "part": "1C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "1C/12",
      "part": "1C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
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
      "id": "4C/3",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1B/3",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1B/8",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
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
      "id": "13C/3",
      "part": "13C",
      "kind": "other",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "13C/11",
      "part": "13C",
      "kind": "other",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "13C/8",
      "part": "13C",
      "kind": "other",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13C/6",
      "part": "13C",
      "kind": "other",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1D/6",
      "part": "1D",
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
      "id": "1D/8",
      "part": "1D",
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
      "id": "7C/6",
      "part": "7C",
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
      "id": "7C/8",
      "part": "7C",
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
        },
        {
          "at": "12B.2",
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
          "at": "19B.4",
          "confidence": "read"
        },
        {
          "at": "19B.3",
          "confidence": "read"
        },
        {
          "at": "19B.2",
          "confidence": "read"
        },
        {
          "at": "19B.1",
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
          "at": "10A.11",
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
          "at": "10A.14",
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
          "at": "7B.15",
          "confidence": "read"
        },
        {
          "at": "13A.11",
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
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "13A.5",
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
          "at": "7B.11",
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
          "at": "7B.14",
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
          "at": "7B.4",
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
          "at": "4A.13",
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
          "at": "4A.2",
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
          "at": "4A.1",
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
          "at": "4A.5",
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
          "at": "7B.3",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "4A.4",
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
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_7",
      "active": "none",
      "pins": [
        {
          "at": "7B.7",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "4A.11",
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
          "at": "7A.5",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_12",
      "active": "none",
      "pins": [
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "10C.2",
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
          "at": "10C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_1",
      "active": "none",
      "pins": [
        {
          "at": "10C.1",
          "confidence": "inferred"
        },
        {
          "at": "4B.7",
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
          "at": "4B.9",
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
          "at": "4B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSH6",
      "active": "low",
      "printed": "BSH6~",
      "pins": [
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "4B.12",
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
          "at": "4B.5",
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
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "4B.14",
          "confidence": "read"
        },
        {
          "at": "19D.6",
          "confidence": "read"
        },
        {
          "at": "19D.4",
          "confidence": "read"
        },
        {
          "at": "19D.12",
          "confidence": "read"
        },
        {
          "at": "16D.4",
          "confidence": "inferred"
        },
        {
          "at": "16D.10",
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
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "10D.13",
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
          "at": "13C.13",
          "confidence": "read"
        },
        {
          "at": "16C.1",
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
          "at": "19D.11",
          "confidence": "read"
        },
        {
          "at": "13D.3",
          "confidence": "read"
        },
        {
          "at": "10D.15",
          "confidence": "read"
        },
        {
          "at": "10D.12",
          "confidence": "read"
        },
        {
          "at": "7D.1",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_3",
      "active": "none",
      "pins": [
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "10C.5",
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
          "at": "13C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_11",
      "active": "none",
      "pins": [
        {
          "at": "13C.11",
          "confidence": "read"
        },
        {
          "at": "10C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TG",
      "active": "high",
      "pins": [
        {
          "at": "9B.15",
          "confidence": "read"
        },
        {
          "at": "10C.6",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        },
        {
          "at": "7C.2",
          "confidence": "read"
        },
        {
          "at": "7C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_4",
      "active": "none",
      "pins": [
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "19B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_10",
      "active": "none",
      "pins": [
        {
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "19B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_6",
      "active": "none",
      "pins": [
        {
          "at": "7C.6",
          "confidence": "read"
        },
        {
          "at": "19B.15",
          "confidence": "read"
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
          "at": "7C.5",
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
          "at": "7C.4",
          "confidence": "read"
        },
        {
          "at": "R4.2",
          "confidence": "read"
        },
        {
          "at": "16C.12",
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
          "at": "19B.9",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TGSEL1",
      "active": "high",
      "pins": [
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "19B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TGSEL0",
      "active": "high",
      "pins": [
        {
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "19B.11",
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
          "at": "9B.14",
          "confidence": "read"
        },
        {
          "at": "19B.12",
          "confidence": "read"
        },
        {
          "at": "1A.6",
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
          "at": "19A.6",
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
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "4D.11",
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
          "at": "4D.9",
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
          "at": "4D.10",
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
          "at": "1C.3",
          "confidence": "read"
        },
        {
          "at": "4D.3",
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
          "at": "4D.2",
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
          "at": "1C.5",
          "confidence": "read"
        },
        {
          "at": "4D.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_6",
      "active": "none",
      "pins": [
        {
          "at": "1C.6",
          "confidence": "read"
        },
        {
          "at": "4D.13",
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
          "at": "4D.7",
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
          "at": "4D.6",
          "confidence": "read"
        },
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "16C.5",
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
          "at": "1B.1",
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
          "at": "1C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR31",
      "active": "high",
      "pins": [
        {
          "at": "1C.8",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        },
        {
          "at": "1B.12",
          "confidence": "read"
        },
        {
          "at": "4C.12",
          "confidence": "read"
        },
        {
          "at": "4C.2",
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
          "at": "1B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACRO",
      "active": "high",
      "pins": [
        {
          "at": "1D.6",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "1B.9",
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
          "at": "1B.13",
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
          "at": "1B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_11",
      "active": "none",
      "pins": [
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "1B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCRO",
      "active": "high",
      "pins": [
        {
          "at": "1B.6",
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
          "at": "1D.3",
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
          "at": "1D.4",
          "confidence": "read"
        },
        {
          "at": "1D.5",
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
          "at": "1C.1",
          "confidence": "read"
        },
        {
          "at": "7C.1",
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
          "at": "1C.2",
          "confidence": "read"
        },
        {
          "at": "7C.10",
          "confidence": "read"
        },
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T1",
      "active": "low",
      "printed": "T1~",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "1C.11",
          "confidence": "read"
        },
        {
          "at": "1C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_10",
      "active": "none",
      "pins": [
        {
          "at": "1C.10",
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
          "at": "1C.12",
          "confidence": "read"
        },
        {
          "at": "9B.4",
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
          "at": "7C.9",
          "confidence": "read"
        },
        {
          "at": "4B.1",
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
          "at": "7C.13",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "10D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_8",
      "active": "none",
      "pins": [
        {
          "at": "7C.8",
          "confidence": "read"
        },
        {
          "at": "10A.3",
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
          "at": "4C.13",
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
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "4C.5",
          "confidence": "read"
        },
        {
          "at": "7D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_6",
      "active": "none",
      "pins": [
        {
          "at": "4C.6",
          "confidence": "read"
        },
        {
          "at": "19C.7",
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
          "at": "4C.9",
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
          "at": "13A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_13",
      "active": "none",
      "pins": [
        {
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "13A.15",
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
          "at": "4C.1",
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
          "at": "7D.9",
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
          "at": "19A.13",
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
          "at": "19A.14",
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
          "at": "19A.15",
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
          "at": "19A.1",
          "confidence": "read"
        },
        {
          "at": "16A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DST0",
      "active": "low",
      "printed": "DST0~",
      "pins": [
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "19A.4",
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
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "19A.10",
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
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "19A.12",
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
          "at": "9B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS1",
      "active": "high",
      "pins": [
        {
          "at": "19A.7",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "9B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS2",
      "active": "high",
      "pins": [
        {
          "at": "19A.9",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "9B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS3",
      "active": "high",
      "pins": [
        {
          "at": "19A.11",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "9B.6",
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
          "at": "19A.3",
          "confidence": "read"
        },
        {
          "at": "9B.13",
          "confidence": "read"
        },
        {
          "at": "16A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PM",
      "active": "low",
      "printed": "PM~",
      "pins": [
        {
          "at": "9B.1",
          "confidence": "read"
        },
        {
          "at": "1A.4",
          "confidence": "read"
        },
        {
          "at": "12B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_16",
      "active": "none",
      "pins": [
        {
          "at": "9B.16",
          "confidence": "read"
        },
        {
          "at": "P.68",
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
          "at": "9B.8",
          "confidence": "read"
        },
        {
          "at": "1A.10",
          "confidence": "read"
        },
        {
          "at": "10A.10",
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
          "at": "9B.11",
          "confidence": "read"
        },
        {
          "at": "1A.12",
          "confidence": "read"
        },
        {
          "at": "10A.13",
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
        },
        {
          "at": "1D.9",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        },
        {
          "at": "1D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_8",
      "active": "none",
      "pins": [
        {
          "at": "1D.8",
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
          "at": "1A.15",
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
      "name": "IB0",
      "active": "low",
      "printed": "IB0~",
      "pins": [
        {
          "at": "1A.3",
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
      "name": "IB2",
      "active": "low",
      "printed": "IB2~",
      "pins": [
        {
          "at": "1A.11",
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
          "at": "1A.13",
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
          "at": "10A.2",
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
          "at": "10A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7D_5",
      "active": "none",
      "pins": [
        {
          "at": "7D.5",
          "confidence": "read"
        },
        {
          "at": "10A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_9",
      "active": "none",
      "pins": [
        {
          "at": "13A.9",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_7",
      "active": "none",
      "pins": [
        {
          "at": "13A.7",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_4",
      "active": "none",
      "pins": [
        {
          "at": "10A.4",
          "confidence": "read"
        },
        {
          "at": "16A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_7",
      "active": "none",
      "pins": [
        {
          "at": "10A.7",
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
          "at": "14B.4",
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
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "13A.6",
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
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "1D.2",
          "confidence": "inferred"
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
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "19D.3",
          "confidence": "read"
        },
        {
          "at": "19D.13",
          "confidence": "read"
        },
        {
          "at": "16D.3",
          "confidence": "read"
        },
        {
          "at": "16D.13",
          "confidence": "read"
        },
        {
          "at": "7D.15",
          "confidence": "read"
        },
        {
          "at": "7D.14",
          "confidence": "read"
        },
        {
          "at": "7D.13",
          "confidence": "read"
        },
        {
          "at": "7D.12",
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
          "at": "14B.3",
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
          "at": "14B.5",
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
          "at": "14B.11",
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
          "at": "14B.13",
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
          "at": "16C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PCR32",
      "active": "high",
      "pins": [
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "19C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_2",
      "active": "none",
      "pins": [
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "19C.12",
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
          "confidence": "inferred"
        },
        {
          "at": "13C.9",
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
          "at": "13C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_14",
      "active": "none",
      "pins": [
        {
          "at": "16C.14",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        },
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "19C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_15",
      "active": "none",
      "pins": [
        {
          "at": "16C.15",
          "confidence": "read"
        },
        {
          "at": "19C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_11",
      "active": "none",
      "pins": [
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "19C.4",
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
          "at": "19C.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_8",
      "active": "none",
      "pins": [
        {
          "at": "13C.8",
          "confidence": "read"
        },
        {
          "at": "19C.2",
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
          "at": "19C.13",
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
          "at": "19D.2",
          "confidence": "read"
        },
        {
          "at": "16D.2",
          "confidence": "read"
        },
        {
          "at": "19C.9",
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
          "at": "19D.14",
          "confidence": "read"
        },
        {
          "at": "16D.14",
          "confidence": "read"
        },
        {
          "at": "19C.10",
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
          "at": "13D.1",
          "confidence": "read"
        },
        {
          "at": "19C.11",
          "confidence": "read"
        },
        {
          "at": "7D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRUE",
      "active": "high",
      "pins": [
        {
          "at": "19C.6",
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
          "at": "19D.5",
          "confidence": "read"
        },
        {
          "at": "13D.6",
          "confidence": "read"
        },
        {
          "at": "16D.6",
          "confidence": "read"
        },
        {
          "at": "7D.4",
          "confidence": "read"
        },
        {
          "at": "7D.3",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "inferred"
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
          "at": "19D.10",
          "confidence": "read"
        },
        {
          "at": "13D.5",
          "confidence": "read"
        },
        {
          "at": "13D.13",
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
          "at": "13D.10",
          "confidence": "read"
        },
        {
          "at": "13D.2",
          "confidence": "read"
        },
        {
          "at": "7D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_7",
      "active": "none",
      "pins": [
        {
          "at": "19D.7",
          "confidence": "read"
        },
        {
          "at": "13D.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_9",
      "active": "none",
      "pins": [
        {
          "at": "19D.9",
          "confidence": "read"
        },
        {
          "at": "13D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_4",
      "active": "none",
      "pins": [
        {
          "at": "13D.4",
          "confidence": "read"
        },
        {
          "at": "16D.5",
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
          "at": "16D.11",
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
          "at": "13D.12",
          "confidence": "read"
        },
        {
          "at": "P.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ASHM",
      "active": "low",
      "printed": "ASHM~",
      "pins": [
        {
          "at": "13D.9",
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
          "at": "16D.7",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_9",
      "active": "none",
      "pins": [
        {
          "at": "16D.9",
          "confidence": "read"
        },
        {
          "at": "10D.4",
          "confidence": "read"
        },
        {
          "at": "10D.3",
          "confidence": "read"
        },
        {
          "at": "10D.2",
          "confidence": "read"
        },
        {
          "at": "10D.1",
          "confidence": "read"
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
          "at": "10D.9",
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
          "at": "10D.10",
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
          "at": "10D.5",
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
          "at": "4B.15",
          "confidence": "read"
        },
        {
          "at": "19B.7",
          "confidence": "read"
        },
        {
          "at": "4D.4",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "read"
        },
        {
          "at": "4D.15",
          "confidence": "read"
        },
        {
          "at": "4D.12",
          "confidence": "read"
        },
        {
          "at": "19A.2",
          "confidence": "read"
        },
        {
          "at": "1A.2",
          "confidence": "read"
        },
        {
          "at": "1A.7",
          "confidence": "read"
        },
        {
          "at": "1A.9",
          "confidence": "read"
        },
        {
          "at": "1A.14",
          "confidence": "read"
        },
        {
          "at": "16A.2",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "14B.7",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        },
        {
          "at": "14B.14",
          "confidence": "read"
        },
        {
          "at": "10A.15",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        },
        {
          "at": "19D.15",
          "confidence": "read"
        },
        {
          "at": "13D.15",
          "confidence": "read"
        },
        {
          "at": "16D.1",
          "confidence": "read"
        },
        {
          "at": "16D.15",
          "confidence": "read"
        },
        {
          "at": "10D.14",
          "confidence": "read"
        },
        {
          "at": "10D.7",
          "confidence": "read"
        },
        {
          "at": "7D.7",
          "confidence": "read"
        },
        {
          "at": "12B.15",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1062",
    "partNumber": "322143",
    "title": "HP Status",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "NORD-10/S status. Holds the status register (status register bits 0..7) for all 16 levels. Using two RAM chips as the register storage, 16 x 4 bits x 2 pieces (total 16 bytes or 16 status registers of 8 bits each). The card without components are used as a dummy card. It is inserted in the IO crate (in the place where an IO-card is removed), to not break the interrupt lines.",
    "printVersion": "I",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "I",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1062-status-files/sources/2A62-p75.png",
      "title": "2A62 STATUS (book page 75)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 75,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "STATUS",
      "source": 1,
      "sheetNumber": "2A62"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1085,
      "y": 1191,
      "width": 94,
      "height": 361,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.704
    },
    {
      "source": 1,
      "x": 2223,
      "y": 875,
      "width": 93,
      "height": 362,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0.528
    },
    {
      "source": 1,
      "x": 312,
      "y": 1787,
      "width": 92,
      "height": 305,
      "kind": "chip",
      "ref": "19D",
      "by": "tool",
      "score": 0.581
    },
    {
      "source": 1,
      "x": 1324,
      "y": 206,
      "width": 126,
      "height": 278,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.333
    },
    {
      "source": 1,
      "x": 2400,
      "y": 175,
      "width": 153,
      "height": 247,
      "kind": "chip",
      "ref": "19A",
      "by": "tool",
      "score": 0.519
    },
    {
      "source": 1,
      "x": 726,
      "y": 1725,
      "width": 93,
      "height": 365,
      "kind": "chip",
      "ref": "13D",
      "by": "tool",
      "score": 0.591
    },
    {
      "source": 1,
      "x": 1055,
      "y": 1783,
      "width": 95,
      "height": 309,
      "kind": "chip",
      "ref": "16D",
      "by": "tool",
      "score": 0.41
    },
    {
      "source": 1,
      "x": 2224,
      "y": 1362,
      "width": 93,
      "height": 364,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.723
    },
    {
      "source": 1,
      "x": 548,
      "y": 153,
      "width": 123,
      "height": 244,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 3143,
      "y": 1065,
      "width": 94,
      "height": 329,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.536
    },
    {
      "source": 1,
      "x": 3143,
      "y": 143,
      "width": 94,
      "height": 334,
      "kind": "chip",
      "ref": "1A",
      "by": "tool",
      "score": 0.565
    },
    {
      "source": 1,
      "x": 2846,
      "y": 1038,
      "width": 93,
      "height": 359,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.651
    },
    {
      "source": 1,
      "x": 2786,
      "y": 115,
      "width": 94,
      "height": 365,
      "kind": "chip",
      "ref": "9B",
      "by": "tool",
      "score": 0.491
    },
    {
      "source": 1,
      "x": 547,
      "y": 568,
      "width": 125,
      "height": 246,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0.615
    },
    {
      "source": 1,
      "x": 2045,
      "y": 1955,
      "width": 124,
      "height": 276,
      "kind": "chip",
      "ref": "7D",
      "by": "tool",
      "score": 0.722
    },
    {
      "source": 1,
      "x": 2366,
      "y": 1923,
      "width": 94,
      "height": 364,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.355
    },
    {
      "source": 1,
      "x": 577,
      "y": 1267,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "1B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.67
    },
    {
      "source": 1,
      "x": 1658,
      "y": 910,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "1B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.692
    },
    {
      "source": 1,
      "x": 458,
      "y": 1178,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "1B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.662
    },
    {
      "source": 1,
      "x": 458,
      "y": 1341,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "1B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.665
    },
    {
      "source": 1,
      "x": 2045,
      "y": 1086,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "4C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.649
    },
    {
      "source": 1,
      "x": 2904,
      "y": 651,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "4C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.728
    },
    {
      "source": 1,
      "x": 1534,
      "y": 1545,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "4C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.448
    },
    {
      "source": 1,
      "x": 1774,
      "y": 1900,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "4C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.777
    },
    {
      "source": 1,
      "x": 1805,
      "y": 266,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.734
    },
    {
      "source": 1,
      "x": 1805,
      "y": 447,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "10C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.827
    },
    {
      "source": 1,
      "x": 1086,
      "y": 523,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "10C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.654
    },
    {
      "source": 1,
      "x": 2165,
      "y": 1244,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "10C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.744
    },
    {
      "source": 1,
      "x": 933,
      "y": 524,
      "width": 36,
      "height": 96,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.306
    },
    {
      "source": 1,
      "x": 784,
      "y": 731,
      "width": 36,
      "height": 99,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.379
    },
    {
      "source": 1,
      "x": 934,
      "y": 225,
      "width": 36,
      "height": 98,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.376
    },
    {
      "source": 1,
      "x": 312,
      "y": 1520,
      "width": 32,
      "height": 67,
      "kind": "gate",
      "ref": "1C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.661
    },
    {
      "source": 1,
      "x": 2847,
      "y": 1478,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "1C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.711
    },
    {
      "source": 1,
      "x": 1804,
      "y": 1424,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "1C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.631
    },
    {
      "source": 1,
      "x": 1115,
      "y": 896,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "1C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.659
    },
    {
      "source": 1,
      "x": 1114,
      "y": 777,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "1C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.694
    },
    {
      "source": 1,
      "x": 2846,
      "y": 1566,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "1C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.742
    },
    {
      "source": 1,
      "x": 2488,
      "y": 1097,
      "width": 155,
      "height": 242,
      "kind": "chip",
      "ref": "16A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1325,
      "y": 714,
      "width": 125,
      "height": 275,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0.554
    },
    {
      "source": 1,
      "x": 1475,
      "y": 1931,
      "width": 125,
      "height": 274,
      "kind": "chip",
      "ref": "10D",
      "by": "tool",
      "score": 0.453
    },
    {
      "source": 1,
      "x": 1534,
      "y": 1217,
      "width": 126,
      "height": 274,
      "kind": "chip",
      "ref": "19C",
      "by": "tool",
      "score": 0.475
    },
    {
      "source": 1,
      "x": 2045,
      "y": 115,
      "width": 123,
      "height": 277,
      "kind": "chip",
      "ref": "19B",
      "by": "tool",
      "score": 0.438
    },
    {
      "source": 1,
      "x": 310,
      "y": 1017,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "ref": "1D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.437
    },
    {
      "source": 1,
      "x": 3238,
      "y": 667,
      "width": 63,
      "height": 126,
      "kind": "gate",
      "ref": "1D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.495
    },
    {
      "source": 1,
      "x": 1924,
      "y": 1451,
      "width": 66,
      "height": 126,
      "kind": "gate",
      "ref": "7C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.401
    },
    {
      "source": 1,
      "x": 1805,
      "y": 564,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "ref": "7C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.813
    },
    {
      "source": 1,
      "x": 1293,
      "y": 1397,
      "width": 66,
      "height": 65,
      "kind": "gate",
      "ref": "13C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.405
    },
    {
      "source": 1,
      "x": 1655,
      "y": 282,
      "width": 65,
      "height": 68,
      "kind": "gate",
      "ref": "13C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1627,
      "y": 461,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "13C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1294,
      "y": 1279,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "13C",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 75,
        "sheetNumber": "2A62",
        "revision": "1062",
        "title": "STATUS",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322143-1.jpg",
        "catalogueFile": "322143/322143-Component Side - PCB Version I old.jpg",
        "side": "component",
        "version": "I",
        "variant": "old",
        "caption": "Component side, PCB version I, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322143-2.jpg",
        "catalogueFile": "322143/322143-Solder Side - PCB Version I old.jpg",
        "side": "solder",
        "version": "I",
        "variant": "old",
        "caption": "Solder side, PCB version I, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322143-3.jpg",
        "catalogueFile": "322143/322143-Component Side - PCB Version I new.jpg",
        "side": "component",
        "version": "I",
        "variant": "new",
        "caption": "Component side, PCB version I, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322143-4.jpg",
        "catalogueFile": "322143/322143-Solder Side - PCB Version I new.jpg",
        "side": "solder",
        "version": "I",
        "variant": "new",
        "caption": "Solder side, PCB version I, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322143-5.jpg",
        "catalogueFile": "322143/322143-Component Side - PCB Version I new, dummy card.jpg",
        "side": "component",
        "version": "I",
        "variant": "new, dummy card",
        "caption": "Component side, PCB version I, new, dummy card"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322143-6.jpg",
        "catalogueFile": "322143/322143-Solder Side - PCB Version I new, dummy card.jpg",
        "side": "solder",
        "version": "I",
        "variant": "new, dummy card",
        "caption": "Solder side, PCB version I, new, dummy card"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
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
      "x": 1325,
      "y": 714,
      "width": 125,
      "height": 275,
      "kind": "chip",
      "code": "4D",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S151 written in the box; the catalogue has no 74S151 file, type left empty",
      "found": {
        "x": 1326,
        "y": 625,
        "width": 121,
        "height": 393
      }
    },
    {
      "source": 1,
      "x": 1085,
      "y": 1191,
      "width": 94,
      "height": 361,
      "kind": "chip",
      "code": "16C",
      "type": "74S175",
      "readBy": "a person, 2026-12-24",
      "score": 0.704,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S175 written in the box",
      "found": {
        "x": 1084,
        "y": 1158,
        "width": 100,
        "height": 440
      }
    },
    {
      "source": 1,
      "x": 1475,
      "y": 1931,
      "width": 125,
      "height": 274,
      "kind": "chip",
      "code": "10D",
      "readBy": "a person, 2026-12-24",
      "score": 0.453,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S151 written in the box; the catalogue has no 74S151 file, type left empty",
      "found": {
        "x": 1480,
        "y": 1850,
        "width": 123,
        "height": 345
      }
    },
    {
      "source": 1,
      "x": 2223,
      "y": 875,
      "width": 93,
      "height": 362,
      "kind": "chip",
      "code": "13A",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.528,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S157 written in the box",
      "found": {
        "x": 2220,
        "y": 857,
        "width": 94,
        "height": 426
      }
    },
    {
      "source": 1,
      "x": 312,
      "y": 1787,
      "width": 92,
      "height": 305,
      "kind": "chip",
      "code": "19D",
      "type": "74153",
      "score": 0.581,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74153 written in the box",
      "found": {
        "x": 309,
        "y": 1736,
        "width": 98,
        "height": 405
      }
    },
    {
      "source": 1,
      "x": 1324,
      "y": 206,
      "width": 126,
      "height": 278,
      "kind": "chip",
      "code": "4B",
      "type": "74151",
      "readBy": "a person, 2026-12-24",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74151 written in the box",
      "found": {
        "x": 1333,
        "y": 120,
        "width": 115,
        "height": 331
      }
    },
    {
      "source": 1,
      "x": 2400,
      "y": 175,
      "width": 153,
      "height": 247,
      "kind": "chip",
      "code": "19A",
      "type": "8599",
      "readBy": "a person, 2026-12-24",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8599 written in the box",
      "found": {
        "x": 2409,
        "y": 142,
        "width": 138,
        "height": 273
      }
    },
    {
      "source": 1,
      "x": 726,
      "y": 1725,
      "width": 93,
      "height": 365,
      "kind": "chip",
      "code": "13D",
      "type": "74157",
      "score": 0.591,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written in the box",
      "found": {
        "x": 730,
        "y": 1692,
        "width": 87,
        "height": 428
      }
    },
    {
      "source": 1,
      "x": 1055,
      "y": 1783,
      "width": 95,
      "height": 309,
      "kind": "chip",
      "code": "16D",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74153 written in the box",
      "found": {
        "x": 1061,
        "y": 1710,
        "width": 82,
        "height": 447
      }
    },
    {
      "source": 1,
      "x": 1534,
      "y": 1217,
      "width": 126,
      "height": 274,
      "kind": "chip",
      "code": "19C",
      "score": 0.475,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S151 written in the box; the catalogue has no 74S151 file, type left empty",
      "found": {
        "x": 1539,
        "y": 1176,
        "width": 118,
        "height": 309
      }
    },
    {
      "source": 1,
      "x": 2045,
      "y": 115,
      "width": 123,
      "height": 277,
      "kind": "chip",
      "code": "19B",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S151 written in the box; the catalogue has no 74S151 file, type left empty",
      "found": {
        "x": 2054,
        "y": 37,
        "width": 112,
        "height": 323
      }
    },
    {
      "source": 1,
      "x": 2224,
      "y": 1362,
      "width": 93,
      "height": 364,
      "kind": "chip",
      "code": "10A",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.723,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S157 written in the box",
      "found": {
        "x": 2227,
        "y": 1331,
        "width": 85,
        "height": 423
      }
    },
    {
      "source": 1,
      "x": 548,
      "y": 153,
      "width": 123,
      "height": 244,
      "kind": "chip",
      "code": "7A",
      "type": "74191",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74191 written in the box",
      "found": {
        "x": 552,
        "y": 119,
        "width": 117,
        "height": 294
      }
    },
    {
      "source": 1,
      "x": 3143,
      "y": 1065,
      "width": 94,
      "height": 329,
      "kind": "chip",
      "code": "14B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "DM 8831 written in the box",
      "found": {
        "x": 3146,
        "y": 1033,
        "width": 87,
        "height": 394
      }
    },
    {
      "source": 1,
      "x": 3143,
      "y": 143,
      "width": 94,
      "height": 334,
      "kind": "chip",
      "code": "1A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.565,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "DM 8831 written in the box",
      "found": {
        "x": 3147,
        "y": 121,
        "width": 79,
        "height": 386
      }
    },
    {
      "source": 1,
      "x": 2846,
      "y": 1038,
      "width": 93,
      "height": 359,
      "kind": "chip",
      "code": "16B",
      "type": "7475",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7475 written in the box",
      "found": {
        "x": 2854,
        "y": 1055,
        "width": 80,
        "height": 350
      }
    },
    {
      "source": 1,
      "x": 2786,
      "y": 115,
      "width": 94,
      "height": 365,
      "kind": "chip",
      "code": "9B",
      "type": "7475",
      "readBy": "a person, 2026-12-24",
      "score": 0.491,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7475 written in the box",
      "found": {
        "x": 2791,
        "y": 108,
        "width": 86,
        "height": 317
      }
    },
    {
      "source": 1,
      "x": 547,
      "y": 568,
      "width": 125,
      "height": 246,
      "kind": "chip",
      "code": "7B",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.615,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74191 written in the box",
      "found": {
        "x": 547,
        "y": 562,
        "width": 111,
        "height": 240
      }
    },
    {
      "source": 1,
      "x": 2045,
      "y": 1955,
      "width": 124,
      "height": 276,
      "kind": "chip",
      "code": "7D",
      "type": "74151",
      "readBy": "a person, 2026-12-24",
      "score": 0.722,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74151 written in the box",
      "found": {
        "x": 2053,
        "y": 1960,
        "width": 106,
        "height": 245
      }
    },
    {
      "source": 1,
      "x": 2366,
      "y": 1923,
      "width": 94,
      "height": 364,
      "kind": "chip",
      "code": "12B",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written in the box",
      "found": {
        "x": 2372,
        "y": 1910,
        "width": 85,
        "height": 239
      }
    },
    {
      "source": 1,
      "x": 310,
      "y": 1017,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "1D",
      "score": 0.437,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with two two-input AND parts, H written under it; type from the parts list (2 pk 74H51); the catalogue has no 74H51 file, type left empty",
      "found": {
        "x": 308,
        "y": 996,
        "width": 68,
        "height": 148
      }
    },
    {
      "source": 1,
      "x": 1924,
      "y": 1451,
      "width": 66,
      "height": 126,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "7C",
      "readBy": "a person, 2026-12-24",
      "score": 0.401,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with two two-input AND parts, H written under it; type from the parts list (2 pk 74H51); the catalogue has no 74H51 file, type left empty",
      "found": {
        "x": 1924,
        "y": 1456,
        "width": 51,
        "height": 122
      }
    },
    {
      "source": 1,
      "x": 1805,
      "y": 564,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "7C",
      "score": 0.813,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with two two-input AND parts, H written under it; type from the parts list (2 pk 74H51); the catalogue has no 74H51 file, type left empty",
      "found": {
        "x": 1804,
        "y": 573,
        "width": 51,
        "height": 113
      }
    },
    {
      "source": 1,
      "x": 3238,
      "y": 667,
      "width": 63,
      "height": 126,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "1D",
      "readBy": "a person, 2026-12-24",
      "score": 0.495,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with two two-input AND parts, H written under it; type from the parts list (2 pk 74H51); the catalogue has no 74H51 file, type left empty",
      "found": {
        "x": 3242,
        "y": 672,
        "width": 55,
        "height": 92
      }
    },
    {
      "source": 1,
      "x": 577,
      "y": 1267,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.67,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate, S written under it; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 577,
        "y": 1261,
        "width": 34,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 2045,
      "y": 1086,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.649,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2046,
        "y": 1090,
        "width": 40,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2904,
      "y": 651,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2905,
        "y": 656,
        "width": 40,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1805,
      "y": 266,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "10C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.734,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1807,
        "y": 267,
        "width": 36,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 933,
      "y": 524,
      "width": 36,
      "height": 96,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list",
      "found": {
        "x": 934,
        "y": 544,
        "width": 33,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1658,
      "y": 910,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.692,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate, S written under it; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 1657,
        "y": 907,
        "width": 34,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 458,
      "y": 1178,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.662,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate, S written under it; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 461,
        "y": 1178,
        "width": 34,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1805,
      "y": 447,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "10C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.827,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1806,
        "y": 446,
        "width": 32,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1086,
      "y": 523,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "10C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1088,
        "y": 529,
        "width": 36,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 458,
      "y": 1341,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.665,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate, S written under it; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 462,
        "y": 1341,
        "width": 31,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 312,
      "y": 1520,
      "width": 32,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.661,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 312,
        "y": 1526,
        "width": 36,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1534,
      "y": 1545,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1537,
        "y": 1545,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 784,
      "y": 731,
      "width": 36,
      "height": 99,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.379,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list",
      "found": {
        "x": 785,
        "y": 754,
        "width": 32,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2165,
      "y": 1244,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "10C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.744,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2168,
        "y": 1246,
        "width": 29,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2847,
      "y": 1478,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.711,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2848,
        "y": 1484,
        "width": 36,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1804,
      "y": 1424,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1807,
        "y": 1431,
        "width": 37,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1115,
      "y": 896,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.659,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1118,
        "y": 901,
        "width": 34,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1114,
      "y": 777,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.694,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1116,
        "y": 784,
        "width": 36,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 2846,
      "y": 1566,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.742,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2848,
        "y": 1576,
        "width": 35,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 1774,
      "y": 1900,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1778,
        "y": 1909,
        "width": 31,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 934,
      "y": 225,
      "width": 36,
      "height": 98,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.376,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list",
      "found": {
        "x": 937,
        "y": 236,
        "width": 33,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 1293,
      "y": 1397,
      "width": 66,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "13C",
      "score": 0.405,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, + in the box, S written under it; type from the parts list (1 pk 74S86); the catalogue has no 74S86 file, type left empty",
      "found": {
        "x": 1308,
        "y": 1413,
        "width": 36,
        "height": 34
      }
    },
    {
      "source": 1,
      "x": 2488,
      "y": 1097,
      "width": 155,
      "height": 242,
      "kind": "chip",
      "code": "16A",
      "type": "8599",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "8599 written in the box"
    },
    {
      "source": 1,
      "x": 1655,
      "y": 282,
      "width": 65,
      "height": 68,
      "kind": "gate",
      "code": "13C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; exclusive OR gate, + in the box, S written under it; type from the parts list (1 pk 74S86); the catalogue has no 74S86 file, type left empty"
    },
    {
      "source": 1,
      "x": 1627,
      "y": 461,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "code": "13C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; exclusive OR gate, + in the box, S written under it; type from the parts list (1 pk 74S86); the catalogue has no 74S86 file, type left empty"
    },
    {
      "source": 1,
      "x": 1294,
      "y": 1279,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "code": "13C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; exclusive OR gate, + in the box, S written under it; type from the parts list (1 pk 74S86); the catalogue has no 74S86 file, type left empty"
    }
  ]
}
