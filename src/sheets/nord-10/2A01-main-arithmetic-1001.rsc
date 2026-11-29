{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2026-11-29T19:19:01Z"
  },
  "sheet": {
    "id": "2A01",
    "title": "MAIN ARITHMETIC",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 4
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1001",
    "partNumber": "322000",
    "title": "Arithmetic",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "The main arithmetic of the NORD-10 CPU. Using four of the famous and versatile ALU chip SN74181, 8 bits shift registers and bistable latches.",
    "printVersion": "II",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "I",
        "eco": "_"
      },
      {
        "print": "II",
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
    "chipset": [
      {
        "name": "SN74100",
        "description": "Latch x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74100.pdf"
      },
      {
        "name": "SN74181",
        "description": "ALU x 4 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74181.pdf"
      },
      {
        "name": "SN74198",
        "description": "Shift register x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74198.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "2A01-main-arithmetic-1001-files/sources/2A01-p4.png",
      "title": "2A01 MAIN ARITHMETIC (book page 4)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 4,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 4,
        "sheetNumber": "2A01",
        "revision": "1001/II",
        "title": "MAIN ARITHMETIC",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322000-1.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322000-2.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322000-3.jpg",
        "side": "component",
        "version": "II",
        "variant": "old",
        "caption": "Component side, PCB version II, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322000-4.jpg",
        "side": "solder",
        "version": "II",
        "variant": "old",
        "caption": "Solder side, PCB version II, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322000-5.jpg",
        "side": "component",
        "version": "II",
        "variant": "new",
        "caption": "Component side, PCB version II, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322000-6.jpg",
        "side": "solder",
        "version": "II",
        "variant": "new",
        "caption": "Solder side, PCB version II, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322000.html",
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
