{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:16:41Z"
  },
  "sheet": {
    "id": "2A11",
    "title": "IO DATA",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 14
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: The circled numbers are written as pins of P with no connector file: the names printed at circles 4-55 are this card's own (BD0 at 4, BD3 at 10, IB0 at 11, IB12 at 5), not the bus names the file nord10-io-card-backplane gives those pin numbers (BD0 at 10, BIOXE at 11), so the card does not sit in an I/O bus position.\nsheet 1: Resistor pins: pin 1 = the end at the supply bar, pin 2 = the end at the signal wire. The drawing prints no pin numbers for them.\nsheet 1: R-2D-1 (1K, from a bar printed +5V to the IB0 wire at 2D pin 5) and R-2D-2 (1K, from a bar printed +5V to the IB2 wire at 2D pin 12): each has a name printed beside it that is blotted against the chip outline and reads R5 or R6 (or R8); it is not settled, so they carry automatic names.\nsheet 1: R7 (1K, from a bar printed +5V to the IB6 wire at 4D pin 12): the name reads R7, the 7 touches the chip outline. R8 (1K, lying, from the IB13 wire at 8B pin 5 to a bar printed +5V): name and value clear.\nsheet 1: R-2A-1: 1K from a bar printed +5V to the BD0 wire at 2A pin 3. No name printed.\nsheet 1: R-8A-1: 1K from the BD12 wire at 8A pin 3 up to a bare bar with no text. Its bar end is OPEN.\nsheet 1: R-4B-1: 1K between 4B pin 5 (IB5, circle 17) and 4B pin 13 (IB6, circle 25). Its lower end has a dot on the IB6 wire. Its upper end is a short thick bar that touches the IB5 wire from below, with no dot. OPEN: whether that bar is a supply bar (a pull-up on IB6, drawn tight against the wire above) or the resistor is joined to IB5. The upper end is left open.\nsheet 1: R-14D-1: printed 1K ohm, alone at the right of the page beside 14D, from a bar printed +5V to a diamond printed 1. It is named after the nearest chip (14D pins 4 and 10 are on the net 1).\nsheet 1: At each of the other 14 BD outputs (2A pins 5, 13, 11; 4A pins 3, 5, 13, 11; 6A pins 3, 5, 13, 11; 8A pins 5, 13, 11) the wire has a dot with a short stub up to a small U-shaped mark, and no resistor box. The title block prints \"16 motstander a 1K inntegnet\" (16 resistors of 1K drawn in, 13.7.73). OPEN: whether each U mark stands for a 1K pull-up like the two drawn at BD0 and BD12. No part is written for them.\nsheet 1: IBS (level 1): circle 49 goes to a diamond with no name of its own; IBS (level 1) is printed at pin 9 of 2D, 4D, 6D and 8D. Joined by name.\nsheet 1: LINPUT (level 1): circle 37 carries the two names LINPUT and, in round brackets, BINPUT (both level 1); its wire goes to 8A pins 1 and 15 and to a diamond with no name. LINPUT (level 1) is printed at pins 1 and 15 of 2A, 4A, 6A. Joined by name; BINPUT is the second name at the circle.\nsheet 1: The level digit at the diamonds IBX4, IBX5, IBX6 (at 4A) is a small open ring like a c; read as 0, as at every other IBX diamond.\nsheet 1: 2A, 4A, 6A, 8A and 2B, 4B, 6B, 8B: the two pins on top go to the text GND; pins 7 and 9 are joined by a small box and go to a ground symbol. All written as GND.\nsheet 1: 6A: the two pins on top (to GND) are printed 2 and 15, and the two at the bottom (to LINPUT) are printed 1 and 15, so 15 is printed twice. On 2A, 4A and 8A, drawn the same way, the top pins are 2 and 14. The top right pin of 6A is written as pin 14 (inferred); 6A pin 15 is on LINPUT as printed at the bottom.\nsheet 1: ECON (level 1): circle 53 goes to a diamond printed ECON; ECON (level 1) is printed at pin 1 of 2C, 4C, 6C, 8C. Pin 15 of each goes to the text GND.\nsheet 1: IORE (level 0): circle 45 carries IORE and, in round brackets under it, INPUT (level 0); the level digit of IORE at the circle is blotted by the circle. Its wire goes to 6B pins 1 and 15 (dot, and a diamond with no name) and, from a dot, up one long wire to dots at 4B pins 1 and 15 and 2B pins 1 and 15. At 8B pins 1 and 15 a diamond is printed IORE (level 0) with (INPUT, level 0) under it: joined by name.\nsheet 1: The long IORE wire crosses the wires from 4C to 4B pins 4, 6, 12, 10 and from 6C to 6B pins 4, 6, 12, 10. The crossings have no dot of the size of the joints on this page (some show a slight thickening of the ink): not joined.\nsheet 1: IBn (level 0) is printed at the inputs of the latches and at the circles on the outputs of 2B-8B: joined by name.\nsheet 1: Each ED pair: the driver output with level 0 (pins 3 and 13) goes through its circle to receiver pin 3 or 11; the output with level 1 (pins 5 and 11) goes through its circle to receiver pin 1 or 13, where a small box joins pin 2 to pin 1 and pin 12 to pin 13 (dot on the wire).\nsheet 1: EINPUT (level 1): circle 41 goes to a dot; from it one wire to a diamond with no name, one to 12A pins 2 and 15, one down to 12B pins 2 and 15. EINPUT (level 1) is printed at pins 2 and 15 of 12C, 12D, 16A, 16C, 16D: joined by name.\nsheet 1: 16B pins 2 and 15: the name printed is INPUT (level 1), with no E before it. OPEN: whether it is EINPUT with the E left out. It is kept as its own net INPUT; no other end on the page carries that name with level 1.\nsheet 1: 16B pins 4 and 6: the name printed is IBX9 with no level digit; the diamond at 6D pin 2 is IBX9 with level 0. The names differ, so 16B pins 4 and 6 are kept as the net IBX9, apart from IBX9~. OPEN: whether the digit is left out.\nsheet 1: 18C pin 8: the diamond is printed RDB14 (level 0); the input of 8C pin 10 is printed RBD14 (level 0). The names differ, so they are two nets, RDB14~ and RBD14~. OPEN: whether RDB14 is a slip of the pen for RBD14.\nsheet 1: RBDn (level 0): each receiver output goes to a diamond with the name; the same name is printed at the B input of the selectors. Joined by name.\nsheet 1: 12A-12D, 16A-16D: the two pins on top (1, 14) go to the text GND; pin 9 goes to a ground symbol; pin 7 goes to a wire printed 1.\nsheet 1: The signal printed as the digit 1 is written as the net 1: the diamond under R-14D-1, pin 1 of the four 74175, pin 7 of the eight ED drivers and pins 4 and 10 of the eight DM 8820. At 2D the 1 stands close after the text +5V of R-2D-1; the wire of pin 1 starts at the 1, not at the bar.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nsheet 1: Parts list on the page: 4 pk 74157, 4 pk 74175, 8 pk DM8820, 16 pk DM8831, 32 pk, 69 Term. The drawing has those 32 chips and 69 circles (16 BD, 16 IB, 32 ED, and 37, 41, 45, 49, 53).\nOPEN, pins not settled from the drawing (left out of every net): R-4B-1.1 R-8A-1.1"
  },
  "parts": [
    {
      "ref": "8D",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "8820",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14D",
      "type": "8820",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "8820",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "8820",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "8820",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "8820",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "8820",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "8820",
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
      "ref": "4A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2B",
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
      "ref": "16A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B",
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
      "ref": "8B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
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
      "ref": "R-14D-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-2A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-2D-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-2D-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-4B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-8A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R7",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R8",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [],
  "nets": [
    {
      "name": "IB0",
      "active": "low",
      "printed": "IB0~",
      "pins": [
        {
          "at": "2D.5",
          "confidence": "read"
        },
        {
          "at": "2B.3",
          "confidence": "read"
        },
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "R-2D-1.2",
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
          "at": "2D.4",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        },
        {
          "at": "P.19",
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
          "at": "2D.12",
          "confidence": "read"
        },
        {
          "at": "2B.13",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "R-2D-2.2",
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
          "at": "2D.13",
          "confidence": "read"
        },
        {
          "at": "2B.11",
          "confidence": "read"
        },
        {
          "at": "P.35",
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
          "at": "4D.5",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "P.9",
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
          "at": "4D.4",
          "confidence": "read"
        },
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "P.17",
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
          "at": "4D.12",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "R7.2",
          "confidence": "read"
        },
        {
          "at": "R-4B-1.2",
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
          "at": "4D.13",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB8",
      "active": "low",
      "printed": "IB8~",
      "pins": [
        {
          "at": "6D.5",
          "confidence": "read"
        },
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "P.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB9",
      "active": "low",
      "printed": "IB9~",
      "pins": [
        {
          "at": "6D.4",
          "confidence": "read"
        },
        {
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB10",
      "active": "low",
      "printed": "IB10~",
      "pins": [
        {
          "at": "6D.12",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB11",
      "active": "low",
      "printed": "IB11~",
      "pins": [
        {
          "at": "6D.13",
          "confidence": "read"
        },
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB12",
      "active": "low",
      "printed": "IB12~",
      "pins": [
        {
          "at": "8D.5",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB13",
      "active": "low",
      "printed": "IB13~",
      "pins": [
        {
          "at": "8D.4",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "R8.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB14",
      "active": "low",
      "printed": "IB14~",
      "pins": [
        {
          "at": "8D.12",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB15",
      "active": "low",
      "printed": "IB15~",
      "pins": [
        {
          "at": "8D.13",
          "confidence": "read"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBS",
      "active": "high",
      "pins": [
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "2D.9",
          "confidence": "read"
        },
        {
          "at": "4D.9",
          "confidence": "read"
        },
        {
          "at": "6D.9",
          "confidence": "read"
        },
        {
          "at": "8D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "2D.1",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "read"
        },
        {
          "at": "6D.1",
          "confidence": "read"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "12A.7",
          "confidence": "read"
        },
        {
          "at": "12B.7",
          "confidence": "read"
        },
        {
          "at": "12C.7",
          "confidence": "read"
        },
        {
          "at": "12D.7",
          "confidence": "read"
        },
        {
          "at": "16A.7",
          "confidence": "read"
        },
        {
          "at": "16B.7",
          "confidence": "read"
        },
        {
          "at": "16C.7",
          "confidence": "read"
        },
        {
          "at": "16D.7",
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
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "14B.10",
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
          "at": "14D.4",
          "confidence": "read"
        },
        {
          "at": "14D.10",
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
          "at": "18B.4",
          "confidence": "read"
        },
        {
          "at": "18B.10",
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
          "at": "18D.4",
          "confidence": "read"
        },
        {
          "at": "18D.10",
          "confidence": "read"
        },
        {
          "at": "R-14D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX0",
      "active": "low",
      "printed": "IBX0~",
      "pins": [
        {
          "at": "2D.7",
          "confidence": "read"
        },
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX1",
      "active": "low",
      "printed": "IBX1~",
      "pins": [
        {
          "at": "2D.2",
          "confidence": "read"
        },
        {
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "12B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX2",
      "active": "low",
      "printed": "IBX2~",
      "pins": [
        {
          "at": "2D.10",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        },
        {
          "at": "12C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX3",
      "active": "low",
      "printed": "IBX3~",
      "pins": [
        {
          "at": "2D.15",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        },
        {
          "at": "12D.4",
          "confidence": "read"
        },
        {
          "at": "12D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX4",
      "active": "low",
      "printed": "IBX4~",
      "pins": [
        {
          "at": "4D.7",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX5",
      "active": "low",
      "printed": "IBX5~",
      "pins": [
        {
          "at": "4D.2",
          "confidence": "read"
        },
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX6",
      "active": "low",
      "printed": "IBX6~",
      "pins": [
        {
          "at": "4D.10",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "12C.12",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX7",
      "active": "low",
      "printed": "IBX7~",
      "pins": [
        {
          "at": "4D.15",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "12D.12",
          "confidence": "read"
        },
        {
          "at": "12D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX8",
      "active": "low",
      "printed": "IBX8~",
      "pins": [
        {
          "at": "6D.7",
          "confidence": "read"
        },
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX9",
      "active": "low",
      "printed": "IBX9~",
      "pins": [
        {
          "at": "6D.2",
          "confidence": "read"
        },
        {
          "at": "6A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX10",
      "active": "low",
      "printed": "IBX10~",
      "pins": [
        {
          "at": "6D.10",
          "confidence": "read"
        },
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "16C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX11",
      "active": "low",
      "printed": "IBX11~",
      "pins": [
        {
          "at": "6D.15",
          "confidence": "read"
        },
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "16D.4",
          "confidence": "read"
        },
        {
          "at": "16D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX12",
      "active": "low",
      "printed": "IBX12~",
      "pins": [
        {
          "at": "8D.7",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        },
        {
          "at": "16A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX13",
      "active": "low",
      "printed": "IBX13~",
      "pins": [
        {
          "at": "8D.2",
          "confidence": "read"
        },
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "16B.12",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX14",
      "active": "low",
      "printed": "IBX14~",
      "pins": [
        {
          "at": "8D.10",
          "confidence": "read"
        },
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX15",
      "active": "low",
      "printed": "IBX15~",
      "pins": [
        {
          "at": "8D.15",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "16D.12",
          "confidence": "read"
        },
        {
          "at": "16D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LINPUT",
      "active": "high",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "2A.15",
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
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "6A.15",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "8A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "2A.14",
          "confidence": "read"
        },
        {
          "at": "2A.7",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "4A.14",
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
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "6A.14",
          "confidence": "inferred"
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
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "8A.14",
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
          "at": "2C.15",
          "confidence": "read"
        },
        {
          "at": "4C.15",
          "confidence": "read"
        },
        {
          "at": "6C.15",
          "confidence": "read"
        },
        {
          "at": "8C.15",
          "confidence": "read"
        },
        {
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "2B.14",
          "confidence": "read"
        },
        {
          "at": "2B.7",
          "confidence": "read"
        },
        {
          "at": "2B.9",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "4B.14",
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
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "6B.14",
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
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "8B.14",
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
          "at": "12A.1",
          "confidence": "read"
        },
        {
          "at": "12A.14",
          "confidence": "read"
        },
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "12B.14",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "12C.14",
          "confidence": "read"
        },
        {
          "at": "12C.9",
          "confidence": "read"
        },
        {
          "at": "12D.1",
          "confidence": "read"
        },
        {
          "at": "12D.14",
          "confidence": "read"
        },
        {
          "at": "12D.9",
          "confidence": "read"
        },
        {
          "at": "16A.1",
          "confidence": "read"
        },
        {
          "at": "16A.14",
          "confidence": "read"
        },
        {
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "16B.14",
          "confidence": "read"
        },
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "16C.14",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "16D.1",
          "confidence": "read"
        },
        {
          "at": "16D.14",
          "confidence": "read"
        },
        {
          "at": "16D.9",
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
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "2C.5",
          "confidence": "read"
        },
        {
          "at": "R-2A-1.2",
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
          "at": "2A.5",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "2C.2",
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
          "at": "2A.13",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "2C.11",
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
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "2C.14",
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
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "4C.5",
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
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "4C.2",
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
          "at": "4A.13",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "4C.11",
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
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "4C.14",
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
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "6C.5",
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
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "6C.2",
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
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "6C.11",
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
          "at": "6A.11",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "6C.14",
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
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "R-8A-1.2",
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
          "at": "8A.5",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "8C.2",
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
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "8C.11",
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
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "8C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD0",
      "active": "low",
      "printed": "RBD0~",
      "pins": [
        {
          "at": "2C.6",
          "confidence": "read"
        },
        {
          "at": "14A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD1",
      "active": "low",
      "printed": "RBD1~",
      "pins": [
        {
          "at": "2C.3",
          "confidence": "read"
        },
        {
          "at": "14B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD2",
      "active": "low",
      "printed": "RBD2~",
      "pins": [
        {
          "at": "2C.10",
          "confidence": "read"
        },
        {
          "at": "14C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD3",
      "active": "low",
      "printed": "RBD3~",
      "pins": [
        {
          "at": "2C.13",
          "confidence": "read"
        },
        {
          "at": "14D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD4",
      "active": "low",
      "printed": "RBD4~",
      "pins": [
        {
          "at": "4C.6",
          "confidence": "read"
        },
        {
          "at": "14A.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD5",
      "active": "low",
      "printed": "RBD5~",
      "pins": [
        {
          "at": "4C.3",
          "confidence": "read"
        },
        {
          "at": "14B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD6",
      "active": "low",
      "printed": "RBD6~",
      "pins": [
        {
          "at": "4C.10",
          "confidence": "read"
        },
        {
          "at": "14C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD7",
      "active": "low",
      "printed": "RBD7~",
      "pins": [
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "14D.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD8",
      "active": "low",
      "printed": "RBD8~",
      "pins": [
        {
          "at": "6C.6",
          "confidence": "read"
        },
        {
          "at": "18A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD9",
      "active": "low",
      "printed": "RBD9~",
      "pins": [
        {
          "at": "6C.3",
          "confidence": "read"
        },
        {
          "at": "18B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD10",
      "active": "low",
      "printed": "RBD10~",
      "pins": [
        {
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "18C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD11",
      "active": "low",
      "printed": "RBD11~",
      "pins": [
        {
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "18D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD12",
      "active": "low",
      "printed": "RBD12~",
      "pins": [
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "18A.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD13",
      "active": "low",
      "printed": "RBD13~",
      "pins": [
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "18B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD14",
      "active": "low",
      "printed": "RBD14~",
      "pins": [
        {
          "at": "8C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBD15",
      "active": "low",
      "printed": "RBD15~",
      "pins": [
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "18D.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ECON",
      "active": "high",
      "pins": [
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        },
        {
          "at": "8C.1",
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
          "at": "2B.4",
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
          "at": "2B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_9",
      "active": "none",
      "pins": [
        {
          "at": "2C.9",
          "confidence": "read"
        },
        {
          "at": "2B.12",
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
          "at": "2B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_7",
      "active": "none",
      "pins": [
        {
          "at": "4C.7",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_4",
      "active": "none",
      "pins": [
        {
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "4B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_9",
      "active": "none",
      "pins": [
        {
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "4B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_12",
      "active": "none",
      "pins": [
        {
          "at": "4C.12",
          "confidence": "read"
        },
        {
          "at": "4B.10",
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
          "at": "6B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_4",
      "active": "none",
      "pins": [
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "6B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_9",
      "active": "none",
      "pins": [
        {
          "at": "6C.9",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_12",
      "active": "none",
      "pins": [
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "6B.10",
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
          "at": "8B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_4",
      "active": "none",
      "pins": [
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "8B.6",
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
          "at": "8B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_12",
      "active": "none",
      "pins": [
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IORE",
      "active": "low",
      "printed": "IORE~",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        },
        {
          "at": "2B.15",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "4B.15",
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
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "8B.15",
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
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED0L",
      "active": "high",
      "pins": [
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "P.59",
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
      "name": "ED4L",
      "active": "low",
      "printed": "ED4L~",
      "pins": [
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED4L",
      "active": "high",
      "pins": [
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "P.67",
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
      "name": "ED1L",
      "active": "low",
      "printed": "ED1L~",
      "pins": [
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "14B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED1L",
      "active": "high",
      "pins": [
        {
          "at": "12B.5",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED5L",
      "active": "low",
      "printed": "ED5L~",
      "pins": [
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "14B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED5L",
      "active": "high",
      "pins": [
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        },
        {
          "at": "14B.12",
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
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "14C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED2L",
      "active": "high",
      "pins": [
        {
          "at": "12C.5",
          "confidence": "read"
        },
        {
          "at": "P.63",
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
      "name": "ED6L",
      "active": "low",
      "printed": "ED6L~",
      "pins": [
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "14C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED6L",
      "active": "high",
      "pins": [
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "P.71",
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
      "name": "ED3L",
      "active": "low",
      "printed": "ED3L~",
      "pins": [
        {
          "at": "12D.3",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "14D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED3L",
      "active": "high",
      "pins": [
        {
          "at": "12D.5",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "14D.1",
          "confidence": "read"
        },
        {
          "at": "14D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED7L",
      "active": "low",
      "printed": "ED7L~",
      "pins": [
        {
          "at": "12D.13",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "14D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED7L",
      "active": "high",
      "pins": [
        {
          "at": "12D.11",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "14D.13",
          "confidence": "read"
        },
        {
          "at": "14D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED8L",
      "active": "low",
      "printed": "ED8L~",
      "pins": [
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED8L",
      "active": "high",
      "pins": [
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "P.75",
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
      "name": "ED12L",
      "active": "low",
      "printed": "ED12L~",
      "pins": [
        {
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "18A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED12L",
      "active": "high",
      "pins": [
        {
          "at": "16A.11",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBX9",
      "active": "high",
      "pins": [
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "16B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED9L",
      "active": "low",
      "printed": "ED9L~",
      "pins": [
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "18B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED9L",
      "active": "high",
      "pins": [
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "P.77",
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
      "name": "ED13L",
      "active": "low",
      "printed": "ED13L~",
      "pins": [
        {
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED13L",
      "active": "high",
      "pins": [
        {
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED10L",
      "active": "low",
      "printed": "ED10L~",
      "pins": [
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "18C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED10L",
      "active": "high",
      "pins": [
        {
          "at": "16C.5",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED14L",
      "active": "low",
      "printed": "ED14L~",
      "pins": [
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "18C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED14L",
      "active": "high",
      "pins": [
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        },
        {
          "at": "18C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDB14",
      "active": "low",
      "printed": "RDB14~",
      "pins": [
        {
          "at": "18C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED11L",
      "active": "low",
      "printed": "ED11L~",
      "pins": [
        {
          "at": "16D.3",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "18D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED11L",
      "active": "high",
      "pins": [
        {
          "at": "16D.5",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "18D.1",
          "confidence": "read"
        },
        {
          "at": "18D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED15L",
      "active": "low",
      "printed": "ED15L~",
      "pins": [
        {
          "at": "16D.13",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "18D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ED15L",
      "active": "high",
      "pins": [
        {
          "at": "16D.11",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "18D.13",
          "confidence": "read"
        },
        {
          "at": "18D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINPUT",
      "active": "high",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "12A.15",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "12B.15",
          "confidence": "read"
        },
        {
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "12C.15",
          "confidence": "read"
        },
        {
          "at": "12D.2",
          "confidence": "read"
        },
        {
          "at": "12D.15",
          "confidence": "read"
        },
        {
          "at": "16A.2",
          "confidence": "read"
        },
        {
          "at": "16A.15",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "16C.15",
          "confidence": "read"
        },
        {
          "at": "16D.2",
          "confidence": "read"
        },
        {
          "at": "16D.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INPUT",
      "active": "high",
      "pins": [
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "16B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-2D-1.1",
          "confidence": "read"
        },
        {
          "at": "R-2D-2.1",
          "confidence": "read"
        },
        {
          "at": "R7.1",
          "confidence": "read"
        },
        {
          "at": "R8.1",
          "confidence": "read"
        },
        {
          "at": "R-2A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-14D-1.1",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1011",
    "partNumber": "322010",
    "title": "I/O Data",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "The I/O data buffer.",
    "printVersion": "II",
    "ecoVersion": "1",
    "printVersions": [
      {
        "print": "II",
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
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1011-io-data-files/sources/2A11-p14.png",
      "title": "2A11/II IO DATA (book page 14)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 14,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "IO DATA",
      "source": 1,
      "sheetNumber": "2A11"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1388,
      "y": 172,
      "width": 90,
      "height": 356,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0.817
    },
    {
      "source": 1,
      "x": 310,
      "y": 2005,
      "width": 90,
      "height": 355,
      "kind": "chip",
      "ref": "6D",
      "by": "tool",
      "score": 0.623
    },
    {
      "source": 1,
      "x": 3060,
      "y": 1140,
      "width": 92,
      "height": 325,
      "kind": "chip",
      "ref": "18D",
      "by": "tool",
      "score": 0.427
    },
    {
      "source": 1,
      "x": 2575,
      "y": 670,
      "width": 90,
      "height": 327,
      "kind": "chip",
      "ref": "14D",
      "by": "tool",
      "score": 0.599
    },
    {
      "source": 1,
      "x": 2157,
      "y": 197,
      "width": 88,
      "height": 356,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.742
    },
    {
      "source": 1,
      "x": 2248,
      "y": 1147,
      "width": 89,
      "height": 321,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.559
    },
    {
      "source": 1,
      "x": 882,
      "y": 203,
      "width": 90,
      "height": 327,
      "kind": "chip",
      "ref": "14A",
      "by": "tool",
      "score": 0.544
    },
    {
      "source": 1,
      "x": 310,
      "y": 1123,
      "width": 90,
      "height": 352,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0.319
    },
    {
      "source": 1,
      "x": 310,
      "y": 1562,
      "width": 90,
      "height": 358,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0.477
    },
    {
      "source": 1,
      "x": 2248,
      "y": 1585,
      "width": 89,
      "height": 325,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0.467
    },
    {
      "source": 1,
      "x": 882,
      "y": 680,
      "width": 90,
      "height": 323,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.446
    },
    {
      "source": 1,
      "x": 1715,
      "y": 675,
      "width": 88,
      "height": 325,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.546
    },
    {
      "source": 1,
      "x": 1390,
      "y": 677,
      "width": 88,
      "height": 323,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.674
    },
    {
      "source": 1,
      "x": 2248,
      "y": 2030,
      "width": 89,
      "height": 323,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0.423
    },
    {
      "source": 1,
      "x": 1772,
      "y": 200,
      "width": 88,
      "height": 325,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.55
    },
    {
      "source": 1,
      "x": 705,
      "y": 1590,
      "width": 88,
      "height": 325,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.637
    },
    {
      "source": 1,
      "x": 1093,
      "y": 2030,
      "width": 90,
      "height": 355,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0.513
    },
    {
      "source": 1,
      "x": 551,
      "y": 682,
      "width": 92,
      "height": 323,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.59
    },
    {
      "source": 1,
      "x": 1093,
      "y": 1150,
      "width": 90,
      "height": 350,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.621
    },
    {
      "source": 1,
      "x": 2245,
      "y": 673,
      "width": 88,
      "height": 325,
      "kind": "chip",
      "ref": "12D",
      "by": "tool",
      "score": 0.754
    },
    {
      "source": 1,
      "x": 1093,
      "y": 1587,
      "width": 90,
      "height": 358,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0.573
    },
    {
      "source": 1,
      "x": 2725,
      "y": 1147,
      "width": 92,
      "height": 321,
      "kind": "chip",
      "ref": "16D",
      "by": "tool",
      "score": 0.675
    },
    {
      "source": 1,
      "x": 550,
      "y": 205,
      "width": 92,
      "height": 325,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.75
    },
    {
      "source": 1,
      "x": 705,
      "y": 1152,
      "width": 88,
      "height": 320,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.632
    },
    {
      "source": 1,
      "x": 1922,
      "y": 2032,
      "width": 90,
      "height": 323,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.572
    },
    {
      "source": 1,
      "x": 1392,
      "y": 1147,
      "width": 90,
      "height": 323,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0.571
    },
    {
      "source": 1,
      "x": 1392,
      "y": 2030,
      "width": 90,
      "height": 323,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.502
    },
    {
      "source": 1,
      "x": 1922,
      "y": 1147,
      "width": 90,
      "height": 323,
      "kind": "chip",
      "ref": "16A",
      "by": "tool",
      "score": 0.626
    },
    {
      "source": 1,
      "x": 1922,
      "y": 1585,
      "width": 90,
      "height": 327,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.73
    },
    {
      "source": 1,
      "x": 705,
      "y": 2035,
      "width": 88,
      "height": 320,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.591
    },
    {
      "source": 1,
      "x": 2452,
      "y": 195,
      "width": 91,
      "height": 328,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.519
    },
    {
      "source": 1,
      "x": 1392,
      "y": 1587,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.407
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 14,
        "sheetNumber": "2A11/II",
        "revision": "1011/II",
        "title": "IO DATA",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322010-1.jpg",
        "catalogueFile": "322010/322010-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322010-2.jpg",
        "catalogueFile": "322010/322010-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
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
      "x": 1388,
      "y": 172,
      "width": 90,
      "height": 356,
      "kind": "chip",
      "code": "8D",
      "type": "74175",
      "score": 0.817,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1385,
        "y": 125,
        "width": 99,
        "height": 465
      }
    },
    {
      "source": 1,
      "x": 310,
      "y": 2005,
      "width": 90,
      "height": 355,
      "kind": "chip",
      "code": "6D",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.623,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 307,
        "y": 1972,
        "width": 103,
        "height": 436
      }
    },
    {
      "source": 1,
      "x": 3060,
      "y": 1140,
      "width": 92,
      "height": 325,
      "kind": "chip",
      "code": "18D",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8820",
      "found": {
        "x": 3056,
        "y": 1083,
        "width": 100,
        "height": 422
      }
    },
    {
      "source": 1,
      "x": 2575,
      "y": 670,
      "width": 90,
      "height": 327,
      "kind": "chip",
      "code": "14D",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.599,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8820",
      "found": {
        "x": 2573,
        "y": 620,
        "width": 91,
        "height": 453
      }
    },
    {
      "source": 1,
      "x": 2157,
      "y": 197,
      "width": 88,
      "height": 356,
      "kind": "chip",
      "code": "8C",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.742,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written (74157), in brackets",
      "found": {
        "x": 2153,
        "y": 154,
        "width": 91,
        "height": 449
      }
    },
    {
      "source": 1,
      "x": 2248,
      "y": 1147,
      "width": 89,
      "height": 321,
      "kind": "chip",
      "code": "18A",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8820",
      "found": {
        "x": 2246,
        "y": 1087,
        "width": 88,
        "height": 455
      }
    },
    {
      "source": 1,
      "x": 882,
      "y": 203,
      "width": 90,
      "height": 327,
      "kind": "chip",
      "code": "14A",
      "type": "8820",
      "score": 0.544,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8820",
      "found": {
        "x": 880,
        "y": 148,
        "width": 92,
        "height": 435
      }
    },
    {
      "source": 1,
      "x": 310,
      "y": 1123,
      "width": 90,
      "height": 352,
      "kind": "chip",
      "code": "2D",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 307,
        "y": 1081,
        "width": 94,
        "height": 425
      }
    },
    {
      "source": 1,
      "x": 310,
      "y": 1562,
      "width": 90,
      "height": 358,
      "kind": "chip",
      "code": "4D",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 307,
        "y": 1535,
        "width": 94,
        "height": 413
      }
    },
    {
      "source": 1,
      "x": 2248,
      "y": 1585,
      "width": 89,
      "height": 325,
      "kind": "chip",
      "code": "18B",
      "type": "8820",
      "score": 0.467,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8820",
      "found": {
        "x": 2246,
        "y": 1537,
        "width": 89,
        "height": 434
      }
    },
    {
      "source": 1,
      "x": 882,
      "y": 680,
      "width": 90,
      "height": 323,
      "kind": "chip",
      "code": "14B",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.446,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8820",
      "found": {
        "x": 882,
        "y": 627,
        "width": 88,
        "height": 430
      }
    },
    {
      "source": 1,
      "x": 1715,
      "y": 675,
      "width": 88,
      "height": 325,
      "kind": "chip",
      "code": "14C",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8820",
      "found": {
        "x": 1714,
        "y": 627,
        "width": 87,
        "height": 430
      }
    },
    {
      "source": 1,
      "x": 1390,
      "y": 677,
      "width": 88,
      "height": 323,
      "kind": "chip",
      "code": "12C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1384,
        "y": 648,
        "width": 92,
        "height": 396
      }
    },
    {
      "source": 1,
      "x": 2248,
      "y": 2030,
      "width": 89,
      "height": 323,
      "kind": "chip",
      "code": "18C",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8820",
      "found": {
        "x": 2245,
        "y": 1995,
        "width": 90,
        "height": 398
      }
    },
    {
      "source": 1,
      "x": 1772,
      "y": 200,
      "width": 88,
      "height": 325,
      "kind": "chip",
      "code": "8A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.55,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1773,
        "y": 153,
        "width": 82,
        "height": 426
      }
    },
    {
      "source": 1,
      "x": 705,
      "y": 1590,
      "width": 88,
      "height": 325,
      "kind": "chip",
      "code": "4A",
      "type": "8831",
      "score": 0.637,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 706,
        "y": 1548,
        "width": 82,
        "height": 421
      }
    },
    {
      "source": 1,
      "x": 1093,
      "y": 2030,
      "width": 90,
      "height": 355,
      "kind": "chip",
      "code": "6C",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.513,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written (74157), in brackets",
      "found": {
        "x": 1093,
        "y": 2024,
        "width": 91,
        "height": 373
      }
    },
    {
      "source": 1,
      "x": 551,
      "y": 682,
      "width": 92,
      "height": 323,
      "kind": "chip",
      "code": "12B",
      "type": "8831",
      "score": 0.59,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 549,
        "y": 663,
        "width": 90,
        "height": 367
      }
    },
    {
      "source": 1,
      "x": 1093,
      "y": 1150,
      "width": 90,
      "height": 350,
      "kind": "chip",
      "code": "2C",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.621,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written (74157), in brackets",
      "found": {
        "x": 1092,
        "y": 1145,
        "width": 85,
        "height": 371
      }
    },
    {
      "source": 1,
      "x": 2245,
      "y": 673,
      "width": 88,
      "height": 325,
      "kind": "chip",
      "code": "12D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.754,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 2245,
        "y": 660,
        "width": 83,
        "height": 372
      }
    },
    {
      "source": 1,
      "x": 1093,
      "y": 1587,
      "width": 90,
      "height": 358,
      "kind": "chip",
      "code": "4C",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.573,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written (74157), in brackets",
      "found": {
        "x": 1094,
        "y": 1586,
        "width": 81,
        "height": 377
      }
    },
    {
      "source": 1,
      "x": 2725,
      "y": 1147,
      "width": 92,
      "height": 321,
      "kind": "chip",
      "code": "16D",
      "type": "8831",
      "score": 0.675,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 2725,
        "y": 1141,
        "width": 91,
        "height": 330
      }
    },
    {
      "source": 1,
      "x": 550,
      "y": 205,
      "width": 92,
      "height": 325,
      "kind": "chip",
      "code": "12A",
      "type": "8831",
      "score": 0.75,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 549,
        "y": 204,
        "width": 90,
        "height": 332
      }
    },
    {
      "source": 1,
      "x": 705,
      "y": 1152,
      "width": 88,
      "height": 320,
      "kind": "chip",
      "code": "2A",
      "type": "8831",
      "score": 0.632,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 706,
        "y": 1130,
        "width": 80,
        "height": 368
      }
    },
    {
      "source": 1,
      "x": 1922,
      "y": 2032,
      "width": 90,
      "height": 323,
      "kind": "chip",
      "code": "16C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.572,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1925,
        "y": 2028,
        "width": 81,
        "height": 341
      }
    },
    {
      "source": 1,
      "x": 1392,
      "y": 1147,
      "width": 90,
      "height": 323,
      "kind": "chip",
      "code": "2B",
      "type": "8831",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1394,
        "y": 1134,
        "width": 80,
        "height": 343
      }
    },
    {
      "source": 1,
      "x": 1392,
      "y": 2030,
      "width": 90,
      "height": 323,
      "kind": "chip",
      "code": "6B",
      "type": "8831",
      "score": 0.502,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1394,
        "y": 2030,
        "width": 81,
        "height": 336
      }
    },
    {
      "source": 1,
      "x": 1922,
      "y": 1147,
      "width": 90,
      "height": 323,
      "kind": "chip",
      "code": "16A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.626,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1927,
        "y": 1110,
        "width": 86,
        "height": 312
      }
    },
    {
      "source": 1,
      "x": 1922,
      "y": 1585,
      "width": 90,
      "height": 327,
      "kind": "chip",
      "code": "16B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.73,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1927,
        "y": 1542,
        "width": 80,
        "height": 329
      }
    },
    {
      "source": 1,
      "x": 705,
      "y": 2035,
      "width": 88,
      "height": 320,
      "kind": "chip",
      "code": "6A",
      "type": "8831",
      "score": 0.591,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 710,
        "y": 2034,
        "width": 80,
        "height": 329
      }
    },
    {
      "source": 1,
      "x": 2452,
      "y": 195,
      "width": 91,
      "height": 328,
      "kind": "chip",
      "code": "8B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 2455,
        "y": 163,
        "width": 87,
        "height": 301
      }
    },
    {
      "source": 1,
      "x": 1392,
      "y": 1587,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "code": "4B",
      "type": "8831",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1394,
        "y": 1588,
        "width": 80,
        "height": 323
      }
    },
    {
      "source": 1,
      "x": 2243,
      "y": 1137,
      "width": 94,
      "height": 203,
      "kind": "gate",
      "gate": "other",
      "code": "18A",
      "type": "8820",
      "readBy": "carried from chip box 6 at 18A, settled by a person",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: the upper part of the chip 18A, which has its own chip box"
    },
    {
      "source": 1,
      "x": 2245,
      "y": 1578,
      "width": 91,
      "height": 191,
      "kind": "gate",
      "gate": "other",
      "code": "18B",
      "type": "8820",
      "readBy": "carried from chip box 10 at 18B, settled by a person",
      "score": 0.461,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: the upper part of the chip 18B, which has its own chip box"
    },
    {
      "source": 1,
      "x": 706,
      "y": 1577,
      "width": 88,
      "height": 194,
      "kind": "gate",
      "gate": "other",
      "code": "4A",
      "type": "8831",
      "readBy": "carried from chip box 16 at 4A, settled by a person",
      "score": 0.439,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: the upper part of the chip 4A, which has its own chip box"
    },
    {
      "source": 1,
      "x": 2448,
      "y": 191,
      "width": 92,
      "height": 181,
      "kind": "gate",
      "gate": "other",
      "code": "8B",
      "type": "8831",
      "readBy": "carried from chip box 31 at 8B, settled by a person",
      "score": 0.451,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: the upper part of the chip 8B, which has its own chip box"
    },
    {
      "source": 1,
      "x": 1394,
      "y": 1141,
      "width": 88,
      "height": 187,
      "kind": "gate",
      "gate": "other",
      "code": "2B",
      "type": "8831",
      "readBy": "carried from chip box 26 at 2B, settled by a person",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: the upper part of the chip 2B, which has its own chip box"
    },
    {
      "source": 1,
      "x": 705,
      "y": 2034,
      "width": 89,
      "height": 177,
      "kind": "gate",
      "gate": "other",
      "code": "6A",
      "type": "8831",
      "readBy": "carried from chip box 30 at 6A, settled by a person",
      "score": 0.471,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: the upper part of the chip 6A, which has its own chip box"
    },
    {
      "source": 1,
      "x": 704,
      "y": 1148,
      "width": 84,
      "height": 172,
      "kind": "gate",
      "gate": "other",
      "code": "2A",
      "type": "8831",
      "readBy": "carried from chip box 24 at 2A, settled by a person",
      "score": 0.472,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: the upper part of the chip 2A, which has its own chip box"
    },
    {
      "source": 1,
      "x": 1394,
      "y": 1589,
      "width": 82,
      "height": 170,
      "kind": "gate",
      "gate": "other",
      "code": "4B",
      "type": "8831",
      "readBy": "carried from chip box 32 at 4B, settled by a person",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: the upper part of the chip 4B, which has its own chip box"
    }
  ]
}
