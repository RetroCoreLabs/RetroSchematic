{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 2,
    "modified": "2026-11-29T19:19:26Z"
  },
  "sheet": {
    "id": "4A04",
    "title": "CALCOMP PLOTTER/500",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 119
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1104",
    "title": "CALCOMP PLOTTER/500",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "4A04-calcomp-plotter-500-1104-files/sources/4A04-p119.png",
      "title": "4A04 CALCOMP PLOTTER/500 (book page 119)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 119,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 119,
        "sheetNumber": "4A04",
        "revision": "1104",
        "title": "CALCOMP PLOTTER/500",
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
        "text": "Cards with stated device number / ident: Ident switch marked \"11\" (octal). BINT10 on pin 27",
        "source": "book p119, p130 (1112.D)",
        "confidence": "proven",
        "status": "ident 11 proven; level 10 inferred; agrees with Appendix B Calcomp 1 (440-443, level 10, ident 11)"
      }
    ]
  }
}
