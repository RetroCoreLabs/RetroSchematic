{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-12-30T15:22:08Z"
  },
  "sheet": {
    "id": "5120",
    "title": "INSTRUCTION MEMORY MANAGEMENT",
    "machine": "ND-500",
    "bus": "nd-500",
    "source": {
      "document": "ND-324320-A1-EN.pdf (the PDF is kept outside this repository, the pages are stored as original pages)"
    },
    "note": "Card file: the pages of the ND drawing as original pages, and the board facts and photos from the ND PCB catalogue. Nothing is read off the pages yet."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "5120",
    "partNumber": "324320",
    "title": "N-570 Instruction Memory Management",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "Instruction Memory Management in the ND-500/2 CPU. Maintains the physical segment and capability tables. Using 18 pieces of SRAM chip for the MMS tables, 4096 x 4 bits x 18 pieces (total 36 KB). Typical position is #11 in the ND-500/2 crate.",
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
    "leds": [
      {
        "id": "LD1",
        "color": "yellow",
        "text": "LD1 (yellow) - Memory management system on (paging on)"
      }
    ],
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
        "name": "CY7C168",
        "description": "SRAM x 18 pieces",
        "url": "http://sintran.com/library/libother/extern/CY7C168.pdf"
      },
      {
        "name": "IMS1423",
        "description": "SRAM x 18 pieces",
        "url": "http://sintran.com/library/libother/extern/IMS1423.pdf"
      },
      {
        "name": "TMM2068",
        "description": "SRAM x 18 pieces",
        "url": "http://sintran.com/library/libother/extern/TMM2068.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "324320-5120-instruction-memory-management-files/sources/ND-324320-A1-EN-p-01.png",
      "title": "ND-324320-A1-EN, PDF page 1 of 6",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324320-A1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    },
    {
      "file": "324320-5120-instruction-memory-management-files/sources/ND-324320-A1-EN-p-02.png",
      "title": "ND-324320-A1-EN, PDF page 2 of 6",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324320-A1-EN.pdf",
        "pdfPage": 2,
        "dpi": 300
      }
    },
    {
      "file": "324320-5120-instruction-memory-management-files/sources/ND-324320-A1-EN-p-03.png",
      "title": "ND-324320-A1-EN, PDF page 3 of 6",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324320-A1-EN.pdf",
        "pdfPage": 3,
        "dpi": 300
      }
    },
    {
      "file": "324320-5120-instruction-memory-management-files/sources/ND-324320-A1-EN-p-04.png",
      "title": "ND-324320-A1-EN, PDF page 4 of 6",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324320-A1-EN.pdf",
        "pdfPage": 4,
        "dpi": 300
      }
    },
    {
      "file": "324320-5120-instruction-memory-management-files/sources/ND-324320-A1-EN-p-05.png",
      "title": "ND-324320-A1-EN, PDF page 5 of 6",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324320-A1-EN.pdf",
        "pdfPage": 5,
        "dpi": 300
      }
    },
    {
      "file": "324320-5120-instruction-memory-management-files/sources/ND-324320-A1-EN-p-06.png",
      "title": "ND-324320-A1-EN, PDF page 6 of 6",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324320-A1-EN.pdf",
        "pdfPage": 6,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "324320-5120-instruction-memory-management-files/photos/324320-component-side-A-using-CY7C168.jpg",
      "side": "component",
      "version": "A",
      "variant": "using CY7C168",
      "caption": "Component side, PCB version A, using CY7C168",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read",
        "quote": "picture nd-324320-A3.jpg on the board's page"
      },
      "catalogueFile": "324320/324320-Component Side - PCB Version A using CY7C168.jpg"
    },
    {
      "file": "324320-5120-instruction-memory-management-files/photos/324320-solder-side-A-using-CY7C168.jpg",
      "side": "solder",
      "version": "A",
      "variant": "using CY7C168",
      "caption": "Solder side, PCB version A, using CY7C168",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read",
        "quote": "picture nd-324320-A4.jpg on the board's page"
      },
      "catalogueFile": "324320/324320-Solder Side - PCB Version A using CY7C168.jpg"
    },
    {
      "file": "324320-5120-instruction-memory-management-files/photos/324320-component-side-A-using-IMS1423.jpg",
      "side": "component",
      "version": "A",
      "variant": "using IMS1423",
      "caption": "Component side, PCB version A, using IMS1423",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read",
        "quote": "picture nd-324320-A1.jpg on the board's page"
      },
      "catalogueFile": "324320/324320-Component Side - PCB Version A using IMS1423.jpg"
    },
    {
      "file": "324320-5120-instruction-memory-management-files/photos/324320-solder-side-A-using-IMS1423.jpg",
      "side": "solder",
      "version": "A",
      "variant": "using IMS1423",
      "caption": "Solder side, PCB version A, using IMS1423",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read",
        "quote": "picture nd-324320-A2.jpg on the board's page"
      },
      "catalogueFile": "324320/324320-Solder Side - PCB Version A using IMS1423.jpg"
    },
    {
      "file": "324320-5120-instruction-memory-management-files/photos/324320-component-side-A-using-TMM2068.jpg",
      "side": "component",
      "version": "A",
      "variant": "using TMM2068",
      "caption": "Component side, PCB version A, using TMM2068",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read",
        "quote": "picture nd-324320-A5.jpg on the board's page"
      },
      "catalogueFile": "324320/324320-Component Side - PCB Version A using TMM2068.jpg"
    },
    {
      "file": "324320-5120-instruction-memory-management-files/photos/324320-solder-side-A-using-TMM2068.jpg",
      "side": "solder",
      "version": "A",
      "variant": "using TMM2068",
      "caption": "Solder side, PCB version A, using TMM2068",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324320.html",
        "confidence": "read",
        "quote": "picture nd-324320-A6.jpg on the board's page"
      },
      "catalogueFile": "324320/324320-Solder Side - PCB Version A using TMM2068.jpg"
    }
  ]
}
