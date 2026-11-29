{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2026-11-29T19:19:39Z"
  },
  "sheet": {
    "id": "4A67",
    "title": "4K PROM",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 223
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1167",
    "partNumber": "322417",
    "title": "4K PROM",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "4K PROM board, organized as 4K of 32 bits (4 bytes) words. Using 32 pieces of PROM chips, 1024 x 4 bits x 32 pieces (total 16 KB). This is the microprogram for the NORD-10 CPU. The microprogram has normally a 48bits floating point arithmetic, but a 32bits version exists (PROMs are missing on my card).",
    "printVersion": "D",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "D",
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
    "chipset": [
      {
        "name": "00..31",
        "description": "D3625 or F93453 - PROM x 32 pieces"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "4A67-4k-prom-1167-files/sources/4A67-p223.png",
      "title": "4A67 4K PROM (book page 223)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 223,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 223,
        "sheetNumber": "4A67",
        "revision": "1167.D",
        "title": "4K PROM",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322417-1.jpg",
        "side": "component",
        "version": "D",
        "variant": "old, 48bits",
        "caption": "Component side, PCB version D, old, 48bits"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322417-2.jpg",
        "side": "solder",
        "version": "D",
        "variant": "old, 48bits",
        "caption": "Solder side, PCB version D, old, 48bits"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322417-3.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, 48bits",
        "caption": "Component side, PCB version D, new, 48bits"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322417-4.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, 48bits",
        "caption": "Solder side, PCB version D, new, 48bits"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322417-5.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, 32bits",
        "caption": "Component side, PCB version D, new, 32bits"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322417-6.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, 32bits",
        "caption": "Solder side, PCB version D, new, 32bits"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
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
