{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T21:15:54Z"
  },
  "sheet": {
    "id": "2A62",
    "title": "STATUS",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 75
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1062",
    "partNumber": "322143",
    "title": "HP Status",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "NORD-10/S status. Holds the status register (status register bits 0..7) for all 16 levels. Using two RAM chips as the register storage, 16 x 4 bits x 2 pieces (total 16 bytes or 16 status registers of 8 bits each). The card without components are used as a dummy card. It is inserted in the IO crate (in the place where an IO-card is removed), to not break the interrupt lines.",
    "printVersion": "I",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "I",
        "eco": "0"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1062-status-files/sources/2A62-p75.png",
      "title": "2A62 STATUS (book page 75)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 75,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 75,
        "sheetNumber": "2A62",
        "revision": "1062",
        "title": "STATUS",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322143-1.jpg",
        "side": "component",
        "version": "I",
        "variant": "old",
        "caption": "Component side, PCB version I, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322143-2.jpg",
        "side": "solder",
        "version": "I",
        "variant": "old",
        "caption": "Solder side, PCB version I, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322143-3.jpg",
        "side": "component",
        "version": "I",
        "variant": "new",
        "caption": "Component side, PCB version I, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322143-4.jpg",
        "side": "solder",
        "version": "I",
        "variant": "new",
        "caption": "Solder side, PCB version I, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322143-5.jpg",
        "side": "component",
        "version": "I",
        "variant": "new, dummy card",
        "caption": "Component side, PCB version I, new, dummy card"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322143-6.jpg",
        "side": "solder",
        "version": "I",
        "variant": "new, dummy card",
        "caption": "Solder side, PCB version I, new, dummy card"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322143.html",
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
      "x": 1326,
      "y": 625,
      "width": 121,
      "height": 393,
      "kind": "chip",
      "code": "4D",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1084,
      "y": 1158,
      "width": 100,
      "height": 440,
      "kind": "chip",
      "code": "16C",
      "score": 0.704,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1480,
      "y": 1850,
      "width": 123,
      "height": 345,
      "kind": "chip",
      "code": "19D",
      "score": 0.453,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2220,
      "y": 857,
      "width": 94,
      "height": 426,
      "kind": "chip",
      "code": "13A",
      "score": 0.528,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 309,
      "y": 1736,
      "width": 98,
      "height": 405,
      "kind": "chip",
      "code": "19D",
      "type": "74153",
      "score": 0.581,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1333,
      "y": 120,
      "width": 115,
      "height": 331,
      "kind": "chip",
      "code": "4B",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2409,
      "y": 142,
      "width": 138,
      "height": 273,
      "kind": "chip",
      "code": "19A",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 730,
      "y": 1692,
      "width": 87,
      "height": 428,
      "kind": "chip",
      "code": "13D",
      "type": "74157",
      "score": 0.591,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1061,
      "y": 1710,
      "width": 82,
      "height": 447,
      "kind": "chip",
      "code": "16D",
      "type": "7453",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1539,
      "y": 1176,
      "width": 118,
      "height": 309,
      "kind": "chip",
      "code": "19C",
      "score": 0.475,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2054,
      "y": 37,
      "width": 112,
      "height": 323,
      "kind": "chip",
      "code": "19B",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2227,
      "y": 1331,
      "width": 85,
      "height": 423,
      "kind": "chip",
      "code": "10A",
      "score": 0.723,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 552,
      "y": 119,
      "width": 117,
      "height": 294,
      "kind": "chip",
      "code": "7A",
      "type": "74191",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3146,
      "y": 1033,
      "width": 87,
      "height": 394,
      "kind": "chip",
      "code": "14B",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3147,
      "y": 121,
      "width": 79,
      "height": 386,
      "kind": "chip",
      "code": "1A",
      "score": 0.565,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2854,
      "y": 1055,
      "width": 80,
      "height": 350,
      "kind": "chip",
      "code": "16B",
      "type": "7475",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2791,
      "y": 108,
      "width": 86,
      "height": 317,
      "kind": "chip",
      "code": "9B",
      "score": 0.491,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 547,
      "y": 562,
      "width": 111,
      "height": 240,
      "kind": "chip",
      "code": "7B",
      "type": "7474",
      "score": 0.615,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2053,
      "y": 1960,
      "width": 106,
      "height": 245,
      "kind": "chip",
      "code": "7D",
      "score": 0.722,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2372,
      "y": 1910,
      "width": 85,
      "height": 239,
      "kind": "chip",
      "code": "12B",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
