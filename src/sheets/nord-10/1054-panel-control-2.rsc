{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T21:15:18Z"
  },
  "sheet": {
    "id": "2A54",
    "title": "PANEL CONTROL 2",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 68
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1054",
    "partNumber": "322053",
    "title": "Panel Control 2",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Panel control.",
    "printVersion": "VII",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "VII",
        "eco": "_"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322053.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322053.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322053.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322053.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322053.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322053.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322053.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322053.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322053.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322053.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322053.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322053.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1054-panel-control-2-files/sources/2A54-p68.png",
      "title": "2A54 PANEL CONTROL 2 (book page 68)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 68,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 68,
        "sheetNumber": "2A54",
        "revision": "1054/VI",
        "title": "PANEL CONTROL 2",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "NORD-10 Operator's Panel Hardware Description (PDF kept outside the repository)",
        "pdfPage": 29,
        "sheetNumber": "2A54",
        "revision": "PANEL CONTROL 2 1054/VI, 1054/VII",
        "confidence": "proven",
        "note": "a copy of the drawing in another document; /VII is newer than the book (/VI)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322053-1.jpg",
        "side": "component",
        "version": "VII",
        "caption": "Component side, PCB version VII"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322053-2.jpg",
        "side": "solder",
        "version": "VII",
        "caption": "Solder side, PCB version VII"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322053.html",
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
      "x": 390,
      "y": 965,
      "width": 105,
      "height": 514,
      "kind": "chip",
      "code": "12B",
      "type": "7401",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 934,
      "y": 410,
      "width": 96,
      "height": 552,
      "kind": "chip",
      "code": "14B",
      "type": "7474",
      "score": 0.397,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 397,
      "y": 136,
      "width": 90,
      "height": 588,
      "kind": "chip",
      "code": "2B",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 391,
      "y": 722,
      "width": 94,
      "height": 463,
      "kind": "chip",
      "code": "2C",
      "type": "7474",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1612,
      "y": 184,
      "width": 92,
      "height": 460,
      "kind": "chip",
      "code": "6B",
      "type": "7414",
      "score": 0.532,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2575,
      "y": 236,
      "width": 152,
      "height": 236,
      "kind": "chip",
      "score": 0.537,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1260,
      "y": 1318,
      "width": 124,
      "height": 239,
      "kind": "chip",
      "code": "8C",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3040,
      "y": 244,
      "width": 100,
      "height": 204,
      "kind": "chip",
      "code": "2C",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2506,
      "y": 236,
      "width": 87,
      "height": 205,
      "kind": "chip",
      "code": "2A",
      "type": "8123",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1143,
      "y": 2055,
      "width": 86,
      "height": 205,
      "kind": "chip",
      "code": "19C",
      "type": "7474",
      "score": 0.387,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1641,
      "y": 741,
      "width": 65,
      "height": 243,
      "kind": "chip",
      "code": "18A",
      "score": 0.421,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1964,
      "y": 289,
      "width": 60,
      "height": 234,
      "kind": "chip",
      "code": "6A",
      "score": 0.351,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 928,
      "y": 210,
      "width": 85,
      "height": 161,
      "kind": "chip",
      "code": "12C",
      "type": "74120",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
