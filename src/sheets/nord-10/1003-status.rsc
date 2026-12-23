{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 7,
    "modified": "2026-12-23T23:17:19Z"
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
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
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
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322002-2.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322002-3.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322002-4.jpg",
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
