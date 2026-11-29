{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T22:40:07Z"
  },
  "sheet": {
    "id": "2A16",
    "title": "DRUM CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 20
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1016",
    "title": "DRUM CONTROL",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1016-drum-control-files/sources/2A16-p20.png",
      "title": "2A16 DRUM CONTROL (book page 20)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 20,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 20,
        "sheetNumber": "2A16",
        "revision": "1016/III",
        "title": "DRUM CONTROL",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the NORD-10 drawings book research; no drawing of ours yet. Catalogue: not in catalogue."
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
      "x": 1106,
      "y": 192,
      "width": 121,
      "height": 515,
      "kind": "chip",
      "code": "5A",
      "type": "7485",
      "score": 0.822,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 495,
      "y": 183,
      "width": 110,
      "height": 519,
      "kind": "chip",
      "code": "9A",
      "type": "74244",
      "score": 0.889,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2957,
      "y": 914,
      "width": 83,
      "height": 481,
      "kind": "chip",
      "code": "13A",
      "type": "8095",
      "score": 0.905,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2959,
      "y": 405,
      "width": 86,
      "height": 451,
      "kind": "chip",
      "code": "11A",
      "type": "7495",
      "score": 0.94,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 569,
      "y": 1786,
      "width": 114,
      "height": 304,
      "kind": "chip",
      "code": "17A",
      "type": "74151",
      "score": 0.723,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 482,
      "y": 918,
      "width": 97,
      "height": 257,
      "kind": "chip",
      "code": "3C",
      "type": "8123",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1038,
      "y": 904,
      "width": 94,
      "height": 236,
      "kind": "chip",
      "code": "5C",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1865,
      "y": 766,
      "width": 84,
      "height": 241,
      "kind": "chip",
      "code": "3C",
      "type": "8123",
      "score": 0.441,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2050,
      "y": 263,
      "width": 87,
      "height": 199,
      "kind": "chip",
      "code": "9C",
      "type": "8123",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1887,
      "y": 322,
      "width": 53,
      "height": 112,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.369,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3004,
      "y": 1577,
      "width": 43,
      "height": 116,
      "kind": "gate",
      "gate": "nand",
      "code": "6E",
      "score": 0.688,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2063,
      "y": 1337,
      "width": 44,
      "height": 81,
      "kind": "gate",
      "gate": "nand",
      "score": 0.395,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2054,
      "y": 800,
      "width": 48,
      "height": 69,
      "kind": "gate",
      "gate": "nor",
      "code": "3B",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2188,
      "y": 1626,
      "width": 45,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 645,
      "y": 942,
      "width": 43,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "3B",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1060,
      "y": 1908,
      "width": 45,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 932,
      "y": 1800,
      "width": 44,
      "height": 59,
      "kind": "gate",
      "gate": "nor",
      "code": "3B",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2254,
      "y": 386,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1364,
      "y": 1325,
      "width": 36,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "score": 0.553,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1364,
      "y": 1445,
      "width": 36,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "score": 0.527,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2191,
      "y": 914,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2056,
      "y": 1625,
      "width": 37,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 308,
      "y": 757,
      "width": 36,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.534,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1481,
      "y": 1447,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1052,
      "y": 676,
      "width": 45,
      "height": 45,
      "kind": "gate",
      "gate": "other",
      "code": "9B",
      "score": 0.738,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3126,
      "y": 1605,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.553,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 483,
      "y": 1227,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "score": 0.63,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1366,
      "y": 1206,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "score": 0.523,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1312,
      "y": 502,
      "width": 35,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "score": 0.512,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2215,
      "y": 1455,
      "width": 36,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 434,
      "y": 672,
      "width": 41,
      "height": 45,
      "kind": "gate",
      "gate": "other",
      "code": "9B",
      "score": 0.817,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2216,
      "y": 1351,
      "width": 34,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "score": 0.605,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2019,
      "y": 534,
      "width": 32,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1367,
      "y": 970,
      "width": 36,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
