{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-12-30T15:21:57Z"
  },
  "sheet": {
    "id": "5011",
    "title": "ARITH. 3",
    "machine": "ND-500",
    "bus": "nd-500",
    "source": {
      "document": "ND-322511-C1-EN.pdf (the PDF is kept outside this repository, the pages are stored as original pages)"
    },
    "note": "Card file: the pages of the ND drawing as original pages, and the board facts and photos from the ND PCB catalogue. Nothing is read off the pages yet."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "5011",
    "partNumber": "324154",
    "title": "N-570 Arithmetic 3, fast",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "Arithmetic in the ND-500/2 CPU. The usage of the SN74S558N IC is mentioned in the Monolithic Memories - LSI DATABOOK \"as many as 34 parts used in one super-minicomputer (NORD-500 from Norsk Data). In an other chapter explaining floating-point multiply (IBM-long-format, 56 bits mantissa), as examples of computers using this format, we are listed together with mainframes as: Cray IBM S/360 and S/370 Amdahl 470 Data General Eclipse NORD-500 :-) Typical position is #25 in the ND-500/2 crate.",
    "printVersion": "C",
    "ecoVersion": "D",
    "printVersions": [
      {
        "print": "C",
        "eco": "D"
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
        "name": "09800A",
        "description": "x 64 pieces"
      },
      {
        "name": "AM25S558",
        "description": "Multiplier x 28 pieces.",
        "url": "http://sintran.com/library/libother/extern/AM25S558.pdf"
      },
      {
        "name": "MMI67558",
        "description": "Multiplier x 28 pieces."
      },
      {
        "name": "SN74S558",
        "description": "Multiplier x 28 pieces.",
        "url": "http://sintran.com/library/libother/extern/SN74S558.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "324154-5011-arith-3-files/sources/ND-322511-C1-EN-p-01.png",
      "title": "ND-322511-C1-EN, PDF page 1 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-322511-C1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    },
    {
      "file": "324154-5011-arith-3-files/sources/ND-322511-C1-EN-p-02.png",
      "title": "ND-322511-C1-EN, PDF page 2 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-322511-C1-EN.pdf",
        "pdfPage": 2,
        "dpi": 300
      }
    },
    {
      "file": "324154-5011-arith-3-files/sources/ND-322511-C1-EN-p-03.png",
      "title": "ND-322511-C1-EN, PDF page 3 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-322511-C1-EN.pdf",
        "pdfPage": 3,
        "dpi": 300
      }
    },
    {
      "file": "324154-5011-arith-3-files/sources/ND-322511-C1-EN-p-04.png",
      "title": "ND-322511-C1-EN, PDF page 4 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-322511-C1-EN.pdf",
        "pdfPage": 4,
        "dpi": 300
      }
    },
    {
      "file": "324154-5011-arith-3-files/sources/ND-322511-C1-EN-p-05.png",
      "title": "ND-322511-C1-EN, PDF page 5 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-322511-C1-EN.pdf",
        "pdfPage": 5,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "324154-5011-arith-3-files/photos/324154-component-side-C.jpg",
      "side": "component",
      "version": "C",
      "caption": "Component side, PCB version C",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
        "confidence": "read",
        "quote": "picture nd-324154-C1.jpg on the board's page"
      },
      "catalogueFile": "324154/324154-Component Side - PCB Version C.jpg"
    },
    {
      "file": "324154-5011-arith-3-files/photos/324154-solder-side-C.jpg",
      "side": "solder",
      "version": "C",
      "caption": "Solder side, PCB version C",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324154.html",
        "confidence": "read",
        "quote": "picture nd-324154-C2.jpg on the board's page"
      },
      "catalogueFile": "324154/324154-Solder Side - PCB Version C.jpg"
    }
  ]
}
