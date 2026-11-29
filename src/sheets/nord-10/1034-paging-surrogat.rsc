{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T22:41:43Z"
  },
  "sheet": {
    "id": "1034",
    "title": "PAGING SURROGAT",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 43
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1034",
    "title": "PAGING SURROGAT",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1034-paging-surrogat-files/sources/1034-p43.png",
      "title": "(no sheet number; drawing-no. box empty) PAGING SURROGAT (book page 43)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 43,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 43,
        "sheetNumber": "(no sheet number; drawing-no. box empty)",
        "revision": "1034/III",
        "title": "PAGING SURROGAT",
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
      "x": 1726,
      "y": 2113,
      "width": 95,
      "height": 151,
      "kind": "gate",
      "gate": "nand",
      "code": "15C",
      "score": 0.361,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1933,
      "y": 2169,
      "width": 99,
      "height": 125,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "14B",
      "score": 0.43,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1638,
      "y": 2184,
      "width": 99,
      "height": 110,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "4B",
      "score": 0.314,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1763,
      "y": 1241,
      "width": 88,
      "height": 109,
      "kind": "gate",
      "gate": "nand",
      "score": 0.374,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1180,
      "y": 1226,
      "width": 69,
      "height": 88,
      "kind": "gate",
      "gate": "nand",
      "score": 0.641,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
