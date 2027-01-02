{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:17:22Z"
  },
  "sheet": {
    "id": "4A13",
    "title": "WATCHDOG",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 131
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: +12V on this card is the middle point of the converter 18A (pins 10, 15, 3, 22) to plug pin 60, isolated from the bus; it is not a bus supply.\nsheet 1: 4A: ten levers numbered 1-10, left ends all on the ground rail, right end of lever k on the B input of bit k-1 (levers 1-6 to 6A pins 1,3,5,15,13,11; levers 7-10 to 8A pins 1,3,5,11). Drawn closed: 3, 4, 5, 10; drawn open: 1, 2, 6, 7, 8, 9. The page also prints DEVICE NUMBER 1034 under FIXED STRAPS.\nsheet 1: 4A and 4B: the drawing prints lever numbers only, no pin numbers of the switch block. The pins are placed by the catalogue rule (lever k = pin k and pin 2n+1-k), pin k on the left end; which end of a lever is which pin is NOT read. All switch pins are on the inferred line for that reason.\nsheet 1: 1k pull-ups: a full 1k resistor to a supply bar is drawn only on the line of 6A pin 1. Each of the other nine switch lines (6A pins 3,5,15,13,11 and 8A pins 1,3,5,11) has a dot with a short stub upward at the same x, and no resistor drawn. OPEN: whether each stub stands for a 1k pull-up of its own. No part is written for them.\nsheet 1: The parts list prints \"1 1K RESISTOR\" among the 10 packs; the drawing shows four 1k resistors (at 6A pin 1, 6A pin 9, 2B pin 1, 12B pin 9) and gives no position for a pack. OPEN: whether the four (and the nine stubs) are one pack. They are written as four single resistors.\nsheet 1: The supply ends of the four 1k resistors are bare bars with no text. The same bar carries +5V at the lamp and at the oscillator on this page, so they are placed on +5V as inferred.\nsheet 1: 6A pin 2 (BA0~) line and the lead of R-6A-1 cross with no dot: not joined. BIOXE~ and every BA line cross the ground rail with no dot: not joined.\nsheet 1: 8A: pin 15 = BIOXE~, pin 14 = ground; pins 13 and 12 both to ground.\nsheet 1: IDENT (circles 7 and 6) and GRANT (circles 9 and 8): each pair joined by one wire with the name on it, nothing else on the card. No level digit printed.\nsheet 1: Oscillator: 22uF (plus end up) from the base line to ground; RT 3,3k \"Adjust frequency\" from the base line to OSC (the wire on its right side is dashed with an arrow on it); 2N3904 collector to +5V, emitter to 330 ohm to ground and to 8B pins 13 and 12 (joined).\nsheet 1: The +5V wire down to the collector CROSSES the base/RT line with no dot (compared in close-up with the dotted joints on the page): not joined.\nsheet 1: Q-8B-1 pins are named E, B, C after the transistor symbol; the drawing prints no pin numbers and the catalogue has no 2N3904 file.\nsheet 1: 2B: two halves drawn as two boxes, both marked 2B, no type in the box (74393 from the parts list; pins 1 CK, 2 RES, 3-6 QA-QD and 13 CK, 12 RES, 11-8 QA-QD fit the catalogue). Pin 3 (QA of the first half) is a short stub.\nsheet 1: 4B: seven levers numbered 1-7. Left ends: lever 1 = 2B pin 4, 2 = pin 5, 3 = pin 6 (also to pin 13), 4 = pin 11, 5 = pin 10, 6 = pin 9, 7 = pin 8. Right ends all on one rail to 8B pins 9 and 10; the rail carries the texts T1-T7 beside the levers (the watch times of the table), which are not signal names. Drawn closed: lever 5 only. The page prints WATCH TIME 2.5 s under FIXED STRAPS.\nsheet 1: 12B: outputs QG, QF, QE, QD, QC, QB, QA are short stubs with the names printed in the box and no pin numbers; the pins 12, 11, 10, 6, 5, 4, 3 on the nc line come from those names and the 74164 catalogue file. Only pins 13, 1, 2, 9, 8 are printed.\nsheet 1: The wire from 12A pin 3 down to 12B pins 1 and 2 crosses the 220 ohm - lamp wire with no dot: not joined.\nsheet 1: L-12A-1 is drawn as a lamp (circle with a cross) with the text ON = OK, between +5V and the 220 ohm resistor on 12A pin 6. No type, colour or pin numbers printed; pin 1 = the +5V end, pin 2 = the resistor end.\nsheet 1: 6B_11 is printed ALARM with level digit 0 at circle 57 (PLUG LIST: ALARM, POL. 0, pin 57). It is the output of 6B pin 11 with a 220 ohm pull-up to +5V, and is NOT the same wire as the ALARM~ signal inside the card (12A pin 3, which feeds 6B pins 9 and 10). It is named after its driver so that the two do not merge by name.\nsheet 1: The wire from 10A pin 4 down to COMMON crosses the +24V and +12V wires with no dot: not joined.\nsheet 1: 10A MCA2-55: pins 1, 2 (diode), 5, 4, 6 printed; pin 3 is not on the drawing.\nsheet 1: P.56 is drawn to a ground symbol with the text GND; 18A pins 12 and 13 carry the text GND; the device select and oscillator grounds are ground symbols. All are written as GND.\nsheet 1: No supply pins of the TTL chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 12B.10 12B.11 12B.12 12B.3 12B.4 12B.5 12B.6 2B.3"
  },
  "parts": [
    {
      "ref": "18A",
      "type": "VP12",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "7438",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "74132",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "74393",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74164",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "7437",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "MCA2-55",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "SW-DIP-10",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "SW-DIP-7",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-8B-1",
      "type": "C",
      "confidence": "read",
      "value": "22UF",
      "page": "1"
    },
    {
      "ref": "L-12A-1",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "Q-8B-1",
      "type": "2N3904",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10A-1",
      "type": "R",
      "confidence": "read",
      "value": "82OHM",
      "page": "1"
    },
    {
      "ref": "R-10A-2",
      "type": "R",
      "confidence": "read",
      "value": "680KOHM",
      "page": "1"
    },
    {
      "ref": "R-12A-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-12B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-2B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6A-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6B-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-8B-1",
      "type": "R",
      "confidence": "read",
      "value": "330OHM",
      "page": "1"
    },
    {
      "ref": "RT",
      "type": "R",
      "confidence": "read",
      "value": "3.3KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "6B/3",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6B/6",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6B/8",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6B/11",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8B/6",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8B/11",
      "part": "8B",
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
      "id": "8B/8",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12A/11",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12A/8",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12A/3",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12A/6",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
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
          "at": "6A.2",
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
          "at": "6A.4",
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
          "at": "6A.6",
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
          "at": "6A.14",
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
          "at": "6A.12",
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
          "at": "6A.10",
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
          "at": "8A.2",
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
          "at": "8A.4",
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
          "at": "8A.6",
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
          "at": "8A.10",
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
          "at": "8A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_1",
      "active": "none",
      "pins": [
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "4A.20",
          "confidence": "inferred"
        },
        {
          "at": "R-6A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_3",
      "active": "none",
      "pins": [
        {
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "4A.19",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "6A_5",
      "active": "none",
      "pins": [
        {
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "4A.18",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "6A_15",
      "active": "none",
      "pins": [
        {
          "at": "6A.15",
          "confidence": "read"
        },
        {
          "at": "4A.17",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "6A_13",
      "active": "none",
      "pins": [
        {
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "4A.16",
          "confidence": "inferred"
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
          "at": "4A.15",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "8A_1",
      "active": "none",
      "pins": [
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "4A.14",
          "confidence": "inferred"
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
          "at": "4A.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "8A_5",
      "active": "none",
      "pins": [
        {
          "at": "8A.5",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "inferred"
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
          "at": "4A.11",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "4A.1",
          "confidence": "inferred"
        },
        {
          "at": "4A.2",
          "confidence": "inferred"
        },
        {
          "at": "4A.3",
          "confidence": "inferred"
        },
        {
          "at": "4A.4",
          "confidence": "inferred"
        },
        {
          "at": "4A.5",
          "confidence": "inferred"
        },
        {
          "at": "4A.6",
          "confidence": "inferred"
        },
        {
          "at": "4A.7",
          "confidence": "inferred"
        },
        {
          "at": "4A.8",
          "confidence": "inferred"
        },
        {
          "at": "4A.9",
          "confidence": "inferred"
        },
        {
          "at": "4A.10",
          "confidence": "inferred"
        },
        {
          "at": "6A.7",
          "confidence": "read"
        },
        {
          "at": "8A.14",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "8A.7",
          "confidence": "read"
        },
        {
          "at": "C-8B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-8B-1.2",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        },
        {
          "at": "P.56",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_9",
      "active": "none",
      "pins": [
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "R-6A-2.2",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        },
        {
          "at": "8B.5",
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
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "P.23",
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
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "8B.2",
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
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-6A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-6A-2.1",
          "confidence": "inferred"
        },
        {
          "at": "Q-8B-1.3",
          "confidence": "read"
        },
        {
          "at": "R-2B-1.1",
          "confidence": "inferred"
        },
        {
          "at": "L-12A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-12B-1.1",
          "confidence": "inferred"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "18A.24",
          "confidence": "read"
        },
        {
          "at": "R-6B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-8B-1_1",
      "active": "none",
      "pins": [
        {
          "at": "C-8B-1.1",
          "confidence": "read"
        },
        {
          "at": "Q-8B-1.2",
          "confidence": "read"
        },
        {
          "at": "RT.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_13",
      "active": "none",
      "pins": [
        {
          "at": "Q-8B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-8B-1.1",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OSC",
      "active": "high",
      "pins": [
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "RT.2",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        },
        {
          "at": "12B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VOV",
      "active": "low",
      "printed": "VOV~",
      "pins": [
        {
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "8B.8",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_6",
      "active": "none",
      "pins": [
        {
          "at": "6B.6",
          "confidence": "read"
        },
        {
          "at": "R-2B-1.2",
          "confidence": "read"
        },
        {
          "at": "2B.1",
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
          "at": "8B.1",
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
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "2B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_4",
      "active": "none",
      "pins": [
        {
          "at": "2B.4",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "2B_5",
      "active": "none",
      "pins": [
        {
          "at": "2B.5",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "2B_6",
      "active": "none",
      "pins": [
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "2B.13",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "inferred"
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
          "at": "4B.4",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "2B_10",
      "active": "none",
      "pins": [
        {
          "at": "2B.10",
          "confidence": "read"
        },
        {
          "at": "4B.5",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "2B_9",
      "active": "none",
      "pins": [
        {
          "at": "2B.9",
          "confidence": "read"
        },
        {
          "at": "4B.6",
          "confidence": "inferred"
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
          "at": "4B.7",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "8B_9",
      "active": "none",
      "pins": [
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "4B.14",
          "confidence": "inferred"
        },
        {
          "at": "4B.13",
          "confidence": "inferred"
        },
        {
          "at": "4B.12",
          "confidence": "inferred"
        },
        {
          "at": "4B.11",
          "confidence": "inferred"
        },
        {
          "at": "4B.10",
          "confidence": "inferred"
        },
        {
          "at": "4B.9",
          "confidence": "inferred"
        },
        {
          "at": "4B.8",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "12A_11",
      "active": "none",
      "pins": [
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_8",
      "active": "none",
      "pins": [
        {
          "at": "12A.8",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "12A.12",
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
          "at": "12A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALARM",
      "active": "low",
      "printed": "ALARM~",
      "pins": [
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALARM",
      "active": "high",
      "pins": [
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        },
        {
          "at": "R-12A-1.1",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "6B.13",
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
          "at": "L-12A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_9",
      "active": "none",
      "pins": [
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "R-12B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_8",
      "active": "none",
      "pins": [
        {
          "at": "6B.8",
          "confidence": "read"
        },
        {
          "at": "R-10A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-10A-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-10A-1.2",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BARK",
      "active": "high",
      "pins": [
        {
          "at": "10A.5",
          "confidence": "read"
        },
        {
          "at": "P.61",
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
          "at": "R-10A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "COMMON",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "10A.4",
          "confidence": "read"
        },
        {
          "at": "R-10A-2.2",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "18A.23",
          "confidence": "read"
        },
        {
          "at": "P.58",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+24V",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "18A.11",
          "confidence": "read"
        },
        {
          "at": "18A.14",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+12V",
      "active": "none",
      "pins": [
        {
          "at": "18A.10",
          "confidence": "read"
        },
        {
          "at": "18A.15",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "18A.22",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_11",
      "active": "none",
      "pins": [
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "R-6B-1.2",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    }
  ],
  "connectors": [
    {
      "ref": "P",
      "catalog": "nord10-io-card-backplane",
      "use": "the circled numbers: bus pins 6-55 and the card's own plug pins 56-61 (PLUG LIST)"
    }
  ],
  "board": {
    "number": "1113",
    "partNumber": "322354",
    "title": "Watchdog",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "The watchdog.",
    "printVersion": "I",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "I",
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
    "leds": [
      {
        "id": "LD1",
        "color": "red",
        "text": "LD1 (red) -"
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
        "description": "Optocoupler",
        "url": "http://sintran.com/library/libother/extern/MCA255.pdf"
      },
      {
        "name": "VP12-12",
        "description": "DC-DC converter",
        "url": "http://sintran.com/library/libother/extern/VP12-12.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1113-watchdog-files/sources/4A13-p131.png",
      "title": "4A13 WATCHDOG (book page 131)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 131,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "WATCHDOG",
      "source": 1,
      "sheetNumber": "4A13"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2323,
      "y": 1161,
      "width": 94,
      "height": 297,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.359
    },
    {
      "source": 1,
      "x": 525,
      "y": 221,
      "width": 93,
      "height": 532,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.365
    },
    {
      "source": 1,
      "x": 2115,
      "y": 1015,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "ref": "6B",
      "gate": 1,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.346
    },
    {
      "source": 1,
      "x": 1199,
      "y": 751,
      "width": 54,
      "height": 61,
      "kind": "gate",
      "ref": "6B",
      "gate": 2,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.489
    },
    {
      "source": 1,
      "x": 2113,
      "y": 1545,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "ref": "6B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 731,
      "y": 471,
      "width": 47,
      "height": 60,
      "kind": "gate",
      "ref": "6B",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1376,
      "y": 323,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.544
    },
    {
      "source": 1,
      "x": 1729,
      "y": 1293,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.353
    },
    {
      "source": 1,
      "x": 731,
      "y": 587,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "8B",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1199,
      "y": 956,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "ref": "8B",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 525,
      "y": 836,
      "width": 91,
      "height": 533,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1348,
      "y": 719,
      "width": 90,
      "height": 240,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1346,
      "y": 1044,
      "width": 92,
      "height": 238,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2057,
      "y": 485,
      "width": 480,
      "height": 92,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2116,
      "y": 230,
      "width": 49,
      "height": 52,
      "kind": "gate",
      "ref": "12A",
      "gate": 1,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2116,
      "y": 355,
      "width": 55,
      "height": 60,
      "kind": "gate",
      "ref": "12A",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2355,
      "y": 237,
      "width": 48,
      "height": 60,
      "kind": "gate",
      "ref": "12A",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2354,
      "y": 341,
      "width": 55,
      "height": 60,
      "kind": "gate",
      "ref": "12A",
      "gate": 4,
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 131,
        "sheetNumber": "4A13",
        "revision": "1113",
        "title": "WATCHDOG",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322354-1.jpg",
        "catalogueFile": "322354/322354-Component Side - PCB Version I.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322354-2.jpg",
        "catalogueFile": "322354/322354-Solder Side - PCB Version I.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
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
        "text": "Cards with stated device number / ident: \"WATCH TIME 2.5 s, DEVICE NUMBER 1034\". \"IOX 1034 or master clear clears the counter\". Alarm when watch time reached, alarm lasts at least 0.4 s. 12.5 Hz oscillator, watch-time table T1-T7 (120 ms ... 10240 ms). Plug pins 61-56: BARK, +12V, +24V, COMMON, ALARM, GND",
        "source": "book p131",
        "confidence": "proven",
        "status": "proven. No interrupt seen"
      },
      {
        "text": "No interrupt: 1113 WATCHDOG: no interrupt output seen.",
        "source": "NORD-10 drawings book or ND-06.012.01, as the text says",
        "confidence": "unknown"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 2323,
      "y": 1161,
      "width": 94,
      "height": 297,
      "kind": "chip",
      "code": "18A",
      "type": "VP12",
      "readBy": "a person, 2026-12-24",
      "score": 0.359,
      "finder": "det-A, 2026-11-29",
      "state": "fixed",
      "comment": "DC-DC converter, VP 12/12 written in the box",
      "found": {
        "x": 2321,
        "y": 1184,
        "width": 103,
        "height": 275
      }
    },
    {
      "source": 1,
      "x": 525,
      "y": 221,
      "width": 93,
      "height": 532,
      "kind": "chip",
      "code": "6A",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0.365,
      "finder": "det-A, 2026-11-29",
      "state": "fixed",
      "comment": "comparator, type written in the box",
      "found": {
        "x": 515,
        "y": 364,
        "width": 116,
        "height": 199
      }
    },
    {
      "source": 1,
      "x": 1265,
      "y": 1013,
      "width": 89,
      "height": 120,
      "kind": "gate",
      "gate": "and",
      "code": "1B",
      "score": 0.428,
      "finder": "det-A, 2026-11-29",
      "state": "rejected",
      "comment": "the wire loop into pin 13 of the counter half 2B, no symbol"
    },
    {
      "source": 1,
      "x": 616,
      "y": 370,
      "width": 80,
      "height": 118,
      "kind": "gate",
      "gate": "and",
      "score": 0.587,
      "finder": "det-A, 2026-11-29",
      "state": "rejected",
      "comment": "the 1k pull-up resistor on pin 9 of the comparator 6A, not a gate"
    },
    {
      "source": 1,
      "x": 1483,
      "y": 875,
      "width": 91,
      "height": 98,
      "kind": "gate",
      "gate": "and",
      "code": "4B",
      "score": 0.426,
      "finder": "det-A, 2026-11-29",
      "state": "rejected",
      "comment": "wires and levers 1 and 2 of the switch block 4B, not a gate"
    },
    {
      "source": 1,
      "x": 2068,
      "y": 284,
      "width": 94,
      "height": 70,
      "kind": "gate",
      "gate": "buffer",
      "code": "12A",
      "score": 0.317,
      "finder": "det-A, 2026-11-29",
      "state": "rejected",
      "comment": "the two crossing wires between the NAND buffers 12A, no symbol"
    },
    {
      "source": 1,
      "x": 1495,
      "y": 937,
      "width": 67,
      "height": 88,
      "kind": "gate",
      "gate": "and",
      "code": "4B",
      "score": 0.41,
      "finder": "det-A, 2026-11-29",
      "state": "rejected",
      "comment": "wires and levers 2 and 3 of the switch block 4B, not a gate"
    },
    {
      "source": 1,
      "x": 2484,
      "y": 474,
      "width": 86,
      "height": 64,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "2D",
      "score": 0.442,
      "finder": "det-A, 2026-11-29",
      "state": "rejected",
      "comment": "a corner of the shift register 12B with its pins 1 and 2; the chip has its own box"
    },
    {
      "source": 1,
      "x": 2115,
      "y": 1015,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.346,
      "finder": "det-A, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND buffer, pointed box with a double line, the symbol of the 7438 in ND-13.003.01; the parts list has 1 pk 7438",
      "found": {
        "x": 2101,
        "y": 1015,
        "width": 65,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1199,
      "y": 751,
      "width": 54,
      "height": 61,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.489,
      "finder": "det-A, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND buffer, pointed box with a double line, the symbol of the 7438 in ND-13.003.01; the parts list has 1 pk 7438",
      "found": {
        "x": 1190,
        "y": 748,
        "width": 53,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2311,
      "y": 299,
      "width": 85,
      "height": 39,
      "kind": "gate",
      "gate": "buffer",
      "code": "12A",
      "score": 0.438,
      "finder": "det-A, 2026-11-29",
      "state": "rejected",
      "comment": "the two crossing wires between the NAND buffers 12A, no symbol"
    },
    {
      "source": 1,
      "x": 2113,
      "y": 1545,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-A, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND buffer, pointed box with a double line, the symbol of the 7438 in ND-13.003.01; the parts list has 1 pk 7438",
      "found": {
        "x": 2118,
        "y": 1547,
        "width": 50,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1376,
      "y": 323,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.544,
      "finder": "det-A, 2026-11-29",
      "state": "fixed",
      "comment": "Schmitt-trigger NAND, box with the top and bottom lines drawn past it, the symbol of the 74132 in ND-13.003.01; the parts list has 1 pk 74132",
      "found": {
        "x": 1373,
        "y": 326,
        "width": 41,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1729,
      "y": 1293,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.353,
      "finder": "det-A, 2026-11-29",
      "state": "fixed",
      "comment": "Schmitt-trigger NAND, box with the top and bottom lines drawn past it, the symbol of the 74132 in ND-13.003.01; the parts list has 1 pk 74132",
      "found": {
        "x": 1727,
        "y": 1298,
        "width": 36,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 2428,
      "y": 570,
      "width": 30,
      "height": 44,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.304,
      "finder": "det-A, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 9 under the shift register 12B, no symbol"
    },
    {
      "source": 1,
      "x": 525,
      "y": 836,
      "width": 91,
      "height": 533,
      "kind": "chip",
      "code": "8A",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "comparator, type written in the box"
    },
    {
      "source": 1,
      "x": 1348,
      "y": 719,
      "width": 90,
      "height": 240,
      "kind": "chip",
      "code": "2B",
      "type": "74393",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "counter half, pins 1, 2 and 3-6; no type at the symbol, typed from the parts list (1 pk 74393, the only counter)"
    },
    {
      "source": 1,
      "x": 1346,
      "y": 1044,
      "width": 92,
      "height": 238,
      "kind": "chip",
      "code": "2B",
      "type": "74393",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "counter half, pins 13, 12 and 11-8; no type at the symbol, typed from the parts list (1 pk 74393, the only counter)"
    },
    {
      "source": 1,
      "x": 2057,
      "y": 485,
      "width": 480,
      "height": 92,
      "kind": "chip",
      "code": "12B",
      "type": "74164",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "shift register, type written in the box"
    },
    {
      "source": 1,
      "x": 2325,
      "y": 956,
      "width": 167,
      "height": 122,
      "kind": "chip",
      "code": "10A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "optocoupler, MCA 2-55 written above the box; the catalogue has no MCA 2-55 file, type left empty"
    },
    {
      "source": 1,
      "x": 731,
      "y": 471,
      "width": 47,
      "height": 60,
      "kind": "gate",
      "code": "6B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; open-collector NAND buffer, pointed box with a double line, the symbol of the 7438 in ND-13.003.01; the parts list has 1 pk 7438"
    },
    {
      "source": 1,
      "x": 2116,
      "y": 230,
      "width": 49,
      "height": 52,
      "kind": "gate",
      "code": "12A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND buffer, pointed box, the symbol of the 7437 in ND-13.003.01; the parts list has 1 pk 7437"
    },
    {
      "source": 1,
      "x": 2116,
      "y": 355,
      "width": 55,
      "height": 60,
      "kind": "gate",
      "code": "12A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND buffer, pointed box, the symbol of the 7437 in ND-13.003.01; the parts list has 1 pk 7437"
    },
    {
      "source": 1,
      "x": 2355,
      "y": 237,
      "width": 48,
      "height": 60,
      "kind": "gate",
      "code": "12A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND buffer, pointed box, the symbol of the 7437 in ND-13.003.01; the parts list has 1 pk 7437"
    },
    {
      "source": 1,
      "x": 2354,
      "y": 341,
      "width": 55,
      "height": 60,
      "kind": "gate",
      "code": "12A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND buffer, pointed box, the symbol of the 7437 in ND-13.003.01; the parts list has 1 pk 7437"
    },
    {
      "source": 1,
      "x": 731,
      "y": 587,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "code": "8B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; Schmitt-trigger NAND, box with the top and bottom lines drawn past it, the symbol of the 74132 in ND-13.003.01; the parts list has 1 pk 74132"
    },
    {
      "source": 1,
      "x": 1199,
      "y": 956,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "code": "8B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; Schmitt-trigger NAND, box with the top and bottom lines drawn past it, the symbol of the 74132 in ND-13.003.01; the parts list has 1 pk 74132"
    }
  ]
}
