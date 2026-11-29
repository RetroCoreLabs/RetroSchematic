{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 2,
    "modified": "2026-11-29T19:19:05Z"
  },
  "sheet": {
    "id": "2A15",
    "title": "DRUM SEQUENSER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 18
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1015",
    "title": "DRUM SEQUENSER",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "2A15-drum-sequenser-1015-files/sources/2A15-p18.png",
      "title": "2A15 DRUM SEQUENSER (book page 18)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 18,
        "dpi": 300
      }
    },
    {
      "file": "2A15-drum-sequenser-1015-files/sources/2A15-p19.png",
      "title": "2A15 DRUM SEQUENSER (book page 19)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 19,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 18,
        "sheetNumber": "2A15",
        "revision": "1015/IV",
        "title": "DRUM SEQUENSER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 19,
        "sheetNumber": "2A15",
        "revision": "1015.E",
        "title": "DRUM SEQUENSER",
        "source": 2,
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
  }
}
