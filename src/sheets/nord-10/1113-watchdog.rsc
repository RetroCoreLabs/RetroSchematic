{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 7,
    "modified": "2026-12-25T20:01:41Z"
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
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [
    {
      "ref": "18A",
      "type": "VP12",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "8160",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "7438",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "74132",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "8160",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "74393",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74164",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "7437",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "6B/1",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "6B/2",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "6B/3",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "6B/4",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "8B/1",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "8B/2",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "8B/3",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "8B/4",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "12A/1",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "12A/2",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "12A/3",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "12A/4",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    }
  ],
  "nets": [],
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
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322354-2.jpg",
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
