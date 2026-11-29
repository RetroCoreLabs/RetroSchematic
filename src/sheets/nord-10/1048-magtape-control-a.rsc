{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2026-11-29T21:14:43Z"
  },
  "sheet": {
    "id": "2A48",
    "title": "MAGTAPE CONTROL A",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 62
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1048",
    "title": "MAGTAPE CONTROL A",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1048-magtape-control-a-files/sources/2A48-p62.png",
      "title": "2A48 MAGTAPE CONTROL A (book page 62)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 62,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 62,
        "sheetNumber": "2A48",
        "revision": "1048/IV",
        "title": "MAGTAPE CONTROL A",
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
        "text": "DMA (proven from drawing notes): 1014 DMA REGISTERS is the DMA card the older controllers use: 1048/IV (MAGTAPE CONTROL A, book p62) and 1123.C (PERTEC MT CONTROL A, book p147) both show \"DMA0 -> M2 (To 1014)\", \"WRITE CORE / WRITE 1022\" and IRQ on pin 26.",
        "source": "NORD-10 drawings book or ND-06.012.01, as the text says",
        "confidence": "unknown"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 2125,
      "y": 826,
      "width": 90,
      "height": 679,
      "kind": "chip",
      "code": "16B",
      "type": "7474",
      "score": 0.821,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1799,
      "y": 1570,
      "width": 96,
      "height": 488,
      "kind": "chip",
      "code": "13C",
      "type": "7475",
      "score": 0.851,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1116,
      "y": 301,
      "width": 108,
      "height": 418,
      "kind": "chip",
      "code": "18A",
      "type": "74175",
      "score": 0.598,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 887,
      "y": 1335,
      "width": 141,
      "height": 189,
      "kind": "chip",
      "score": 0.596,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 592,
      "y": 1786,
      "width": 131,
      "height": 177,
      "kind": "chip",
      "score": 0.855,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
