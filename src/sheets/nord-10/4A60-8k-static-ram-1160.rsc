{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2026-11-29T19:19:37Z"
  },
  "sheet": {
    "id": "4A60",
    "title": "8K STATIC RAM",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 210
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1160",
    "partNumber": "322095",
    "title": "8K Static RAM",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "8K words (18 bits each, 16 bits NORD-10 word + 2 parity bits) with static memory. Using 36 pieces of SRAM chips, 4096 x 1 bit x 36 pieces (total 18 KB).",
    "printVersion": "D",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "C",
        "eco": "1"
      },
      {
        "print": "D",
        "eco": "_"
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
    "chipset": [
      {
        "name": "D2147",
        "description": "SRAM x 36 pieces",
        "url": "http://sintran.com/library/libother/extern/D2147.pdf"
      },
      {
        "name": "HM6147",
        "description": "SRAM x 36 pieces",
        "url": "http://sintran.com/library/libother/extern/HM6147.pdf"
      },
      {
        "name": "MCM6147",
        "description": "SRAM x 36 pieces",
        "url": "http://sintran.com/library/libother/extern/MCM6147.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "4A60-8k-static-ram-1160-files/sources/4A60-p210.png",
      "title": "4A60 8K STATIC RAM (book page 210)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 210,
        "dpi": 300
      }
    },
    {
      "file": "4A60-8k-static-ram-1160-files/sources/4A60-p211.png",
      "title": "4A60 8K STATIC RAM (book page 211)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 211,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 210,
        "sheetNumber": "4A60",
        "revision": "1160.C",
        "title": "8K STATIC RAM",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 211,
        "sheetNumber": "4A60",
        "revision": "1160.D",
        "title": "8K STATIC RAM",
        "source": 2,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322095-1.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322095-2.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322095-3.jpg",
        "side": "component",
        "version": "D",
        "variant": "old",
        "caption": "Component side, PCB version D, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322095-4.jpg",
        "side": "solder",
        "version": "D",
        "variant": "old",
        "caption": "Solder side, PCB version D, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322095-5.jpg",
        "side": "component",
        "version": "D",
        "variant": "new",
        "caption": "Component side, PCB version D, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322095-6.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new",
        "caption": "Solder side, PCB version D, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322095.html",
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
  }
}
