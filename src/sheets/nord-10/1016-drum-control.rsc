{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2026-11-29T21:10:23Z"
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
    }
  ]
}
