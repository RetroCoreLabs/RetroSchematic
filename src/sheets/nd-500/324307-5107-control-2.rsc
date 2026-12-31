{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 6,
    "modified": "2026-12-30T15:22:03Z"
  },
  "sheet": {
    "id": "5107",
    "title": "CONTROL 2",
    "machine": "ND-500",
    "bus": "nd-500",
    "source": {
      "document": "ND-324307-C1-EN.pdf, ND-324307-J1-EN.pdf (the PDFs are kept outside this repository, the pages are stored as original pages)"
    },
    "note": "Card file: the pages of the ND drawing as original pages, and the board facts and photos from the ND PCB catalogue. Nothing is read off the pages yet."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "5107",
    "partNumber": "324307",
    "title": "N-570 Control 2",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "The CPU controller #2 in the ND-500/2 CPU. This takes care of ND-100 communication, prefetch, micro clock, external arithmetic control. Typical position is #13 in the ND-500/2 crate. Documentation",
    "printVersion": "J",
    "ecoVersion": "R",
    "printVersions": [
      {
        "print": "C",
        "eco": "R"
      },
      {
        "print": "J",
        "eco": "R"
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
        "id": "LD2",
        "color": "red",
        "text": "LD2 (red) - Micro Info register bit 1"
      },
      {
        "id": "LD1",
        "color": "yellow",
        "text": "LD1 (yellow) - Micro Info register bit 0"
      },
      {
        "id": "LD3",
        "color": "yellow",
        "text": "LD3 (yellow) - The micro clock is running"
      }
    ],
    "straps": [
      {
        "text": "TP1"
      },
      {
        "text": "TP2"
      },
      {
        "text": "TP3"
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
        "name": "04300A"
      },
      {
        "name": "AM25LS2569",
        "description": "4 Bit Up/Down Counter x 8 pieces",
        "url": "http://sintran.com/library/libother/extern/AM25LS2569.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read"
      },
      "straps": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "324307-5107-control-2-files/sources/ND-324307-C1-EN-p-01.png",
      "title": "ND-324307-C1-EN, PDF page 1 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324307-C1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    },
    {
      "file": "324307-5107-control-2-files/sources/ND-324307-C1-EN-p-02.png",
      "title": "ND-324307-C1-EN, PDF page 2 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324307-C1-EN.pdf",
        "pdfPage": 2,
        "dpi": 300
      }
    },
    {
      "file": "324307-5107-control-2-files/sources/ND-324307-C1-EN-p-03.png",
      "title": "ND-324307-C1-EN, PDF page 3 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324307-C1-EN.pdf",
        "pdfPage": 3,
        "dpi": 300
      }
    },
    {
      "file": "324307-5107-control-2-files/sources/ND-324307-C1-EN-p-04.png",
      "title": "ND-324307-C1-EN, PDF page 4 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324307-C1-EN.pdf",
        "pdfPage": 4,
        "dpi": 300
      }
    },
    {
      "file": "324307-5107-control-2-files/sources/ND-324307-C1-EN-p-05.png",
      "title": "ND-324307-C1-EN, PDF page 5 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324307-C1-EN.pdf",
        "pdfPage": 5,
        "dpi": 300
      }
    },
    {
      "file": "324307-5107-control-2-files/sources/ND-324307-J1-EN-p-01.png",
      "title": "ND-324307-J1-EN, PDF page 1 of 1",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324307-J1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "324307-5107-control-2-files/photos/324307-component-side-C.jpg",
      "side": "component",
      "version": "C",
      "caption": "Component side, PCB version C",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read",
        "quote": "picture nd-324307-C1.jpg on the board's page"
      },
      "catalogueFile": "324307/324307-Component Side - PCB Version C.jpg"
    },
    {
      "file": "324307-5107-control-2-files/photos/324307-solder-side-C.jpg",
      "side": "solder",
      "version": "C",
      "caption": "Solder side, PCB version C",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read",
        "quote": "picture nd-324307-C2.jpg on the board's page"
      },
      "catalogueFile": "324307/324307-Solder Side - PCB Version C.jpg"
    },
    {
      "file": "324307-5107-control-2-files/photos/324307-component-side-J.jpg",
      "side": "component",
      "version": "J",
      "caption": "Component side, PCB version J",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read",
        "quote": "picture nd-324307-J1.jpg on the board's page"
      },
      "catalogueFile": "324307/324307-Component Side - PCB Version J.jpg"
    },
    {
      "file": "324307-5107-control-2-files/photos/324307-solder-side-J.jpg",
      "side": "solder",
      "version": "J",
      "caption": "Solder side, PCB version J",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324307.html",
        "confidence": "read",
        "quote": "picture nd-324307-J2.jpg on the board's page"
      },
      "catalogueFile": "324307/324307-Solder Side - PCB Version J.jpg"
    }
  ]
}
