{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T23:04:44Z"
  },
  "sheet": {
    "id": "1314",
    "title": "-5V GEN (NORCOM-74)",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 251
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1314",
    "title": "-5V GEN (NORCOM-74)",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1314-5v-gen-files/sources/1314-p251.png",
      "title": "(no sheet number; drawing-no. box says NORCOM-74) -5V GEN (NORCOM-74) (book page 251)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 251,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 251,
        "sheetNumber": "(no sheet number; drawing-no. box says NORCOM-74)",
        "revision": "1314",
        "title": "-5V GEN (NORCOM-74)",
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
      "x": 523,
      "y": 3324,
      "width": 21,
      "height": 20,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.306,
      "finder": "det-L3, 2026-11-30",
      "state": "not-checked"
    }
  ]
}
