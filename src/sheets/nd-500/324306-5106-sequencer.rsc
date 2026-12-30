{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-12-30T15:22:02Z"
  },
  "sheet": {
    "id": "5106",
    "title": "SEQUENCER",
    "machine": "ND-500",
    "bus": "nd-500",
    "source": {
      "document": "ND-324306-E1-EN.pdf (the PDF is kept outside this repository, the pages are stored as original pages)"
    },
    "note": "Card file: the pages of the ND drawing as original pages, and the board facts and photos from the ND PCB catalogue. Nothing is read off the pages yet."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "5106",
    "partNumber": "324306",
    "title": "N-570 Sequencer",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "The microcode instruction sequencer and control store parity check in the ND-500/2 CPU. Using 8 pieces of SRAM chip, 1024 x 4 bits x 8 pieces (total 4 KB). Typical position is #18 in the ND-500/2 crate. Documentation",
    "printVersion": "E",
    "ecoVersion": "L",
    "printVersions": [
      {
        "print": "B",
        "eco": "L"
      },
      {
        "print": "E",
        "eco": "L"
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
        "color": "green",
        "text": "LD1 (green) - Trace system armed"
      },
      {
        "id": "LD2",
        "color": "red",
        "text": "LD2 (red) - Control store parity error"
      }
    ],
    "connectors": [
      {
        "text": "Trace port"
      },
      {
        "id": "TP2",
        "text": "TP2 - Test point"
      },
      {
        "id": "TP1",
        "text": "TP1 - Test point"
      },
      {
        "id": "TP3",
        "text": "TP3 - Test point"
      },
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
        "name": "30200A"
      },
      {
        "name": "30201A"
      },
      {
        "name": "30300A"
      },
      {
        "name": "30301A"
      },
      {
        "name": "30302A"
      },
      {
        "name": "30303A"
      },
      {
        "name": "30304A"
      },
      {
        "name": "30305A"
      },
      {
        "name": "30306A"
      },
      {
        "name": "30307A"
      },
      {
        "name": "AM2149",
        "description": "SRAM x 8 pieces",
        "url": "http://sintran.com/library/libother/extern/AM2149.pdf"
      },
      {
        "name": "D2149",
        "description": "SRAM x 8 pieces",
        "url": "http://sintran.com/library/libother/extern/D2149.pdf"
      },
      {
        "name": "P2149",
        "description": "SRAM x 8 pieces",
        "url": "http://sintran.com/library/libother/extern/P2149.pdf"
      },
      {
        "name": "SY2149",
        "description": "SRAM x 8 pieces",
        "url": "http://sintran.com/library/libother/extern/SY2149.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "324306-5106-sequencer-files/sources/ND-324306-E1-EN-p-01.png",
      "title": "ND-324306-E1-EN, PDF page 1 of 7",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324306-E1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    },
    {
      "file": "324306-5106-sequencer-files/sources/ND-324306-E1-EN-p-02.png",
      "title": "ND-324306-E1-EN, PDF page 2 of 7",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324306-E1-EN.pdf",
        "pdfPage": 2,
        "dpi": 300
      }
    },
    {
      "file": "324306-5106-sequencer-files/sources/ND-324306-E1-EN-p-03.png",
      "title": "ND-324306-E1-EN, PDF page 3 of 7",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324306-E1-EN.pdf",
        "pdfPage": 3,
        "dpi": 300
      }
    },
    {
      "file": "324306-5106-sequencer-files/sources/ND-324306-E1-EN-p-04.png",
      "title": "ND-324306-E1-EN, PDF page 4 of 7",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324306-E1-EN.pdf",
        "pdfPage": 4,
        "dpi": 300
      }
    },
    {
      "file": "324306-5106-sequencer-files/sources/ND-324306-E1-EN-p-05.png",
      "title": "ND-324306-E1-EN, PDF page 5 of 7",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324306-E1-EN.pdf",
        "pdfPage": 5,
        "dpi": 300
      }
    },
    {
      "file": "324306-5106-sequencer-files/sources/ND-324306-E1-EN-p-06.png",
      "title": "ND-324306-E1-EN, PDF page 6 of 7",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324306-E1-EN.pdf",
        "pdfPage": 6,
        "dpi": 300
      }
    },
    {
      "file": "324306-5106-sequencer-files/sources/ND-324306-E1-EN-p-07.png",
      "title": "ND-324306-E1-EN, PDF page 7 of 7",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324306-E1-EN.pdf",
        "pdfPage": 7,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "324306-5106-sequencer-files/photos/324306-component-side-B.jpg",
      "side": "component",
      "version": "B",
      "caption": "Component side, PCB version B",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read",
        "quote": "picture nd-324306-B1.jpg on the board's page"
      },
      "catalogueFile": "324306/324306-Component Side - PCB Version B.jpg"
    },
    {
      "file": "324306-5106-sequencer-files/photos/324306-solder-side-B.jpg",
      "side": "solder",
      "version": "B",
      "caption": "Solder side, PCB version B",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read",
        "quote": "picture nd-324306-B2.jpg on the board's page"
      },
      "catalogueFile": "324306/324306-Solder Side - PCB Version B.jpg"
    },
    {
      "file": "324306-5106-sequencer-files/photos/324306-component-side-E.jpg",
      "side": "component",
      "version": "E",
      "caption": "Component side, PCB version E",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read",
        "quote": "picture nd-324306-E1.jpg on the board's page"
      },
      "catalogueFile": "324306/324306-Component Side - PCB Version E.jpg"
    },
    {
      "file": "324306-5106-sequencer-files/photos/324306-solder-side-E.jpg",
      "side": "solder",
      "version": "E",
      "caption": "Solder side, PCB version E",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324306.html",
        "confidence": "read",
        "quote": "picture nd-324306-E2.jpg on the board's page"
      },
      "catalogueFile": "324306/324306-Solder Side - PCB Version E.jpg"
    }
  ]
}
