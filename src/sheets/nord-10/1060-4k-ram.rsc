{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-11-29T22:44:06Z"
  },
  "sheet": {
    "id": "2A60",
    "title": "4K RAM",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 73
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1060",
    "partNumber": "322141",
    "title": "4K RAM",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "4K with dynamic memory (18 bits each, 16 bits NORD-10 word + 2 parity bits). Using 18 pieces of high speed MOS DRAM chips, 4096 x 1 bit x 18 pieces (total 9 KB). The memory card without components are used as a dummy card. It is inserted in the IO crate (in the place where an IO-card is removed), to not break the interrupt lines.",
    "printVersion": "VII",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "V",
        "eco": "4"
      },
      {
        "print": "VII",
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
        "name": "2107",
        "description": "DRAM x 18 pieces",
        "url": "http://sintran.com/library/libother/extern/D2107.pdf"
      },
      {
        "name": "TMS4060",
        "description": "DRAM x 18 pieces",
        "url": "http://sintran.com/library/libother/extern/TMS4060.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1060-4k-ram-files/sources/2A60-p73.png",
      "title": "2A60 4K RAM (book page 73)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 73,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 73,
        "sheetNumber": "2A60",
        "revision": "1060/IV",
        "title": "4K RAM",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-1.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-2.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-3.jpg",
        "side": "component",
        "version": "VII",
        "variant": "old",
        "caption": "Component side, PCB version VII, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-4.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "old",
        "caption": "Solder side, PCB version VII, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-5.jpg",
        "side": "component",
        "version": "VII",
        "variant": "new",
        "caption": "Component side, PCB version VII, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-6.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "new",
        "caption": "Solder side, PCB version VII, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-7.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "dummy card",
        "caption": "Solder side, PCB version VII, dummy card"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141-8.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "dummy card",
        "caption": "Solder side, PCB version VII, dummy card"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322141.html",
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
      "x": 1774,
      "y": 904,
      "width": 88,
      "height": 572,
      "kind": "chip",
      "code": "17A",
      "type": "74S74",
      "score": 0.476,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1055,
      "y": 1501,
      "width": 126,
      "height": 329,
      "kind": "chip",
      "code": "18C",
      "score": 0.562,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1043,
      "y": 690,
      "width": 134,
      "height": 304,
      "kind": "chip",
      "code": "8C",
      "score": 0.464,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 509,
      "y": 1520,
      "width": 131,
      "height": 299,
      "kind": "chip",
      "code": "14C",
      "score": 0.381,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 775,
      "y": 1524,
      "width": 133,
      "height": 293,
      "kind": "chip",
      "code": "14D",
      "score": 0.5,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1595,
      "y": 1500,
      "width": 117,
      "height": 331,
      "kind": "chip",
      "code": "18D",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 229,
      "y": 703,
      "width": 138,
      "height": 278,
      "kind": "chip",
      "code": "2C",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 236,
      "y": 1114,
      "width": 132,
      "height": 288,
      "kind": "chip",
      "code": "1D",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 507,
      "y": 1113,
      "width": 133,
      "height": 282,
      "kind": "chip",
      "code": "12C",
      "score": 0.43,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1322,
      "y": 1523,
      "width": 127,
      "height": 286,
      "kind": "chip",
      "code": "16D",
      "type": "8160",
      "score": 0.551,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 787,
      "y": 1104,
      "width": 126,
      "height": 284,
      "kind": "chip",
      "code": "12D",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1864,
      "y": 245,
      "width": 85,
      "height": 417,
      "kind": "chip",
      "code": "11A",
      "score": 0.531,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 507,
      "y": 708,
      "width": 135,
      "height": 252,
      "kind": "chip",
      "code": "2D",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1047,
      "y": 1117,
      "width": 126,
      "height": 266,
      "kind": "chip",
      "code": "10C",
      "score": 0.621,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 784,
      "y": 713,
      "width": 124,
      "height": 257,
      "kind": "chip",
      "code": "8D",
      "score": 0.664,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 639,
      "y": 1936,
      "width": 71,
      "height": 444,
      "kind": "chip",
      "code": "9B",
      "score": 0.903,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1058,
      "y": 1968,
      "width": 63,
      "height": 388,
      "kind": "chip",
      "code": "5B",
      "type": "74151",
      "score": 0.913,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1948,
      "y": 1982,
      "width": 69,
      "height": 344,
      "kind": "chip",
      "code": "7B",
      "score": 0.81,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2189,
      "y": 1414,
      "width": 97,
      "height": 240,
      "kind": "chip",
      "code": "17B",
      "type": "74S112",
      "score": 0.567,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3120,
      "y": 247,
      "width": 61,
      "height": 336,
      "kind": "chip",
      "code": "5A",
      "type": "8097",
      "score": 0.919,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 218,
      "y": 2010,
      "width": 69,
      "height": 297,
      "kind": "chip",
      "code": "3B",
      "type": "7413",
      "score": 0.815,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3119,
      "y": 1160,
      "width": 60,
      "height": 340,
      "kind": "chip",
      "code": "9A",
      "type": "8095",
      "score": 0.939,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2843,
      "y": 234,
      "width": 126,
      "height": 161,
      "kind": "chip",
      "code": "3A",
      "type": "74193",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2362,
      "y": 2013,
      "width": 79,
      "height": 234,
      "kind": "chip",
      "code": "13B",
      "type": "7411",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1534,
      "y": 2028,
      "width": 70,
      "height": 252,
      "kind": "chip",
      "code": "1B",
      "type": "7413",
      "score": 0.726,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3107,
      "y": 755,
      "width": 83,
      "height": 206,
      "kind": "chip",
      "code": "7A",
      "score": 0.391,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2641,
      "y": 889,
      "width": 83,
      "height": 187,
      "kind": "chip",
      "code": "7A",
      "type": "3101",
      "score": 0.596,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2369,
      "y": 138,
      "width": 64,
      "height": 240,
      "kind": "chip",
      "code": "11B",
      "type": "7411",
      "score": 0.808,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2364,
      "y": 503,
      "width": 58,
      "height": 108,
      "kind": "chip",
      "code": "11B",
      "type": "74118",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2375,
      "y": 537,
      "width": 60,
      "height": 96,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1976,
      "y": 1794,
      "width": 60,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3118,
      "y": 753,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.406,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3116,
      "y": 1200,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "buffer",
      "code": "9A",
      "score": 0.398,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1060,
      "y": 2211,
      "width": 59,
      "height": 68,
      "kind": "gate",
      "gate": "buffer",
      "code": "5B",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3117,
      "y": 937,
      "width": 64,
      "height": 58,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 641,
      "y": 2040,
      "width": 63,
      "height": 53,
      "kind": "gate",
      "gate": "buffer",
      "code": "9B",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1978,
      "y": 1738,
      "width": 57,
      "height": 57,
      "kind": "gate",
      "gate": "buffer",
      "code": "5C",
      "score": 0.534,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1614,
      "y": 1269,
      "width": 49,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "15B",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2370,
      "y": 498,
      "width": 55,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2552,
      "y": 706,
      "width": 44,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1980,
      "y": 879,
      "width": 35,
      "height": 70,
      "kind": "gate",
      "gate": "nand",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2100,
      "y": 863,
      "width": 34,
      "height": 70,
      "kind": "gate",
      "gate": "nor",
      "code": "3A",
      "score": 0.691,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1981,
      "y": 1254,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "score": 0.653,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1568,
      "y": 838,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "15B",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1982,
      "y": 1364,
      "width": 32,
      "height": 68,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2131,
      "y": 1144,
      "width": 32,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "score": 0.773,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1714,
      "y": 855,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "19A",
      "score": 0.72,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2457,
      "y": 733,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "score": 0.691,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1891,
      "y": 1772,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2129,
      "y": 1360,
      "width": 34,
      "height": 53,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
