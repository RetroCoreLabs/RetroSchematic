{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T21:08:41Z"
  },
  "sheet": {
    "id": "2A03",
    "title": "STATUS",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 6
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1003",
    "partNumber": "322002",
    "title": "Status",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "NORD-10 status register. Holds the status register (status register bits 0..7) for all 16 levels. Using two RAM chips as the register storage, 16 x 4 bits x 2 pieces (total 16 bytes or 16 status registers of 8 bits each).",
    "printVersion": "III",
    "ecoVersion": "3",
    "printVersions": [
      {
        "print": "II",
        "eco": "3"
      },
      {
        "print": "III",
        "eco": "3"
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
    "chipset": [
      {
        "name": "DM8599",
        "description": "RAM x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/DM8599.pdf"
      },
      {
        "name": "SN74189",
        "description": "RAM x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74189.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1003-status-files/sources/2A03-p6.png",
      "title": "2A03/II STATUS (book page 6)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 6,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 6,
        "sheetNumber": "2A03/II",
        "revision": "1003/II",
        "title": "STATUS",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322002-1.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322002-2.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322002-3.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322002-4.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322002.html",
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
      "x": 1367,
      "y": 741,
      "width": 118,
      "height": 361,
      "kind": "chip",
      "code": "14D",
      "score": 0.441,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2336,
      "y": 291,
      "width": 139,
      "height": 302,
      "kind": "chip",
      "code": "4A",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1375,
      "y": 290,
      "width": 117,
      "height": 352,
      "kind": "chip",
      "code": "1D",
      "type": "74151",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1159,
      "y": 1213,
      "width": 86,
      "height": 419,
      "kind": "chip",
      "code": "16D",
      "type": "8160",
      "score": 0.914,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1558,
      "y": 1220,
      "width": 112,
      "height": 316,
      "kind": "chip",
      "code": "2C",
      "type": "8551",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2425,
      "y": 1127,
      "width": 129,
      "height": 271,
      "kind": "chip",
      "code": "16A",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1128,
      "y": 1702,
      "width": 92,
      "height": 328,
      "kind": "chip",
      "code": "1C",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1510,
      "y": 1864,
      "width": 97,
      "height": 299,
      "kind": "chip",
      "code": "9D",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2179,
      "y": 968,
      "width": 85,
      "height": 341,
      "kind": "chip",
      "code": "9B",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 839,
      "y": 1727,
      "width": 77,
      "height": 359,
      "kind": "chip",
      "code": "5C",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2018,
      "y": 250,
      "width": 104,
      "height": 265,
      "kind": "chip",
      "code": "9D",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2184,
      "y": 1396,
      "width": 75,
      "height": 349,
      "kind": "chip",
      "code": "9C",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2685,
      "y": 285,
      "width": 75,
      "height": 345,
      "kind": "chip",
      "code": "2A",
      "type": "74174",
      "score": 0.704,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2025,
      "y": 1924,
      "width": 99,
      "height": 244,
      "kind": "chip",
      "code": "19A",
      "score": 0.679,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2740,
      "y": 1130,
      "width": 76,
      "height": 289,
      "kind": "chip",
      "code": "16B",
      "score": 0.787,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3004,
      "y": 1154,
      "width": 76,
      "height": 280,
      "kind": "chip",
      "code": "7B",
      "score": 0.689,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 679,
      "y": 342,
      "width": 102,
      "height": 207,
      "kind": "chip",
      "code": "7A",
      "type": "7474",
      "score": 0.5,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3005,
      "y": 308,
      "width": 75,
      "height": 261,
      "kind": "chip",
      "code": "4A",
      "score": 0.574,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 681,
      "y": 676,
      "width": 91,
      "height": 212,
      "kind": "chip",
      "code": "9A",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 467,
      "y": 1790,
      "width": 78,
      "height": 233,
      "kind": "chip",
      "code": "5D",
      "score": 0.671,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
