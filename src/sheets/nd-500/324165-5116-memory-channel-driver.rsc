{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-12-30T15:21:59Z"
  },
  "sheet": {
    "id": "5116",
    "title": "MEMORY CHANNEL DRIVER",
    "machine": "ND-500",
    "bus": "nd-500",
    "source": {
      "document": "ND-324165-A1-EN.pdf (the PDF is kept outside this repository, the pages are stored as original pages)"
    },
    "note": "Card file: the pages of the ND drawing as original pages, and the board facts and photos from the ND PCB catalogue. Nothing is read off the pages yet."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "5116",
    "partNumber": "324165",
    "title": "N-570 Memory Channel Driver",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "The memory channel driver in the ND-500/2 CPU.",
    "printVersion": "A",
    "ecoVersion": "E",
    "printVersions": [
      {
        "print": "A",
        "eco": "E"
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
        "id": "LED 1",
        "color": "yellow",
        "text": "LED 1 (yellow) - Enable for read data directly from cache (no alignment)"
      },
      {
        "id": "LED 2",
        "color": "red",
        "text": "LED 2 (red) - Cache parity error detected"
      },
      {
        "id": "LED 3",
        "color": "yellow",
        "text": "LED 3 (yellow) - Enable for read data from cache (aligned) or memory"
      },
      {
        "id": "LED 4",
        "color": "yellow",
        "text": "LED 4 (yellow) - Not used"
      },
      {
        "id": "LED 5",
        "color": "red",
        "text": "LED 5 (red) - Memory parity error detected"
      },
      {
        "id": "LED 6",
        "color": "yellow",
        "text": "LED 6 (yellow) - Cache module selected"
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
        "name": "30600A"
      },
      {
        "name": "30601A"
      },
      {
        "name": "30602A"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "324165-5116-memory-channel-driver-files/sources/ND-324165-A1-EN-p-01.png",
      "title": "ND-324165-A1-EN, PDF page 1 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324165-A1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    },
    {
      "file": "324165-5116-memory-channel-driver-files/sources/ND-324165-A1-EN-p-02.png",
      "title": "ND-324165-A1-EN, PDF page 2 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324165-A1-EN.pdf",
        "pdfPage": 2,
        "dpi": 300
      }
    },
    {
      "file": "324165-5116-memory-channel-driver-files/sources/ND-324165-A1-EN-p-03.png",
      "title": "ND-324165-A1-EN, PDF page 3 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324165-A1-EN.pdf",
        "pdfPage": 3,
        "dpi": 300
      }
    },
    {
      "file": "324165-5116-memory-channel-driver-files/sources/ND-324165-A1-EN-p-04.png",
      "title": "ND-324165-A1-EN, PDF page 4 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324165-A1-EN.pdf",
        "pdfPage": 4,
        "dpi": 300
      }
    },
    {
      "file": "324165-5116-memory-channel-driver-files/sources/ND-324165-A1-EN-p-05.png",
      "title": "ND-324165-A1-EN, PDF page 5 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324165-A1-EN.pdf",
        "pdfPage": 5,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "324165-5116-memory-channel-driver-files/photos/324165-component-side-A.jpg",
      "side": "component",
      "version": "A",
      "caption": "Component side, PCB version A",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read",
        "quote": "picture nd-324165-A1.jpg on the board's page"
      },
      "catalogueFile": "324165/324165-Component Side - PCB Version A.jpg"
    },
    {
      "file": "324165-5116-memory-channel-driver-files/photos/324165-solder-side-A.jpg",
      "side": "solder",
      "version": "A",
      "caption": "Solder side, PCB version A",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324165.html",
        "confidence": "read",
        "quote": "picture nd-324165-A2.jpg on the board's page"
      },
      "catalogueFile": "324165/324165-Solder Side - PCB Version A.jpg"
    }
  ]
}
