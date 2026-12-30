{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 7,
    "modified": "2026-12-30T15:22:04Z"
  },
  "sheet": {
    "id": "5110",
    "title": "CACHE CONTROL",
    "machine": "ND-500",
    "bus": "nd-500",
    "source": {
      "document": "ND-324310-E1-EN.pdf, ND-324310-L1-EN.pdf, ND-324310-W1-EN.pdf (the PDFs are kept outside this repository, the pages are stored as original pages)"
    },
    "note": "Card file: the pages of the ND drawing as original pages, and the board facts and photos from the ND PCB catalogue. Nothing is read off the pages yet."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "5110",
    "partNumber": "324310",
    "title": "N-570 Cache Control",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "Data cache controller in the ND-500/2 CPU. Maintains 4K data cache with a 33 bits word size (27 bits segment address + 6 status bits). Using 33 pieces of SRAM chip for the cache memory, 4096 x 1 bit x 33 pieces (total 16.5 KB). Typical position is #10 in the ND-500/2 crate. Documentation",
    "printVersion": "W",
    "ecoVersion": "BE",
    "printVersions": [
      {
        "print": "C",
        "eco": "BD"
      },
      {
        "print": "E",
        "eco": "BD"
      },
      {
        "print": "L",
        "eco": "BD"
      },
      {
        "print": "T",
        "eco": "BD"
      },
      {
        "print": "W",
        "eco": "BE"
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
        "name": "HM6147",
        "description": "SRAM x 33 pieces",
        "url": "http://sintran.com/library/libother/extern/HM6147.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "324310-5110-cache-control-files/sources/ND-324310-E1-EN-p-01.png",
      "title": "ND-324310-E1-EN, PDF page 1 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324310-E1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    },
    {
      "file": "324310-5110-cache-control-files/sources/ND-324310-E1-EN-p-02.png",
      "title": "ND-324310-E1-EN, PDF page 2 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324310-E1-EN.pdf",
        "pdfPage": 2,
        "dpi": 300
      }
    },
    {
      "file": "324310-5110-cache-control-files/sources/ND-324310-E1-EN-p-03.png",
      "title": "ND-324310-E1-EN, PDF page 3 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324310-E1-EN.pdf",
        "pdfPage": 3,
        "dpi": 300
      }
    },
    {
      "file": "324310-5110-cache-control-files/sources/ND-324310-E1-EN-p-04.png",
      "title": "ND-324310-E1-EN, PDF page 4 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324310-E1-EN.pdf",
        "pdfPage": 4,
        "dpi": 300
      }
    },
    {
      "file": "324310-5110-cache-control-files/sources/ND-324310-E1-EN-p-05.png",
      "title": "ND-324310-E1-EN, PDF page 5 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324310-E1-EN.pdf",
        "pdfPage": 5,
        "dpi": 300
      }
    },
    {
      "file": "324310-5110-cache-control-files/sources/ND-324310-L1-EN-p-01.png",
      "title": "ND-324310-L1-EN, PDF page 1 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324310-L1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    },
    {
      "file": "324310-5110-cache-control-files/sources/ND-324310-L1-EN-p-02.png",
      "title": "ND-324310-L1-EN, PDF page 2 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324310-L1-EN.pdf",
        "pdfPage": 2,
        "dpi": 300
      }
    },
    {
      "file": "324310-5110-cache-control-files/sources/ND-324310-L1-EN-p-03.png",
      "title": "ND-324310-L1-EN, PDF page 3 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324310-L1-EN.pdf",
        "pdfPage": 3,
        "dpi": 300
      }
    },
    {
      "file": "324310-5110-cache-control-files/sources/ND-324310-L1-EN-p-04.png",
      "title": "ND-324310-L1-EN, PDF page 4 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324310-L1-EN.pdf",
        "pdfPage": 4,
        "dpi": 300
      }
    },
    {
      "file": "324310-5110-cache-control-files/sources/ND-324310-L1-EN-p-05.png",
      "title": "ND-324310-L1-EN, PDF page 5 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324310-L1-EN.pdf",
        "pdfPage": 5,
        "dpi": 300
      }
    },
    {
      "file": "324310-5110-cache-control-files/sources/ND-324310-W1-EN-p-01.png",
      "title": "ND-324310-W1-EN, PDF page 1 of 1",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324310-W1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "324310-5110-cache-control-files/photos/324310-component-side-L.jpg",
      "side": "component",
      "version": "L",
      "caption": "Component side, PCB version L",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read",
        "quote": "picture nd-324310-L1.jpg on the board's page"
      },
      "catalogueFile": "324310/324310-Component Side - PCB Version L.jpg"
    },
    {
      "file": "324310-5110-cache-control-files/photos/324310-solder-side-L.jpg",
      "side": "solder",
      "version": "L",
      "caption": "Solder side, PCB version L",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read",
        "quote": "picture nd-324310-L2.jpg on the board's page"
      },
      "catalogueFile": "324310/324310-Solder Side - PCB Version L.jpg"
    },
    {
      "file": "324310-5110-cache-control-files/photos/324310-component-side-T.jpg",
      "side": "component",
      "version": "T",
      "caption": "Component side, PCB version T",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read",
        "quote": "picture nd-324310-T1.jpg on the board's page"
      },
      "catalogueFile": "324310/324310-Component Side - PCB Version T.jpg"
    },
    {
      "file": "324310-5110-cache-control-files/photos/324310-solder-side-T.jpg",
      "side": "solder",
      "version": "T",
      "caption": "Solder side, PCB version T",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read",
        "quote": "picture nd-324310-T2.jpg on the board's page"
      },
      "catalogueFile": "324310/324310-Solder Side - PCB Version T.jpg"
    },
    {
      "file": "324310-5110-cache-control-files/photos/324310-component-side-W.jpg",
      "side": "component",
      "version": "W",
      "caption": "Component side, PCB version W",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read",
        "quote": "picture nd-324310-W1.jpg on the board's page"
      },
      "catalogueFile": "324310/324310-Component Side - PCB Version W.jpg"
    },
    {
      "file": "324310-5110-cache-control-files/photos/324310-solder-side-W.jpg",
      "side": "solder",
      "version": "W",
      "caption": "Solder side, PCB version W",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324310.html",
        "confidence": "read",
        "quote": "picture nd-324310-W2.jpg on the board's page"
      },
      "catalogueFile": "324310/324310-Solder Side - PCB Version W.jpg"
    }
  ]
}
