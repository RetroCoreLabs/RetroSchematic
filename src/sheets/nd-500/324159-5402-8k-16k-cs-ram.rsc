{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-12-30T15:21:58Z"
  },
  "sheet": {
    "id": "5402",
    "title": "8K/16K CS RAM",
    "machine": "ND-500",
    "bus": "nd-500",
    "source": {
      "document": "ND-324159-A1-EN.pdf (the PDF is kept outside this repository, the pages are stored as original pages)"
    },
    "note": "Card file: the pages of the ND drawing as original pages, and the board facts and photos from the ND PCB catalogue. Nothing is read off the pages yet."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "5402",
    "partNumber": "324159",
    "title": "N-570 8K CS RAM",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "8K Control Store (μcode memory) in the ND-500/1 and the ND-500/2 CPU. Arranged as 8K μcode words of 144 bits each (18 bytes per. μcode word). Using 72 pieces of SRAM chips, 4096 x 4 bit x 72 (total 144 KB). Typical position is #17 in the ND-500/2 crate.",
    "printVersion": "A",
    "ecoVersion": "A",
    "printVersions": [
      {
        "print": "A",
        "eco": "A"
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
        "name": "IMS1423",
        "description": "SRAM x 72 pieces",
        "url": "http://sintran.com/library/libother/extern/IMS1423.pdf"
      },
      {
        "name": "TMM2068",
        "description": "SRAM x 72 pieces",
        "url": "http://sintran.com/library/libother/extern/TMM2068.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "324159-5402-8k-16k-cs-ram-files/sources/ND-324159-A1-EN-p-01.png",
      "title": "ND-324159-A1-EN, PDF page 1 of 2",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324159-A1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    },
    {
      "file": "324159-5402-8k-16k-cs-ram-files/sources/ND-324159-A1-EN-p-02.png",
      "title": "ND-324159-A1-EN, PDF page 2 of 2",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324159-A1-EN.pdf",
        "pdfPage": 2,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "324159-5402-8k-16k-cs-ram-files/photos/324159-component-side-A-IMS1423-nd-324159-A5.jpg",
      "side": "component",
      "version": "A",
      "variant": "IMS1423",
      "caption": "Component side, PCB version A, IMS1423",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read",
        "quote": "picture nd-324159-A5.jpg on the board's page"
      },
      "catalogueFile": "324159/324159-Component Side - PCB Version A IMS1423.jpg"
    },
    {
      "file": "324159-5402-8k-16k-cs-ram-files/photos/324159-solder-side-A-IMS1423-nd-324159-A6.jpg",
      "side": "solder",
      "version": "A",
      "variant": "IMS1423",
      "caption": "Solder side, PCB version A, IMS1423",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read",
        "quote": "picture nd-324159-A6.jpg on the board's page"
      },
      "catalogueFile": "324159/324159-Solder Side - PCB Version A IMS1423.jpg"
    },
    {
      "file": "324159-5402-8k-16k-cs-ram-files/photos/324159-component-side-A-IMS1423-nd-324159-A1.jpg",
      "side": "component",
      "version": "A",
      "variant": "IMS1423",
      "caption": "Component side, PCB version A, IMS1423",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read",
        "quote": "picture nd-324159-A1.jpg on the board's page"
      },
      "catalogueFile": "324159/324159-Component Side - PCB Version A IMS1423 (nd-324159-A1).jpg"
    },
    {
      "file": "324159-5402-8k-16k-cs-ram-files/photos/324159-solder-side-A-IMS1423-nd-324159-A2.jpg",
      "side": "solder",
      "version": "A",
      "variant": "IMS1423",
      "caption": "Solder side, PCB version A, IMS1423",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read",
        "quote": "picture nd-324159-A2.jpg on the board's page"
      },
      "catalogueFile": "324159/324159-Solder Side - PCB Version A IMS1423 (nd-324159-A2).jpg"
    },
    {
      "file": "324159-5402-8k-16k-cs-ram-files/photos/324159-component-side-A-TMM2068.jpg",
      "side": "component",
      "version": "A",
      "variant": "TMM2068",
      "caption": "Component side, PCB version A, TMM2068",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read",
        "quote": "picture nd-324159-A3.jpg on the board's page"
      },
      "catalogueFile": "324159/324159-Component Side - PCB Version A TMM2068.jpg"
    },
    {
      "file": "324159-5402-8k-16k-cs-ram-files/photos/324159-solder-side-A-TMM2068.jpg",
      "side": "solder",
      "version": "A",
      "variant": "TMM2068",
      "caption": "Solder side, PCB version A, TMM2068",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324159.html",
        "confidence": "read",
        "quote": "picture nd-324159-A4.jpg on the board's page"
      },
      "catalogueFile": "324159/324159-Solder Side - PCB Version A TMM2068.jpg"
    }
  ]
}
