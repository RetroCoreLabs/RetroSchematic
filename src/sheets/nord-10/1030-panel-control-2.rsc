{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T21:11:55Z"
  },
  "sheet": {
    "id": "2A30",
    "title": "PANEL CONTROL 2",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 37
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1030",
    "partNumber": "322029",
    "title": "Panel Control 2",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Front panel control 2.",
    "printVersion": "I",
    "ecoVersion": "6",
    "printVersions": [
      {
        "print": "I",
        "eco": "6"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 114
      },
      "layers": 2
    },
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1030-panel-control-2-files/sources/2A30-p37.png",
      "title": "2A30 PANEL CONTROL 2 (book page 37)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 37,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 37,
        "sheetNumber": "2A30",
        "revision": "1030/II",
        "title": "PANEL CONTROL 2",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322029-1.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322029-2.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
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
      "x": 959,
      "y": 457,
      "width": 111,
      "height": 521,
      "kind": "chip",
      "code": "4A",
      "type": "74120",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1811,
      "y": 160,
      "width": 119,
      "height": 483,
      "kind": "chip",
      "code": "16B",
      "score": 0.864,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2247,
      "y": 1162,
      "width": 93,
      "height": 608,
      "kind": "chip",
      "code": "4B",
      "type": "7474",
      "score": 0.447,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 970,
      "y": 948,
      "width": 88,
      "height": 628,
      "kind": "chip",
      "code": "14A",
      "type": "74120",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 436,
      "y": 147,
      "width": 84,
      "height": 630,
      "kind": "chip",
      "code": "1A",
      "type": "74120",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 438,
      "y": 1269,
      "width": 88,
      "height": 497,
      "kind": "chip",
      "code": "12B",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2589,
      "y": 349,
      "width": 123,
      "height": 202,
      "kind": "chip",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 566,
      "y": 1932,
      "width": 128,
      "height": 180,
      "kind": "chip",
      "type": "7410",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2428,
      "y": 1668,
      "width": 92,
      "height": 244,
      "kind": "chip",
      "code": "10C",
      "score": 0.619,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1826,
      "y": 714,
      "width": 63,
      "height": 319,
      "kind": "chip",
      "code": "18A",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2491,
      "y": 344,
      "width": 80,
      "height": 237,
      "kind": "chip",
      "code": "2A",
      "type": "8123",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2029,
      "y": 197,
      "width": 73,
      "height": 259,
      "kind": "chip",
      "code": "16A",
      "type": "7411",
      "score": 0.428,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3054,
      "y": 338,
      "width": 81,
      "height": 233,
      "kind": "chip",
      "code": "2C",
      "type": "74120",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 424,
      "y": 757,
      "width": 85,
      "height": 209,
      "kind": "chip",
      "code": "12B",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 424,
      "y": 1017,
      "width": 86,
      "height": 203,
      "kind": "chip",
      "code": "12C",
      "type": "7474",
      "score": 0.746,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2727,
      "y": 366,
      "width": 79,
      "height": 193,
      "kind": "chip",
      "code": "2A",
      "type": "8123",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 961,
      "y": 240,
      "width": 84,
      "height": 164,
      "kind": "chip",
      "code": "12C",
      "score": 0.509,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
