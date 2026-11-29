{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T21:29:52Z"
  },
  "sheet": {
    "id": "4A40",
    "title": "TALLY MATRIX PRINTER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 171
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1140",
    "partNumber": "322074",
    "title": "Tally Matrix Printer Interface",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Tally matrix printer interface.",
    "printVersion": "B",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "B",
        "eco": "0"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 179
      },
      "layers": 2
    },
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1140-tally-matrix-printer-files/sources/4A40-p171.png",
      "title": "4A40 TALLY MATRIX PRINTER (book page 171)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 171,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 171,
        "sheetNumber": "4A40",
        "revision": "1140.B",
        "title": "TALLY MATRIX PRINTER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322074-B1.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322074-B2.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322074.html",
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
        "text": "Cards with only interrupt signal names (level inferred from the name): the drawing shows BINT10 pin 27; the catalogue says -",
        "source": "NORD-10 drawings book",
        "confidence": "inferred",
        "status": "level inferred from the interrupt signal name"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 1025,
      "y": 810,
      "width": 98,
      "height": 464,
      "kind": "chip",
      "code": "1D",
      "type": "8123",
      "score": 0.684,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1023,
      "y": 1258,
      "width": 94,
      "height": 464,
      "kind": "chip",
      "code": "2C",
      "type": "8123",
      "score": 0.664,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 436,
      "y": 1898,
      "width": 93,
      "height": 456,
      "kind": "chip",
      "code": "19D",
      "type": "74157",
      "score": 0.736,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1923,
      "y": 440,
      "width": 86,
      "height": 452,
      "kind": "chip",
      "code": "14D",
      "type": "74157",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2273,
      "y": 1677,
      "width": 106,
      "height": 330,
      "kind": "chip",
      "code": "19C",
      "type": "74151",
      "score": 0.7,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2608,
      "y": 34,
      "width": 93,
      "height": 305,
      "kind": "chip",
      "code": "5C",
      "type": "7474",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 353,
      "y": 72,
      "width": 81,
      "height": 331,
      "kind": "chip",
      "code": "7E",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2469,
      "y": 467,
      "width": 83,
      "height": 317,
      "kind": "chip",
      "code": "19B",
      "type": "74175",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2493,
      "y": 1892,
      "width": 91,
      "height": 283,
      "kind": "chip",
      "code": "16C",
      "type": "7474",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2467,
      "y": 856,
      "width": 78,
      "height": 307,
      "kind": "chip",
      "code": "17B",
      "type": "74175",
      "score": 0.539,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1487,
      "y": 1795,
      "width": 61,
      "height": 303,
      "kind": "chip",
      "code": "2B",
      "score": 0.845,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1496,
      "y": 1299,
      "width": 59,
      "height": 287,
      "kind": "chip",
      "code": "2A",
      "score": 0.764,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1784,
      "y": 1735,
      "width": 68,
      "height": 198,
      "kind": "chip",
      "code": "5B",
      "score": 0.383,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1796,
      "y": 1241,
      "width": 58,
      "height": 178,
      "kind": "chip",
      "code": "4A",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 267,
      "y": 1254,
      "width": 56,
      "height": 93,
      "kind": "chip",
      "code": "5B",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
