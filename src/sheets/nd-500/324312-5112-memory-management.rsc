{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 6,
    "modified": "2026-12-30T15:22:06Z"
  },
  "sheet": {
    "id": "5112",
    "title": "MEMORY MANAGEMENT",
    "machine": "ND-500",
    "bus": "nd-500",
    "source": {
      "document": "ND-324312-K1-EN.pdf, ND-324312-Q1-EN.pdf (the PDFs are kept outside this repository, the pages are stored as original pages)"
    },
    "note": "Card file: the pages of the ND drawing as original pages, and the board facts and photos from the ND PCB catalogue. Nothing is read off the pages yet."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "5112",
    "partNumber": "324312",
    "title": "N-570 Memory Management",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "Data Memory Management in the ND-500/2 CPU. Maintains the physical segment and capability tables. Using 18 pieces of SRAM chip for the MMS tables, 4096 x 4 bits x 18 pieces (total 36 KB). Using 2 pieces of SRAM chip, 4096 x 1 bit x 2 pieces (total 1 KB). On the PCB version Q; there are some ECOs done with very long wire ends on the solder side, this can not be right ! Typical position is #12 in the ND-500/2 crate. Documentation",
    "printVersion": "U",
    "ecoVersion": "W",
    "printVersions": [
      {
        "print": "C",
        "eco": "W"
      },
      {
        "print": "K",
        "eco": "W"
      },
      {
        "print": "Q",
        "eco": "W"
      },
      {
        "print": "U",
        "eco": "W"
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
        "name": "D2147",
        "description": "SRAM x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/D2147.pdf"
      },
      {
        "name": "HM6147",
        "description": "SRAM x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/HM6147.pdf"
      },
      {
        "name": "IMS1420",
        "description": "SRAM x 18 pieces",
        "url": "http://sintran.com/library/libother/extern/IMS1420.pdf"
      },
      {
        "name": "IMS1421",
        "description": "SRAM x 18 pieces",
        "url": "http://sintran.com/library/libother/extern/IMS1420.pdf"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "324312-5112-memory-management-files/sources/ND-324312-K1-EN-p-01.png",
      "title": "ND-324312-K1-EN, PDF page 1 of 6",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324312-K1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    },
    {
      "file": "324312-5112-memory-management-files/sources/ND-324312-K1-EN-p-02.png",
      "title": "ND-324312-K1-EN, PDF page 2 of 6",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324312-K1-EN.pdf",
        "pdfPage": 2,
        "dpi": 300
      }
    },
    {
      "file": "324312-5112-memory-management-files/sources/ND-324312-K1-EN-p-03.png",
      "title": "ND-324312-K1-EN, PDF page 3 of 6",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324312-K1-EN.pdf",
        "pdfPage": 3,
        "dpi": 300
      }
    },
    {
      "file": "324312-5112-memory-management-files/sources/ND-324312-K1-EN-p-04.png",
      "title": "ND-324312-K1-EN, PDF page 4 of 6",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324312-K1-EN.pdf",
        "pdfPage": 4,
        "dpi": 300
      }
    },
    {
      "file": "324312-5112-memory-management-files/sources/ND-324312-K1-EN-p-05.png",
      "title": "ND-324312-K1-EN, PDF page 5 of 6",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324312-K1-EN.pdf",
        "pdfPage": 5,
        "dpi": 300
      }
    },
    {
      "file": "324312-5112-memory-management-files/sources/ND-324312-K1-EN-p-06.png",
      "title": "ND-324312-K1-EN, PDF page 6 of 6",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324312-K1-EN.pdf",
        "pdfPage": 6,
        "dpi": 300
      }
    },
    {
      "file": "324312-5112-memory-management-files/sources/ND-324312-Q1-EN-p-01.png",
      "title": "ND-324312-Q1-EN, PDF page 1 of 1",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324312-Q1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "324312-5112-memory-management-files/photos/324312-component-side-C.jpg",
      "side": "component",
      "version": "C",
      "caption": "Component side, PCB version C",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read",
        "quote": "picture nd-324312-C1.jpg on the board's page"
      },
      "catalogueFile": "324312/324312-Component Side - PCB Version C.jpg"
    },
    {
      "file": "324312-5112-memory-management-files/photos/324312-solder-side-C.jpg",
      "side": "solder",
      "version": "C",
      "caption": "Solder side, PCB version C",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read",
        "quote": "picture nd-324312-C2.jpg on the board's page"
      },
      "catalogueFile": "324312/324312-Solder Side - PCB Version C.jpg"
    },
    {
      "file": "324312-5112-memory-management-files/photos/324312-component-side-K.jpg",
      "side": "component",
      "version": "K",
      "caption": "Component side, PCB version K",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read",
        "quote": "picture nd-324312-K1.jpg on the board's page"
      },
      "catalogueFile": "324312/324312-Component Side - PCB Version K.jpg"
    },
    {
      "file": "324312-5112-memory-management-files/photos/324312-solder-side-K.jpg",
      "side": "solder",
      "version": "K",
      "caption": "Solder side, PCB version K",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read",
        "quote": "picture nd-324312-K2.jpg on the board's page"
      },
      "catalogueFile": "324312/324312-Solder Side - PCB Version K.jpg"
    },
    {
      "file": "324312-5112-memory-management-files/photos/324312-component-side-Q.jpg",
      "side": "component",
      "version": "Q",
      "caption": "Component side, PCB version Q",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read",
        "quote": "picture nd-324312-Q1.jpg on the board's page"
      },
      "catalogueFile": "324312/324312-Component Side - PCB Version Q.jpg"
    },
    {
      "file": "324312-5112-memory-management-files/photos/324312-solder-side-Q.jpg",
      "side": "solder",
      "version": "Q",
      "caption": "Solder side, PCB version Q",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read",
        "quote": "picture nd-324312-Q2.jpg on the board's page"
      },
      "catalogueFile": "324312/324312-Solder Side - PCB Version Q.jpg"
    },
    {
      "file": "324312-5112-memory-management-files/photos/324312-component-side-U.jpg",
      "side": "component",
      "version": "U",
      "caption": "Component side, PCB version U",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read",
        "quote": "picture nd-324312-U1.jpg on the board's page"
      },
      "catalogueFile": "324312/324312-Component Side - PCB Version U.jpg"
    },
    {
      "file": "324312-5112-memory-management-files/photos/324312-solder-side-U.jpg",
      "side": "solder",
      "version": "U",
      "caption": "Solder side, PCB version U",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324312.html",
        "confidence": "read",
        "quote": "picture nd-324312-U2.jpg on the board's page"
      },
      "catalogueFile": "324312/324312-Solder Side - PCB Version U.jpg"
    }
  ]
}
