{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 6,
    "modified": "2027-01-01T21:24:11Z"
  },
  "sheet": {
    "id": "4A40",
    "title": "TALLY MATRIX PRINTER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 171
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1140",
    "partNumber": "322074",
    "title": "Tally Matrix Printer Interface",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Tally matrix printer interface.",
    "printVersion": "B",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "B",
        "eco": "0"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1140-tally-matrix-printer-files/sources/4A40-p171.png",
      "title": "4A40 TALLY MATRIX PRINTER (book page 171)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 171,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 171,
        "sheetNumber": "4A40",
        "revision": "1140.B",
        "title": "TALLY MATRIX PRINTER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322074-B1.jpg",
        "catalogueFile": "322074/322074-Component Side - PCB Version B.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322074-B2.jpg",
        "catalogueFile": "322074/322074-Solder Side - PCB Version B.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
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
        "text": "Cards with only interrupt signal names (level inferred from the name): the drawing shows BINT10 pin 27; the catalogue says -",
        "source": "NORD-10 drawings book",
        "confidence": "inferred",
        "status": "level inferred from the interrupt signal name"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 1025,
      "y": 810,
      "width": 98,
      "height": 464,
      "kind": "chip",
      "code": "1D",
      "type": "8123",
      "score": 0.684,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1023,
      "y": 1258,
      "width": 94,
      "height": 464,
      "kind": "chip",
      "code": "2C",
      "type": "8123",
      "score": 0.664,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 436,
      "y": 1898,
      "width": 93,
      "height": 456,
      "kind": "chip",
      "code": "19D",
      "type": "74157",
      "score": 0.736,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1923,
      "y": 440,
      "width": 86,
      "height": 452,
      "kind": "chip",
      "code": "14D",
      "type": "74157",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2273,
      "y": 1677,
      "width": 106,
      "height": 330,
      "kind": "chip",
      "code": "19C",
      "type": "74151",
      "score": 0.7,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2608,
      "y": 34,
      "width": 93,
      "height": 305,
      "kind": "chip",
      "code": "5C",
      "type": "7474",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 353,
      "y": 72,
      "width": 81,
      "height": 331,
      "kind": "chip",
      "code": "7E",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2469,
      "y": 467,
      "width": 83,
      "height": 317,
      "kind": "chip",
      "code": "19B",
      "type": "74175",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2493,
      "y": 1892,
      "width": 91,
      "height": 283,
      "kind": "chip",
      "code": "16C",
      "type": "7474",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2467,
      "y": 856,
      "width": 78,
      "height": 307,
      "kind": "chip",
      "code": "17B",
      "type": "74175",
      "score": 0.539,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1487,
      "y": 1795,
      "width": 61,
      "height": 303,
      "kind": "chip",
      "code": "2B",
      "score": 0.845,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1496,
      "y": 1299,
      "width": 59,
      "height": 287,
      "kind": "chip",
      "code": "2A",
      "score": 0.764,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1784,
      "y": 1735,
      "width": 68,
      "height": 198,
      "kind": "chip",
      "code": "5B",
      "score": 0.383,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1796,
      "y": 1241,
      "width": 58,
      "height": 178,
      "kind": "chip",
      "code": "4A",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 267,
      "y": 1254,
      "width": 56,
      "height": 93,
      "kind": "chip",
      "code": "5B",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1489,
      "y": 1870,
      "width": 66,
      "height": 72,
      "kind": "gate",
      "gate": "buffer",
      "code": "2B",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1794,
      "y": 1872,
      "width": 60,
      "height": 75,
      "kind": "gate",
      "gate": "buffer",
      "code": "5B",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1493,
      "y": 1367,
      "width": 71,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "2A",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1617,
      "y": 849,
      "width": 48,
      "height": 91,
      "kind": "gate",
      "gate": "nand",
      "code": "13B",
      "score": 0.575,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1090,
      "y": 604,
      "width": 63,
      "height": 68,
      "kind": "gate",
      "gate": "and",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3110,
      "y": 435,
      "width": 62,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.376,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3102,
      "y": 1318,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1244,
      "y": 323,
      "width": 58,
      "height": 68,
      "kind": "gate",
      "gate": "and",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1488,
      "y": 1818,
      "width": 68,
      "height": 57,
      "kind": "gate",
      "gate": "buffer",
      "code": "2B",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1046,
      "y": 1936,
      "width": 64,
      "height": 59,
      "kind": "gate",
      "gate": "buffer",
      "code": "1E",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 922,
      "y": 320,
      "width": 55,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "score": 0.479,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1498,
      "y": 1318,
      "width": 64,
      "height": 55,
      "kind": "gate",
      "gate": "buffer",
      "code": "2A",
      "score": 0.49,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 917,
      "y": 597,
      "width": 58,
      "height": 59,
      "kind": "gate",
      "gate": "or",
      "code": "10C",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3108,
      "y": 1258,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "score": 0.514,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3112,
      "y": 732,
      "width": 53,
      "height": 58,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.472,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3105,
      "y": 1616,
      "width": 51,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "13A",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 273,
      "y": 1235,
      "width": 50,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3107,
      "y": 1087,
      "width": 54,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3114,
      "y": 376,
      "width": 49,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2523,
      "y": 311,
      "width": 54,
      "height": 54,
      "kind": "gate",
      "gate": "and",
      "code": "1B",
      "score": 0.512,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1107,
      "y": 511,
      "width": 53,
      "height": 55,
      "kind": "gate",
      "gate": "and",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3104,
      "y": 1439,
      "width": 53,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "13A",
      "score": 0.467,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2115,
      "y": 2028,
      "width": 54,
      "height": 52,
      "kind": "gate",
      "gate": "and",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1628,
      "y": 953,
      "width": 43,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "13B",
      "score": 0.447,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3114,
      "y": 558,
      "width": 49,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.505,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2409,
      "y": 2190,
      "width": 49,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "score": 0.782,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2498,
      "y": 189,
      "width": 48,
      "height": 56,
      "kind": "gate",
      "gate": "and",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2373,
      "y": 248,
      "width": 50,
      "height": 53,
      "kind": "gate",
      "gate": "and",
      "score": 0.434,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3111,
      "y": 911,
      "width": 48,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1558,
      "y": 1075,
      "width": 40,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "score": 0.695,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2755,
      "y": 315,
      "width": 31,
      "height": 80,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2320,
      "y": 2179,
      "width": 45,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "score": 0.73,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2400,
      "y": 125,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "score": 0.861,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2127,
      "y": 860,
      "width": 44,
      "height": 52,
      "kind": "gate",
      "gate": "or",
      "code": "13C",
      "score": 0.441,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 440,
      "y": 1753,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "score": 0.711,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1742,
      "y": 777,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "score": 0.791,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 442,
      "y": 1491,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "13E",
      "score": 0.793,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 531,
      "y": 1609,
      "width": 36,
      "height": 58,
      "kind": "gate",
      "gate": "nor",
      "code": "13E",
      "score": 0.623,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 625,
      "y": 1612,
      "width": 35,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "14E",
      "score": 0.673,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2233,
      "y": 2065,
      "width": 36,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "score": 0.592,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2282,
      "y": 233,
      "width": 39,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "13C",
      "score": 0.678,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2844,
      "y": 331,
      "width": 42,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "code": "13C",
      "score": 0.731,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2202,
      "y": 2229,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "gate": "nor",
      "code": "13E",
      "score": 0.722,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1151,
      "y": 416,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "score": 0.888,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2132,
      "y": 456,
      "width": 31,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "10E",
      "score": 0.71,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 492,
      "y": 1039,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "score": 0.807,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 827,
      "y": 415,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "score": 0.893,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 386,
      "y": 627,
      "width": 38,
      "height": 47,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "score": 0.636,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2128,
      "y": 771,
      "width": 36,
      "height": 47,
      "kind": "gate",
      "gate": "not",
      "code": "13C",
      "score": 0.726,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1445,
      "y": 1083,
      "width": 34,
      "height": 48,
      "kind": "gate",
      "gate": "not",
      "code": "13C",
      "score": 0.763,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 388,
      "y": 540,
      "width": 35,
      "height": 44,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "score": 0.632,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 593,
      "y": 185,
      "width": 36,
      "height": 42,
      "kind": "gate",
      "gate": "and",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 389,
      "y": 813,
      "width": 31,
      "height": 35,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 390,
      "y": 725,
      "width": 29,
      "height": 36,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
