{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 27,
    "modified": "2027-01-02T01:16:31Z"
  },
  "sheet": {
    "id": "2A02",
    "title": "REGISTERS",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 5
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: 8A and 17A: the gates are drawn as a box with two diagonals to the output side and carry only their position code. The type 7404 comes from the parts list (2 pk 7404, the only inverter line in the list) and the printed pin pairs 1-2, 3-4, 5-6, 11-10, 13-12 fit the 7404 catalogue file.\nsheet 1: R-10C-1: resistor drawn between the text +5V and the line of 10C pin 5 (SP0), value printed 680 with the ohm sign. Pin 1 = the +5V end, pin 2 = the SP0 end; no pin numbers are printed.\nsheet 1: R-4-5CD-1: resistor drawn left of chip 4-5CD, value printed 680 with no unit (written 680OHM, same symbol as the 680 ohm resistor at 10C). Its top end is a bare bar with no text; its bottom end goes to a diamond with the name 1 and level digit 1. Pin 1 = the bar end, pin 2 = the diamond end; no pin numbers are printed.\nsheet 1: LEV0-LEV3 (level digit 1): the four inverter outputs run to diamonds with the names at 12D; the same four names are printed at the left ends of the four lines over the top row of seven chips, and at the left ends of the four lines over 8C (those four lines end in bare diamonds on the right). All ends are joined by name.\nsheet 1: 8A gate at circle 36: the input number is a faint mark; the output is printed 2, so the input is pin 1 of the same 7404 gate. 8A gate at circle 41: the input number is blotted (reads 11 or 13), the output is printed 12, so the input is 13.\nsheet 1: 8D pin 5: the name at its diamond is printed RL0 with no level digit after it (the other three outputs print RL1, RL2, RL3 with digit 1). With no level digit this end is not joined by name; the net is named 8D_5. The inputs printed RL0 with digit 1 (4-5CD pin 4, 5E pin 15) are the net RL0, which then has no driver in this reading. OPEN: whether the digit 1 is only missing in the print.\nsheet 1: 10C pin 11: the name at its diamond is blotted; it is read SP3 with digit 1 (SP0, SP1, SP2 are printed clear at the other three outputs of 10C).\nsheet 1: Marks at the memory outputs: every output line of the nine memories (36 lines) has a dot with a short stem up to a small U-shaped mark, with no text, except 10C pin 5 where the 680 ohm resistor to +5V stands at that place. The U marks are not written as parts. OPEN: whether each U mark stands for a 680 ohm resistor to +5V like the one drawn at 10C pin 5.\nsheet 1: Memory pin 2 (to GND) and pin 3 (to the write circle): at 10D, 12C, 8D, 10E and 8E the corner where the GND line meets the pin 2 line lies on the top edge of the write circle; at 12E, 10C, 12D and 8C the same corner is drawn clear of the circle. Read the same way at all nine: pin 2 to GND, the circle to pin 3 by the line from its right side.\nsheet 1: Circles at the write lines: WD 46 (the second digit has a closed loop; 45 is printed clear at WSP), WB 60 (the first digit is round with no flat top; 50 is printed clear at BSUM3), WL 38 and WT 39 (both blotted; the WL digit has two loops, the WT digit one loop and a tail), WA 47, WX 61, WSP 45, WSSTS 62, WSCR 37.\nsheet 1: Blotted pin numbers at the memories, each settled from the other numbers printed at the same chip and the 8599 catalogue pins: 10D left side third number (two characters) = 10 and right side third number (one character) = 9; 10E top second number = 14, and the right side second number reads 2 or 7 where 2 is printed at the bottom of the same chip = 7; 8E top first number reads 11 or 13 where 11 is printed at the right side = 13, top second number = 14, right side third number = 9; 12E right side second number reads 2 or 7 where 2 is printed at the bottom = 7; 10C top first number reads 11 or 13 where 11 is at the right side = 13, top second = 14, right side third = 9; 12D right side fourth number = 11; 8C top second number = 14, left side third number = 10. These pins are on the inferred line.\nsheet 1: 74150 pins: each chip prints 11, 13, 14, 15 on top (11 to the MIR3 line, 13 to MIR2, 14 to MIR1, 15 to MIR0), 8 down to 1 and 23, 22, 20, 19, 18, 17, 16 on the left, 10 on the right and 9 under the box. No line is drawn at pin 21: the left side goes from 22 straight to 20, and both 22 and 20 carry the same name (H0, H1, H2, H3).\nsheet 1: Circle at 4-5CD pin 23 (STS0): read 68; the first digit is round with no flat top, and 58 is printed clear at CPKL.\nsheet 1: Blotted pin numbers at the 74150s, settled from the same chip: 15-16CD second left number (at RD2) reads 2 or 7 where 2 is printed at RT2 = 7, and the first left number (at GND) is a one-character blot = 8, the only one-character pin not printed elsewhere at that chip; the output number of 4-5CD, 15-16CD and 15-16BC is a two-character blot beginning with 1 = 10 (all other signal pins of the chip are printed, 4-5BC prints 10 readable); 15-16BC number under the box is a one-character blot = 9 (1 to 8 are printed on the left). On the inferred line.\nsheet 1: 3E output to circle 75 (BB1 with digit 0): the pin number at the output reads 5 or 6 and neither is printed elsewhere at 3E (a 74151 has an output on pin 5 and one on pin 6). The pin is left out; the net BB1~ holds only circle 75. OPEN.\nsheet 1: 15E output to circle 91: the number reads 6 or 8; 8 is the ground pin of a 74151, so it is written 6 (inferred). 5E output: read 6 (blotted). 17E output: 6, clear.\nsheet 1: Blotted at the 74151s, settled from the same chip: 5E and 3E seventh left number (at RT0, RT1) is a two-character blot = 13 (12, 14 and 15 are printed beside it); 17E middle top number = 10 (9 and 11 are printed beside it). On the inferred line.\nsheet 1: The label at circle 25 is read MIR6 (the last character has a closed loop at the bottom; the one at circle 24 is an open 5).\nsheet 1: BRXAD (circle 93, digit 0) goes into an inverter gate drawn with no position code and no pin numbers; the gate is not written. Its output line goes up to a dot at 18-19BC pin 3 and on up to pin 6; that line is the net 18-19BC_3. The net BRXAD~ holds only circle 93.\nsheet 1: 18-19BC pins 6, 5, 4, 3: the line from the unnumbered inverter (pins 3 and 6) crosses the two GND lines to pins 5 and 4. At both crossings the lines are a little thicker but there is no dot like the ones at pin 3 and at the GND branch: read as not joined.\nsheet 1: 18-19BC: the top one of the four numbers 6, 5, 4, 3 reads 5 or 6; 5 is printed clear just below it at the same chip, so it is 6 (inferred). The number at the GND line on top is a one-character blot = 8, the only one-character pin not printed elsewhere at the chip (inferred). The number under the box is read 16 (the second digit has a round lower part; the same number under 1-2BC is a clear 16).\nsheet 1: 19A: the number of the first output is a one-character blot and the input number at RB2 reads 11 or 13. All other signal pins of the 74157 are printed at 19A (11 at R3), which leaves 4 and 13: the output is 4 and the RB2 input is 13 (inferred).\nsheet 1: R-4-5CD-1 pin 1 ends on a bare bar with no text: left open. The name 1 with level digit 1 is printed at the diamond under the resistor and at 1-2BC pins 6 and 3.\nsheet 1: ADRC4 at circle 14 is printed with no level digit; the line from 1-2BC pin 16 to the circle is drawn, so nothing is joined by name.\nsheet 1: 1-2BC: the number at the GND line on top is a one-character blot = 8, the only one-character pin not printed elsewhere at the chip (inferred).\nsheet 1: 1D: the input on the line from 1-2BC pin 11 is PRINTED 15, clear. 15 is also printed under the box at the line to GND, so 15 stands twice at 1D. Every other signal pin of a 74157 is printed at 1D except 13, so this input is written 13 (inferred). The skill text on reading ND drawings (section 7h) records that the owner settled this pin as 13. OPEN for a person: which of the two 15s is the wrong print.\nsheet 1: 1D: the number of the fourth output is a round one-character blot = 9, the only signal pin left at the chip (inferred).\nsheet 1: 10B: the number at the RLD line is blotted = 9, the only signal pin of a 74161 not printed elsewhere at the chip (inferred). Pins 7 and 10 under the box are joined by a dot on the line from circle 53.\nsheet 1: 8B: the input number at ASUM2 is blotted = 14, the only signal pin of a 74157 not printed elsewhere at the chip (inferred). Circle at BSUM2: read 42.\nsheet 1: 8A gate on SUM1: input printed 3, the output number is blotted = 4, the output of the same 7404 gate. 8A gate on SUM2: the number at the input is a blot and the number at the output reads 8 or 9; the other five gates of 8A are printed (1-2, 13-12, 5-6, 3-4, 11-10), which leaves the gate 9 to 8. All on the inferred line.\nsheet 1: CPCLR (digit 0): circle 63 runs to 12B pin 1 and on to a bare diamond; the name alone is printed at the line into 10B pin 1. One wire carries it, so 10B pin 1 is joined by name.\nsheet 1: 12B: the number at the CPLD line is a one-character blot and of the number at the CPCRY4 output only the 5 stands free of the box edge. All other signal pins of the 74161 are printed at 12B, which leaves 9 and 15: the one-character blot is 9 and the number ending in 5 is 15 (inferred).\nsheet 1: 5A: AEN (digit 0) from circle 21 goes to pin 1 and to a bare diamond; the name alone is printed at the line into pin 15. Pins 7 and 9 are joined by a bracket with a dot on the GND line. The number at the GND line under the box is blotted = 14, the only signal pin of the 8831 not printed elsewhere at the chip (inferred).\nsheet 1: IB0-IB3 (digit 0): each line runs from 5A through its circle (5, 9, 13, 17) and on to the 3A input.\nsheet 1: HKL (circle 90, digit 0) goes into an inverter gate printed 13 at the input and 12 at the output; its output line goes to a dot under 3A pin 4 and on to pin 13. The position code over this gate reads 12A or 17A and cannot be settled from the page (the second character has a curl on top like a 2 and a slanted stroke like a 7). The gate and its two pins are left out; the net 3A_4 holds the two latch pins and the net HKL~ holds only circle 90. OPEN for a person: 12A or 17A. The parts list has 2 pk 7404 and the page uses the positions 8A (six gates) and 17A (two gates) besides this one.\nsheet 1: 3A fourth output: the line of the net HH3 starts at the fourth (lowest) output on the right side of 3A, has a T joint down to circle 7 and runs on into 1A pin 11. The pin number printed at that 3A output is a blot that reads 8 or 9 (the two outputs of the fourth latch of a 7475), and no other print at 3A shuts out either. The 3A pin is left out; the net HH3 holds circle 7 and 1A pin 11. OPEN.\nsheet 1: HX and HH3: the line from circle 6 (HX, digit 1) runs down past 1A; it crosses the lines into 1A pins 2, 5 and 14 with a drawn hop, has dots at the lines of pins 3, 6 and 13, and ends at pin 10. The line from the fourth 3A output (number not settled, see the note above) has a T joint down to circle 7 (HH3, digit 1) and runs on into 1A pin 11. Where the HX line crosses it there is neither a hop nor a clear dot, only a small thick spot. OPEN: whether HX and HH3 are joined there. They are written as two nets. A short tick is drawn across that 3A output line between the joint to circle 7 and that crossing; what it means is not known.\nsheet 1: 1A: the number of the first output is blotted = 4, the only signal pin of a 74157 not printed elsewhere at the chip (inferred).\nsheet 1: Parts list on the page: 2 pk of a type that is written over and cannot be read (it ends in 899), 2 pk 7404, 1 pk 7475, 9 pk DM8599, 4 pk 74150, 4 pk 74151, 4 pk 74157, 2 pk 74161, 2 pk 74181, 1 pk DM8831, total 31 pk, 71 Term. A note along the right edge says 9 pk 7489 changed to DM8599 25.9.75. The page draws 29 chips; no symbol on the page belongs to the unreadable 2 pk line. The reading has 71 circles, the same count as 71 Term.\nsheet 1: No supply pins of the chips are drawn on this page; none are written. GND is printed as the text GND at each wire end.\nOPEN, pins not settled from the drawing (left out of every net): R-4-5CD-1.1"
  },
  "parts": [
    {
      "ref": "15E",
      "type": "74151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "8599",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "8599",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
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
      "ref": "17E",
      "type": "74151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "7475",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5E",
      "type": "74151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3E",
      "type": "74151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "8599",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "8599",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "8599",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10E",
      "type": "8599",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8E",
      "type": "8599",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12E",
      "type": "8599",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "8599",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1-2BC",
      "type": "74181",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "15-16BC",
      "type": "74150",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "15-16CD",
      "type": "74150",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "18-19BC",
      "type": "74181",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "4-5BC",
      "type": "74150",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "4-5CD",
      "type": "74150",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10C-1",
      "type": "R",
      "confidence": "read",
      "value": "680OHM",
      "page": "1"
    },
    {
      "ref": "R-4-5CD-1",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "680OHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "8A/2",
      "part": "8A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "8A/12",
      "part": "8A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8A/4",
      "part": "8A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/10",
      "part": "8A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "17A/2",
      "part": "17A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "17A/4",
      "part": "17A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "LEV0",
      "active": "low",
      "printed": "LEV0~",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "inferred"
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
          "at": "8A.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "LEV2",
      "active": "low",
      "printed": "LEV2~",
      "pins": [
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "17A.1",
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
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "17A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEV0",
      "active": "high",
      "pins": [
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "10D.1",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "10E.1",
          "confidence": "read"
        },
        {
          "at": "8E.1",
          "confidence": "read"
        },
        {
          "at": "12E.1",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "12D.1",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEV1",
      "active": "high",
      "pins": [
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "10D.15",
          "confidence": "read"
        },
        {
          "at": "12C.15",
          "confidence": "read"
        },
        {
          "at": "8D.15",
          "confidence": "read"
        },
        {
          "at": "10E.15",
          "confidence": "read"
        },
        {
          "at": "8E.15",
          "confidence": "read"
        },
        {
          "at": "12E.15",
          "confidence": "read"
        },
        {
          "at": "10C.15",
          "confidence": "read"
        },
        {
          "at": "12D.15",
          "confidence": "read"
        },
        {
          "at": "8C.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEV2",
      "active": "high",
      "pins": [
        {
          "at": "17A.2",
          "confidence": "read"
        },
        {
          "at": "10D.14",
          "confidence": "read"
        },
        {
          "at": "12C.14",
          "confidence": "read"
        },
        {
          "at": "8D.14",
          "confidence": "read"
        },
        {
          "at": "10E.14",
          "confidence": "inferred"
        },
        {
          "at": "8E.14",
          "confidence": "inferred"
        },
        {
          "at": "12E.14",
          "confidence": "read"
        },
        {
          "at": "10C.14",
          "confidence": "inferred"
        },
        {
          "at": "12D.14",
          "confidence": "read"
        },
        {
          "at": "8C.14",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "LEV3",
      "active": "high",
      "pins": [
        {
          "at": "17A.4",
          "confidence": "read"
        },
        {
          "at": "10D.13",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "8D.13",
          "confidence": "read"
        },
        {
          "at": "10E.13",
          "confidence": "read"
        },
        {
          "at": "8E.13",
          "confidence": "inferred"
        },
        {
          "at": "12E.13",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "inferred"
        },
        {
          "at": "12D.13",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SUM0",
      "active": "low",
      "printed": "SUM0~",
      "pins": [
        {
          "at": "10D.4",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        },
        {
          "at": "8D.4",
          "confidence": "read"
        },
        {
          "at": "10E.4",
          "confidence": "read"
        },
        {
          "at": "8E.4",
          "confidence": "read"
        },
        {
          "at": "12E.4",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "12D.4",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SUM1",
      "active": "low",
      "printed": "SUM1~",
      "pins": [
        {
          "at": "10D.6",
          "confidence": "read"
        },
        {
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "8D.6",
          "confidence": "read"
        },
        {
          "at": "10E.6",
          "confidence": "read"
        },
        {
          "at": "8E.6",
          "confidence": "read"
        },
        {
          "at": "12E.6",
          "confidence": "read"
        },
        {
          "at": "10C.6",
          "confidence": "read"
        },
        {
          "at": "12D.6",
          "confidence": "read"
        },
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "8B.7",
          "confidence": "read"
        },
        {
          "at": "8A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SUM2",
      "active": "low",
      "printed": "SUM2~",
      "pins": [
        {
          "at": "10D.10",
          "confidence": "inferred"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "8D.10",
          "confidence": "read"
        },
        {
          "at": "10E.10",
          "confidence": "read"
        },
        {
          "at": "8E.10",
          "confidence": "read"
        },
        {
          "at": "12E.10",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "12D.10",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "inferred"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "SUM3",
      "active": "low",
      "printed": "SUM3~",
      "pins": [
        {
          "at": "10D.12",
          "confidence": "read"
        },
        {
          "at": "12C.12",
          "confidence": "read"
        },
        {
          "at": "8D.12",
          "confidence": "read"
        },
        {
          "at": "10E.12",
          "confidence": "read"
        },
        {
          "at": "8E.12",
          "confidence": "read"
        },
        {
          "at": "12E.12",
          "confidence": "read"
        },
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "12D.12",
          "confidence": "read"
        },
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "8A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RD0",
      "active": "high",
      "pins": [
        {
          "at": "10D.5",
          "confidence": "read"
        },
        {
          "at": "4-5CD.7",
          "confidence": "read"
        },
        {
          "at": "5E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RD1",
      "active": "high",
      "pins": [
        {
          "at": "10D.7",
          "confidence": "read"
        },
        {
          "at": "4-5BC.7",
          "confidence": "read"
        },
        {
          "at": "3E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RD2",
      "active": "high",
      "pins": [
        {
          "at": "10D.9",
          "confidence": "inferred"
        },
        {
          "at": "15-16CD.7",
          "confidence": "inferred"
        },
        {
          "at": "17E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RD3",
      "active": "high",
      "pins": [
        {
          "at": "10D.11",
          "confidence": "read"
        },
        {
          "at": "15-16BC.7",
          "confidence": "read"
        },
        {
          "at": "15E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "10D.2",
          "confidence": "read"
        },
        {
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "8D.2",
          "confidence": "read"
        },
        {
          "at": "10E.2",
          "confidence": "read"
        },
        {
          "at": "8E.2",
          "confidence": "read"
        },
        {
          "at": "12E.2",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "12D.2",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "4-5CD.8",
          "confidence": "read"
        },
        {
          "at": "4-5CD.9",
          "confidence": "read"
        },
        {
          "at": "4-5BC.8",
          "confidence": "read"
        },
        {
          "at": "4-5BC.9",
          "confidence": "read"
        },
        {
          "at": "15-16CD.8",
          "confidence": "inferred"
        },
        {
          "at": "15-16CD.9",
          "confidence": "read"
        },
        {
          "at": "15-16BC.8",
          "confidence": "read"
        },
        {
          "at": "15-16BC.9",
          "confidence": "inferred"
        },
        {
          "at": "5E.4",
          "confidence": "read"
        },
        {
          "at": "5E.7",
          "confidence": "read"
        },
        {
          "at": "3E.4",
          "confidence": "read"
        },
        {
          "at": "3E.7",
          "confidence": "read"
        },
        {
          "at": "17E.4",
          "confidence": "read"
        },
        {
          "at": "17E.7",
          "confidence": "read"
        },
        {
          "at": "15E.4",
          "confidence": "read"
        },
        {
          "at": "15E.7",
          "confidence": "read"
        },
        {
          "at": "18-19BC.8",
          "confidence": "inferred"
        },
        {
          "at": "18-19BC.5",
          "confidence": "read"
        },
        {
          "at": "18-19BC.4",
          "confidence": "read"
        },
        {
          "at": "1-2BC.8",
          "confidence": "inferred"
        },
        {
          "at": "1-2BC.5",
          "confidence": "read"
        },
        {
          "at": "1-2BC.4",
          "confidence": "read"
        },
        {
          "at": "1D.15",
          "confidence": "read"
        },
        {
          "at": "8B.15",
          "confidence": "read"
        },
        {
          "at": "5A.2",
          "confidence": "read"
        },
        {
          "at": "5A.7",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "5A.14",
          "confidence": "inferred"
        },
        {
          "at": "1A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WD",
      "active": "low",
      "printed": "WD~",
      "pins": [
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "10D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RB0",
      "active": "high",
      "pins": [
        {
          "at": "12C.5",
          "confidence": "read"
        },
        {
          "at": "4-5CD.5",
          "confidence": "read"
        },
        {
          "at": "5E.1",
          "confidence": "read"
        },
        {
          "at": "19A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RB1",
      "active": "high",
      "pins": [
        {
          "at": "12C.7",
          "confidence": "read"
        },
        {
          "at": "4-5BC.5",
          "confidence": "read"
        },
        {
          "at": "3E.1",
          "confidence": "read"
        },
        {
          "at": "19A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RB2",
      "active": "high",
      "pins": [
        {
          "at": "12C.9",
          "confidence": "read"
        },
        {
          "at": "15-16CD.5",
          "confidence": "read"
        },
        {
          "at": "17E.1",
          "confidence": "read"
        },
        {
          "at": "19A.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "RB3",
      "active": "high",
      "pins": [
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "15-16BC.5",
          "confidence": "read"
        },
        {
          "at": "15E.1",
          "confidence": "read"
        },
        {
          "at": "19A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WB",
      "active": "low",
      "printed": "WB~",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "12C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_5",
      "active": "none",
      "pins": [
        {
          "at": "8D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RL1",
      "active": "high",
      "pins": [
        {
          "at": "8D.7",
          "confidence": "read"
        },
        {
          "at": "4-5BC.4",
          "confidence": "read"
        },
        {
          "at": "3E.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RL2",
      "active": "high",
      "pins": [
        {
          "at": "8D.9",
          "confidence": "read"
        },
        {
          "at": "15-16CD.4",
          "confidence": "read"
        },
        {
          "at": "17E.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RL3",
      "active": "high",
      "pins": [
        {
          "at": "8D.11",
          "confidence": "read"
        },
        {
          "at": "15-16BC.4",
          "confidence": "read"
        },
        {
          "at": "15E.15",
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
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "8D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RA0",
      "active": "high",
      "pins": [
        {
          "at": "10E.5",
          "confidence": "read"
        },
        {
          "at": "4-5CD.3",
          "confidence": "read"
        },
        {
          "at": "5E.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RA1",
      "active": "high",
      "pins": [
        {
          "at": "10E.7",
          "confidence": "inferred"
        },
        {
          "at": "4-5BC.3",
          "confidence": "read"
        },
        {
          "at": "3E.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RA2",
      "active": "high",
      "pins": [
        {
          "at": "10E.9",
          "confidence": "read"
        },
        {
          "at": "15-16CD.3",
          "confidence": "read"
        },
        {
          "at": "17E.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RA3",
      "active": "high",
      "pins": [
        {
          "at": "10E.11",
          "confidence": "read"
        },
        {
          "at": "15-16BC.3",
          "confidence": "read"
        },
        {
          "at": "15E.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WA",
      "active": "low",
      "printed": "WA~",
      "pins": [
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "10E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RT0",
      "active": "high",
      "pins": [
        {
          "at": "8E.5",
          "confidence": "read"
        },
        {
          "at": "4-5CD.2",
          "confidence": "read"
        },
        {
          "at": "5E.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "RT1",
      "active": "high",
      "pins": [
        {
          "at": "8E.7",
          "confidence": "read"
        },
        {
          "at": "4-5BC.2",
          "confidence": "read"
        },
        {
          "at": "3E.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "RT2",
      "active": "high",
      "pins": [
        {
          "at": "8E.9",
          "confidence": "inferred"
        },
        {
          "at": "15-16CD.2",
          "confidence": "read"
        },
        {
          "at": "17E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RT3",
      "active": "high",
      "pins": [
        {
          "at": "8E.11",
          "confidence": "read"
        },
        {
          "at": "15-16BC.2",
          "confidence": "read"
        },
        {
          "at": "15E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WT",
      "active": "low",
      "printed": "WT~",
      "pins": [
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "8E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RX0",
      "active": "high",
      "pins": [
        {
          "at": "12E.5",
          "confidence": "read"
        },
        {
          "at": "4-5CD.1",
          "confidence": "read"
        },
        {
          "at": "5E.12",
          "confidence": "read"
        },
        {
          "at": "18-19BC.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RX1",
      "active": "high",
      "pins": [
        {
          "at": "12E.7",
          "confidence": "inferred"
        },
        {
          "at": "4-5BC.1",
          "confidence": "read"
        },
        {
          "at": "3E.12",
          "confidence": "read"
        },
        {
          "at": "18-19BC.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RX2",
      "active": "high",
      "pins": [
        {
          "at": "12E.9",
          "confidence": "read"
        },
        {
          "at": "15-16CD.1",
          "confidence": "read"
        },
        {
          "at": "17E.12",
          "confidence": "read"
        },
        {
          "at": "18-19BC.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RX3",
      "active": "high",
      "pins": [
        {
          "at": "12E.11",
          "confidence": "read"
        },
        {
          "at": "15-16BC.1",
          "confidence": "read"
        },
        {
          "at": "15E.12",
          "confidence": "read"
        },
        {
          "at": "18-19BC.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WX",
      "active": "low",
      "printed": "WX~",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "12E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SP0",
      "active": "high",
      "pins": [
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "R-10C-1.2",
          "confidence": "read"
        },
        {
          "at": "4-5CD.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SP1",
      "active": "high",
      "pins": [
        {
          "at": "10C.7",
          "confidence": "read"
        },
        {
          "at": "4-5BC.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SP2",
      "active": "high",
      "pins": [
        {
          "at": "10C.9",
          "confidence": "inferred"
        },
        {
          "at": "15-16CD.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SP3",
      "active": "high",
      "pins": [
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "15-16BC.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WSP",
      "active": "low",
      "printed": "WSP~",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "10C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SSTS0",
      "active": "high",
      "pins": [
        {
          "at": "12D.5",
          "confidence": "read"
        },
        {
          "at": "4-5CD.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SSTS1",
      "active": "high",
      "pins": [
        {
          "at": "12D.7",
          "confidence": "read"
        },
        {
          "at": "4-5BC.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SSTS2",
      "active": "high",
      "pins": [
        {
          "at": "12D.9",
          "confidence": "read"
        },
        {
          "at": "15-16CD.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SSTS3",
      "active": "high",
      "pins": [
        {
          "at": "12D.11",
          "confidence": "inferred"
        },
        {
          "at": "15-16BC.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WSSTS",
      "active": "low",
      "printed": "WSSTS~",
      "pins": [
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "12D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SCR0",
      "active": "high",
      "pins": [
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "4-5CD.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SCR1",
      "active": "high",
      "pins": [
        {
          "at": "8C.7",
          "confidence": "read"
        },
        {
          "at": "4-5BC.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SCR2",
      "active": "high",
      "pins": [
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "15-16CD.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SCR3",
      "active": "high",
      "pins": [
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "15-16BC.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WSCR",
      "active": "low",
      "printed": "WSCR~",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "8C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-10C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR0",
      "active": "high",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "4-5CD.15",
          "confidence": "read"
        },
        {
          "at": "4-5BC.15",
          "confidence": "read"
        },
        {
          "at": "15-16CD.15",
          "confidence": "read"
        },
        {
          "at": "15-16BC.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR1",
      "active": "high",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "4-5CD.14",
          "confidence": "read"
        },
        {
          "at": "4-5BC.14",
          "confidence": "read"
        },
        {
          "at": "15-16CD.14",
          "confidence": "read"
        },
        {
          "at": "15-16BC.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR2",
      "active": "high",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "4-5CD.13",
          "confidence": "read"
        },
        {
          "at": "4-5BC.13",
          "confidence": "read"
        },
        {
          "at": "15-16CD.13",
          "confidence": "read"
        },
        {
          "at": "15-16BC.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR3",
      "active": "high",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "4-5CD.11",
          "confidence": "read"
        },
        {
          "at": "4-5BC.11",
          "confidence": "read"
        },
        {
          "at": "15-16CD.11",
          "confidence": "read"
        },
        {
          "at": "15-16BC.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CP0",
      "active": "high",
      "pins": [
        {
          "at": "4-5CD.6",
          "confidence": "read"
        },
        {
          "at": "5E.2",
          "confidence": "read"
        },
        {
          "at": "1D.2",
          "confidence": "read"
        },
        {
          "at": "12B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RL0",
      "active": "high",
      "pins": [
        {
          "at": "4-5CD.4",
          "confidence": "read"
        },
        {
          "at": "5E.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS0",
      "active": "high",
      "pins": [
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "4-5CD.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H0",
      "active": "high",
      "pins": [
        {
          "at": "4-5CD.22",
          "confidence": "read"
        },
        {
          "at": "4-5CD.20",
          "confidence": "read"
        },
        {
          "at": "1-2BC.2",
          "confidence": "read"
        },
        {
          "at": "1A.4",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "R0",
      "active": "high",
      "pins": [
        {
          "at": "4-5CD.18",
          "confidence": "read"
        },
        {
          "at": "19A.2",
          "confidence": "read"
        },
        {
          "at": "10B.14",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AA0",
      "active": "low",
      "printed": "AA0~",
      "pins": [
        {
          "at": "4-5CD.10",
          "confidence": "inferred"
        },
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "5A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CP1",
      "active": "high",
      "pins": [
        {
          "at": "4-5BC.6",
          "confidence": "read"
        },
        {
          "at": "3E.2",
          "confidence": "read"
        },
        {
          "at": "1D.5",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS1",
      "active": "high",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "4-5BC.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H1",
      "active": "high",
      "pins": [
        {
          "at": "4-5BC.22",
          "confidence": "read"
        },
        {
          "at": "4-5BC.20",
          "confidence": "read"
        },
        {
          "at": "1-2BC.23",
          "confidence": "read"
        },
        {
          "at": "1A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R1",
      "active": "high",
      "pins": [
        {
          "at": "4-5BC.18",
          "confidence": "read"
        },
        {
          "at": "19A.5",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        },
        {
          "at": "P.48",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AA1",
      "active": "low",
      "printed": "AA1~",
      "pins": [
        {
          "at": "4-5BC.10",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "5A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CP2",
      "active": "high",
      "pins": [
        {
          "at": "15-16CD.6",
          "confidence": "read"
        },
        {
          "at": "17E.2",
          "confidence": "read"
        },
        {
          "at": "1D.14",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS2",
      "active": "high",
      "pins": [
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "15-16CD.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H2",
      "active": "high",
      "pins": [
        {
          "at": "15-16CD.22",
          "confidence": "read"
        },
        {
          "at": "15-16CD.20",
          "confidence": "read"
        },
        {
          "at": "1-2BC.21",
          "confidence": "read"
        },
        {
          "at": "1A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R2",
      "active": "high",
      "pins": [
        {
          "at": "15-16CD.18",
          "confidence": "read"
        },
        {
          "at": "19A.14",
          "confidence": "read"
        },
        {
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AA2",
      "active": "low",
      "printed": "AA2~",
      "pins": [
        {
          "at": "15-16CD.10",
          "confidence": "inferred"
        },
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "5A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CP3",
      "active": "high",
      "pins": [
        {
          "at": "15-16BC.6",
          "confidence": "read"
        },
        {
          "at": "15E.2",
          "confidence": "read"
        },
        {
          "at": "1D.11",
          "confidence": "read"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS3",
      "active": "high",
      "pins": [
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "15-16BC.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H3",
      "active": "high",
      "pins": [
        {
          "at": "15-16BC.22",
          "confidence": "read"
        },
        {
          "at": "15-16BC.20",
          "confidence": "read"
        },
        {
          "at": "1-2BC.19",
          "confidence": "read"
        },
        {
          "at": "1A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R3",
      "active": "high",
      "pins": [
        {
          "at": "15-16BC.18",
          "confidence": "read"
        },
        {
          "at": "19A.11",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        },
        {
          "at": "P.56",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AA3",
      "active": "low",
      "printed": "AA3~",
      "pins": [
        {
          "at": "15-16BC.10",
          "confidence": "inferred"
        },
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "5A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR4",
      "active": "high",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "5E.11",
          "confidence": "read"
        },
        {
          "at": "3E.11",
          "confidence": "read"
        },
        {
          "at": "17E.11",
          "confidence": "read"
        },
        {
          "at": "15E.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR5",
      "active": "high",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "5E.10",
          "confidence": "read"
        },
        {
          "at": "3E.10",
          "confidence": "read"
        },
        {
          "at": "17E.10",
          "confidence": "inferred"
        },
        {
          "at": "15E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR6",
      "active": "high",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "5E.9",
          "confidence": "read"
        },
        {
          "at": "3E.9",
          "confidence": "read"
        },
        {
          "at": "17E.9",
          "confidence": "read"
        },
        {
          "at": "15E.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BB0",
      "active": "low",
      "printed": "BB0~",
      "pins": [
        {
          "at": "5E.6",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BB1",
      "active": "low",
      "printed": "BB1~",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BB2",
      "active": "low",
      "printed": "BB2~",
      "pins": [
        {
          "at": "17E.6",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BB3",
      "active": "low",
      "printed": "BB3~",
      "pins": [
        {
          "at": "15E.6",
          "confidence": "inferred"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REL",
      "active": "low",
      "printed": "REL~",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "19A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BREN",
      "active": "low",
      "printed": "BREN~",
      "pins": [
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "19A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_4",
      "active": "none",
      "pins": [
        {
          "at": "19A.4",
          "confidence": "inferred"
        },
        {
          "at": "18-19BC.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_7",
      "active": "none",
      "pins": [
        {
          "at": "19A.7",
          "confidence": "read"
        },
        {
          "at": "18-19BC.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_12",
      "active": "none",
      "pins": [
        {
          "at": "19A.12",
          "confidence": "read"
        },
        {
          "at": "18-19BC.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_9",
      "active": "none",
      "pins": [
        {
          "at": "19A.9",
          "confidence": "read"
        },
        {
          "at": "18-19BC.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBXC0",
      "active": "low",
      "printed": "RBXC0~",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "18-19BC.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18-19BC_3",
      "active": "none",
      "pins": [
        {
          "at": "18-19BC.6",
          "confidence": "inferred"
        },
        {
          "at": "18-19BC.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BRXAD",
      "active": "low",
      "printed": "BRXAD~",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBXC4",
      "active": "low",
      "printed": "RBXC4~",
      "pins": [
        {
          "at": "18-19BC.16",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18-19BC_9",
      "active": "none",
      "pins": [
        {
          "at": "18-19BC.9",
          "confidence": "read"
        },
        {
          "at": "1-2BC.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18-19BC_10",
      "active": "none",
      "pins": [
        {
          "at": "18-19BC.10",
          "confidence": "read"
        },
        {
          "at": "1-2BC.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18-19BC_11",
      "active": "none",
      "pins": [
        {
          "at": "18-19BC.11",
          "confidence": "read"
        },
        {
          "at": "1-2BC.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18-19BC_13",
      "active": "none",
      "pins": [
        {
          "at": "18-19BC.13",
          "confidence": "read"
        },
        {
          "at": "1-2BC.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ADRC0",
      "active": "low",
      "printed": "ADRC0~",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "1-2BC.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "R-4-5CD-1.2",
          "confidence": "read"
        },
        {
          "at": "1-2BC.6",
          "confidence": "read"
        },
        {
          "at": "1-2BC.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ADRC4",
      "active": "high",
      "pins": [
        {
          "at": "1-2BC.16",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1-2BC_9",
      "active": "none",
      "pins": [
        {
          "at": "1-2BC.9",
          "confidence": "read"
        },
        {
          "at": "1D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1-2BC_10",
      "active": "none",
      "pins": [
        {
          "at": "1-2BC.10",
          "confidence": "read"
        },
        {
          "at": "1D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1-2BC_11",
      "active": "none",
      "pins": [
        {
          "at": "1-2BC.11",
          "confidence": "read"
        },
        {
          "at": "1D.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "1-2BC_13",
      "active": "none",
      "pins": [
        {
          "at": "1-2BC.13",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPSEL",
      "active": "low",
      "printed": "CPSEL~",
      "pins": [
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "1D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_4",
      "active": "none",
      "pins": [
        {
          "at": "1D.4",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_7",
      "active": "none",
      "pins": [
        {
          "at": "1D.7",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_12",
      "active": "none",
      "pins": [
        {
          "at": "1D.12",
          "confidence": "read"
        },
        {
          "at": "10B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_9",
      "active": "none",
      "pins": [
        {
          "at": "1D.9",
          "confidence": "inferred"
        },
        {
          "at": "10B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPCLR",
      "active": "low",
      "printed": "CPCLR~",
      "pins": [
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RLD",
      "active": "low",
      "printed": "RLD~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "RKL",
      "active": "high",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCRY4",
      "active": "high",
      "pins": [
        {
          "at": "10B.15",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCRY0",
      "active": "high",
      "pins": [
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "10B.7",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ASEL",
      "active": "low",
      "printed": "ASEL~",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ASUM0",
      "active": "low",
      "printed": "ASUM0~",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSUM0",
      "active": "low",
      "printed": "BSUM0~",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ASUM1",
      "active": "low",
      "printed": "ASUM1~",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "8B.5",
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
          "at": "8B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ASUM2",
      "active": "low",
      "printed": "ASUM2~",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "8B.14",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "BSUM2",
      "active": "low",
      "printed": "BSUM2~",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ASUM3",
      "active": "low",
      "printed": "ASUM3~",
      "pins": [
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "8B.11",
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
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SUM0",
      "active": "high",
      "pins": [
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "12B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SUM1",
      "active": "high",
      "pins": [
        {
          "at": "8A.4",
          "confidence": "inferred"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SUM2",
      "active": "high",
      "pins": [
        {
          "at": "8A.8",
          "confidence": "inferred"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SUM3",
      "active": "high",
      "pins": [
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "12B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPLD",
      "active": "low",
      "printed": "CPLD~",
      "pins": [
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "CPKL",
      "active": "low",
      "printed": "CPKL~",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPCRY4",
      "active": "high",
      "pins": [
        {
          "at": "12B.15",
          "confidence": "inferred"
        },
        {
          "at": "P.64",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPCRY0",
      "active": "high",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "12B.7",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AEN",
      "active": "low",
      "printed": "AEN~",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "5A.1",
          "confidence": "read"
        },
        {
          "at": "5A.15",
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
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "3A.2",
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
          "at": "5A.5",
          "confidence": "read"
        },
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "3A.3",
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
          "at": "5A.11",
          "confidence": "read"
        },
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
      "name": "IB3",
      "active": "low",
      "printed": "IB3~",
      "pins": [
        {
          "at": "5A.13",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "3A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_4",
      "active": "none",
      "pins": [
        {
          "at": "3A.4",
          "confidence": "read"
        },
        {
          "at": "3A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HKL",
      "active": "low",
      "printed": "HKL~",
      "pins": [
        {
          "at": "P.90",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_1",
      "active": "none",
      "pins": [
        {
          "at": "3A.1",
          "confidence": "read"
        },
        {
          "at": "1A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_14",
      "active": "none",
      "pins": [
        {
          "at": "3A.14",
          "confidence": "read"
        },
        {
          "at": "1A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_11",
      "active": "none",
      "pins": [
        {
          "at": "3A.11",
          "confidence": "read"
        },
        {
          "at": "1A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HH3",
      "active": "high",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "1A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HX",
      "active": "high",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "1A.3",
          "confidence": "read"
        },
        {
          "at": "1A.6",
          "confidence": "read"
        },
        {
          "at": "1A.13",
          "confidence": "read"
        },
        {
          "at": "1A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HSEL",
      "active": "low",
      "printed": "HSEL~",
      "pins": [
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "1A.1",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1002",
    "partNumber": "322001",
    "title": "Registers",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Register block. Holds four bits for each of the 9 registers for all the 16 levels. Using nine RAM chips as the register storage, 16 x 4 bits x 9 pieces (total 72 bytes or 9 registers of 4 bits each on 16 levels). Using two of the famous and versatile ALU chip SN74181. Using four of the SN74150 as register selector.",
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
        "name": "SN74150",
        "description": "Data selector x 4 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74150.pdf"
      },
      {
        "name": "SN74181",
        "description": "ALU x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74181.pdf"
      },
      {
        "name": "DM8599",
        "description": "RAM x 9 pieces",
        "url": "http://sintran.com/library/libother/extern/DM8599.pdf"
      },
      {
        "name": "SN74189",
        "description": "RAM x 9 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74189.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      }
    }
  },
  "pcb": {
    "template": "nord10-card",
    "rows": [
      {
        "name": "A",
        "fromMm": 12,
        "toMm": 46
      },
      {
        "name": "B",
        "fromMm": 34,
        "toMm": 58
      },
      {
        "name": "C",
        "fromMm": 57,
        "toMm": 84
      },
      {
        "name": "D",
        "fromMm": 83,
        "toMm": 109
      },
      {
        "name": "E",
        "fromMm": 109,
        "toMm": 138
      }
    ],
    "rowsSource": {
      "kind": "inferred",
      "document": "component-side photo 322001-component-side-I-old.jpg",
      "place": "chip bodies measured in mm from the board edges",
      "confidence": "inferred"
    },
    "note": "Rows measured 2026-12-07 from the chip bodies on the old component-side photo (board 156 x 149 mm, fingers included, about 18.4 pixels per mm): tops and bottoms near 17-45 (row A; the 74157 at 1A sits lower than the 7475 at 3A), 37-56, 60-82, 86-108 and 112-133 mm. The rows overlap on purpose: they are used to cut the photo for the box review, and a chip that stands lower than its row-mates must still be inside its own row. Letters matched by the codes read on the drawing: 3A 7475 and 1A 74157 in the top row, 12B 74161, 1D 74157, 17E 74151 in the bottom row."
  },
  "sources": [
    {
      "file": "1002-registers-files/sources/2A02-p5.png",
      "title": "2A02 REGISTERS (book page 5)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 5,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "1002-registers-files/photos/322001-component-side-I-old.jpg",
      "side": "component",
      "version": "I",
      "variant": "old",
      "caption": "Component side, PCB version I, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read",
        "quote": "picture nd-322001-1.jpg on the board's page"
      },
      "chips": [
        {
          "x": 1115,
          "y": 325,
          "width": 130,
          "height": 370,
          "code": "8A",
          "cells": "7-8A",
          "print": "SN7404N F7744",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1115,
          "y": 735,
          "width": 130,
          "height": 360,
          "code": "8B",
          "cells": "7-8B",
          "print": "SN74157N 7801 UK",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1115,
          "y": 1180,
          "width": 125,
          "height": 400,
          "code": "8C",
          "cells": "7-8C",
          "print": "DM8599N DM74189N /749",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 693,
          "y": 368,
          "width": 124,
          "height": 423,
          "code": "5A",
          "cells": "5A",
          "state": "accepted",
          "comment": "NS chip, print too faint to read - Claude, 2026-12-23"
        },
        {
          "x": 550,
          "y": 795,
          "width": 265,
          "height": 595,
          "code": "4B",
          "cells": "4-5B-C",
          "print": "SN74150N 7718",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 550,
          "y": 1455,
          "width": 265,
          "height": 595,
          "code": "4D",
          "cells": "4-5C-D",
          "print": "SN74150N 7718",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2389,
          "y": 377,
          "width": 145,
          "height": 382,
          "code": "17A",
          "cells": "17A",
          "print": "SN7404N F7744",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2102,
          "y": 803,
          "width": 255,
          "height": 597,
          "code": "15B",
          "cells": "15-16B-C",
          "print": "SN74150N 7718",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 400,
          "y": 379,
          "width": 156,
          "height": 379,
          "code": "3A",
          "cells": "3A",
          "print": "SN7475N 7747",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 104,
          "y": 519,
          "width": 179,
          "height": 394,
          "code": "1A",
          "cells": "1A-B",
          "print": "SN74157N 7801 UK",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2575,
          "y": 545,
          "width": 130,
          "height": 360,
          "code": "19A",
          "cells": "19A-B",
          "print": "SN74157N 7801 UK",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2525,
          "y": 990,
          "width": 280,
          "height": 600,
          "code": "19C",
          "cells": "18-19B-C",
          "print": "SN74181N 7801",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1394,
          "y": 736,
          "width": 124,
          "height": 359,
          "code": "10B",
          "cells": "10B",
          "print": "SN74161N 7745 UK",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1680,
          "y": 740,
          "width": 120,
          "height": 355,
          "code": "12B",
          "cells": "11-12B",
          "print": "SN74161N 7749 UK",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1680,
          "y": 1185,
          "width": 120,
          "height": 395,
          "code": "12C",
          "cells": "11-12C",
          "print": "DM8599N DM74189N /749",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 105,
          "y": 980,
          "width": 285,
          "height": 600,
          "code": "1C",
          "cells": "1-2B-C",
          "print": "SN74181N 7801",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 100,
          "y": 1665,
          "width": 145,
          "height": 370,
          "code": "1D",
          "cells": "1D",
          "print": "SN74157N 7801 UK",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1400,
          "y": 1180,
          "width": 120,
          "height": 400,
          "code": "10C",
          "cells": "10C",
          "print": "DM8599N DM74189N /749",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2100,
          "y": 1465,
          "width": 260,
          "height": 595,
          "code": "15D",
          "cells": "15-16C-D",
          "print": "74150PC F 7635",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1119,
          "y": 1644,
          "width": 118,
          "height": 406,
          "code": "8D",
          "cells": "8D",
          "print": "DM8599N DM74189N /749",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1397,
          "y": 1644,
          "width": 127,
          "height": 406,
          "code": "10D",
          "cells": "10D",
          "print": "DM8599N DM74189N /749",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1678,
          "y": 1650,
          "width": 120,
          "height": 400,
          "code": "12D",
          "cells": "12D",
          "print": "DM8599N DM74189N /749",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2099,
          "y": 2128,
          "width": 118,
          "height": 382,
          "code": "15E",
          "cells": "15E",
          "print": "SN74151AN 7450",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 397,
          "y": 2137,
          "width": 162,
          "height": 379,
          "code": "3E",
          "cells": "3E",
          "print": "SN74151AN 7450",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1661,
          "y": 2102,
          "width": 147,
          "height": 426,
          "code": "12E",
          "cells": "12E",
          "print": "DM8599N DM74189N /749",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1104,
          "y": 2105,
          "width": 139,
          "height": 426,
          "code": "8E",
          "cells": "8E",
          "print": "DM8599N DM74189N /749",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1389,
          "y": 2108,
          "width": 139,
          "height": 423,
          "code": "10E",
          "cells": "10E",
          "print": "DM8599N DM74189N /749",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2378,
          "y": 2140,
          "width": 120,
          "height": 365,
          "code": "17E",
          "cells": "17E",
          "print": "SN74151AN 7450",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 690,
          "y": 2125,
          "width": 118,
          "height": 382,
          "code": "5E",
          "cells": "5E",
          "print": "SN74151AN 7450",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1002-registers-files/photos/322001-solder-side-I-old.jpg",
      "side": "solder",
      "version": "I",
      "variant": "old",
      "caption": "Solder side, PCB version I, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read",
        "quote": "picture nd-322001-2.jpg on the board's page"
      }
    },
    {
      "file": "1002-registers-files/photos/322001-component-side-I-new.jpg",
      "side": "component",
      "version": "I",
      "variant": "new",
      "caption": "Component side, PCB version I, new",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read",
        "quote": "picture nd-322001-3.jpg on the board's page"
      },
      "corners": [
        {
          "x": 57,
          "y": 52
        },
        {
          "x": 2073,
          "y": 68
        },
        {
          "x": 2062,
          "y": 1984
        },
        {
          "x": 58,
          "y": 1968
        }
      ],
      "chips": [
        {
          "x": 805,
          "y": 238,
          "width": 130,
          "height": 262,
          "code": "8A",
          "cells": "8A",
          "print": "SN7404N G7827",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box tightened to the chip by Claude, 2026-12-14"
        },
        {
          "x": 800,
          "y": 532,
          "width": 134,
          "height": 259,
          "code": "8B",
          "cells": "8B",
          "print": "F 74157PC 7827 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 800,
          "y": 838,
          "width": 134,
          "height": 285,
          "code": "8C",
          "cells": "8C",
          "print": "DM8599N DM74189N /750",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 800,
          "y": 1157,
          "width": 134,
          "height": 293,
          "code": "8D",
          "cells": "8D",
          "print": "DM8599N DM74189N /750",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 529,
          "y": 270,
          "width": 100,
          "height": 300,
          "code": "5A",
          "cells": "5A",
          "print": "DS8831N 7833",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 410,
          "y": 570,
          "width": 227,
          "height": 446,
          "code": "4B",
          "cells": "4-5B-C",
          "print": "SN74150N M7806",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 410,
          "y": 1017,
          "width": 227,
          "height": 449,
          "code": "4D",
          "cells": "4-5C-D",
          "print": "SN74150N M7806",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 527,
          "y": 1506,
          "width": 102,
          "height": 255,
          "code": "5E",
          "cells": "5E",
          "print": "SN74151AN F 7718",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1706,
          "y": 280,
          "width": 97,
          "height": 272,
          "code": "17A",
          "cells": "17A",
          "print": "SN7404N G 7827",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1513,
          "y": 576,
          "width": 189,
          "height": 436,
          "code": "15B",
          "cells": "15-16B-C",
          "print": "SN74150N M7806",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 323,
          "y": 285,
          "width": 119,
          "height": 278,
          "code": "3A",
          "cells": "3A",
          "print": "SN7475N UK 7827",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 129,
          "y": 383,
          "width": 114,
          "height": 270,
          "code": "1A",
          "cells": "1A-B",
          "print": "F 74157PC 7818 PHILIPPINES",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1891,
          "y": 393,
          "width": 117,
          "height": 272,
          "code": "19A",
          "cells": "19A-B",
          "print": "F 74157PC 7827 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1000,
          "y": 525,
          "width": 129,
          "height": 268,
          "code": "10B",
          "cells": "10B",
          "print": "SN74161N UK 7827",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1000,
          "y": 834,
          "width": 129,
          "height": 289,
          "code": "10C",
          "cells": "10C",
          "print": "DM8599N DM74189N /730",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1000,
          "y": 1166,
          "width": 129,
          "height": 285,
          "code": "10D",
          "cells": "10D",
          "print": "DM8599N DM74189N /749",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1193,
          "y": 525,
          "width": 125,
          "height": 270,
          "code": "12B",
          "cells": "11-12B",
          "print": "SN74161N UK 7827",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1193,
          "y": 823,
          "width": 125,
          "height": 304,
          "code": "12C",
          "cells": "12C",
          "print": "DM8599N DM74189N /730",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1193,
          "y": 1149,
          "width": 125,
          "height": 302,
          "code": "12D",
          "cells": "12D",
          "print": "DM8599N DM74189N /749",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 121,
          "y": 691,
          "width": 229,
          "height": 440,
          "code": "2C",
          "cells": "1-2B-C",
          "print": "SN74181N 7836",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 131,
          "y": 1174,
          "width": 108,
          "height": 268,
          "code": "1D",
          "cells": "1D",
          "print": "F 74157PC 7827 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1793,
          "y": 712,
          "width": 214,
          "height": 414,
          "code": "18C",
          "cells": "18-19B-C",
          "print": "SN74181N M7736",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1502,
          "y": 1036,
          "width": 206,
          "height": 427,
          "code": "15D",
          "cells": "15-16C-D",
          "print": "SN74150N M7806",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 310,
          "y": 1502,
          "width": 129,
          "height": 259,
          "code": "3E",
          "cells": "3E",
          "print": "SN74151AN F 7718",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 806,
          "y": 1487,
          "width": 125,
          "height": 295,
          "code": "8E",
          "cells": "8E",
          "print": "DM8599N DM74189N /729",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1002,
          "y": 1489,
          "width": 121,
          "height": 287,
          "code": "10E",
          "cells": "10E",
          "print": "DM8599N DM74189N /750",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1198,
          "y": 1491,
          "width": 121,
          "height": 287,
          "code": "12E",
          "cells": "12E",
          "print": "DM8599N DM74189N /730",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1504,
          "y": 1510,
          "width": 100,
          "height": 257,
          "code": "15E",
          "cells": "15E",
          "print": "SN74151AN F 7718",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 1696,
          "y": 1513,
          "width": 106,
          "height": 257,
          "code": "17E",
          "cells": "17E",
          "print": "SN74151AN F 7718",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        }
      ]
    },
    {
      "file": "1002-registers-files/photos/322001-solder-side-I-new.jpg",
      "side": "solder",
      "version": "I",
      "variant": "new",
      "caption": "Solder side, PCB version I, new",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read",
        "quote": "picture nd-322001-4.jpg on the board's page"
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "REGISTERS",
      "source": 1,
      "sheetNumber": "2A02"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1346,
      "y": 2029,
      "width": 118,
      "height": 267,
      "kind": "chip",
      "ref": "15E",
      "by": "tool",
      "score": 0.379
    },
    {
      "source": 1,
      "x": 503,
      "y": 800,
      "width": 149,
      "height": 240,
      "kind": "chip",
      "ref": "12D",
      "by": "tool",
      "score": 0.34
    },
    {
      "source": 1,
      "x": 3048,
      "y": 250,
      "width": 148,
      "height": 243,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 2928,
      "y": 1377,
      "width": 87,
      "height": 354,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.815
    },
    {
      "source": 1,
      "x": 1649,
      "y": 1344,
      "width": 87,
      "height": 356,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.632
    },
    {
      "source": 1,
      "x": 990,
      "y": 2026,
      "width": 120,
      "height": 266,
      "kind": "chip",
      "ref": "17E",
      "by": "tool",
      "score": 0.416
    },
    {
      "source": 1,
      "x": 2560,
      "y": 1914,
      "width": 88,
      "height": 355,
      "kind": "chip",
      "ref": "1A",
      "by": "tool",
      "score": 0.47
    },
    {
      "source": 1,
      "x": 2269,
      "y": 1345,
      "width": 85,
      "height": 357,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.792
    },
    {
      "source": 1,
      "x": 2289,
      "y": 1914,
      "width": 85,
      "height": 350,
      "kind": "chip",
      "ref": "3A",
      "by": "tool",
      "score": 0.804
    },
    {
      "source": 1,
      "x": 284,
      "y": 2021,
      "width": 119,
      "height": 266,
      "kind": "chip",
      "ref": "5E",
      "by": "tool",
      "score": 0.431
    },
    {
      "source": 1,
      "x": 323,
      "y": 1249,
      "width": 90,
      "height": 356,
      "kind": "chip",
      "ref": "19A",
      "by": "tool",
      "score": 0.771
    },
    {
      "source": 1,
      "x": 1844,
      "y": 1969,
      "width": 87,
      "height": 325,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.356
    },
    {
      "source": 1,
      "x": 1297,
      "y": 1282,
      "width": 85,
      "height": 355,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0.842
    },
    {
      "source": 1,
      "x": 638,
      "y": 2023,
      "width": 118,
      "height": 267,
      "kind": "chip",
      "ref": "3E",
      "by": "tool",
      "score": 0.475
    },
    {
      "source": 1,
      "x": 2559,
      "y": 1440,
      "width": 44,
      "height": 50,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.67
    },
    {
      "source": 1,
      "x": 268,
      "y": 560,
      "width": 37,
      "height": 53,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.704
    },
    {
      "source": 1,
      "x": 267,
      "y": 653,
      "width": 38,
      "height": 49,
      "kind": "gate",
      "ref": "8A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.779
    },
    {
      "source": 1,
      "x": 2563,
      "y": 1703,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "ref": "8A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.633
    },
    {
      "source": 1,
      "x": 2563,
      "y": 1322,
      "width": 37,
      "height": 47,
      "kind": "gate",
      "ref": "8A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.732
    },
    {
      "source": 1,
      "x": 2562,
      "y": 1589,
      "width": 39,
      "height": 43,
      "kind": "gate",
      "ref": "8A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.744
    },
    {
      "source": 1,
      "x": 266,
      "y": 828,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "ref": "17A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.68
    },
    {
      "source": 1,
      "x": 236,
      "y": 741,
      "width": 36,
      "height": 52,
      "kind": "gate",
      "ref": "17A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.648
    },
    {
      "source": 1,
      "x": 2226,
      "y": 2273,
      "width": 38,
      "height": 44,
      "kind": "gate",
      "ref": "17A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.709
    },
    {
      "source": 1,
      "x": 387,
      "y": 228,
      "width": 146,
      "height": 237,
      "kind": "chip",
      "ref": "10D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 833,
      "y": 228,
      "width": 147,
      "height": 240,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1277,
      "y": 233,
      "width": 150,
      "height": 242,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1723,
      "y": 237,
      "width": 146,
      "height": 241,
      "kind": "chip",
      "ref": "10E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2167,
      "y": 240,
      "width": 144,
      "height": 242,
      "kind": "chip",
      "ref": "8E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2608,
      "y": 245,
      "width": 144,
      "height": 245,
      "kind": "chip",
      "ref": "12E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1007,
      "y": 802,
      "width": 149,
      "height": 240,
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
        "pdfPage": 5,
        "sheetNumber": "2A02",
        "revision": "1002",
        "title": "REGISTERS",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001-1.jpg",
        "catalogueFile": "322001/322001-Component Side - PCB Version I old.jpg",
        "side": "component",
        "version": "I",
        "variant": "old",
        "caption": "Component side, PCB version I, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001-2.jpg",
        "catalogueFile": "322001/322001-Solder Side - PCB Version I old.jpg",
        "side": "solder",
        "version": "I",
        "variant": "old",
        "caption": "Solder side, PCB version I, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001-3.jpg",
        "catalogueFile": "322001/322001-Component Side - PCB Version I new.jpg",
        "side": "component",
        "version": "I",
        "variant": "new",
        "caption": "Component side, PCB version I, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001-4.jpg",
        "catalogueFile": "322001/322001-Solder Side - PCB Version I new.jpg",
        "side": "solder",
        "version": "I",
        "variant": "new",
        "caption": "Solder side, PCB version I, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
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
      "x": 3223,
      "y": 703,
      "width": 145,
      "height": 505,
      "kind": "chip",
      "code": "15-16BC",
      "type": "74150",
      "readBy": "a person, 2026-12-23",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 15-16 over BC: one 24-pin chip over two positions",
      "found": {
        "x": 3236,
        "y": 613,
        "width": 149,
        "height": 569
      }
    },
    {
      "source": 1,
      "x": 627,
      "y": 1279,
      "width": 120,
      "height": 535,
      "kind": "chip",
      "code": "18-19BC",
      "type": "74181",
      "readBy": "a person, 2026-12-23",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 18-19 over BC: one 24-pin chip over two positions",
      "found": {
        "x": 611,
        "y": 1220,
        "width": 151,
        "height": 476
      }
    },
    {
      "source": 1,
      "x": 2281,
      "y": 695,
      "width": 147,
      "height": 507,
      "kind": "chip",
      "code": "4-5BC",
      "type": "74150",
      "readBy": "a person, 2026-12-23",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 4-5 over BC: one 24-pin chip over two positions",
      "found": {
        "x": 2274,
        "y": 679,
        "width": 145,
        "height": 486
      }
    },
    {
      "source": 1,
      "x": 2750,
      "y": 698,
      "width": 146,
      "height": 507,
      "kind": "chip",
      "code": "15-16CD",
      "type": "74150",
      "readBy": "a person, 2026-12-23",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 15-16 over CD: one 24-pin chip over two positions",
      "found": {
        "x": 2756,
        "y": 679,
        "width": 141,
        "height": 486
      }
    },
    {
      "source": 1,
      "x": 1806,
      "y": 690,
      "width": 150,
      "height": 510,
      "kind": "chip",
      "code": "4-5CD",
      "type": "74150",
      "readBy": "a person, 2026-12-23",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 4-5 over CD: one 24-pin chip over two positions",
      "found": {
        "x": 1815,
        "y": 701,
        "width": 133,
        "height": 418
      }
    },
    {
      "source": 1,
      "x": 1346,
      "y": 2029,
      "width": 118,
      "height": 267,
      "kind": "chip",
      "code": "15E",
      "type": "74151",
      "readBy": "a person, 2026-12-23",
      "score": 0.379,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1348,
        "y": 1904,
        "width": 116,
        "height": 412
      }
    },
    {
      "source": 1,
      "x": 965,
      "y": 1280,
      "width": 123,
      "height": 534,
      "kind": "chip",
      "code": "1-2BC",
      "type": "74181",
      "readBy": "a person, 2026-12-23",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 1-2 over BC: one 24-pin chip over two positions",
      "found": {
        "x": 959,
        "y": 1265,
        "width": 119,
        "height": 394
      }
    },
    {
      "source": 1,
      "x": 503,
      "y": 800,
      "width": 149,
      "height": 240,
      "kind": "chip",
      "code": "12D",
      "type": "8599",
      "readBy": "a person, 2026-12-23",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM8599",
      "found": {
        "x": 502,
        "y": 807,
        "width": 135,
        "height": 309
      }
    },
    {
      "source": 1,
      "x": 3048,
      "y": 250,
      "width": 148,
      "height": 243,
      "kind": "chip",
      "code": "10C",
      "type": "8599",
      "readBy": "a person, 2026-12-23",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM8599; a side note says 9 pk 7489 changed to DM8599 25.9.75",
      "found": {
        "x": 3054,
        "y": 241,
        "width": 129,
        "height": 323
      }
    },
    {
      "source": 1,
      "x": 2928,
      "y": 1377,
      "width": 87,
      "height": 354,
      "kind": "chip",
      "code": "12B",
      "type": "74161",
      "score": 0.815,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2927,
        "y": 1309,
        "width": 86,
        "height": 482
      }
    },
    {
      "source": 1,
      "x": 1649,
      "y": 1344,
      "width": 87,
      "height": 356,
      "kind": "chip",
      "code": "10B",
      "type": "74161",
      "readBy": "a person, 2026-12-23",
      "score": 0.632,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1648,
        "y": 1278,
        "width": 85,
        "height": 479
      }
    },
    {
      "source": 1,
      "x": 990,
      "y": 2026,
      "width": 120,
      "height": 266,
      "kind": "chip",
      "code": "17E",
      "type": "74151",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 995,
        "y": 1934,
        "width": 110,
        "height": 353
      }
    },
    {
      "source": 1,
      "x": 2560,
      "y": 1914,
      "width": 88,
      "height": 355,
      "kind": "chip",
      "code": "1A",
      "type": "74157",
      "score": 0.47,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2559,
        "y": 1870,
        "width": 86,
        "height": 449
      }
    },
    {
      "source": 1,
      "x": 2269,
      "y": 1345,
      "width": 85,
      "height": 357,
      "kind": "chip",
      "code": "8B",
      "type": "74157",
      "readBy": "a person, 2026-12-23",
      "score": 0.792,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2270,
        "y": 1284,
        "width": 80,
        "height": 469
      }
    },
    {
      "source": 1,
      "x": 2289,
      "y": 1914,
      "width": 85,
      "height": 350,
      "kind": "chip",
      "code": "3A",
      "type": "7475",
      "score": 0.804,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2286,
        "y": 1904,
        "width": 96,
        "height": 380
      }
    },
    {
      "source": 1,
      "x": 284,
      "y": 2021,
      "width": 119,
      "height": 266,
      "kind": "chip",
      "code": "5E",
      "type": "74151",
      "readBy": "a person, 2026-12-23",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 284,
        "y": 1945,
        "width": 116,
        "height": 314
      }
    },
    {
      "source": 1,
      "x": 323,
      "y": 1249,
      "width": 90,
      "height": 356,
      "kind": "chip",
      "code": "19A",
      "type": "74157",
      "readBy": "a person, 2026-12-23",
      "score": 0.771,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 327,
        "y": 1232,
        "width": 86,
        "height": 389
      }
    },
    {
      "source": 1,
      "x": 1844,
      "y": 1969,
      "width": 87,
      "height": 325,
      "kind": "chip",
      "code": "5A",
      "type": "8831",
      "readBy": "a person, 2026-12-23",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1843,
        "y": 1913,
        "width": 94,
        "height": 355
      }
    },
    {
      "source": 1,
      "x": 1297,
      "y": 1282,
      "width": 85,
      "height": 355,
      "kind": "chip",
      "code": "1D",
      "type": "74157",
      "score": 0.842,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1297,
        "y": 1260,
        "width": 81,
        "height": 396
      }
    },
    {
      "source": 1,
      "x": 638,
      "y": 2023,
      "width": 118,
      "height": 267,
      "kind": "chip",
      "code": "3E",
      "type": "74151",
      "readBy": "a person, 2026-12-23",
      "score": 0.475,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 643,
        "y": 1987,
        "width": 102,
        "height": 286
      }
    },
    {
      "source": 1,
      "x": 2559,
      "y": 1440,
      "width": 44,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-23",
      "score": 0.67,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 266,
      "y": 828,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "type": "7404",
      "readBy": "a person, 2026-12-23",
      "score": 0.68,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 268,
      "y": 560,
      "width": 37,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-23",
      "score": 0.704,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 532,
      "y": 1827,
      "width": 36,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "score": 0.617,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter at BRXAD (pin 93) into pin 3 of the 74181 18-19BC; no position code, no pin numbers and no type are written at it: left open"
    },
    {
      "source": 1,
      "x": 236,
      "y": 741,
      "width": 36,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "type": "7404",
      "readBy": "a person, 2026-12-23",
      "score": 0.648,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 267,
      "y": 653,
      "width": 38,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-23",
      "score": 0.779,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2563,
      "y": 1703,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-23",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2563,
      "y": 1322,
      "width": 37,
      "height": 47,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-23",
      "score": 0.732,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2562,
      "y": 1589,
      "width": 39,
      "height": 43,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-23",
      "score": 0.744,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2226,
      "y": 2273,
      "width": 38,
      "height": 44,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "type": "7404",
      "readBy": "a person, 2026-12-23",
      "score": 0.709,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 372,
      "y": 238,
      "width": 13,
      "height": 22,
      "kind": "pin",
      "code": "10D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 983,
      "y": 237,
      "width": 31,
      "height": 27,
      "kind": "pin",
      "code": "12C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 540,
      "y": 240,
      "width": 11,
      "height": 18,
      "kind": "pin",
      "code": "10D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5"
    },
    {
      "source": 1,
      "x": 1261,
      "y": 245,
      "width": 10,
      "height": 17,
      "kind": "pin",
      "code": "8D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 1431,
      "y": 240,
      "width": 31,
      "height": 28,
      "kind": "pin",
      "code": "8D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 1708,
      "y": 249,
      "width": 11,
      "height": 17,
      "kind": "pin",
      "code": "10E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 1873,
      "y": 242,
      "width": 32,
      "height": 30,
      "kind": "pin",
      "code": "10E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 2150,
      "y": 255,
      "width": 10,
      "height": 16,
      "kind": "pin",
      "code": "8E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 2317,
      "y": 249,
      "width": 33,
      "height": 27,
      "kind": "pin",
      "code": "8E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 2592,
      "y": 257,
      "width": 11,
      "height": 18,
      "kind": "pin",
      "code": "12E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 2757,
      "y": 248,
      "width": 33,
      "height": 28,
      "kind": "pin",
      "code": "12E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 3033,
      "y": 262,
      "width": 10,
      "height": 17,
      "kind": "pin",
      "code": "10C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 3197,
      "y": 257,
      "width": 34,
      "height": 28,
      "kind": "pin",
      "code": "10C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 372,
      "y": 299,
      "width": 12,
      "height": 16,
      "kind": "pin",
      "code": "10D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 536,
      "y": 299,
      "width": 10,
      "height": 16,
      "kind": "pin",
      "code": "10D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 815,
      "y": 302,
      "width": 14,
      "height": 17,
      "kind": "pin",
      "code": "12C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 982,
      "y": 298,
      "width": 34,
      "height": 25,
      "kind": "pin",
      "code": "12C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 1260,
      "y": 304,
      "width": 13,
      "height": 19,
      "kind": "pin",
      "code": "8D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 1432,
      "y": 306,
      "width": 11,
      "height": 17,
      "kind": "pin",
      "code": "8D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 1705,
      "y": 310,
      "width": 13,
      "height": 17,
      "kind": "pin",
      "code": "10E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 1869,
      "y": 305,
      "width": 41,
      "height": 28,
      "kind": "pin",
      "code": "10E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 2148,
      "y": 314,
      "width": 12,
      "height": 17,
      "kind": "pin",
      "code": "8E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 2316,
      "y": 315,
      "width": 10,
      "height": 17,
      "kind": "pin",
      "code": "8E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 2591,
      "y": 318,
      "width": 13,
      "height": 18,
      "kind": "pin",
      "code": "12E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 2755,
      "y": 313,
      "width": 35,
      "height": 27,
      "kind": "pin",
      "code": "12E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 3196,
      "y": 315,
      "width": 41,
      "height": 30,
      "kind": "pin",
      "code": "10C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 365,
      "y": 358,
      "width": 19,
      "height": 18,
      "kind": "pin",
      "code": "10D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 537,
      "y": 358,
      "width": 10,
      "height": 16,
      "kind": "pin",
      "code": "10D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 3031,
      "y": 323,
      "width": 12,
      "height": 18,
      "kind": "pin",
      "code": "10C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 808,
      "y": 361,
      "width": 21,
      "height": 18,
      "kind": "pin",
      "code": "12C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 980,
      "y": 361,
      "width": 11,
      "height": 18,
      "kind": "pin",
      "code": "12C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9"
    },
    {
      "source": 1,
      "x": 1254,
      "y": 362,
      "width": 23,
      "height": 18,
      "kind": "pin",
      "code": "8D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 1430,
      "y": 364,
      "width": 9,
      "height": 18,
      "kind": "pin",
      "code": "8D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9"
    },
    {
      "source": 1,
      "x": 1699,
      "y": 368,
      "width": 21,
      "height": 18,
      "kind": "pin",
      "code": "10E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 1873,
      "y": 371,
      "width": 9,
      "height": 16,
      "kind": "pin",
      "code": "10E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9"
    },
    {
      "source": 1,
      "x": 2142,
      "y": 371,
      "width": 21,
      "height": 21,
      "kind": "pin",
      "code": "8E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 2316,
      "y": 374,
      "width": 12,
      "height": 18,
      "kind": "pin",
      "code": "8E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 2581,
      "y": 377,
      "width": 24,
      "height": 19,
      "kind": "pin",
      "code": "12E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 2754,
      "y": 372,
      "width": 34,
      "height": 27,
      "kind": "pin",
      "code": "12E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 3024,
      "y": 382,
      "width": 23,
      "height": 17,
      "kind": "pin",
      "code": "10C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 3198,
      "y": 382,
      "width": 32,
      "height": 22,
      "kind": "pin",
      "code": "10C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 361,
      "y": 418,
      "width": 18,
      "height": 18,
      "kind": "pin",
      "code": "10D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 536,
      "y": 413,
      "width": 37,
      "height": 26,
      "kind": "pin",
      "code": "10D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 806,
      "y": 421,
      "width": 22,
      "height": 18,
      "kind": "pin",
      "code": "12C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 979,
      "y": 422,
      "width": 14,
      "height": 17,
      "kind": "pin",
      "code": "12C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11"
    },
    {
      "source": 1,
      "x": 1255,
      "y": 421,
      "width": 21,
      "height": 23,
      "kind": "pin",
      "code": "8D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 1430,
      "y": 418,
      "width": 33,
      "height": 26,
      "kind": "pin",
      "code": "8D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 1702,
      "y": 428,
      "width": 17,
      "height": 18,
      "kind": "pin",
      "code": "10E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 1873,
      "y": 423,
      "width": 34,
      "height": 29,
      "kind": "pin",
      "code": "10E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 2144,
      "y": 431,
      "width": 19,
      "height": 22,
      "kind": "pin",
      "code": "8E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 2316,
      "y": 434,
      "width": 29,
      "height": 21,
      "kind": "pin",
      "code": "8E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 2584,
      "y": 435,
      "width": 19,
      "height": 21,
      "kind": "pin",
      "code": "12E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 2758,
      "y": 433,
      "width": 31,
      "height": 26,
      "kind": "pin",
      "code": "12E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 411,
      "y": 463,
      "width": 22,
      "height": 29,
      "kind": "pin",
      "code": "10D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 474,
      "y": 463,
      "width": 17,
      "height": 23,
      "kind": "pin",
      "code": "10D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 853,
      "y": 464,
      "width": 19,
      "height": 28,
      "kind": "pin",
      "code": "12C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 1302,
      "y": 467,
      "width": 18,
      "height": 30,
      "kind": "pin",
      "code": "8D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 1743,
      "y": 479,
      "width": 15,
      "height": 22,
      "kind": "pin",
      "code": "10E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 1808,
      "y": 479,
      "width": 18,
      "height": 20,
      "kind": "pin",
      "code": "10E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 3028,
      "y": 440,
      "width": 18,
      "height": 20,
      "kind": "pin",
      "code": "10C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 3201,
      "y": 441,
      "width": 32,
      "height": 24,
      "kind": "pin",
      "code": "10C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 405,
      "y": 513,
      "width": 32,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "45"
    },
    {
      "source": 1,
      "x": 846,
      "y": 514,
      "width": 38,
      "height": 26,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "60"
    },
    {
      "source": 1,
      "x": 1297,
      "y": 517,
      "width": 35,
      "height": 28,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "38"
    },
    {
      "source": 1,
      "x": 2630,
      "y": 485,
      "width": 18,
      "height": 27,
      "kind": "pin",
      "code": "12E",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 3075,
      "y": 496,
      "width": 16,
      "height": 20,
      "kind": "pin",
      "code": "10C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 3136,
      "y": 495,
      "width": 12,
      "height": 22,
      "kind": "pin",
      "code": "10C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 1738,
      "y": 525,
      "width": 33,
      "height": 26,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "47"
    },
    {
      "source": 1,
      "x": 2180,
      "y": 527,
      "width": 35,
      "height": 30,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "39"
    },
    {
      "source": 1,
      "x": 2623,
      "y": 536,
      "width": 28,
      "height": 26,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "61"
    },
    {
      "source": 1,
      "x": 3065,
      "y": 542,
      "width": 32,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "45"
    },
    {
      "source": 1,
      "x": 197,
      "y": 574,
      "width": 33,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "36"
    },
    {
      "source": 1,
      "x": 303,
      "y": 569,
      "width": 14,
      "height": 17,
      "kind": "pin",
      "code": "8A",
      "type": "7404?",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 1477,
      "y": 597,
      "width": 28,
      "height": 28,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "19"
    },
    {
      "source": 1,
      "x": 197,
      "y": 664,
      "width": 26,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "41"
    },
    {
      "source": 1,
      "x": 302,
      "y": 662,
      "width": 14,
      "height": 16,
      "kind": "pin",
      "code": "8A",
      "type": "7404?",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 1476,
      "y": 673,
      "width": 28,
      "height": 27,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "18"
    },
    {
      "source": 1,
      "x": 1791,
      "y": 699,
      "width": 15,
      "height": 21,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8"
    },
    {
      "source": 1,
      "x": 2265,
      "y": 704,
      "width": 13,
      "height": 19,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8"
    },
    {
      "source": 1,
      "x": 2734,
      "y": 708,
      "width": 16,
      "height": 20,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8"
    },
    {
      "source": 1,
      "x": 3209,
      "y": 712,
      "width": 11,
      "height": 18,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8"
    },
    {
      "source": 1,
      "x": 166,
      "y": 755,
      "width": 31,
      "height": 23,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "86"
    },
    {
      "source": 1,
      "x": 272,
      "y": 749,
      "width": 12,
      "height": 18,
      "kind": "pin",
      "code": "17A",
      "type": "7404?",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 1474,
      "y": 743,
      "width": 34,
      "height": 30,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "20"
    },
    {
      "source": 1,
      "x": 1793,
      "y": 729,
      "width": 16,
      "height": 22,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 2263,
      "y": 734,
      "width": 13,
      "height": 19,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 2732,
      "y": 739,
      "width": 15,
      "height": 19,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 3205,
      "y": 743,
      "width": 16,
      "height": 19,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 1790,
      "y": 788,
      "width": 15,
      "height": 19,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5"
    },
    {
      "source": 1,
      "x": 1793,
      "y": 760,
      "width": 13,
      "height": 19,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 2261,
      "y": 791,
      "width": 13,
      "height": 21,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5"
    },
    {
      "source": 1,
      "x": 2263,
      "y": 763,
      "width": 15,
      "height": 18,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 2731,
      "y": 798,
      "width": 13,
      "height": 18,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5"
    },
    {
      "source": 1,
      "x": 2732,
      "y": 767,
      "width": 15,
      "height": 19,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 3205,
      "y": 771,
      "width": 16,
      "height": 19,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 489,
      "y": 813,
      "width": 12,
      "height": 17,
      "kind": "pin",
      "code": "12D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 655,
      "y": 810,
      "width": 31,
      "height": 24,
      "kind": "pin",
      "code": "12D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 991,
      "y": 813,
      "width": 14,
      "height": 18,
      "kind": "pin",
      "code": "8C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 1158,
      "y": 810,
      "width": 34,
      "height": 24,
      "kind": "pin",
      "code": "8C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 1471,
      "y": 824,
      "width": 32,
      "height": 27,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "22"
    },
    {
      "source": 1,
      "x": 1789,
      "y": 820,
      "width": 12,
      "height": 19,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 2262,
      "y": 826,
      "width": 11,
      "height": 17,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 2732,
      "y": 828,
      "width": 13,
      "height": 18,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 2840,
      "y": 821,
      "width": 23,
      "height": 20,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "16",
      "ask": "no owner"
    },
    {
      "source": 1,
      "x": 3205,
      "y": 802,
      "width": 11,
      "height": 18,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5"
    },
    {
      "source": 1,
      "x": 3206,
      "y": 832,
      "width": 14,
      "height": 19,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 3316,
      "y": 827,
      "width": 20,
      "height": 21,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "16",
      "ask": "no owner"
    },
    {
      "source": 1,
      "x": 191,
      "y": 846,
      "width": 32,
      "height": 23,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "87"
    },
    {
      "source": 1,
      "x": 487,
      "y": 869,
      "width": 12,
      "height": 18,
      "kind": "pin",
      "code": "12D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 654,
      "y": 867,
      "width": 33,
      "height": 24,
      "kind": "pin",
      "code": "12D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 989,
      "y": 872,
      "width": 11,
      "height": 18,
      "kind": "pin",
      "code": "8C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 1159,
      "y": 870,
      "width": 32,
      "height": 23,
      "kind": "pin",
      "code": "8C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 1788,
      "y": 879,
      "width": 14,
      "height": 20,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 1789,
      "y": 851,
      "width": 16,
      "height": 20,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 2262,
      "y": 854,
      "width": 15,
      "height": 20,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 2732,
      "y": 859,
      "width": 13,
      "height": 20,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 3205,
      "y": 863,
      "width": 11,
      "height": 19,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 1791,
      "y": 908,
      "width": 13,
      "height": 20,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 1960,
      "y": 909,
      "width": 18,
      "height": 18,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 2002,
      "y": 918,
      "width": 32,
      "height": 23,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "65"
    },
    {
      "source": 1,
      "x": 2260,
      "y": 883,
      "width": 14,
      "height": 19,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 2262,
      "y": 912,
      "width": 10,
      "height": 20,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 2431,
      "y": 911,
      "width": 17,
      "height": 20,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 2729,
      "y": 887,
      "width": 18,
      "height": 20,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 2733,
      "y": 918,
      "width": 11,
      "height": 17,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 3204,
      "y": 891,
      "width": 13,
      "height": 20,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 480,
      "y": 930,
      "width": 19,
      "height": 17,
      "kind": "pin",
      "code": "12D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 654,
      "y": 925,
      "width": 33,
      "height": 26,
      "kind": "pin",
      "code": "12D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 983,
      "y": 932,
      "width": 20,
      "height": 20,
      "kind": "pin",
      "code": "8C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 1158,
      "y": 929,
      "width": 34,
      "height": 26,
      "kind": "pin",
      "code": "8C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 1679,
      "y": 944,
      "width": 33,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "68"
    },
    {
      "source": 1,
      "x": 1780,
      "y": 939,
      "width": 25,
      "height": 18,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "23"
    },
    {
      "source": 1,
      "x": 2150,
      "y": 947,
      "width": 32,
      "height": 26,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "76"
    },
    {
      "source": 1,
      "x": 2251,
      "y": 942,
      "width": 23,
      "height": 20,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "23"
    },
    {
      "source": 1,
      "x": 2472,
      "y": 921,
      "width": 27,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "73"
    },
    {
      "source": 1,
      "x": 2623,
      "y": 953,
      "width": 28,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "84",
      "ask": "no owner"
    },
    {
      "source": 1,
      "x": 2721,
      "y": 946,
      "width": 24,
      "height": 19,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "23"
    },
    {
      "source": 1,
      "x": 2900,
      "y": 920,
      "width": 22,
      "height": 18,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 2943,
      "y": 926,
      "width": 29,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "81"
    },
    {
      "source": 1,
      "x": 3095,
      "y": 956,
      "width": 30,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "92"
    },
    {
      "source": 1,
      "x": 3190,
      "y": 950,
      "width": 25,
      "height": 19,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "23"
    },
    {
      "source": 1,
      "x": 3206,
      "y": 923,
      "width": 9,
      "height": 17,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 3375,
      "y": 924,
      "width": 22,
      "height": 19,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 3413,
      "y": 929,
      "width": 39,
      "height": 27,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "89"
    },
    {
      "source": 1,
      "x": 479,
      "y": 990,
      "width": 16,
      "height": 18,
      "kind": "pin",
      "code": "12D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 665,
      "y": 982,
      "width": 20,
      "height": 20,
      "kind": "pin",
      "code": "12D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 980,
      "y": 994,
      "width": 19,
      "height": 18,
      "kind": "pin",
      "code": "8C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 1775,
      "y": 969,
      "width": 25,
      "height": 18,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "22"
    },
    {
      "source": 1,
      "x": 2250,
      "y": 973,
      "width": 25,
      "height": 19,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "22"
    },
    {
      "source": 1,
      "x": 2719,
      "y": 974,
      "width": 25,
      "height": 21,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "22"
    },
    {
      "source": 1,
      "x": 3198,
      "y": 978,
      "width": 22,
      "height": 18,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "22"
    },
    {
      "source": 1,
      "x": 1029,
      "y": 1037,
      "width": 17,
      "height": 27,
      "kind": "pin",
      "code": "8C",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 1778,
      "y": 1030,
      "width": 23,
      "height": 17,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "20"
    },
    {
      "source": 1,
      "x": 2247,
      "y": 1033,
      "width": 28,
      "height": 20,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "20"
    },
    {
      "source": 1,
      "x": 2717,
      "y": 1035,
      "width": 28,
      "height": 19,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "20"
    },
    {
      "source": 1,
      "x": 3191,
      "y": 1039,
      "width": 28,
      "height": 20,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "20"
    },
    {
      "source": 1,
      "x": 527,
      "y": 1040,
      "width": 14,
      "height": 21,
      "kind": "pin",
      "code": "12D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 592,
      "y": 1043,
      "width": 13,
      "height": 19,
      "kind": "pin",
      "code": "12D",
      "type": "DM8599",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 1782,
      "y": 1059,
      "width": 23,
      "height": 19,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "19"
    },
    {
      "source": 1,
      "x": 2252,
      "y": 1062,
      "width": 22,
      "height": 19,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "19"
    },
    {
      "source": 1,
      "x": 2720,
      "y": 1063,
      "width": 26,
      "height": 20,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "19"
    },
    {
      "source": 1,
      "x": 3197,
      "y": 1068,
      "width": 20,
      "height": 18,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "19"
    },
    {
      "source": 1,
      "x": 489,
      "y": 1086,
      "width": 33,
      "height": 26,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "62"
    },
    {
      "source": 1,
      "x": 995,
      "y": 1090,
      "width": 30,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "37"
    },
    {
      "source": 1,
      "x": 1779,
      "y": 1118,
      "width": 23,
      "height": 18,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "17"
    },
    {
      "source": 1,
      "x": 1780,
      "y": 1089,
      "width": 22,
      "height": 19,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "18"
    },
    {
      "source": 1,
      "x": 2250,
      "y": 1092,
      "width": 24,
      "height": 20,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "18"
    },
    {
      "source": 1,
      "x": 2720,
      "y": 1095,
      "width": 20,
      "height": 17,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "18"
    },
    {
      "source": 1,
      "x": 3202,
      "y": 1099,
      "width": 16,
      "height": 16,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "18"
    },
    {
      "source": 1,
      "x": 1780,
      "y": 1147,
      "width": 20,
      "height": 19,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "16"
    },
    {
      "source": 1,
      "x": 2250,
      "y": 1152,
      "width": 22,
      "height": 19,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "16"
    },
    {
      "source": 1,
      "x": 2251,
      "y": 1121,
      "width": 20,
      "height": 19,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "17"
    },
    {
      "source": 1,
      "x": 2721,
      "y": 1124,
      "width": 23,
      "height": 21,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "17"
    },
    {
      "source": 1,
      "x": 2722,
      "y": 1156,
      "width": 22,
      "height": 18,
      "kind": "pin",
      "code": "15-16CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "16"
    },
    {
      "source": 1,
      "x": 3195,
      "y": 1128,
      "width": 23,
      "height": 19,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "17"
    },
    {
      "source": 1,
      "x": 1864,
      "y": 1192,
      "width": 20,
      "height": 28,
      "kind": "pin",
      "code": "4-5CD",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9"
    },
    {
      "source": 1,
      "x": 2334,
      "y": 1198,
      "width": 18,
      "height": 25,
      "kind": "pin",
      "code": "4-5BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9"
    },
    {
      "source": 1,
      "x": 3199,
      "y": 1160,
      "width": 21,
      "height": 19,
      "kind": "pin",
      "code": "15-16BC",
      "type": "74150",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "16"
    },
    {
      "source": 1,
      "x": 257,
      "y": 1206,
      "width": 32,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "95"
    },
    {
      "source": 1,
      "x": 359,
      "y": 1228,
      "width": 16,
      "height": 21,
      "kind": "pin",
      "code": "19A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 559,
      "y": 1235,
      "width": 30,
      "height": 28,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "71"
    },
    {
      "source": 1,
      "x": 900,
      "y": 1235,
      "width": 28,
      "height": 28,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "15"
    },
    {
      "source": 1,
      "x": 1257,
      "y": 1239,
      "width": 27,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "16"
    },
    {
      "source": 1,
      "x": 308,
      "y": 1258,
      "width": 11,
      "height": 17,
      "kind": "pin",
      "code": "19A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 640,
      "y": 1255,
      "width": 20,
      "height": 23,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 697,
      "y": 1259,
      "width": 25,
      "height": 21,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8"
    },
    {
      "source": 1,
      "x": 979,
      "y": 1259,
      "width": 22,
      "height": 23,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 1038,
      "y": 1263,
      "width": 25,
      "height": 19,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8"
    },
    {
      "source": 1,
      "x": 1320,
      "y": 1261,
      "width": 22,
      "height": 23,
      "kind": "pin",
      "code": "1D",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 309,
      "y": 1289,
      "width": 11,
      "height": 19,
      "kind": "pin",
      "code": "19A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 417,
      "y": 1290,
      "width": 11,
      "height": 17,
      "kind": "pin",
      "code": "19A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "comment": "by looking at other 74157 i can say yes this is a 4. its impossible from the bad schema resolution to be sure. but learning from other what is on thet pin we now knw its 4.",
      "text": "4",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 607,
      "y": 1290,
      "width": 13,
      "height": 18,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 612,
      "y": 1319,
      "width": 10,
      "height": 17,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 749,
      "y": 1319,
      "width": 12,
      "height": 18,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9"
    },
    {
      "source": 1,
      "x": 949,
      "y": 1292,
      "width": 13,
      "height": 19,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 1275,
      "y": 1292,
      "width": 14,
      "height": 20,
      "kind": "pin",
      "code": "1D",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 2213,
      "y": 1302,
      "width": 33,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "28"
    },
    {
      "source": 1,
      "x": 309,
      "y": 1348,
      "width": 12,
      "height": 19,
      "kind": "pin",
      "code": "19A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5"
    },
    {
      "source": 1,
      "x": 950,
      "y": 1322,
      "width": 9,
      "height": 16,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 1093,
      "y": 1322,
      "width": 12,
      "height": 18,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9"
    },
    {
      "source": 1,
      "x": 1275,
      "y": 1324,
      "width": 12,
      "height": 19,
      "kind": "pin",
      "code": "1D",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 1385,
      "y": 1325,
      "width": 11,
      "height": 17,
      "kind": "pin",
      "code": "1D",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 1631,
      "y": 1356,
      "width": 12,
      "height": 18,
      "kind": "pin",
      "code": "10B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 1683,
      "y": 1320,
      "width": 14,
      "height": 21,
      "kind": "pin",
      "code": "10B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 1742,
      "y": 1356,
      "width": 17,
      "height": 18,
      "kind": "pin",
      "code": "10B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "14"
    },
    {
      "source": 1,
      "x": 2251,
      "y": 1351,
      "width": 14,
      "height": 20,
      "kind": "pin",
      "code": "8B",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 2295,
      "y": 1322,
      "width": 19,
      "height": 25,
      "kind": "pin",
      "code": "8B",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 2545,
      "y": 1328,
      "width": 13,
      "height": 20,
      "kind": "pin",
      "code": "8A",
      "type": "7404?",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5"
    },
    {
      "source": 1,
      "x": 2599,
      "y": 1329,
      "width": 12,
      "height": 18,
      "kind": "pin",
      "code": "8A",
      "type": "7404?",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 2858,
      "y": 1335,
      "width": 31,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "63"
    },
    {
      "source": 1,
      "x": 2959,
      "y": 1352,
      "width": 20,
      "height": 26,
      "kind": "pin",
      "code": "12B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1",
      "ask": "readers differ: 1? / 11?"
    },
    {
      "source": 1,
      "x": 307,
      "y": 1378,
      "width": 13,
      "height": 18,
      "kind": "pin",
      "code": "19A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 417,
      "y": 1377,
      "width": 12,
      "height": 18,
      "kind": "pin",
      "code": "19A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 600,
      "y": 1377,
      "width": 22,
      "height": 18,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "23"
    },
    {
      "source": 1,
      "x": 938,
      "y": 1381,
      "width": 23,
      "height": 18,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "23"
    },
    {
      "source": 1,
      "x": 1269,
      "y": 1384,
      "width": 12,
      "height": 18,
      "kind": "pin",
      "code": "1D",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5"
    },
    {
      "source": 1,
      "x": 1807,
      "y": 1362,
      "width": 29,
      "height": 22,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "49"
    },
    {
      "source": 1,
      "x": 2130,
      "y": 1392,
      "width": 32,
      "height": 22,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "26"
    },
    {
      "source": 1,
      "x": 2183,
      "y": 1362,
      "width": 36,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "27"
    },
    {
      "source": 1,
      "x": 2252,
      "y": 1383,
      "width": 11,
      "height": 20,
      "kind": "pin",
      "code": "8B",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 2359,
      "y": 1386,
      "width": 11,
      "height": 17,
      "kind": "pin",
      "code": "8B",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 2909,
      "y": 1385,
      "width": 10,
      "height": 18,
      "kind": "pin",
      "code": "12B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 3021,
      "y": 1386,
      "width": 16,
      "height": 20,
      "kind": "pin",
      "code": "12B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "14"
    },
    {
      "source": 1,
      "x": 300,
      "y": 1438,
      "width": 19,
      "height": 17,
      "kind": "pin",
      "code": "19A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "14",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 600,
      "y": 1410,
      "width": 26,
      "height": 19,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "22"
    },
    {
      "source": 1,
      "x": 751,
      "y": 1409,
      "width": 15,
      "height": 19,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 937,
      "y": 1411,
      "width": 24,
      "height": 20,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "22"
    },
    {
      "source": 1,
      "x": 1094,
      "y": 1410,
      "width": 16,
      "height": 17,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 1273,
      "y": 1412,
      "width": 13,
      "height": 19,
      "kind": "pin",
      "code": "1D",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 1385,
      "y": 1413,
      "width": 12,
      "height": 18,
      "kind": "pin",
      "code": "1D",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 1628,
      "y": 1415,
      "width": 11,
      "height": 16,
      "kind": "pin",
      "code": "10B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 1740,
      "y": 1415,
      "width": 19,
      "height": 20,
      "kind": "pin",
      "code": "10B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "13",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 1807,
      "y": 1415,
      "width": 38,
      "height": 31,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "48"
    },
    {
      "source": 1,
      "x": 299,
      "y": 1470,
      "width": 23,
      "height": 19,
      "kind": "pin",
      "code": "19A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "13",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 418,
      "y": 1471,
      "width": 20,
      "height": 18,
      "kind": "pin",
      "code": "19A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 600,
      "y": 1469,
      "width": 20,
      "height": 18,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "21"
    },
    {
      "source": 1,
      "x": 935,
      "y": 1472,
      "width": 24,
      "height": 19,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "21"
    },
    {
      "source": 1,
      "x": 1268,
      "y": 1473,
      "width": 20,
      "height": 18,
      "kind": "pin",
      "code": "1D",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "14"
    },
    {
      "source": 1,
      "x": 1630,
      "y": 1474,
      "width": 11,
      "height": 18,
      "kind": "pin",
      "code": "10B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5"
    },
    {
      "source": 1,
      "x": 1740,
      "y": 1476,
      "width": 21,
      "height": 19,
      "kind": "pin",
      "code": "10B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 2184,
      "y": 1449,
      "width": 27,
      "height": 23,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "35"
    },
    {
      "source": 1,
      "x": 2248,
      "y": 1445,
      "width": 15,
      "height": 19,
      "kind": "pin",
      "code": "8B",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5"
    },
    {
      "source": 1,
      "x": 2249,
      "y": 1476,
      "width": 15,
      "height": 19,
      "kind": "pin",
      "code": "8B",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 2359,
      "y": 1475,
      "width": 13,
      "height": 19,
      "kind": "pin",
      "code": "8B",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 2549,
      "y": 1446,
      "width": 11,
      "height": 19,
      "kind": "pin",
      "code": "8A",
      "type": "7404?",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 2596,
      "y": 1449,
      "width": 10,
      "height": 17,
      "kind": "pin",
      "code": "8A",
      "type": "7404?",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 2910,
      "y": 1450,
      "width": 15,
      "height": 17,
      "kind": "pin",
      "code": "12B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 3020,
      "y": 1451,
      "width": 18,
      "height": 17,
      "kind": "pin",
      "code": "12B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "13",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 598,
      "y": 1493,
      "width": 18,
      "height": 19,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "20"
    },
    {
      "source": 1,
      "x": 751,
      "y": 1498,
      "width": 14,
      "height": 17,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11"
    },
    {
      "source": 1,
      "x": 931,
      "y": 1499,
      "width": 28,
      "height": 20,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "20"
    },
    {
      "source": 1,
      "x": 1093,
      "y": 1501,
      "width": 16,
      "height": 18,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11"
    },
    {
      "source": 1,
      "x": 1265,
      "y": 1502,
      "width": 24,
      "height": 21,
      "kind": "pin",
      "code": "1D",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "comment": "the original schema seems to shoe 15 whic is a duplicate, very hard to find with ocr - must be identified logically",
      "text": "13",
      "ask": "pin 15 twice on 1D"
    },
    {
      "source": 1,
      "x": 1385,
      "y": 1504,
      "width": 19,
      "height": 18,
      "kind": "pin",
      "code": "1D",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 1807,
      "y": 1480,
      "width": 28,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "57"
    },
    {
      "source": 1,
      "x": 2125,
      "y": 1481,
      "width": 34,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "34"
    },
    {
      "source": 1,
      "x": 2909,
      "y": 1505,
      "width": 12,
      "height": 18,
      "kind": "pin",
      "code": "12B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5",
      "ask": "pin 5 twice on 12B"
    },
    {
      "source": 1,
      "x": 3021,
      "y": 1506,
      "width": 17,
      "height": 18,
      "kind": "pin",
      "code": "12B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 299,
      "y": 1556,
      "width": 21,
      "height": 18,
      "kind": "pin",
      "code": "19A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 302,
      "y": 1525,
      "width": 14,
      "height": 17,
      "kind": "pin",
      "code": "19A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11"
    },
    {
      "source": 1,
      "x": 416,
      "y": 1557,
      "width": 14,
      "height": 18,
      "kind": "pin",
      "code": "19A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9"
    },
    {
      "source": 1,
      "x": 599,
      "y": 1555,
      "width": 23,
      "height": 17,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "19"
    },
    {
      "source": 1,
      "x": 938,
      "y": 1559,
      "width": 20,
      "height": 17,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "19"
    },
    {
      "source": 1,
      "x": 1630,
      "y": 1534,
      "width": 11,
      "height": 16,
      "kind": "pin",
      "code": "10B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 1739,
      "y": 1534,
      "width": 17,
      "height": 18,
      "kind": "pin",
      "code": "10B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11"
    },
    {
      "source": 1,
      "x": 1805,
      "y": 1537,
      "width": 33,
      "height": 27,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "56"
    },
    {
      "source": 1,
      "x": 2182,
      "y": 1539,
      "width": 39,
      "height": 28,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "43"
    },
    {
      "source": 1,
      "x": 2240,
      "y": 1535,
      "width": 22,
      "height": 19,
      "kind": "pin",
      "code": "8B",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "14",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 597,
      "y": 1586,
      "width": 20,
      "height": 17,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "18"
    },
    {
      "source": 1,
      "x": 752,
      "y": 1587,
      "width": 19,
      "height": 21,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "13"
    },
    {
      "source": 1,
      "x": 939,
      "y": 1589,
      "width": 21,
      "height": 18,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "18"
    },
    {
      "source": 1,
      "x": 1092,
      "y": 1590,
      "width": 20,
      "height": 18,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "13"
    },
    {
      "source": 1,
      "x": 1266,
      "y": 1591,
      "width": 23,
      "height": 19,
      "kind": "pin",
      "code": "1D",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 1271,
      "y": 1563,
      "width": 14,
      "height": 16,
      "kind": "pin",
      "code": "1D",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11"
    },
    {
      "source": 1,
      "x": 1387,
      "y": 1592,
      "width": 14,
      "height": 17,
      "kind": "pin",
      "code": "1D",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 2125,
      "y": 1570,
      "width": 42,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "comment": "maybe 42. very unclear in the scheamtis, so we need to follow the signal",
      "text": "42",
      "ask": "no owner"
    },
    {
      "source": 1,
      "x": 2242,
      "y": 1563,
      "width": 18,
      "height": 21,
      "kind": "pin",
      "code": "8B",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "13"
    },
    {
      "source": 1,
      "x": 2359,
      "y": 1564,
      "width": 17,
      "height": 19,
      "kind": "pin",
      "code": "8B",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 2597,
      "y": 1596,
      "width": 10,
      "height": 18,
      "kind": "pin",
      "code": "8A",
      "type": "7404?",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "comment": "and on the input side of this box there is pin 9 but it doesnt seem like you have seen it",
      "text": "8",
      "ask": "readers differ: 9? / 8?"
    },
    {
      "source": 1,
      "x": 2909,
      "y": 1568,
      "width": 12,
      "height": 16,
      "kind": "pin",
      "code": "12B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 3018,
      "y": 1568,
      "width": 16,
      "height": 17,
      "kind": "pin",
      "code": "12B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11"
    },
    {
      "source": 1,
      "x": 250,
      "y": 1622,
      "width": 30,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "94"
    },
    {
      "source": 1,
      "x": 1490,
      "y": 1626,
      "width": 33,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "55"
    },
    {
      "source": 1,
      "x": 1626,
      "y": 1621,
      "width": 11,
      "height": 16,
      "kind": "pin",
      "code": "10B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9"
    },
    {
      "source": 1,
      "x": 2184,
      "y": 1627,
      "width": 27,
      "height": 26,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "51"
    },
    {
      "source": 1,
      "x": 2237,
      "y": 1622,
      "width": 19,
      "height": 20,
      "kind": "pin",
      "code": "8B",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11"
    },
    {
      "source": 1,
      "x": 594,
      "y": 1670,
      "width": 26,
      "height": 25,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5",
      "ask": "pin 5 twice on 18-19BC"
    },
    {
      "source": 1,
      "x": 605,
      "y": 1646,
      "width": 15,
      "height": 18,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "comment": "its 6 because you can see there is almost a circle, even if its not closed. the 5 on the pin below is clearer a 5. so a check for duplicate pin numbers would have helped identify that tis is a 6 automatic",
      "text": "6",
      "ask": "pin 5 twice on 18-19BC"
    },
    {
      "source": 1,
      "x": 945,
      "y": 1647,
      "width": 11,
      "height": 15,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 945,
      "y": 1678,
      "width": 11,
      "height": 18,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5"
    },
    {
      "source": 1,
      "x": 1308,
      "y": 1640,
      "width": 22,
      "height": 21,
      "kind": "pin",
      "code": "1D",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "comment": "strobe tied to gnd",
      "text": "15",
      "ask": "pin 15 twice on 1D"
    },
    {
      "source": 1,
      "x": 1547,
      "y": 1657,
      "width": 37,
      "height": 27,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "44"
    },
    {
      "source": 1,
      "x": 1625,
      "y": 1653,
      "width": 13,
      "height": 18,
      "kind": "pin",
      "code": "10B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 1777,
      "y": 1658,
      "width": 31,
      "height": 26,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "54"
    },
    {
      "source": 1,
      "x": 2128,
      "y": 1655,
      "width": 37,
      "height": 23,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "50"
    },
    {
      "source": 1,
      "x": 2243,
      "y": 1651,
      "width": 16,
      "height": 16,
      "kind": "pin",
      "code": "8B",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 2360,
      "y": 1651,
      "width": 12,
      "height": 17,
      "kind": "pin",
      "code": "8B",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9"
    },
    {
      "source": 1,
      "x": 2820,
      "y": 1658,
      "width": 35,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "66"
    },
    {
      "source": 1,
      "x": 2909,
      "y": 1654,
      "width": 13,
      "height": 18,
      "kind": "pin",
      "code": "12B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9",
      "ask": "readers differ: 9? / 2?"
    },
    {
      "source": 1,
      "x": 2542,
      "y": 1712,
      "width": 15,
      "height": 20,
      "kind": "pin",
      "code": "8A",
      "type": "7404?",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11"
    },
    {
      "source": 1,
      "x": 2597,
      "y": 1714,
      "width": 19,
      "height": 18,
      "kind": "pin",
      "code": "8A",
      "type": "7404?",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 2764,
      "y": 1687,
      "width": 36,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "58"
    },
    {
      "source": 1,
      "x": 2907,
      "y": 1683,
      "width": 14,
      "height": 19,
      "kind": "pin",
      "code": "12B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 3018,
      "y": 1684,
      "width": 13,
      "height": 20,
      "kind": "pin",
      "code": "12B",
      "type": "74161",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "comment": "seem like its 5 on the ocr ,but if you look very closely uou can see part of the 1 in front of the 5 partially embeded into the box for the chip",
      "text": "15",
      "ask": "pin 5 twice on 12B"
    },
    {
      "source": 1,
      "x": 3079,
      "y": 1690,
      "width": 31,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "64"
    },
    {
      "source": 1,
      "x": 592,
      "y": 1734,
      "width": 27,
      "height": 22,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 944,
      "y": 1740,
      "width": 10,
      "height": 15,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 1579,
      "y": 1744,
      "width": 32,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "53"
    },
    {
      "source": 1,
      "x": 592,
      "y": 1763,
      "width": 28,
      "height": 21,
      "kind": "pin",
      "code": "18-19BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 946,
      "y": 1766,
      "width": 11,
      "height": 16,
      "kind": "pin",
      "code": "1-2BC",
      "type": "74181",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 2528,
      "y": 1783,
      "width": 20,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8"
    },
    {
      "source": 1,
      "x": 2854,
      "y": 1782,
      "width": 32,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "59"
    },
    {
      "source": 1,
      "x": 809,
      "y": 1826,
      "width": 31,
      "height": 31,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "72"
    },
    {
      "source": 1,
      "x": 1154,
      "y": 1829,
      "width": 25,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "14"
    },
    {
      "source": 1,
      "x": 460,
      "y": 1840,
      "width": 30,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "93"
    },
    {
      "source": 1,
      "x": 2436,
      "y": 1840,
      "width": 19,
      "height": 26,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 3151,
      "y": 1867,
      "width": 16,
      "height": 21,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9",
      "ask": "no owner"
    },
    {
      "source": 1,
      "x": 1805,
      "y": 1898,
      "width": 27,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "21"
    },
    {
      "source": 1,
      "x": 3152,
      "y": 1896,
      "width": 14,
      "height": 19,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4",
      "ask": "no owner"
    },
    {
      "source": 1,
      "x": 241,
      "y": 1950,
      "width": 35,
      "height": 30,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "24"
    },
    {
      "source": 1,
      "x": 302,
      "y": 1921,
      "width": 34,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "23"
    },
    {
      "source": 1,
      "x": 2268,
      "y": 1956,
      "width": 13,
      "height": 18,
      "kind": "pin",
      "code": "3A",
      "type": "7475",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 2380,
      "y": 1925,
      "width": 9,
      "height": 17,
      "kind": "pin",
      "code": "3A",
      "type": "7475",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 2541,
      "y": 1923,
      "width": 13,
      "height": 20,
      "kind": "pin",
      "code": "1A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 2541,
      "y": 1955,
      "width": 13,
      "height": 20,
      "kind": "pin",
      "code": "1A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 2652,
      "y": 1958,
      "width": 12,
      "height": 16,
      "kind": "pin",
      "code": "1A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 3152,
      "y": 1953,
      "width": 14,
      "height": 19,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4",
      "ask": "no owner"
    },
    {
      "source": 1,
      "x": 185,
      "y": 1978,
      "width": 37,
      "height": 30,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "25"
    },
    {
      "source": 1,
      "x": 1825,
      "y": 1977,
      "width": 12,
      "height": 17,
      "kind": "pin",
      "code": "5A",
      "type": "DM8831",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 1937,
      "y": 1978,
      "width": 12,
      "height": 18,
      "kind": "pin",
      "code": "5A",
      "type": "DM8831",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 2004,
      "y": 1985,
      "width": 19,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5"
    },
    {
      "source": 1,
      "x": 268,
      "y": 2033,
      "width": 12,
      "height": 16,
      "kind": "pin",
      "code": "5E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 350,
      "y": 2005,
      "width": 22,
      "height": 19,
      "kind": "pin",
      "code": "5E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 621,
      "y": 2037,
      "width": 11,
      "height": 16,
      "kind": "pin",
      "code": "3E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 974,
      "y": 2037,
      "width": 10,
      "height": 17,
      "kind": "pin",
      "code": "17E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 1331,
      "y": 2037,
      "width": 13,
      "height": 19,
      "kind": "pin",
      "code": "15E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "4"
    },
    {
      "source": 1,
      "x": 1824,
      "y": 2038,
      "width": 17,
      "height": 18,
      "kind": "pin",
      "code": "5A",
      "type": "DM8831",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 1935,
      "y": 2038,
      "width": 13,
      "height": 19,
      "kind": "pin",
      "code": "5A",
      "type": "DM8831",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5"
    },
    {
      "source": 1,
      "x": 2269,
      "y": 2039,
      "width": 11,
      "height": 19,
      "kind": "pin",
      "code": "3A",
      "type": "7475",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 2382,
      "y": 2012,
      "width": 17,
      "height": 19,
      "kind": "pin",
      "code": "3A",
      "type": "7475",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "14"
    },
    {
      "source": 1,
      "x": 2540,
      "y": 2013,
      "width": 14,
      "height": 20,
      "kind": "pin",
      "code": "1A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5"
    },
    {
      "source": 1,
      "x": 268,
      "y": 2060,
      "width": 13,
      "height": 21,
      "kind": "pin",
      "code": "5E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 622,
      "y": 2063,
      "width": 11,
      "height": 19,
      "kind": "pin",
      "code": "3E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 974,
      "y": 2065,
      "width": 11,
      "height": 19,
      "kind": "pin",
      "code": "17E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 1331,
      "y": 2067,
      "width": 13,
      "height": 20,
      "kind": "pin",
      "code": "15E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3"
    },
    {
      "source": 1,
      "x": 2009,
      "y": 2046,
      "width": 19,
      "height": 23,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9"
    },
    {
      "source": 1,
      "x": 2541,
      "y": 2042,
      "width": 13,
      "height": 18,
      "kind": "pin",
      "code": "1A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 2652,
      "y": 2043,
      "width": 11,
      "height": 17,
      "kind": "pin",
      "code": "1A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 3134,
      "y": 2066,
      "width": 26,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "31",
      "ask": "no owner"
    },
    {
      "source": 1,
      "x": 3308,
      "y": 2060,
      "width": 29,
      "height": 29,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "71",
      "ask": "readers differ: - / 71?"
    },
    {
      "source": 1,
      "x": 267,
      "y": 2090,
      "width": 15,
      "height": 19,
      "kind": "pin",
      "code": "5E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 620,
      "y": 2093,
      "width": 14,
      "height": 19,
      "kind": "pin",
      "code": "3E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 974,
      "y": 2094,
      "width": 14,
      "height": 18,
      "kind": "pin",
      "code": "17E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 1331,
      "y": 2096,
      "width": 14,
      "height": 18,
      "kind": "pin",
      "code": "15E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "2"
    },
    {
      "source": 1,
      "x": 1816,
      "y": 2095,
      "width": 21,
      "height": 18,
      "kind": "pin",
      "code": "5A",
      "type": "DM8831",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10"
    },
    {
      "source": 1,
      "x": 1937,
      "y": 2097,
      "width": 17,
      "height": 18,
      "kind": "pin",
      "code": "5A",
      "type": "DM8831",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11"
    },
    {
      "source": 1,
      "x": 2002,
      "y": 2105,
      "width": 24,
      "height": 25,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "13"
    },
    {
      "source": 1,
      "x": 2381,
      "y": 2103,
      "width": 17,
      "height": 19,
      "kind": "pin",
      "code": "3A",
      "type": "7475",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "11"
    },
    {
      "source": 1,
      "x": 2531,
      "y": 2102,
      "width": 22,
      "height": 20,
      "kind": "pin",
      "code": "1A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "14"
    },
    {
      "source": 1,
      "x": 259,
      "y": 2150,
      "width": 20,
      "height": 19,
      "kind": "pin",
      "code": "5E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "15"
    },
    {
      "source": 1,
      "x": 268,
      "y": 2121,
      "width": 12,
      "height": 19,
      "kind": "pin",
      "code": "5E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 407,
      "y": 2123,
      "width": 13,
      "height": 17,
      "kind": "pin",
      "code": "5E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 448,
      "y": 2129,
      "width": 34,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "67"
    },
    {
      "source": 1,
      "x": 611,
      "y": 2152,
      "width": 27,
      "height": 20,
      "kind": "pin",
      "code": "3E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "15"
    },
    {
      "source": 1,
      "x": 623,
      "y": 2124,
      "width": 14,
      "height": 19,
      "kind": "pin",
      "code": "3E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 759,
      "y": 2125,
      "width": 14,
      "height": 18,
      "kind": "pin",
      "code": "3E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 804,
      "y": 2129,
      "width": 34,
      "height": 27,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "75"
    },
    {
      "source": 1,
      "x": 970,
      "y": 2153,
      "width": 19,
      "height": 17,
      "kind": "pin",
      "code": "17E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "15"
    },
    {
      "source": 1,
      "x": 975,
      "y": 2126,
      "width": 9,
      "height": 16,
      "kind": "pin",
      "code": "17E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 1114,
      "y": 2125,
      "width": 14,
      "height": 17,
      "kind": "pin",
      "code": "17E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 1159,
      "y": 2133,
      "width": 29,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "83"
    },
    {
      "source": 1,
      "x": 1324,
      "y": 2155,
      "width": 18,
      "height": 19,
      "kind": "pin",
      "code": "15E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "15"
    },
    {
      "source": 1,
      "x": 1331,
      "y": 2126,
      "width": 13,
      "height": 22,
      "kind": "pin",
      "code": "15E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1"
    },
    {
      "source": 1,
      "x": 1468,
      "y": 2128,
      "width": 13,
      "height": 18,
      "kind": "pin",
      "code": "15E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 1509,
      "y": 2134,
      "width": 32,
      "height": 26,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "91"
    },
    {
      "source": 1,
      "x": 1818,
      "y": 2157,
      "width": 18,
      "height": 18,
      "kind": "pin",
      "code": "5A",
      "type": "DM8831",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 1937,
      "y": 2158,
      "width": 19,
      "height": 19,
      "kind": "pin",
      "code": "5A",
      "type": "DM8831",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "13"
    },
    {
      "source": 1,
      "x": 2272,
      "y": 2128,
      "width": 12,
      "height": 15,
      "kind": "pin",
      "code": "3A",
      "type": "7475",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "6"
    },
    {
      "source": 1,
      "x": 2530,
      "y": 2131,
      "width": 25,
      "height": 20,
      "kind": "pin",
      "code": "1A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "13"
    },
    {
      "source": 1,
      "x": 2654,
      "y": 2131,
      "width": 17,
      "height": 19,
      "kind": "pin",
      "code": "1A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 3226,
      "y": 2129,
      "width": 33,
      "height": 28,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "72",
      "ask": "no owner"
    },
    {
      "source": 1,
      "x": 258,
      "y": 2180,
      "width": 18,
      "height": 19,
      "kind": "pin",
      "code": "5E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "14"
    },
    {
      "source": 1,
      "x": 612,
      "y": 2183,
      "width": 20,
      "height": 18,
      "kind": "pin",
      "code": "3E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "14"
    },
    {
      "source": 1,
      "x": 966,
      "y": 2186,
      "width": 19,
      "height": 18,
      "kind": "pin",
      "code": "17E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "14"
    },
    {
      "source": 1,
      "x": 1322,
      "y": 2189,
      "width": 18,
      "height": 18,
      "kind": "pin",
      "code": "15E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "14"
    },
    {
      "source": 1,
      "x": 2000,
      "y": 2161,
      "width": 26,
      "height": 27,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "17"
    },
    {
      "source": 1,
      "x": 2379,
      "y": 2191,
      "width": 15,
      "height": 20,
      "kind": "pin",
      "code": "3A",
      "type": "7475",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 257,
      "y": 2238,
      "width": 20,
      "height": 22,
      "kind": "pin",
      "code": "5E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 263,
      "y": 2207,
      "width": 15,
      "height": 19,
      "kind": "pin",
      "code": "5E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "13"
    },
    {
      "source": 1,
      "x": 612,
      "y": 2212,
      "width": 19,
      "height": 19,
      "kind": "pin",
      "code": "3E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "13"
    },
    {
      "source": 1,
      "x": 966,
      "y": 2213,
      "width": 23,
      "height": 20,
      "kind": "pin",
      "code": "17E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "13"
    },
    {
      "source": 1,
      "x": 1316,
      "y": 2216,
      "width": 25,
      "height": 19,
      "kind": "pin",
      "code": "15E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "13"
    },
    {
      "source": 1,
      "x": 1825,
      "y": 2212,
      "width": 17,
      "height": 23,
      "kind": "pin",
      "code": "5A",
      "type": "DM8831",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 2269,
      "y": 2211,
      "width": 16,
      "height": 22,
      "kind": "pin",
      "code": "3A",
      "type": "7475",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 2650,
      "y": 2220,
      "width": 13,
      "height": 17,
      "kind": "pin",
      "code": "1A",
      "type": "74157",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9"
    },
    {
      "source": 1,
      "x": 612,
      "y": 2243,
      "width": 19,
      "height": 17,
      "kind": "pin",
      "code": "3E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 968,
      "y": 2241,
      "width": 18,
      "height": 20,
      "kind": "pin",
      "code": "17E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 1322,
      "y": 2246,
      "width": 17,
      "height": 18,
      "kind": "pin",
      "code": "15E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 1824,
      "y": 2244,
      "width": 13,
      "height": 19,
      "kind": "pin",
      "code": "5A",
      "type": "DM8831",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "9",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 2206,
      "y": 2278,
      "width": 18,
      "height": 19,
      "kind": "pin",
      "code": "17A",
      "type": "7404?",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "comment": "it must be 13 logically if we know the other side is 12, as they are direclty connected. this is what logfic should find",
      "text": "13",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 2263,
      "y": 2279,
      "width": 21,
      "height": 18,
      "kind": "pin",
      "code": "17A",
      "type": "7404?",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12"
    },
    {
      "source": 1,
      "x": 1028,
      "y": 2292,
      "width": 20,
      "height": 27,
      "kind": "pin",
      "code": "17E",
      "type": "74151",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 2126,
      "y": 2282,
      "width": 38,
      "height": 24,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "90"
    },
    {
      "source": 1,
      "x": 2508,
      "y": 2346,
      "width": 20,
      "height": 23,
      "kind": "pin",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "7"
    },
    {
      "source": 1,
      "x": 427,
      "y": 340,
      "width": 40,
      "height": 22,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10D"
    },
    {
      "source": 1,
      "x": 876,
      "y": 344,
      "width": 43,
      "height": 23,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12C"
    },
    {
      "source": 1,
      "x": 1315,
      "y": 348,
      "width": 36,
      "height": 24,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8D"
    },
    {
      "source": 1,
      "x": 1766,
      "y": 350,
      "width": 40,
      "height": 24,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10E"
    },
    {
      "source": 1,
      "x": 2216,
      "y": 355,
      "width": 35,
      "height": 23,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8E"
    },
    {
      "source": 1,
      "x": 2650,
      "y": 359,
      "width": 42,
      "height": 24,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12E"
    },
    {
      "source": 1,
      "x": 3093,
      "y": 365,
      "width": 43,
      "height": 24,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10C"
    },
    {
      "source": 1,
      "x": 269,
      "y": 532,
      "width": 33,
      "height": 22,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8A",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 269,
      "y": 623,
      "width": 27,
      "height": 23,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8A"
    },
    {
      "source": 1,
      "x": 232,
      "y": 715,
      "width": 36,
      "height": 24,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "17A",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 269,
      "y": 804,
      "width": 36,
      "height": 25,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "17A",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 544,
      "y": 928,
      "width": 43,
      "height": 23,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12D"
    },
    {
      "source": 1,
      "x": 1060,
      "y": 933,
      "width": 35,
      "height": 23,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8C"
    },
    {
      "source": 1,
      "x": 2564,
      "y": 1293,
      "width": 31,
      "height": 24,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8A"
    },
    {
      "source": 1,
      "x": 349,
      "y": 1339,
      "width": 43,
      "height": 21,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "19A",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 1324,
      "y": 1386,
      "width": 29,
      "height": 22,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1D"
    },
    {
      "source": 1,
      "x": 1673,
      "y": 1432,
      "width": 43,
      "height": 25,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "10B"
    },
    {
      "source": 1,
      "x": 2563,
      "y": 1412,
      "width": 33,
      "height": 26,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8A"
    },
    {
      "source": 1,
      "x": 2288,
      "y": 1443,
      "width": 36,
      "height": 22,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8B"
    },
    {
      "source": 1,
      "x": 2955,
      "y": 1467,
      "width": 41,
      "height": 24,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "12B"
    },
    {
      "source": 1,
      "x": 2564,
      "y": 1560,
      "width": 30,
      "height": 21,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8A"
    },
    {
      "source": 1,
      "x": 2566,
      "y": 1680,
      "width": 30,
      "height": 22,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "8A"
    },
    {
      "source": 1,
      "x": 2592,
      "y": 1998,
      "width": 26,
      "height": 21,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "1A"
    },
    {
      "source": 1,
      "x": 1868,
      "y": 2021,
      "width": 34,
      "height": 24,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5A"
    },
    {
      "source": 1,
      "x": 2311,
      "y": 2001,
      "width": 31,
      "height": 20,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3A"
    },
    {
      "source": 1,
      "x": 316,
      "y": 2061,
      "width": 38,
      "height": 24,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "5E"
    },
    {
      "source": 1,
      "x": 675,
      "y": 2066,
      "width": 31,
      "height": 22,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "3E"
    },
    {
      "source": 1,
      "x": 1025,
      "y": 2069,
      "width": 43,
      "height": 25,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "17E"
    },
    {
      "source": 1,
      "x": 1384,
      "y": 2073,
      "width": 45,
      "height": 25,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "text": "15E"
    },
    {
      "source": 1,
      "x": 2227,
      "y": 2245,
      "width": 30,
      "height": 24,
      "kind": "code",
      "score": 0,
      "finder": "two readers, 2026-12-02",
      "state": "accepted",
      "comment": "i cant say 100% if this is 12A or 17A - it would be helpfull toknow valid options",
      "text": "12A",
      "ask": "a reader was unsure"
    },
    {
      "source": 1,
      "x": 387,
      "y": 228,
      "width": 146,
      "height": 237,
      "kind": "chip",
      "code": "10D",
      "type": "8599",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "written DM8599"
    },
    {
      "source": 1,
      "x": 833,
      "y": 228,
      "width": 147,
      "height": 240,
      "kind": "chip",
      "code": "12C",
      "type": "8599",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "written DM8599"
    },
    {
      "source": 1,
      "x": 1277,
      "y": 233,
      "width": 150,
      "height": 242,
      "kind": "chip",
      "code": "8D",
      "type": "8599",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "written DM8599"
    },
    {
      "source": 1,
      "x": 1723,
      "y": 237,
      "width": 146,
      "height": 241,
      "kind": "chip",
      "code": "10E",
      "type": "8599",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "written DM8599"
    },
    {
      "source": 1,
      "x": 2167,
      "y": 240,
      "width": 144,
      "height": 242,
      "kind": "chip",
      "code": "8E",
      "type": "8599",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "written DM8599"
    },
    {
      "source": 1,
      "x": 2608,
      "y": 245,
      "width": 144,
      "height": 245,
      "kind": "chip",
      "code": "12E",
      "type": "8599",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "written DM8599"
    },
    {
      "source": 1,
      "x": 1007,
      "y": 802,
      "width": 149,
      "height": 240,
      "kind": "chip",
      "code": "8C",
      "type": "8599",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "written DM8599"
    }
  ]
}
