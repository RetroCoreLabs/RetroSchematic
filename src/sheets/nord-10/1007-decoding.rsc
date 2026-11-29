{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-11-29T22:39:24Z"
  },
  "sheet": {
    "id": "2A07",
    "title": "DECODING",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 10
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1007",
    "partNumber": "322006",
    "title": "Decoding",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Instruction decoding.",
    "printVersion": "V",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "III",
        "eco": "8"
      },
      {
        "print": "V",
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
        "name": "DM74154",
        "description": "4-Line to 16-Line Demultiplexer",
        "url": "http://sintran.com/library/libother/extern/DM74154.pdf"
      },
      {
        "name": "SN74154",
        "description": "4-Line to 16-Line Demultiplexer",
        "url": "http://sintran.com/library/libother/extern/SN74154.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1007-decoding-files/sources/2A07-p10.png",
      "title": "2A07 DECODING (book page 10)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 10,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 10,
        "sheetNumber": "2A07",
        "revision": "1007/V",
        "title": "DECODING",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-1.jpg",
        "side": "component",
        "version": "III",
        "variant": "old",
        "caption": "Component side, PCB version III, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-2.jpg",
        "side": "solder",
        "version": "III",
        "variant": "old",
        "caption": "Solder side, PCB version III, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-3.jpg",
        "side": "component",
        "version": "V",
        "variant": "old",
        "caption": "Component side, PCB version V, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-4.jpg",
        "side": "solder",
        "version": "V",
        "variant": "old",
        "caption": "Solder side, PCB version V, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-5.jpg",
        "side": "component",
        "version": "V",
        "variant": "new",
        "caption": "Component side, PCB version V, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-6.jpg",
        "side": "solder",
        "version": "V",
        "variant": "new",
        "caption": "Solder side, PCB version V, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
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
      "x": 2479,
      "y": 1203,
      "width": 103,
      "height": 607,
      "kind": "chip",
      "code": "11E",
      "type": "74154",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 469,
      "y": 1539,
      "width": 90,
      "height": 646,
      "kind": "chip",
      "code": "14B",
      "type": "74175",
      "score": 0.961,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 467,
      "y": 649,
      "width": 93,
      "height": 530,
      "kind": "chip",
      "code": "8B",
      "type": "74175",
      "score": 0.968,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2033,
      "y": 179,
      "width": 97,
      "height": 470,
      "kind": "chip",
      "code": "16B",
      "type": "74157",
      "score": 0.901,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 472,
      "y": 1122,
      "width": 84,
      "height": 527,
      "kind": "chip",
      "code": "12B",
      "type": "74175",
      "score": 0.963,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1502,
      "y": 185,
      "width": 96,
      "height": 458,
      "kind": "chip",
      "code": "4B",
      "type": "74157",
      "score": 0.882,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 475,
      "y": 261,
      "width": 84,
      "height": 363,
      "kind": "chip",
      "code": "12C",
      "score": 0.702,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1280,
      "y": 1785,
      "width": 107,
      "height": 282,
      "kind": "chip",
      "code": "16C",
      "type": "74151",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1598,
      "y": 1902,
      "width": 89,
      "height": 232,
      "kind": "chip",
      "code": "14C",
      "type": "7474",
      "score": 0.412,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1860,
      "y": 1916,
      "width": 84,
      "height": 195,
      "kind": "chip",
      "code": "14C",
      "type": "7474",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1175,
      "y": 534,
      "width": 69,
      "height": 209,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6A",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2431,
      "y": 548,
      "width": 62,
      "height": 203,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.756,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1180,
      "y": 1066,
      "width": 60,
      "height": 177,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.783,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1175,
      "y": 396,
      "width": 53,
      "height": 139,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "19C",
      "score": 0.549,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1174,
      "y": 225,
      "width": 56,
      "height": 129,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "19C",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2911,
      "y": 404,
      "width": 54,
      "height": 125,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.721,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2039,
      "y": 743,
      "width": 56,
      "height": 101,
      "kind": "gate",
      "gate": "nand",
      "code": "18E",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1174,
      "y": 766,
      "width": 48,
      "height": 112,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6A",
      "score": 0.51,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2060,
      "y": 1773,
      "width": 51,
      "height": 91,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "score": 0.398,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1805,
      "y": 1017,
      "width": 53,
      "height": 82,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3028,
      "y": 1355,
      "width": 60,
      "height": 70,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "score": 0.481,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1818,
      "y": 766,
      "width": 47,
      "height": 89,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "score": 0.495,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3028,
      "y": 1181,
      "width": 61,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3027,
      "y": 1716,
      "width": 60,
      "height": 68,
      "kind": "gate",
      "gate": "or",
      "code": "12A",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3027,
      "y": 1269,
      "width": 61,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3027,
      "y": 1805,
      "width": 61,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "12A",
      "score": 0.394,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1882,
      "y": 1556,
      "width": 64,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "12A",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3027,
      "y": 1447,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "12A",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3028,
      "y": 1535,
      "width": 59,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3030,
      "y": 1094,
      "width": 57,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "12A",
      "score": 0.479,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3030,
      "y": 1626,
      "width": 57,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2537,
      "y": 1058,
      "width": 40,
      "height": 89,
      "kind": "gate",
      "gate": "nor",
      "code": "1D",
      "score": 0.454,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2031,
      "y": 1149,
      "width": 53,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3030,
      "y": 1000,
      "width": 56,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "12A",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1797,
      "y": 1165,
      "width": 49,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1912,
      "y": 1344,
      "width": 43,
      "height": 74,
      "kind": "gate",
      "gate": "nand",
      "score": 0.645,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2759,
      "y": 679,
      "width": 39,
      "height": 72,
      "kind": "gate",
      "gate": "nand",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1712,
      "y": 1643,
      "width": 52,
      "height": 54,
      "kind": "gate",
      "gate": "or",
      "code": "19A",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2676,
      "y": 147,
      "width": 35,
      "height": 78,
      "kind": "gate",
      "gate": "nor",
      "code": "1D",
      "score": 0.498,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 630,
      "y": 2174,
      "width": 41,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2904,
      "y": 683,
      "width": 46,
      "height": 53,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2678,
      "y": 328,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.552,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1326,
      "y": 1553,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1811,
      "y": 903,
      "width": 39,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1472,
      "y": 1467,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2654,
      "y": 524,
      "width": 40,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1590,
      "y": 803,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.555,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2057,
      "y": 1042,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "score": 0.498,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1325,
      "y": 1454,
      "width": 41,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.552,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2215,
      "y": 1783,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.562,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2058,
      "y": 910,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "score": 0.522,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2679,
      "y": 536,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.629,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1000,
      "y": 2079,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "score": 0.68,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
