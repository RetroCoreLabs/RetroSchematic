{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-11-29T22:41:23Z"
  },
  "sheet": {
    "id": "2A30",
    "title": "PANEL CONTROL 2",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 37
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1030",
    "partNumber": "322029",
    "title": "Panel Control 2",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Front panel control 2.",
    "printVersion": "I",
    "ecoVersion": "6",
    "printVersions": [
      {
        "print": "I",
        "eco": "6"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 114
      },
      "layers": 2
    },
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1030-panel-control-2-files/sources/2A30-p37.png",
      "title": "2A30 PANEL CONTROL 2 (book page 37)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 37,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 37,
        "sheetNumber": "2A30",
        "revision": "1030/II",
        "title": "PANEL CONTROL 2",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322029-1.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322029-2.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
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
      "x": 959,
      "y": 457,
      "width": 111,
      "height": 521,
      "kind": "chip",
      "code": "4A",
      "type": "74120",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1811,
      "y": 160,
      "width": 119,
      "height": 483,
      "kind": "chip",
      "code": "16B",
      "score": 0.864,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2247,
      "y": 1162,
      "width": 93,
      "height": 608,
      "kind": "chip",
      "code": "4B",
      "type": "7474",
      "score": 0.447,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 970,
      "y": 948,
      "width": 88,
      "height": 628,
      "kind": "chip",
      "code": "14A",
      "type": "74120",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 436,
      "y": 147,
      "width": 84,
      "height": 630,
      "kind": "chip",
      "code": "1A",
      "type": "74120",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 438,
      "y": 1269,
      "width": 88,
      "height": 497,
      "kind": "chip",
      "code": "12B",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2589,
      "y": 349,
      "width": 123,
      "height": 202,
      "kind": "chip",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 566,
      "y": 1932,
      "width": 128,
      "height": 180,
      "kind": "chip",
      "type": "7410",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2428,
      "y": 1668,
      "width": 92,
      "height": 244,
      "kind": "chip",
      "code": "10C",
      "score": 0.619,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1826,
      "y": 714,
      "width": 63,
      "height": 319,
      "kind": "chip",
      "code": "18A",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2491,
      "y": 344,
      "width": 80,
      "height": 237,
      "kind": "chip",
      "code": "2A",
      "type": "8123",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2029,
      "y": 197,
      "width": 73,
      "height": 259,
      "kind": "chip",
      "code": "16A",
      "type": "7411",
      "score": 0.428,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3054,
      "y": 338,
      "width": 81,
      "height": 233,
      "kind": "chip",
      "code": "2C",
      "type": "74120",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 424,
      "y": 757,
      "width": 85,
      "height": 209,
      "kind": "chip",
      "code": "12B",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 424,
      "y": 1017,
      "width": 86,
      "height": 203,
      "kind": "chip",
      "code": "12C",
      "type": "7474",
      "score": 0.746,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2727,
      "y": 366,
      "width": 79,
      "height": 193,
      "kind": "chip",
      "code": "2A",
      "type": "8123",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 961,
      "y": 240,
      "width": 84,
      "height": 164,
      "kind": "chip",
      "code": "12C",
      "score": 0.509,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1462,
      "y": 1335,
      "width": 48,
      "height": 108,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.515,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1631,
      "y": 1332,
      "width": 48,
      "height": 83,
      "kind": "gate",
      "gate": "nand",
      "score": 0.411,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1604,
      "y": 2089,
      "width": 83,
      "height": 48,
      "kind": "gate",
      "gate": "buffer",
      "code": "4B",
      "score": 0.449,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1468,
      "y": 1706,
      "width": 59,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2788,
      "y": 1407,
      "width": 60,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1198,
      "y": 1979,
      "width": 41,
      "height": 92,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6A",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2470,
      "y": 1926,
      "width": 51,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "score": 0.395,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1468,
      "y": 1855,
      "width": 59,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "score": 0.383,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1192,
      "y": 2247,
      "width": 42,
      "height": 86,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "score": 0.593,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3208,
      "y": 332,
      "width": 52,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "14C",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1742,
      "y": 1313,
      "width": 57,
      "height": 59,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "score": 0.505,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1646,
      "y": 1512,
      "width": 39,
      "height": 83,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "score": 0.705,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1489,
      "y": 447,
      "width": 49,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3088,
      "y": 746,
      "width": 52,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1301,
      "y": 2102,
      "width": 51,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1628,
      "y": 1841,
      "width": 44,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2898,
      "y": 1049,
      "width": 56,
      "height": 51,
      "kind": "gate",
      "gate": "buffer",
      "code": "6B",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1608,
      "y": 1435,
      "width": 60,
      "height": 47,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3103,
      "y": 800,
      "width": 46,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1196,
      "y": 2135,
      "width": 35,
      "height": 76,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2401,
      "y": 735,
      "width": 42,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "score": 0.401,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1611,
      "y": 1790,
      "width": 55,
      "height": 48,
      "kind": "gate",
      "gate": "buffer",
      "code": "8B",
      "score": 0.464,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2918,
      "y": 1381,
      "width": 40,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2898,
      "y": 1344,
      "width": 57,
      "height": 44,
      "kind": "gate",
      "gate": "buffer",
      "code": "18B",
      "score": 0.465,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1333,
      "y": 1434,
      "width": 44,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1645,
      "y": 2133,
      "width": 33,
      "height": 74,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3194,
      "y": 295,
      "width": 55,
      "height": 44,
      "kind": "gate",
      "gate": "buffer",
      "code": "14C",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1645,
      "y": 2018,
      "width": 34,
      "height": 71,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "score": 0.418,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1882,
      "y": 1309,
      "width": 40,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "score": 0.382,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3054,
      "y": 1386,
      "width": 38,
      "height": 63,
      "kind": "gate",
      "gate": "buffer",
      "code": "16C",
      "score": 0.359,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2397,
      "y": 838,
      "width": 49,
      "height": 48,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "score": 0.442,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2095,
      "y": 1626,
      "width": 32,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1636,
      "y": 252,
      "width": 38,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1641,
      "y": 459,
      "width": 37,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "score": 0.435,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2186,
      "y": 2076,
      "width": 32,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "score": 0.75,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2400,
      "y": 1013,
      "width": 43,
      "height": 49,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "score": 0.404,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3230,
      "y": 228,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1645,
      "y": 1729,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2935,
      "y": 992,
      "width": 37,
      "height": 53,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "score": 0.462,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2488,
      "y": 2076,
      "width": 29,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2397,
      "y": 925,
      "width": 28,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "score": 0.392,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2933,
      "y": 1107,
      "width": 33,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "score": 0.529,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1315,
      "y": 1816,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2933,
      "y": 1280,
      "width": 33,
      "height": 52,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "score": 0.373,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2935,
      "y": 808,
      "width": 28,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "score": 0.722,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1645,
      "y": 886,
      "width": 33,
      "height": 47,
      "kind": "gate",
      "gate": "nand",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1497,
      "y": 265,
      "width": 27,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "score": 0.692,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
