{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 6,
    "modified": "2027-01-01T21:24:30Z"
  },
  "sheet": {
    "id": "4A60",
    "title": "8K STATIC RAM",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 210
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1160",
    "partNumber": "322095",
    "title": "8K Static RAM",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "8K words (18 bits each, 16 bits NORD-10 word + 2 parity bits) with static memory. Using 36 pieces of SRAM chips, 4096 x 1 bit x 36 pieces (total 18 KB).",
    "printVersion": "D",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "C",
        "eco": "1"
      },
      {
        "print": "D",
        "eco": "_"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 179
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
        "name": "D2147",
        "description": "SRAM x 36 pieces",
        "url": "http://sintran.com/library/libother/extern/D2147.pdf"
      },
      {
        "name": "HM6147",
        "description": "SRAM x 36 pieces",
        "url": "http://sintran.com/library/libother/extern/HM6147.pdf"
      },
      {
        "name": "MCM6147",
        "description": "SRAM x 36 pieces",
        "url": "http://sintran.com/library/libother/extern/MCM6147.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1160-8k-static-ram-files/sources/4A60-p210.png",
      "title": "4A60 8K STATIC RAM (book page 210)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 210,
        "dpi": 300
      }
    },
    {
      "file": "1160-8k-static-ram-files/sources/4A60-p211.png",
      "title": "4A60 8K STATIC RAM (book page 211)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 211,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 210,
        "sheetNumber": "4A60",
        "revision": "1160.C",
        "title": "8K STATIC RAM",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 211,
        "sheetNumber": "4A60",
        "revision": "1160.D",
        "title": "8K STATIC RAM",
        "source": 2,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322095-1.jpg",
        "catalogueFile": "322095/322095-Component Side - PCB Version C.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322095-2.jpg",
        "catalogueFile": "322095/322095-Solder Side - PCB Version C.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322095-3.jpg",
        "catalogueFile": "322095/322095-Component Side - PCB Version D old.jpg",
        "side": "component",
        "version": "D",
        "variant": "old",
        "caption": "Component side, PCB version D, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322095-4.jpg",
        "catalogueFile": "322095/322095-Solder Side - PCB Version D old.jpg",
        "side": "solder",
        "version": "D",
        "variant": "old",
        "caption": "Solder side, PCB version D, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322095-5.jpg",
        "catalogueFile": "322095/322095-Component Side - PCB Version D new.jpg",
        "side": "component",
        "version": "D",
        "variant": "new",
        "caption": "Component side, PCB version D, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322095-6.jpg",
        "catalogueFile": "322095/322095-Solder Side - PCB Version D new.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new",
        "caption": "Solder side, PCB version D, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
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
      "x": 574,
      "y": 308,
      "width": 104,
      "height": 501,
      "kind": "chip",
      "code": "8B",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 572,
      "y": 908,
      "width": 91,
      "height": 484,
      "kind": "chip",
      "code": "8B",
      "type": "7474",
      "score": 0.79,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1747,
      "y": 1462,
      "width": 86,
      "height": 456,
      "kind": "chip",
      "code": "13A",
      "type": "7474",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2761,
      "y": 225,
      "width": 89,
      "height": 434,
      "kind": "chip",
      "code": "2B",
      "type": "7474",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 564,
      "y": 1527,
      "width": 93,
      "height": 405,
      "kind": "chip",
      "code": "9A",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3088,
      "y": 235,
      "width": 84,
      "height": 422,
      "kind": "chip",
      "code": "11B",
      "type": "7474",
      "score": 0.454,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3081,
      "y": 835,
      "width": 89,
      "height": 366,
      "kind": "chip",
      "code": "14B",
      "type": "7474",
      "score": 0.798,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2755,
      "y": 846,
      "width": 86,
      "height": 343,
      "kind": "chip",
      "code": "13B",
      "type": "7474",
      "score": 0.706,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1471,
      "y": 359,
      "width": 79,
      "height": 311,
      "kind": "chip",
      "score": 0.813,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2752,
      "y": 1372,
      "width": 84,
      "height": 277,
      "kind": "chip",
      "code": "13B",
      "score": 0.378,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1450,
      "y": 2030,
      "width": 87,
      "height": 265,
      "kind": "chip",
      "code": "17A",
      "type": "7474",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1041,
      "y": 2049,
      "width": 89,
      "height": 219,
      "kind": "chip",
      "code": "19A",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 564,
      "y": 2083,
      "width": 67,
      "height": 172,
      "kind": "chip",
      "code": "3A",
      "score": 0.534,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1157,
      "y": 1235,
      "width": 66,
      "height": 117,
      "kind": "chip",
      "code": "3A",
      "score": 0.455,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 591,
      "y": 311,
      "width": 93,
      "height": 494,
      "kind": "chip",
      "code": "6B",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1755,
      "y": 1457,
      "width": 93,
      "height": 458,
      "kind": "chip",
      "code": "3A",
      "score": 0.635,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 587,
      "y": 898,
      "width": 87,
      "height": 489,
      "kind": "chip",
      "code": "8B",
      "type": "7474",
      "score": 0.753,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3109,
      "y": 255,
      "width": 91,
      "height": 406,
      "kind": "chip",
      "code": "4B",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 577,
      "y": 1526,
      "width": 90,
      "height": 400,
      "kind": "chip",
      "code": "9A",
      "score": 0.347,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2763,
      "y": 1466,
      "width": 95,
      "height": 376,
      "kind": "chip",
      "code": "3B",
      "score": 0.381,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3104,
      "y": 837,
      "width": 85,
      "height": 377,
      "kind": "chip",
      "code": "4B",
      "type": "74373",
      "score": 0.698,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2784,
      "y": 264,
      "width": 85,
      "height": 372,
      "kind": "chip",
      "code": "2B",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2773,
      "y": 836,
      "width": 84,
      "height": 372,
      "kind": "chip",
      "code": "13B",
      "type": "7474",
      "score": 0.669,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 929,
      "y": 1642,
      "width": 91,
      "height": 320,
      "kind": "chip",
      "code": "19A",
      "type": "74S74",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1481,
      "y": 374,
      "width": 81,
      "height": 296,
      "kind": "chip",
      "score": 0.833,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1459,
      "y": 2056,
      "width": 86,
      "height": 212,
      "kind": "chip",
      "code": "17A",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1051,
      "y": 2101,
      "width": 86,
      "height": 187,
      "kind": "chip",
      "code": "19A",
      "score": 0.362,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 571,
      "y": 2085,
      "width": 68,
      "height": 161,
      "kind": "chip",
      "code": "3A",
      "score": 0.584,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1172,
      "y": 1235,
      "width": 58,
      "height": 101,
      "kind": "chip",
      "code": "3A",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1837,
      "y": 904,
      "width": 92,
      "height": 203,
      "kind": "gate",
      "gate": "other",
      "code": "3C",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 921,
      "y": 1732,
      "width": 90,
      "height": 188,
      "kind": "gate",
      "gate": "other",
      "code": "19A",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1103,
      "y": 844,
      "width": 70,
      "height": 235,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5A",
      "score": 0.732,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2759,
      "y": 262,
      "width": 86,
      "height": 185,
      "kind": "gate",
      "gate": "other",
      "code": "2B",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1106,
      "y": 464,
      "width": 65,
      "height": 157,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5A",
      "score": 0.818,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1159,
      "y": 1440,
      "width": 46,
      "height": 92,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "19C",
      "score": 0.539,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1160,
      "y": 1297,
      "width": 57,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1591,
      "y": 1598,
      "width": 54,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1753,
      "y": 562,
      "width": 59,
      "height": 48,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.352,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 574,
      "y": 2180,
      "width": 48,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "score": 0.372,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1715,
      "y": 1917,
      "width": 38,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1644,
      "y": 1682,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "score": 0.506,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1778,
      "y": 503,
      "width": 38,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "score": 0.351,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1135,
      "y": 142,
      "width": 38,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1388,
      "y": 2300,
      "width": 36,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1949,
      "y": 2265,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "score": 0.626,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 742,
      "y": 1398,
      "width": 41,
      "height": 39,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.632,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1358,
      "y": 2163,
      "width": 40,
      "height": 38,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 741,
      "y": 1208,
      "width": 35,
      "height": 43,
      "kind": "gate",
      "gate": "nand",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1596,
      "y": 2108,
      "width": 37,
      "height": 37,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.378,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1457,
      "y": 1519,
      "width": 36,
      "height": 38,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.747,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1897,
      "y": 1540,
      "width": 39,
      "height": 35,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.647,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1224,
      "y": 232,
      "width": 37,
      "height": 35,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.381,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1113,
      "y": 151,
      "width": 34,
      "height": 38,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.4,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1618,
      "y": 1476,
      "width": 34,
      "height": 37,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.722,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1229,
      "y": 153,
      "width": 32,
      "height": 35,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1715,
      "y": 2261,
      "width": 29,
      "height": 33,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 932,
      "y": 1725,
      "width": 91,
      "height": 186,
      "kind": "gate",
      "gate": "other",
      "code": "19A",
      "score": 0.421,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 578,
      "y": 1566,
      "width": 87,
      "height": 185,
      "kind": "gate",
      "gate": "other",
      "code": "9A",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1045,
      "y": 2081,
      "width": 90,
      "height": 178,
      "kind": "gate",
      "gate": "other",
      "code": "19A",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1459,
      "y": 2090,
      "width": 85,
      "height": 169,
      "kind": "gate",
      "gate": "other",
      "code": "17A",
      "score": 0.421,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1115,
      "y": 886,
      "width": 62,
      "height": 152,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.857,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1120,
      "y": 468,
      "width": 52,
      "height": 179,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.794,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1169,
      "y": 1431,
      "width": 50,
      "height": 94,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "19C",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1166,
      "y": 1296,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "19C",
      "score": 0.421,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1651,
      "y": 1673,
      "width": 39,
      "height": 81,
      "kind": "gate",
      "gate": "nand",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1764,
      "y": 565,
      "width": 61,
      "height": 49,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.453,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1395,
      "y": 2299,
      "width": 39,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "score": 0.589,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1619,
      "y": 1597,
      "width": 46,
      "height": 51,
      "kind": "gate",
      "gate": "and",
      "score": 0.404,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1954,
      "y": 2264,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "score": 0.627,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1237,
      "y": 150,
      "width": 42,
      "height": 40,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.433,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 755,
      "y": 1392,
      "width": 39,
      "height": 35,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.587,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1124,
      "y": 152,
      "width": 36,
      "height": 37,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.417,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1368,
      "y": 2165,
      "width": 37,
      "height": 35,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.581,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1719,
      "y": 2258,
      "width": 31,
      "height": 40,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.482,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 760,
      "y": 1217,
      "width": 36,
      "height": 33,
      "kind": "gate",
      "gate": "not",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1605,
      "y": 2110,
      "width": 34,
      "height": 32,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.4,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1629,
      "y": 1475,
      "width": 34,
      "height": 31,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1905,
      "y": 1539,
      "width": 34,
      "height": 31,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1467,
      "y": 1517,
      "width": 30,
      "height": 34,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.798,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1241,
      "y": 244,
      "width": 33,
      "height": 27,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
