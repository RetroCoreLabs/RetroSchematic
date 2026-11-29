{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 6,
    "modified": "2026-11-29T22:38:56Z"
  },
  "sheet": {
    "id": "2A01",
    "title": "MAIN ARITHMETIC",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 4
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1001",
    "partNumber": "322000",
    "title": "Arithmetic",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "The main arithmetic of the NORD-10 CPU. Using four of the famous and versatile ALU chip SN74181, 8 bits shift registers and bistable latches.",
    "printVersion": "II",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "I",
        "eco": "_"
      },
      {
        "print": "II",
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
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "SN74100",
        "description": "Latch x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74100.pdf"
      },
      {
        "name": "SN74181",
        "description": "ALU x 4 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74181.pdf"
      },
      {
        "name": "SN74198",
        "description": "Shift register x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74198.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1001-main-arithmetic-files/sources/2A01-p4.png",
      "title": "2A01 MAIN ARITHMETIC (book page 4)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 4,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 4,
        "sheetNumber": "2A01",
        "revision": "1001/II",
        "title": "MAIN ARITHMETIC",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322000-1.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322000-2.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322000-3.jpg",
        "side": "component",
        "version": "II",
        "variant": "old",
        "caption": "Component side, PCB version II, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322000-4.jpg",
        "side": "solder",
        "version": "II",
        "variant": "old",
        "caption": "Solder side, PCB version II, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322000-5.jpg",
        "side": "component",
        "version": "II",
        "variant": "new",
        "caption": "Component side, PCB version II, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322000-6.jpg",
        "side": "solder",
        "version": "II",
        "variant": "new",
        "caption": "Solder side, PCB version II, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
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
      "x": 1936,
      "y": 952,
      "width": 128,
      "height": 641,
      "kind": "chip",
      "code": "10B",
      "type": "74181",
      "score": 0.642,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2191,
      "y": 348,
      "width": 123,
      "height": 595,
      "kind": "chip",
      "code": "7B",
      "type": "7417",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1301,
      "y": 244,
      "width": 117,
      "height": 609,
      "kind": "chip",
      "code": "16B",
      "type": "7411",
      "score": 0.809,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2407,
      "y": 986,
      "width": 121,
      "height": 573,
      "kind": "chip",
      "code": "7B",
      "type": "7416",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2666,
      "y": 372,
      "width": 116,
      "height": 549,
      "kind": "chip",
      "code": "17B",
      "type": "7417",
      "score": 0.595,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1783,
      "y": 257,
      "width": 103,
      "height": 589,
      "kind": "chip",
      "code": "19B",
      "score": 0.801,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 834,
      "y": 274,
      "width": 106,
      "height": 534,
      "kind": "chip",
      "code": "2B",
      "type": "7474",
      "score": 0.716,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 480,
      "y": 321,
      "width": 111,
      "height": 440,
      "kind": "chip",
      "code": "16A",
      "score": 0.484,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 482,
      "y": 901,
      "width": 112,
      "height": 332,
      "kind": "chip",
      "code": "1C",
      "type": "7451",
      "score": 0.429,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 824,
      "y": 910,
      "width": 114,
      "height": 314,
      "kind": "chip",
      "code": "1D",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1510,
      "y": 1285,
      "width": 114,
      "height": 299,
      "kind": "chip",
      "code": "9E",
      "type": "7411",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2995,
      "y": 1004,
      "width": 90,
      "height": 379,
      "kind": "chip",
      "code": "6D",
      "score": 0.874,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1511,
      "y": 922,
      "width": 113,
      "height": 292,
      "kind": "chip",
      "code": "3E",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 473,
      "y": 1301,
      "width": 116,
      "height": 275,
      "kind": "chip",
      "code": "5E",
      "score": 0.382,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2223,
      "y": 1541,
      "width": 113,
      "height": 271,
      "kind": "chip",
      "code": "6C",
      "score": 0.483,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1516,
      "y": 1669,
      "width": 98,
      "height": 309,
      "kind": "chip",
      "code": "15E",
      "type": "7451",
      "score": 0.689,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1170,
      "y": 2038,
      "width": 98,
      "height": 304,
      "kind": "chip",
      "code": "19D",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 822,
      "y": 2043,
      "width": 102,
      "height": 289,
      "kind": "chip",
      "code": "19E",
      "type": "7474",
      "score": 0.694,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1511,
      "y": 2045,
      "width": 100,
      "height": 291,
      "kind": "chip",
      "code": "19C",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1170,
      "y": 1304,
      "width": 105,
      "height": 276,
      "kind": "chip",
      "code": "8D",
      "score": 0.443,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 826,
      "y": 1669,
      "width": 101,
      "height": 280,
      "kind": "chip",
      "code": "12D",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1169,
      "y": 1679,
      "width": 100,
      "height": 281,
      "kind": "chip",
      "code": "13E",
      "type": "7451",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2581,
      "y": 1617,
      "width": 76,
      "height": 369,
      "kind": "chip",
      "code": "4D",
      "score": 0.917,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1845,
      "y": 1644,
      "width": 73,
      "height": 374,
      "kind": "chip",
      "code": "1B",
      "score": 0.743,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 482,
      "y": 1679,
      "width": 98,
      "height": 274,
      "kind": "chip",
      "code": "11E",
      "type": "74151",
      "score": 0.428,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2230,
      "y": 1874,
      "width": 79,
      "height": 338,
      "kind": "chip",
      "code": "14C",
      "score": 0.895,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 824,
      "y": 1312,
      "width": 106,
      "height": 253,
      "kind": "chip",
      "code": "7E",
      "type": "7411",
      "score": 0.447,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 476,
      "y": 2057,
      "width": 103,
      "height": 252,
      "kind": "chip",
      "code": "17E",
      "type": "7417",
      "score": 0.699,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2996,
      "y": 1442,
      "width": 75,
      "height": 338,
      "kind": "chip",
      "code": "13D",
      "score": 0.919,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1176,
      "y": 940,
      "width": 105,
      "height": 240,
      "kind": "chip",
      "code": "1E",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3118,
      "y": 550,
      "width": 46,
      "height": 76,
      "kind": "gate",
      "gate": "and",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3120,
      "y": 471,
      "width": 49,
      "height": 69,
      "kind": "gate",
      "gate": "and",
      "score": 0.384,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1719,
      "y": 751,
      "width": 50,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "score": 0.776,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3115,
      "y": 648,
      "width": 52,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3120,
      "y": 317,
      "width": 43,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "score": 0.578,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3118,
      "y": 713,
      "width": 44,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "18A",
      "score": 0.491,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3111,
      "y": 807,
      "width": 52,
      "height": 52,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "score": 0.625,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1860,
      "y": 2084,
      "width": 50,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "score": 0.516,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1992,
      "y": 2101,
      "width": 52,
      "height": 49,
      "kind": "gate",
      "gate": "nand",
      "score": 0.417,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3119,
      "y": 400,
      "width": 45,
      "height": 59,
      "kind": "gate",
      "gate": "and",
      "score": 0.453,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1988,
      "y": 2064,
      "width": 39,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2053,
      "y": 2013,
      "width": 53,
      "height": 44,
      "kind": "gate",
      "gate": "and",
      "score": 0.357,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1248,
      "y": 752,
      "width": 49,
      "height": 46,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "score": 0.661,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1855,
      "y": 2060,
      "width": 45,
      "height": 38,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "score": 0.345,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
