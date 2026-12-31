{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-12-30T15:22:00Z"
  },
  "sheet": {
    "id": "5401",
    "title": "8K CS RAM",
    "machine": "ND-500",
    "bus": "nd-500",
    "source": {
      "document": "ND-324151-C1-EN.pdf (the PDF is kept outside this repository, the pages are stored as original pages)"
    },
    "note": "Card file: the pages of the ND drawing as original pages, and the board facts and photos from the ND PCB catalogue. Nothing is read off the pages yet."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "5401",
    "partNumber": "324201",
    "title": "N-500 8K CS RAM",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "8K Control Store (μcode memory) in the ND-500/1 CPU. Arranged as 8K μcode words of 144 bits each (18 bytes per. μcode word). Using 288 pieces of SRAM chips, 4096 x 1 bit x 288 (total 144 KB). Typical position is #17 in the ND-500/2 crate.",
    "printVersion": "C",
    "ecoVersion": "C",
    "printVersions": [
      {
        "print": "A",
        "eco": "C"
      },
      {
        "print": "C",
        "eco": "C"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 405,
        "heightMm": 280
      },
      "layers": 4
    },
    "connectors": [
      {
        "id": "A",
        "text": "(A) Standard ND-500 bus"
      },
      {
        "id": "B",
        "text": "(B) Standard ND-500 bus"
      },
      {
        "id": "C",
        "text": "(C) Standard ND-500 bus"
      },
      {
        "id": "D",
        "text": "(D) Standard ND-500 bus"
      }
    ],
    "chipset": [
      {
        "name": "05900A"
      },
      {
        "name": "HM6147",
        "description": "SRAM x 288 pieces",
        "url": "http://sintran.com/library/libother/extern/HM6147.pdf"
      },
      {
        "name": "MCM6147",
        "description": "SRAM x 288 pieces",
        "url": "http://sintran.com/library/libother/extern/MCM6147.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "324201-5401-8k-cs-ram-files/sources/ND-324151-C1-EN-p-01.png",
      "title": "ND-324151-C1-EN, PDF page 1 of 3",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324151-C1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    },
    {
      "file": "324201-5401-8k-cs-ram-files/sources/ND-324151-C1-EN-p-02.png",
      "title": "ND-324151-C1-EN, PDF page 2 of 3",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324151-C1-EN.pdf",
        "pdfPage": 2,
        "dpi": 300
      }
    },
    {
      "file": "324201-5401-8k-cs-ram-files/sources/ND-324151-C1-EN-p-03.png",
      "title": "ND-324151-C1-EN, PDF page 3 of 3",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324151-C1-EN.pdf",
        "pdfPage": 3,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "324201-5401-8k-cs-ram-files/photos/324201-component-side-C-HM6147.jpg",
      "side": "component",
      "version": "C",
      "variant": "HM6147",
      "caption": "Component side, PCB version C, HM6147",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read",
        "quote": "picture nd-324201-C3.jpg on the board's page"
      },
      "catalogueFile": "324201/324201-Component Side - PCB Version C HM6147.jpg"
    },
    {
      "file": "324201-5401-8k-cs-ram-files/photos/324201-solder-side-C-HM6147.jpg",
      "side": "solder",
      "version": "C",
      "variant": "HM6147",
      "caption": "Solder side, PCB version C, HM6147",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read",
        "quote": "picture nd-324201-C4.jpg on the board's page"
      },
      "catalogueFile": "324201/324201-Solder Side - PCB Version C HM6147.jpg"
    },
    {
      "file": "324201-5401-8k-cs-ram-files/photos/324201-component-side-C-MCM6147.jpg",
      "side": "component",
      "version": "C",
      "variant": "MCM6147",
      "caption": "Component side, PCB version C, MCM6147",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read",
        "quote": "picture nd-324201-C1.jpg on the board's page"
      },
      "catalogueFile": "324201/324201-Component Side - PCB Version C MCM6147.jpg"
    },
    {
      "file": "324201-5401-8k-cs-ram-files/photos/324201-solder-side-C-MCM6147.jpg",
      "side": "solder",
      "version": "C",
      "variant": "MCM6147",
      "caption": "Solder side, PCB version C, MCM6147",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324201.html",
        "confidence": "read",
        "quote": "picture nd-324201-C2.jpg on the board's page"
      },
      "catalogueFile": "324201/324201-Solder Side - PCB Version C MCM6147.jpg"
    }
  ]
}
