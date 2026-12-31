{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-12-30T15:22:08Z"
  },
  "sheet": {
    "id": "5121",
    "title": "INSTRUCTION CACHE CONTROL",
    "machine": "ND-500",
    "bus": "nd-500",
    "source": {
      "document": "ND-324321-A1-EN.pdf (the PDF is kept outside this repository, the pages are stored as original pages)"
    },
    "note": "Card file: the pages of the ND drawing as original pages, and the board facts and photos from the ND PCB catalogue. Nothing is read off the pages yet."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "5121",
    "partNumber": "324321",
    "title": "N-570 Instruction Cache Controller",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "Instruction Cache Controller in the ND-500/2 CPU. Maintains a 4K instruction cache with a 33 bits word size (27 bits segment address + 6 status bits). Using 33 pieces of SRAM chip for the cache memory, 4096 x 1 bit x 33 pieces (total 16.5 KB). Typical position is #8 in the ND-500/2 crate.",
    "printVersion": "A",
    "ecoVersion": "B",
    "printVersions": [
      {
        "print": "A",
        "eco": "B"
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
        "name": "30700A"
      },
      {
        "name": "30701A"
      },
      {
        "name": "CY7C147",
        "description": "SRAM x 33 pieces",
        "url": "http://sintran.com/library/libother/extern/CY7C147.pdf"
      },
      {
        "name": "HM6147",
        "description": "SRAM x 33 pieces",
        "url": "http://sintran.com/library/libother/extern/HM6147.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "324321-5121-instruction-cache-control-files/sources/ND-324321-A1-EN-p-01.png",
      "title": "ND-324321-A1-EN, PDF page 1 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324321-A1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    },
    {
      "file": "324321-5121-instruction-cache-control-files/sources/ND-324321-A1-EN-p-02.png",
      "title": "ND-324321-A1-EN, PDF page 2 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324321-A1-EN.pdf",
        "pdfPage": 2,
        "dpi": 300
      }
    },
    {
      "file": "324321-5121-instruction-cache-control-files/sources/ND-324321-A1-EN-p-03.png",
      "title": "ND-324321-A1-EN, PDF page 3 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324321-A1-EN.pdf",
        "pdfPage": 3,
        "dpi": 300
      }
    },
    {
      "file": "324321-5121-instruction-cache-control-files/sources/ND-324321-A1-EN-p-04.png",
      "title": "ND-324321-A1-EN, PDF page 4 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324321-A1-EN.pdf",
        "pdfPage": 4,
        "dpi": 300
      }
    },
    {
      "file": "324321-5121-instruction-cache-control-files/sources/ND-324321-A1-EN-p-05.png",
      "title": "ND-324321-A1-EN, PDF page 5 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324321-A1-EN.pdf",
        "pdfPage": 5,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "324321-5121-instruction-cache-control-files/photos/324321-component-side-A-CY7C147.jpg",
      "side": "component",
      "version": "A",
      "variant": "CY7C147",
      "caption": "Component side, PCB version A, CY7C147",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read",
        "quote": "picture nd-324321-A3.jpg on the board's page"
      },
      "catalogueFile": "324321/324321-Component Side - PCB Version A CY7C147.jpg"
    },
    {
      "file": "324321-5121-instruction-cache-control-files/photos/324321-solder-side-A-CY7C147.jpg",
      "side": "solder",
      "version": "A",
      "variant": "CY7C147",
      "caption": "Solder side, PCB version A, CY7C147",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read",
        "quote": "picture nd-324321-A4.jpg on the board's page"
      },
      "catalogueFile": "324321/324321-Solder Side - PCB Version A CY7C147.jpg"
    },
    {
      "file": "324321-5121-instruction-cache-control-files/photos/324321-component-side-A-HM6147.jpg",
      "side": "component",
      "version": "A",
      "variant": "HM6147",
      "caption": "Component side, PCB version A, HM6147",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read",
        "quote": "picture nd-324321-A1.jpg on the board's page"
      },
      "catalogueFile": "324321/324321-Component Side - PCB Version A HM6147.jpg"
    },
    {
      "file": "324321-5121-instruction-cache-control-files/photos/324321-solder-side-A-HM6147.jpg",
      "side": "solder",
      "version": "A",
      "variant": "HM6147",
      "caption": "Solder side, PCB version A, HM6147",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324321.html",
        "confidence": "read",
        "quote": "picture nd-324321-A2.jpg on the board's page"
      },
      "catalogueFile": "324321/324321-Solder Side - PCB Version A HM6147.jpg"
    }
  ]
}
