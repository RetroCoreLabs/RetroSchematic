{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:17:19Z"
  },
  "sheet": {
    "id": "4A03",
    "title": "DIFF. TRANCEIVER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 118
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: The 20 cells are drawn alike in two forms. Odd channels (rows 1 and 3 of the page) use the half of the chips with receiver pins 9, 13, 12, 11, 8, 10 and driver pins 15, 14, 12, 10, 13, 11, 9; even channels (rows 2 and 4) use receiver pins 5, 1, 2, 3, 6, 4 and driver pins 2, 1, 4, 6, 3, 5, 7. Every pin number in the nets is printed at its wire, and each was read in its own cell.\nsheet 1: Chip types: the receiver and driver symbols carry a position code only. 8820 for the ten B positions and 8831 for the ten D positions come from the printed parts list (10 pk. DM8820A, 10 DM8831); the drawn pin numbers fit the catalogue files 8820 (per half: IN-, TERM, IN+, STROBE, RESP, OUT) and 8831 (per half: two inputs, two outputs, two disable pins, mode). 13C carries the print SN75452B at both symbols; pins 1, 2 > 3 and 6, 7 > 5 fit the catalogue file 75452.\nsheet 1: In every cell: the wire of receiver output (pin 8 or 6) runs down the left side to both driver inputs and to the TD circle, with dots at the upper driver input and at the TD wire. It CROSSES the wire from the transmit switch to the strobe pin and the B wire with no dot: not joined. (The crossings were compared with the dots of the same cell in close-up; a dot is clearly larger than a plain crossing.)\nsheet 1: In every cell: the wire from receiver pin 13 or 1 (the - input) runs right, down past a dot where the terminate switch ends, and on to a dot on the LD~ wire. It CROSSES the LD wire (level 1) with no dot: not joined.\nsheet 1: Transmit switch T<n>: left end on the wire named A with level digit 0, right end on a dot that joins the resistor R<n>, the receiver strobe pin (10 or 4) and one driver disable pin (14 or 1). This wire has no name on the drawing; it is named after the strobe pin.\nsheet 1: The wire named B with level digit 0 goes straight to the other driver disable pin (15 or 2) in every cell, with no switch.\nsheet 1: Resistors R1-R20 carry no value at the symbol; 10KOHM is from the parts list line \"22 stk. 10k (R1-R22)\". R21 and R22 have 10k printed beside them, R23 and R24 560 ohm, R25 1k.\nsheet 1: OPEN: the upper end of every resistor (R1-R25, pin 1) ends in a bare bar with no text. Nothing on this page says which supply the bar is, so pin 1 of each is on the open lines. Pin 1 = the bar end, pin 2 = the other end; the drawing prints no resistor pin numbers.\nsheet 1: Capacitors C1-C20: no value is printed anywhere on the page (parts list: \"20 capacitors (C1-C20)\"), so the type is written C. Each is drawn from the receiver response-time pin (9 or 5) to a ground symbol turned on its side. Pin 1 = the chip end, pin 2 = the ground end; the drawing prints no capacitor pin numbers. Every C name carries a star: \"* C1-20 ARE NORMALLY NOT MOUNTED. (NEEDED ONLY UNDER HEAVY NOISE CONDITION)\".\nsheet 1: Second starred text on the page: \"* SN75452B AND R24-R25 ARE NORMALLY NOT MOUNTED. (A0 IS GROUNDED BY STRAP X. B0 IS GROUNDED BY STRAP Y. IN ROW 2 ON CARD).\" Straps X and Y are not drawn, so no part and no net is written for them. The text names R24-R25, while the two 560 ohm resistors at the SN75452B outputs are printed R23 and R24 and R25 is the 1k resistor to H: the page disagrees with itself here, nothing is corrected.\nsheet 1: Switch blocks: the page prints, at each lever, the block position and the lever number in one piece (17A7 = block 17A lever 7). Blocks 17A, 13A, 9A, 5A, 2A, levers 1-8 each: odd levers are the transmit switches T, even levers the terminate switches Z (channel 1: T1 = 17A7, Z1 = 17A8; channel 4: T4 = 17A1, Z4 = 17A2, and so on in each column). The type SW-DIP-8 is not printed (parts list: \"5 SWITCH\"); eight levers is the highest lever number printed. No pin numbers of the blocks are printed: pins are placed by the catalogue rule lever k = pin k and pin 17-k, pin k on the left end as drawn. Which end is which pin is NOT read; all switch pins are on the inferred line. Every lever is drawn open.\nsheet 1: Switch setting table on the page: \"TRANSMIT-SWITCH (T) OPEN: ALWAYS RECEIVE (A, B HAS NO EFFECT). TRANSMIT-SWITCH (T) CLOSED: A B = 1 1 TRANSMIT (NORMAL CASE), 1 0 DISABLE, 0 1 RECEIVE, 0 0 RECEIVE. TERMINATE-SWITCH (Z) SHOULD BE CLOSED IN THE RECEIVE END ONLY\".\nsheet 1: H: the mode pin (9 or 7) of every driver half ends at the letter H; in the control corner R25 (1k) runs from a bare bar to a diamond named H. Written as one signal H. No level digit is printed.\nsheet 1: EXTERNAL CONTROL SIGNALS: circle 47 is named B with level digit 1 and goes to 13C pin 2, with a dot from which a wire goes up to pin 1 and R22; the output pin 3 has a dot to R24 and ends at a diamond named B with level digit 0. Circle 45 (A, level digit 1) the same way to 13C pins 7 and 6 and R21; output pin 5 with R23 to the diamond A with level digit 0.\nsheet 1: Circled pins with a ground symbol and no name: one beside every TD circle (42, 40, 38, 36, 34 ... 4, the even numbers 4-42) and 46 and 44 in the control corner. Written on GND.\nsheet 1: Connector: the only NORD-10 connector file in the catalogue, nord10-io-card-backplane, is used for the circled numbers. The names on this card (TD, LD, A, B on pins 4-47 and 56-95) are NOT the bus names that file gives for an I/O card slot. OPEN: which plug and which slot wiring this card has.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nsheet 1: Title block: DIFF. TRANCEIVER 1103, sheet 4A03, A/S NORSK DATA-ELEKTRONIKK, Tegn 17.6.75.\nOPEN, pins not settled from the drawing (left out of every net): R1.1 R10.1 R11.1 R12.1 R13.1 R14.1 R15.1 R16.1 R17.1 R18.1 R19.1 R2.1 R20.1 R21.1 R22.1 R23.1 R24.1 R25.1 R3.1 R4.1 R5.1 R6.1 R7.1 R8.1 R9.1"
  },
  "parts": [
    {
      "ref": "13C",
      "type": "75452",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "8820A",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "SW-DIP-8",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "8820A",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "8820A",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "SW-DIP-8",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "8820A",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "19B",
      "type": "8820A",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "8820A",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "SW-DIP-8",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "8820A",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "SW-DIP-8",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "8820A",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "8820A",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "SW-DIP-8",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "8820A",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C10",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C11",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C12",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C13",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C14",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C15",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C16",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C17",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C18",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C19",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C2",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C20",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C3",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C4",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C5",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C6",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C7",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C8",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C9",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R10",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R11",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R12",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R13",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R14",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R15",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R16",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R17",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R18",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R19",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R20",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R21",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R22",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R23",
      "type": "R",
      "confidence": "read",
      "value": "560OHM",
      "page": "1"
    },
    {
      "ref": "R24",
      "type": "R",
      "confidence": "read",
      "value": "560OHM",
      "page": "1"
    },
    {
      "ref": "R25",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R3",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R4",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R5",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R6",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R7",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R8",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R9",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "19B/8",
      "part": "19B",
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
    },
    {
      "id": "19D/13",
      "part": "19D",
      "kind": "other",
      "inputs": [
        12,
        15,
        14,
        9
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "19D/11",
      "part": "19D",
      "kind": "other",
      "inputs": [
        10,
        15,
        14,
        9
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "19B/6",
      "part": "19B",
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
      "id": "19D/3",
      "part": "19D",
      "kind": "other",
      "inputs": [
        4,
        2,
        1,
        7
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "19D/5",
      "part": "19D",
      "kind": "other",
      "inputs": [
        6,
        2,
        1,
        7
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "17B/8",
      "part": "17B",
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
    },
    {
      "id": "17D/13",
      "part": "17D",
      "kind": "other",
      "inputs": [
        12,
        15,
        14,
        9
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "17D/11",
      "part": "17D",
      "kind": "other",
      "inputs": [
        10,
        15,
        14,
        9
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "17B/6",
      "part": "17B",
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
      "id": "17D/3",
      "part": "17D",
      "kind": "other",
      "inputs": [
        4,
        2,
        1,
        7
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "17D/5",
      "part": "17D",
      "kind": "other",
      "inputs": [
        6,
        2,
        1,
        7
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "15B/8",
      "part": "15B",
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
    },
    {
      "id": "15D/13",
      "part": "15D",
      "kind": "other",
      "inputs": [
        12,
        15,
        14,
        9
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "15D/11",
      "part": "15D",
      "kind": "other",
      "inputs": [
        10,
        15,
        14,
        9
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "15B/6",
      "part": "15B",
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
      "id": "15D/3",
      "part": "15D",
      "kind": "other",
      "inputs": [
        4,
        2,
        1,
        7
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "15D/5",
      "part": "15D",
      "kind": "other",
      "inputs": [
        6,
        2,
        1,
        7
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "13B/8",
      "part": "13B",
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
    },
    {
      "id": "13D/13",
      "part": "13D",
      "kind": "other",
      "inputs": [
        12,
        15,
        14,
        9
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "13D/11",
      "part": "13D",
      "kind": "other",
      "inputs": [
        10,
        15,
        14,
        9
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "13B/6",
      "part": "13B",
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
      "id": "13D/3",
      "part": "13D",
      "kind": "other",
      "inputs": [
        4,
        2,
        1,
        7
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "13D/5",
      "part": "13D",
      "kind": "other",
      "inputs": [
        6,
        2,
        1,
        7
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "11B/8",
      "part": "11B",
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
    },
    {
      "id": "11D/13",
      "part": "11D",
      "kind": "other",
      "inputs": [
        12,
        15,
        14,
        9
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "11D/11",
      "part": "11D",
      "kind": "other",
      "inputs": [
        10,
        15,
        14,
        9
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "11B/6",
      "part": "11B",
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
      "id": "11D/3",
      "part": "11D",
      "kind": "other",
      "inputs": [
        4,
        2,
        1,
        7
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11D/5",
      "part": "11D",
      "kind": "other",
      "inputs": [
        6,
        2,
        1,
        7
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "9B/8",
      "part": "9B",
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
    },
    {
      "id": "9D/13",
      "part": "9D",
      "kind": "other",
      "inputs": [
        12,
        15,
        14,
        9
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "9D/11",
      "part": "9D",
      "kind": "other",
      "inputs": [
        10,
        15,
        14,
        9
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "9B/6",
      "part": "9B",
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
      "id": "9D/3",
      "part": "9D",
      "kind": "other",
      "inputs": [
        4,
        2,
        1,
        7
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "9D/5",
      "part": "9D",
      "kind": "other",
      "inputs": [
        6,
        2,
        1,
        7
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "7B/8",
      "part": "7B",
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
    },
    {
      "id": "7D/13",
      "part": "7D",
      "kind": "other",
      "inputs": [
        12,
        15,
        14,
        9
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "7D/11",
      "part": "7D",
      "kind": "other",
      "inputs": [
        10,
        15,
        14,
        9
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "7B/6",
      "part": "7B",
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
      "id": "7D/3",
      "part": "7D",
      "kind": "other",
      "inputs": [
        4,
        2,
        1,
        7
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "7D/5",
      "part": "7D",
      "kind": "other",
      "inputs": [
        6,
        2,
        1,
        7
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "5B/8",
      "part": "5B",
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
    },
    {
      "id": "5D/13",
      "part": "5D",
      "kind": "other",
      "inputs": [
        12,
        15,
        14,
        9
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "5D/11",
      "part": "5D",
      "kind": "other",
      "inputs": [
        10,
        15,
        14,
        9
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5B/6",
      "part": "5B",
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
      "id": "5D/3",
      "part": "5D",
      "kind": "other",
      "inputs": [
        4,
        2,
        1,
        7
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "5D/5",
      "part": "5D",
      "kind": "other",
      "inputs": [
        6,
        2,
        1,
        7
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "3B/8",
      "part": "3B",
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
    },
    {
      "id": "3D/13",
      "part": "3D",
      "kind": "other",
      "inputs": [
        12,
        15,
        14,
        9
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "3D/11",
      "part": "3D",
      "kind": "other",
      "inputs": [
        10,
        15,
        14,
        9
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "3B/6",
      "part": "3B",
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
      "id": "3D/3",
      "part": "3D",
      "kind": "other",
      "inputs": [
        4,
        2,
        1,
        7
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "3D/5",
      "part": "3D",
      "kind": "other",
      "inputs": [
        6,
        2,
        1,
        7
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "1B/8",
      "part": "1B",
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
    },
    {
      "id": "1D/13",
      "part": "1D",
      "kind": "other",
      "inputs": [
        12,
        15,
        14,
        9
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "1D/11",
      "part": "1D",
      "kind": "other",
      "inputs": [
        10,
        15,
        14,
        9
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "1B/6",
      "part": "1B",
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
      "id": "1D/3",
      "part": "1D",
      "kind": "other",
      "inputs": [
        4,
        2,
        1,
        7
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1D/5",
      "part": "1D",
      "kind": "other",
      "inputs": [
        6,
        2,
        1,
        7
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "13C/3",
      "part": "13C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "13C/5",
      "part": "13C",
      "kind": "nand",
      "inputs": [
        6,
        7
      ],
      "output": 5,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "TD1",
      "active": "high",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "19B.8",
          "confidence": "read"
        },
        {
          "at": "19D.12",
          "confidence": "read"
        },
        {
          "at": "19D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD1",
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
          "at": "P.95",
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
          "at": "19B.13",
          "confidence": "read"
        },
        {
          "at": "19D.11",
          "confidence": "read"
        },
        {
          "at": "17A.9",
          "confidence": "inferred"
        },
        {
          "at": "P.94",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_12",
      "active": "none",
      "pins": [
        {
          "at": "19B.12",
          "confidence": "read"
        },
        {
          "at": "17A.8",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "19B_10",
      "active": "none",
      "pins": [
        {
          "at": "19B.10",
          "confidence": "read"
        },
        {
          "at": "19D.14",
          "confidence": "read"
        },
        {
          "at": "R1.2",
          "confidence": "read"
        },
        {
          "at": "17A.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "A",
      "active": "low",
      "printed": "A~",
      "pins": [
        {
          "at": "17A.7",
          "confidence": "inferred"
        },
        {
          "at": "17A.5",
          "confidence": "inferred"
        },
        {
          "at": "17A.3",
          "confidence": "inferred"
        },
        {
          "at": "17A.1",
          "confidence": "inferred"
        },
        {
          "at": "13A.7",
          "confidence": "inferred"
        },
        {
          "at": "13A.5",
          "confidence": "inferred"
        },
        {
          "at": "13A.3",
          "confidence": "inferred"
        },
        {
          "at": "13A.1",
          "confidence": "inferred"
        },
        {
          "at": "9A.7",
          "confidence": "inferred"
        },
        {
          "at": "9A.5",
          "confidence": "inferred"
        },
        {
          "at": "9A.3",
          "confidence": "inferred"
        },
        {
          "at": "9A.1",
          "confidence": "inferred"
        },
        {
          "at": "5A.7",
          "confidence": "inferred"
        },
        {
          "at": "5A.5",
          "confidence": "inferred"
        },
        {
          "at": "5A.3",
          "confidence": "inferred"
        },
        {
          "at": "5A.1",
          "confidence": "inferred"
        },
        {
          "at": "2A.7",
          "confidence": "inferred"
        },
        {
          "at": "2A.5",
          "confidence": "inferred"
        },
        {
          "at": "2A.3",
          "confidence": "inferred"
        },
        {
          "at": "2A.1",
          "confidence": "inferred"
        },
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "R23.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B",
      "active": "low",
      "printed": "B~",
      "pins": [
        {
          "at": "19D.15",
          "confidence": "read"
        },
        {
          "at": "19D.2",
          "confidence": "read"
        },
        {
          "at": "17D.15",
          "confidence": "read"
        },
        {
          "at": "17D.2",
          "confidence": "read"
        },
        {
          "at": "15D.15",
          "confidence": "read"
        },
        {
          "at": "15D.2",
          "confidence": "read"
        },
        {
          "at": "13D.15",
          "confidence": "read"
        },
        {
          "at": "13D.2",
          "confidence": "read"
        },
        {
          "at": "11D.15",
          "confidence": "read"
        },
        {
          "at": "11D.2",
          "confidence": "read"
        },
        {
          "at": "9D.15",
          "confidence": "read"
        },
        {
          "at": "9D.2",
          "confidence": "read"
        },
        {
          "at": "7D.15",
          "confidence": "read"
        },
        {
          "at": "7D.2",
          "confidence": "read"
        },
        {
          "at": "5D.15",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        },
        {
          "at": "3D.15",
          "confidence": "read"
        },
        {
          "at": "3D.2",
          "confidence": "read"
        },
        {
          "at": "1D.15",
          "confidence": "read"
        },
        {
          "at": "1D.2",
          "confidence": "read"
        },
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "R24.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "19D.9",
          "confidence": "read"
        },
        {
          "at": "19D.7",
          "confidence": "read"
        },
        {
          "at": "17D.9",
          "confidence": "read"
        },
        {
          "at": "17D.7",
          "confidence": "read"
        },
        {
          "at": "15D.9",
          "confidence": "read"
        },
        {
          "at": "15D.7",
          "confidence": "read"
        },
        {
          "at": "13D.9",
          "confidence": "read"
        },
        {
          "at": "13D.7",
          "confidence": "read"
        },
        {
          "at": "11D.9",
          "confidence": "read"
        },
        {
          "at": "11D.7",
          "confidence": "read"
        },
        {
          "at": "9D.9",
          "confidence": "read"
        },
        {
          "at": "9D.7",
          "confidence": "read"
        },
        {
          "at": "7D.9",
          "confidence": "read"
        },
        {
          "at": "7D.7",
          "confidence": "read"
        },
        {
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "5D.7",
          "confidence": "read"
        },
        {
          "at": "3D.9",
          "confidence": "read"
        },
        {
          "at": "3D.7",
          "confidence": "read"
        },
        {
          "at": "1D.9",
          "confidence": "read"
        },
        {
          "at": "1D.7",
          "confidence": "read"
        },
        {
          "at": "R25.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_9",
      "active": "none",
      "pins": [
        {
          "at": "19B.9",
          "confidence": "read"
        },
        {
          "at": "C1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "C1.2",
          "confidence": "read"
        },
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "C2.2",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "C3.2",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "C4.2",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "C5.2",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "C6.2",
          "confidence": "read"
        },
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "C7.2",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "C8.2",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "C9.2",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "C10.2",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "C11.2",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "C12.2",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "C13.2",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "C14.2",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "C15.2",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "C16.2",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "C17.2",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "C18.2",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "C19.2",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "C20.2",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "P.44",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD2",
      "active": "high",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "19B.6",
          "confidence": "read"
        },
        {
          "at": "19D.4",
          "confidence": "read"
        },
        {
          "at": "19D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD2",
      "active": "high",
      "pins": [
        {
          "at": "19B.3",
          "confidence": "read"
        },
        {
          "at": "19D.3",
          "confidence": "read"
        },
        {
          "at": "P.93",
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
          "at": "19B.1",
          "confidence": "read"
        },
        {
          "at": "19D.5",
          "confidence": "read"
        },
        {
          "at": "17A.11",
          "confidence": "inferred"
        },
        {
          "at": "P.92",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_2",
      "active": "none",
      "pins": [
        {
          "at": "19B.2",
          "confidence": "read"
        },
        {
          "at": "17A.6",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "19B_4",
      "active": "none",
      "pins": [
        {
          "at": "19B.4",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        },
        {
          "at": "R2.2",
          "confidence": "read"
        },
        {
          "at": "17A.12",
          "confidence": "inferred"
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
          "at": "C2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD3",
      "active": "high",
      "pins": [
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "17B.8",
          "confidence": "read"
        },
        {
          "at": "17D.12",
          "confidence": "read"
        },
        {
          "at": "17D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD3",
      "active": "high",
      "pins": [
        {
          "at": "17B.11",
          "confidence": "read"
        },
        {
          "at": "17D.13",
          "confidence": "read"
        },
        {
          "at": "P.91",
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
          "at": "17B.13",
          "confidence": "read"
        },
        {
          "at": "17D.11",
          "confidence": "read"
        },
        {
          "at": "17A.13",
          "confidence": "inferred"
        },
        {
          "at": "P.90",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17B_12",
      "active": "none",
      "pins": [
        {
          "at": "17B.12",
          "confidence": "read"
        },
        {
          "at": "17A.4",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "17B_10",
      "active": "none",
      "pins": [
        {
          "at": "17B.10",
          "confidence": "read"
        },
        {
          "at": "17D.14",
          "confidence": "read"
        },
        {
          "at": "R3.2",
          "confidence": "read"
        },
        {
          "at": "17A.14",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "17B_9",
      "active": "none",
      "pins": [
        {
          "at": "17B.9",
          "confidence": "read"
        },
        {
          "at": "C3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD4",
      "active": "high",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "17B.6",
          "confidence": "read"
        },
        {
          "at": "17D.4",
          "confidence": "read"
        },
        {
          "at": "17D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD4",
      "active": "high",
      "pins": [
        {
          "at": "17B.3",
          "confidence": "read"
        },
        {
          "at": "17D.3",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD4",
      "active": "low",
      "printed": "LD4~",
      "pins": [
        {
          "at": "17B.1",
          "confidence": "read"
        },
        {
          "at": "17D.5",
          "confidence": "read"
        },
        {
          "at": "17A.15",
          "confidence": "inferred"
        },
        {
          "at": "P.88",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17B_2",
      "active": "none",
      "pins": [
        {
          "at": "17B.2",
          "confidence": "read"
        },
        {
          "at": "17A.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "17B_4",
      "active": "none",
      "pins": [
        {
          "at": "17B.4",
          "confidence": "read"
        },
        {
          "at": "17D.1",
          "confidence": "read"
        },
        {
          "at": "R4.2",
          "confidence": "read"
        },
        {
          "at": "17A.16",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "17B_5",
      "active": "none",
      "pins": [
        {
          "at": "17B.5",
          "confidence": "read"
        },
        {
          "at": "C4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD5",
      "active": "high",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "15B.8",
          "confidence": "read"
        },
        {
          "at": "15D.12",
          "confidence": "read"
        },
        {
          "at": "15D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD5",
      "active": "high",
      "pins": [
        {
          "at": "15B.11",
          "confidence": "read"
        },
        {
          "at": "15D.13",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD5",
      "active": "low",
      "printed": "LD5~",
      "pins": [
        {
          "at": "15B.13",
          "confidence": "read"
        },
        {
          "at": "15D.11",
          "confidence": "read"
        },
        {
          "at": "13A.9",
          "confidence": "inferred"
        },
        {
          "at": "P.86",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_12",
      "active": "none",
      "pins": [
        {
          "at": "15B.12",
          "confidence": "read"
        },
        {
          "at": "13A.8",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "15B_10",
      "active": "none",
      "pins": [
        {
          "at": "15B.10",
          "confidence": "read"
        },
        {
          "at": "15D.14",
          "confidence": "read"
        },
        {
          "at": "R5.2",
          "confidence": "read"
        },
        {
          "at": "13A.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "15B_9",
      "active": "none",
      "pins": [
        {
          "at": "15B.9",
          "confidence": "read"
        },
        {
          "at": "C5.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD6",
      "active": "high",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "15B.6",
          "confidence": "read"
        },
        {
          "at": "15D.4",
          "confidence": "read"
        },
        {
          "at": "15D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD6",
      "active": "high",
      "pins": [
        {
          "at": "15B.3",
          "confidence": "read"
        },
        {
          "at": "15D.3",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD6",
      "active": "low",
      "printed": "LD6~",
      "pins": [
        {
          "at": "15B.1",
          "confidence": "read"
        },
        {
          "at": "15D.5",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "inferred"
        },
        {
          "at": "P.84",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_2",
      "active": "none",
      "pins": [
        {
          "at": "15B.2",
          "confidence": "read"
        },
        {
          "at": "13A.6",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "15B_4",
      "active": "none",
      "pins": [
        {
          "at": "15B.4",
          "confidence": "read"
        },
        {
          "at": "15D.1",
          "confidence": "read"
        },
        {
          "at": "R6.2",
          "confidence": "read"
        },
        {
          "at": "13A.12",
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
          "confidence": "read"
        },
        {
          "at": "C6.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD7",
      "active": "high",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "13B.8",
          "confidence": "read"
        },
        {
          "at": "13D.12",
          "confidence": "read"
        },
        {
          "at": "13D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD7",
      "active": "high",
      "pins": [
        {
          "at": "13B.11",
          "confidence": "read"
        },
        {
          "at": "13D.13",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD7",
      "active": "low",
      "printed": "LD7~",
      "pins": [
        {
          "at": "13B.13",
          "confidence": "read"
        },
        {
          "at": "13D.11",
          "confidence": "read"
        },
        {
          "at": "13A.13",
          "confidence": "inferred"
        },
        {
          "at": "P.82",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_12",
      "active": "none",
      "pins": [
        {
          "at": "13B.12",
          "confidence": "read"
        },
        {
          "at": "13A.4",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "13B_10",
      "active": "none",
      "pins": [
        {
          "at": "13B.10",
          "confidence": "read"
        },
        {
          "at": "13D.14",
          "confidence": "read"
        },
        {
          "at": "R7.2",
          "confidence": "read"
        },
        {
          "at": "13A.14",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "13B_9",
      "active": "none",
      "pins": [
        {
          "at": "13B.9",
          "confidence": "read"
        },
        {
          "at": "C7.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD8",
      "active": "high",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "13D.4",
          "confidence": "read"
        },
        {
          "at": "13D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD8",
      "active": "high",
      "pins": [
        {
          "at": "13B.3",
          "confidence": "read"
        },
        {
          "at": "13D.3",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD8",
      "active": "low",
      "printed": "LD8~",
      "pins": [
        {
          "at": "13B.1",
          "confidence": "read"
        },
        {
          "at": "13D.5",
          "confidence": "read"
        },
        {
          "at": "13A.15",
          "confidence": "inferred"
        },
        {
          "at": "P.80",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_2",
      "active": "none",
      "pins": [
        {
          "at": "13B.2",
          "confidence": "read"
        },
        {
          "at": "13A.2",
          "confidence": "inferred"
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
          "at": "13D.1",
          "confidence": "read"
        },
        {
          "at": "R8.2",
          "confidence": "read"
        },
        {
          "at": "13A.16",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "13B_5",
      "active": "none",
      "pins": [
        {
          "at": "13B.5",
          "confidence": "read"
        },
        {
          "at": "C8.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD9",
      "active": "high",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "11B.8",
          "confidence": "read"
        },
        {
          "at": "11D.12",
          "confidence": "read"
        },
        {
          "at": "11D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD9",
      "active": "high",
      "pins": [
        {
          "at": "11B.11",
          "confidence": "read"
        },
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD9",
      "active": "low",
      "printed": "LD9~",
      "pins": [
        {
          "at": "11B.13",
          "confidence": "read"
        },
        {
          "at": "11D.11",
          "confidence": "read"
        },
        {
          "at": "9A.9",
          "confidence": "inferred"
        },
        {
          "at": "P.78",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_12",
      "active": "none",
      "pins": [
        {
          "at": "11B.12",
          "confidence": "read"
        },
        {
          "at": "9A.8",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "11B_10",
      "active": "none",
      "pins": [
        {
          "at": "11B.10",
          "confidence": "read"
        },
        {
          "at": "11D.14",
          "confidence": "read"
        },
        {
          "at": "R9.2",
          "confidence": "read"
        },
        {
          "at": "9A.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "11B_9",
      "active": "none",
      "pins": [
        {
          "at": "11B.9",
          "confidence": "read"
        },
        {
          "at": "C9.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD10",
      "active": "high",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "11B.6",
          "confidence": "read"
        },
        {
          "at": "11D.4",
          "confidence": "read"
        },
        {
          "at": "11D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD10",
      "active": "high",
      "pins": [
        {
          "at": "11B.3",
          "confidence": "read"
        },
        {
          "at": "11D.3",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD10",
      "active": "low",
      "printed": "LD10~",
      "pins": [
        {
          "at": "11B.1",
          "confidence": "read"
        },
        {
          "at": "11D.5",
          "confidence": "read"
        },
        {
          "at": "9A.11",
          "confidence": "inferred"
        },
        {
          "at": "P.76",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_2",
      "active": "none",
      "pins": [
        {
          "at": "11B.2",
          "confidence": "read"
        },
        {
          "at": "9A.6",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "11B_4",
      "active": "none",
      "pins": [
        {
          "at": "11B.4",
          "confidence": "read"
        },
        {
          "at": "11D.1",
          "confidence": "read"
        },
        {
          "at": "R10.2",
          "confidence": "read"
        },
        {
          "at": "9A.12",
          "confidence": "inferred"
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
          "at": "C10.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD11",
      "active": "high",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "9B.8",
          "confidence": "read"
        },
        {
          "at": "9D.12",
          "confidence": "read"
        },
        {
          "at": "9D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD11",
      "active": "high",
      "pins": [
        {
          "at": "9B.11",
          "confidence": "read"
        },
        {
          "at": "9D.13",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD11",
      "active": "low",
      "printed": "LD11~",
      "pins": [
        {
          "at": "9B.13",
          "confidence": "read"
        },
        {
          "at": "9D.11",
          "confidence": "read"
        },
        {
          "at": "9A.13",
          "confidence": "inferred"
        },
        {
          "at": "P.74",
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
        },
        {
          "at": "9A.4",
          "confidence": "inferred"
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
          "at": "9D.14",
          "confidence": "read"
        },
        {
          "at": "R11.2",
          "confidence": "read"
        },
        {
          "at": "9A.14",
          "confidence": "inferred"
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
          "at": "C11.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD12",
      "active": "high",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "9B.6",
          "confidence": "read"
        },
        {
          "at": "9D.4",
          "confidence": "read"
        },
        {
          "at": "9D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD12",
      "active": "high",
      "pins": [
        {
          "at": "9B.3",
          "confidence": "read"
        },
        {
          "at": "9D.3",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD12",
      "active": "low",
      "printed": "LD12~",
      "pins": [
        {
          "at": "9B.1",
          "confidence": "read"
        },
        {
          "at": "9D.5",
          "confidence": "read"
        },
        {
          "at": "9A.15",
          "confidence": "inferred"
        },
        {
          "at": "P.72",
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
        },
        {
          "at": "9A.2",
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
        },
        {
          "at": "9D.1",
          "confidence": "read"
        },
        {
          "at": "R12.2",
          "confidence": "read"
        },
        {
          "at": "9A.16",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "9B_5",
      "active": "none",
      "pins": [
        {
          "at": "9B.5",
          "confidence": "read"
        },
        {
          "at": "C12.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD13",
      "active": "high",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "7B.8",
          "confidence": "read"
        },
        {
          "at": "7D.12",
          "confidence": "read"
        },
        {
          "at": "7D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD13",
      "active": "high",
      "pins": [
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "7D.13",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD13",
      "active": "low",
      "printed": "LD13~",
      "pins": [
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "7D.11",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "inferred"
        },
        {
          "at": "P.70",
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
          "at": "5A.8",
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
          "at": "7D.14",
          "confidence": "read"
        },
        {
          "at": "R13.2",
          "confidence": "read"
        },
        {
          "at": "5A.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "7B_9",
      "active": "none",
      "pins": [
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "C13.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD14",
      "active": "high",
      "pins": [
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "7D.4",
          "confidence": "read"
        },
        {
          "at": "7D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD14",
      "active": "high",
      "pins": [
        {
          "at": "7B.3",
          "confidence": "read"
        },
        {
          "at": "7D.3",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD14",
      "active": "low",
      "printed": "LD14~",
      "pins": [
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "7D.5",
          "confidence": "read"
        },
        {
          "at": "5A.11",
          "confidence": "inferred"
        },
        {
          "at": "P.68",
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
          "at": "5A.6",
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
          "at": "7D.1",
          "confidence": "read"
        },
        {
          "at": "R14.2",
          "confidence": "read"
        },
        {
          "at": "5A.12",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "7B_5",
      "active": "none",
      "pins": [
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "C14.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD15",
      "active": "high",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "5B.8",
          "confidence": "read"
        },
        {
          "at": "5D.12",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD15",
      "active": "high",
      "pins": [
        {
          "at": "5B.11",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD15",
      "active": "low",
      "printed": "LD15~",
      "pins": [
        {
          "at": "5B.13",
          "confidence": "read"
        },
        {
          "at": "5D.11",
          "confidence": "read"
        },
        {
          "at": "5A.13",
          "confidence": "inferred"
        },
        {
          "at": "P.66",
          "confidence": "read"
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
          "at": "5A.4",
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
          "at": "5D.14",
          "confidence": "read"
        },
        {
          "at": "R15.2",
          "confidence": "read"
        },
        {
          "at": "5A.14",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "5B_9",
      "active": "none",
      "pins": [
        {
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "C15.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD16",
      "active": "high",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        },
        {
          "at": "5D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD16",
      "active": "high",
      "pins": [
        {
          "at": "5B.3",
          "confidence": "read"
        },
        {
          "at": "5D.3",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD16",
      "active": "low",
      "printed": "LD16~",
      "pins": [
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "5D.5",
          "confidence": "read"
        },
        {
          "at": "5A.15",
          "confidence": "inferred"
        },
        {
          "at": "P.64",
          "confidence": "read"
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
          "at": "5A.2",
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
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "R16.2",
          "confidence": "read"
        },
        {
          "at": "5A.16",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "5B_5",
      "active": "none",
      "pins": [
        {
          "at": "5B.5",
          "confidence": "read"
        },
        {
          "at": "C16.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD17",
      "active": "high",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "3B.8",
          "confidence": "read"
        },
        {
          "at": "3D.12",
          "confidence": "read"
        },
        {
          "at": "3D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD17",
      "active": "high",
      "pins": [
        {
          "at": "3B.11",
          "confidence": "read"
        },
        {
          "at": "3D.13",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD17",
      "active": "low",
      "printed": "LD17~",
      "pins": [
        {
          "at": "3B.13",
          "confidence": "read"
        },
        {
          "at": "3D.11",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "inferred"
        },
        {
          "at": "P.62",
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
          "at": "2A.8",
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
          "at": "3D.14",
          "confidence": "read"
        },
        {
          "at": "R17.2",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "3B_9",
      "active": "none",
      "pins": [
        {
          "at": "3B.9",
          "confidence": "read"
        },
        {
          "at": "C17.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD18",
      "active": "high",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "3B.6",
          "confidence": "read"
        },
        {
          "at": "3D.4",
          "confidence": "read"
        },
        {
          "at": "3D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD18",
      "active": "high",
      "pins": [
        {
          "at": "3B.3",
          "confidence": "read"
        },
        {
          "at": "3D.3",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD18",
      "active": "low",
      "printed": "LD18~",
      "pins": [
        {
          "at": "3B.1",
          "confidence": "read"
        },
        {
          "at": "3D.5",
          "confidence": "read"
        },
        {
          "at": "2A.11",
          "confidence": "inferred"
        },
        {
          "at": "P.60",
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
          "at": "2A.6",
          "confidence": "inferred"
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
          "at": "3D.1",
          "confidence": "read"
        },
        {
          "at": "R18.2",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "3B_5",
      "active": "none",
      "pins": [
        {
          "at": "3B.5",
          "confidence": "read"
        },
        {
          "at": "C18.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD19",
      "active": "high",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "1B.8",
          "confidence": "read"
        },
        {
          "at": "1D.12",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD19",
      "active": "high",
      "pins": [
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "1D.13",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD19",
      "active": "low",
      "printed": "LD19~",
      "pins": [
        {
          "at": "1B.13",
          "confidence": "read"
        },
        {
          "at": "1D.11",
          "confidence": "read"
        },
        {
          "at": "2A.13",
          "confidence": "inferred"
        },
        {
          "at": "P.58",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_12",
      "active": "none",
      "pins": [
        {
          "at": "1B.12",
          "confidence": "read"
        },
        {
          "at": "2A.4",
          "confidence": "inferred"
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
          "at": "1D.14",
          "confidence": "read"
        },
        {
          "at": "R19.2",
          "confidence": "read"
        },
        {
          "at": "2A.14",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "1B_9",
      "active": "none",
      "pins": [
        {
          "at": "1B.9",
          "confidence": "read"
        },
        {
          "at": "C19.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD20",
      "active": "high",
      "pins": [
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "1B.6",
          "confidence": "read"
        },
        {
          "at": "1D.4",
          "confidence": "read"
        },
        {
          "at": "1D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD20",
      "active": "high",
      "pins": [
        {
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "1D.3",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LD20",
      "active": "low",
      "printed": "LD20~",
      "pins": [
        {
          "at": "1B.1",
          "confidence": "read"
        },
        {
          "at": "1D.5",
          "confidence": "read"
        },
        {
          "at": "2A.15",
          "confidence": "inferred"
        },
        {
          "at": "P.56",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_2",
      "active": "none",
      "pins": [
        {
          "at": "1B.2",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "inferred"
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
          "at": "1D.1",
          "confidence": "read"
        },
        {
          "at": "R20.2",
          "confidence": "read"
        },
        {
          "at": "2A.16",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "1B_5",
      "active": "none",
      "pins": [
        {
          "at": "1B.5",
          "confidence": "read"
        },
        {
          "at": "C20.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B",
      "active": "high",
      "pins": [
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        },
        {
          "at": "R22.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A",
      "active": "high",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "13C.6",
          "confidence": "read"
        },
        {
          "at": "13C.7",
          "confidence": "read"
        },
        {
          "at": "R21.2",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1103",
    "partNumber": "322329",
    "title": "Diff. Tranceiver",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Diff. tranceiver. Uses the SN75182 Differential Line Receivers and DS8831 Tri-State Line Drivers.",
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
    "switches": [
      {
        "text": "Terminate transmit 17-20 (position B2), binary value IdentSW8SW7SW6SW5SW4SW3SW2SW1"
      },
      {
        "text": "Terminate transmit 13-16 (position B5), binary value IdentSW8SW7SW6SW5SW4SW3SW2SW1"
      },
      {
        "text": "Terminate transmit 9-12 (position B9), binary value IdentSW8SW7SW6SW5SW4SW3SW2SW1"
      },
      {
        "text": "Terminate transmit 5-8 (position B13), binary value IdentSW8SW7SW6SW5SW4SW3SW2SW1"
      },
      {
        "text": "Terminate transmit 1-4 (position B17), binary value IdentSW8SW7SW6SW5SW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "DS8831",
        "description": "x 10 pieces",
        "url": "http://sintran.com/library/libother/extern/DS8831.pdf"
      },
      {
        "name": "SN75182",
        "description": "x 10 pieces",
        "url": "http://sintran.com/library/libother/extern/SN75182.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1103-diff-tranceiver-files/sources/4A03-p118.png",
      "title": "4A03 DIFF. TRANCEIVER (book page 118)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 118,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "DIFF. TRANCEIVER",
      "source": 1,
      "sheetNumber": "4A03"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 348,
      "y": 2245,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "13C",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.609
    },
    {
      "source": 1,
      "x": 351,
      "y": 2068,
      "width": 48,
      "height": 63,
      "kind": "gate",
      "ref": "13C",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.374
    },
    {
      "source": 1,
      "x": 1746,
      "y": 370,
      "width": 61,
      "height": 121,
      "kind": "gate",
      "ref": "11D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.328
    },
    {
      "source": 1,
      "x": 1743,
      "y": 841,
      "width": 61,
      "height": 121,
      "kind": "gate",
      "ref": "11D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.445
    },
    {
      "source": 1,
      "x": 1739,
      "y": 1311,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "ref": "9D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.328
    },
    {
      "source": 1,
      "x": 1735,
      "y": 1781,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "ref": "9D",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.346
    },
    {
      "source": 1,
      "x": 1057,
      "y": 1777,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "ref": "13D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.342
    },
    {
      "source": 1,
      "x": 1063,
      "y": 1307,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "ref": "13D",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.319
    },
    {
      "source": 1,
      "x": 388,
      "y": 833,
      "width": 64,
      "height": 120,
      "kind": "gate",
      "ref": "19D",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.488
    },
    {
      "source": 1,
      "x": 392,
      "y": 363,
      "width": 63,
      "height": 120,
      "kind": "gate",
      "ref": "19D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.428
    },
    {
      "source": 1,
      "x": 385,
      "y": 1304,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "ref": "17D",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.377
    },
    {
      "source": 1,
      "x": 382,
      "y": 1773,
      "width": 60,
      "height": 122,
      "kind": "gate",
      "ref": "17D",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.478
    },
    {
      "source": 1,
      "x": 3052,
      "y": 375,
      "width": 60,
      "height": 122,
      "kind": "gate",
      "ref": "3D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.308
    },
    {
      "source": 1,
      "x": 3048,
      "y": 847,
      "width": 60,
      "height": 121,
      "kind": "gate",
      "ref": "3D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.377
    },
    {
      "source": 1,
      "x": 2387,
      "y": 1785,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "ref": "5D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 2391,
      "y": 1316,
      "width": 63,
      "height": 119,
      "kind": "gate",
      "ref": "5D",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.387
    },
    {
      "source": 1,
      "x": 3043,
      "y": 1319,
      "width": 61,
      "height": 119,
      "kind": "gate",
      "ref": "1D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.345
    },
    {
      "source": 1,
      "x": 3040,
      "y": 1788,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "ref": "1D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2397,
      "y": 374,
      "width": 64,
      "height": 120,
      "kind": "gate",
      "ref": "7D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.418
    },
    {
      "source": 1,
      "x": 2395,
      "y": 845,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "ref": "7D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.41
    },
    {
      "source": 1,
      "x": 1066,
      "y": 837,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "15D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.332
    },
    {
      "source": 1,
      "x": 1070,
      "y": 365,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "ref": "15D",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 118,
        "sheetNumber": "4A03",
        "revision": "1103",
        "title": "DIFF. TRANCEIVER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322329-1.jpg",
        "catalogueFile": "322329/322329-Component Side - PCB Version A old.jpg",
        "side": "component",
        "version": "A",
        "variant": "old",
        "caption": "Component side, PCB version A, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322329-2.jpg",
        "catalogueFile": "322329/322329-Solder Side - PCB Version A old.jpg",
        "side": "solder",
        "version": "A",
        "variant": "old",
        "caption": "Solder side, PCB version A, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322329-3.jpg",
        "catalogueFile": "322329/322329-Component Side - PCB Version A new.jpg",
        "side": "component",
        "version": "A",
        "variant": "new",
        "caption": "Component side, PCB version A, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322329-4.jpg",
        "catalogueFile": "322329/322329-Solder Side - PCB Version A new.jpg",
        "side": "solder",
        "version": "A",
        "variant": "new",
        "caption": "Solder side, PCB version A, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322329.html",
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
      "x": 3141,
      "y": 155,
      "width": 83,
      "height": 247,
      "kind": "chip",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over the wires and switch Z17 beside receiver 3B; not a chip"
    },
    {
      "source": 1,
      "x": 1068,
      "y": 631,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "readBy": "a person, 2026-12-24",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 1060,
        "y": 686,
        "width": 69,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 348,
      "y": 2245,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "13C",
      "type": "75452",
      "readBy": "a person, 2026-12-24",
      "score": 0.609,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual driver, drawn with a pointed output side; SN75452B is written at the symbol and in the parts list (1 pk), the note says it is normally not mounted",
      "found": {
        "x": 332,
        "y": 2239,
        "width": 77,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 477,
      "y": 663,
      "width": 74,
      "height": 55,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.365,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over the terminate switch Z2 (17A6); switches are not boxed"
    },
    {
      "source": 1,
      "x": 1746,
      "y": 370,
      "width": 61,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "11D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 1742,
        "y": 437,
        "width": 63,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 3041,
      "y": 1583,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "gate": "not",
      "code": "1B",
      "readBy": "a person, 2026-12-24",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 3029,
        "y": 1643,
        "width": 65,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 472,
      "y": 1604,
      "width": 66,
      "height": 54,
      "kind": "gate",
      "gate": "buffer",
      "code": "17A",
      "score": 0.512,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over the terminate switch Z4 (17A2); switches are not boxed"
    },
    {
      "source": 1,
      "x": 3046,
      "y": 1111,
      "width": 60,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "1B",
      "readBy": "a person, 2026-12-24",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 3049,
        "y": 1172,
        "width": 49,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1739,
      "y": 1106,
      "width": 63,
      "height": 120,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "readBy": "a person, 2026-12-24",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 1728,
        "y": 1162,
        "width": 59,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1739,
      "y": 1311,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "gate": "not",
      "code": "9D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 1743,
        "y": 1308,
        "width": 55,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 351,
      "y": 2068,
      "width": 48,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "13C",
      "type": "75452",
      "readBy": "a person, 2026-12-24",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual driver, drawn with a pointed output side; SN75452B is written at the symbol and in the parts list (1 pk), the note says it is normally not mounted",
      "found": {
        "x": 342,
        "y": 2065,
        "width": 56,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 3051,
      "y": 169,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "readBy": "a person, 2026-12-24",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 3060,
        "y": 220,
        "width": 44,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1057,
      "y": 1777,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "13D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.342,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 1063,
        "y": 1780,
        "width": 54,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 388,
      "y": 833,
      "width": 64,
      "height": 120,
      "kind": "gate",
      "gate": "buffer",
      "code": "19D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.488,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 388,
        "y": 843,
        "width": 51,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 390,
      "y": 626,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "19B",
      "readBy": "a person, 2026-12-24",
      "score": 0.391,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 419,
        "y": 626,
        "width": 38,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1743,
      "y": 841,
      "width": 61,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "11D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 1746,
        "y": 852,
        "width": 47,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 1735,
      "y": 1781,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "gate": "buffer",
      "code": "9D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 1738,
        "y": 1793,
        "width": 46,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 385,
      "y": 1304,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "gate": "buffer",
      "code": "17D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 391,
        "y": 1313,
        "width": 44,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 1063,
      "y": 1307,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "gate": "buffer",
      "code": "13D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 1067,
        "y": 1317,
        "width": 45,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 382,
      "y": 1773,
      "width": 60,
      "height": 122,
      "kind": "gate",
      "gate": "buffer",
      "code": "17D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 387,
        "y": 1786,
        "width": 46,
        "height": 42
      }
    },
    {
      "source": 1,
      "x": 3052,
      "y": 375,
      "width": 60,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 3077,
        "y": 435,
        "width": 34,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1059,
      "y": 1573,
      "width": 63,
      "height": 119,
      "kind": "gate",
      "gate": "not",
      "code": "13B",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 1088,
        "y": 1573,
        "width": 36,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 392,
      "y": 363,
      "width": 63,
      "height": 120,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.428,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 390,
        "y": 370,
        "width": 46,
        "height": 39
      }
    },
    {
      "source": 1,
      "x": 3073,
      "y": 1112,
      "width": 34,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line receiver half 1B; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 2387,
      "y": 1785,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "5D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 2386,
        "y": 1857,
        "width": 41,
        "height": 42
      }
    },
    {
      "source": 1,
      "x": 1097,
      "y": 633,
      "width": 35,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line receiver half 15B; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 2391,
      "y": 1316,
      "width": 63,
      "height": 119,
      "kind": "gate",
      "gate": "buffer",
      "code": "5D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.387,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 2392,
        "y": 1327,
        "width": 44,
        "height": 38
      }
    },
    {
      "source": 1,
      "x": 387,
      "y": 1098,
      "width": 61,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "17B",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 413,
        "y": 1103,
        "width": 35,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 2394,
      "y": 1794,
      "width": 39,
      "height": 41,
      "kind": "gate",
      "gate": "not",
      "code": "5D",
      "score": 0.409,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line driver half 5D; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 1748,
      "y": 164,
      "width": 61,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 1775,
        "y": 169,
        "width": 36,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 384,
      "y": 1378,
      "width": 37,
      "height": 41,
      "kind": "gate",
      "gate": "not",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line driver half 17D; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 3053,
      "y": 388,
      "width": 42,
      "height": 36,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line driver half 3D; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 3049,
      "y": 641,
      "width": 61,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "readBy": "a person, 2026-12-24",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 3078,
        "y": 644,
        "width": 32,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 3048,
      "y": 847,
      "width": 60,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 3045,
        "y": 857,
        "width": 42,
        "height": 34
      }
    },
    {
      "source": 1,
      "x": 2359,
      "y": 1825,
      "width": 29,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a pin number beside line driver 5D"
    },
    {
      "source": 1,
      "x": 3043,
      "y": 1319,
      "width": 61,
      "height": 119,
      "kind": "gate",
      "gate": "not",
      "code": "1D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.345,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 3041,
        "y": 1329,
        "width": 43,
        "height": 33
      }
    },
    {
      "source": 1,
      "x": 2397,
      "y": 374,
      "width": 64,
      "height": 120,
      "kind": "gate",
      "gate": "not",
      "code": "7D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.418,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 2395,
        "y": 385,
        "width": 44,
        "height": 32
      }
    },
    {
      "source": 1,
      "x": 2395,
      "y": 845,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "gate": "not",
      "code": "7D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 2393,
        "y": 858,
        "width": 43,
        "height": 32
      }
    },
    {
      "source": 1,
      "x": 2393,
      "y": 1108,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 2396,
        "y": 1167,
        "width": 36,
        "height": 38
      }
    },
    {
      "source": 1,
      "x": 1066,
      "y": 837,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "15D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)",
      "found": {
        "x": 1065,
        "y": 849,
        "width": 41,
        "height": 33
      }
    },
    {
      "source": 1,
      "x": 1769,
      "y": 908,
      "width": 34,
      "height": 37,
      "kind": "gate",
      "gate": "not",
      "code": "11D",
      "score": 0.475,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line driver half 11D; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 1746,
      "y": 386,
      "width": 40,
      "height": 31,
      "kind": "gate",
      "gate": "not",
      "code": "11D",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line driver half 11D; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 1087,
      "y": 1843,
      "width": 30,
      "height": 39,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line driver half 13D; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 423,
      "y": 430,
      "width": 30,
      "height": 32,
      "kind": "gate",
      "gate": "not",
      "score": 0.4,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line driver half 19D; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 394,
      "y": 155,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "code": "19B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty"
    },
    {
      "source": 1,
      "x": 1075,
      "y": 159,
      "width": 60,
      "height": 122,
      "kind": "gate",
      "code": "15B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty"
    },
    {
      "source": 1,
      "x": 1070,
      "y": 365,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "code": "15D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)"
    },
    {
      "source": 1,
      "x": 2401,
      "y": 168,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "code": "7B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty"
    },
    {
      "source": 1,
      "x": 1744,
      "y": 635,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "code": "11B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty"
    },
    {
      "source": 1,
      "x": 2396,
      "y": 640,
      "width": 63,
      "height": 119,
      "kind": "gate",
      "code": "7B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty"
    },
    {
      "source": 1,
      "x": 1064,
      "y": 1102,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "code": "13B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty"
    },
    {
      "source": 1,
      "x": 381,
      "y": 1568,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "code": "17B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty"
    },
    {
      "source": 1,
      "x": 1736,
      "y": 1575,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "code": "9B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty"
    },
    {
      "source": 1,
      "x": 2389,
      "y": 1579,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "code": "5B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of the dual line receiver; no type at the symbol, the parts list says 10 pk DM8820A for the ten B positions; the catalogue has no 8820A file, type left empty"
    },
    {
      "source": 1,
      "x": 3040,
      "y": 1788,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "code": "1D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of the line driver pack used as a two-wire driver; no type at the symbol, typed from the parts list (10 pk DM8831 for the ten D positions)"
    }
  ]
}
