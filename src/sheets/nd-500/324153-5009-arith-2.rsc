{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-12-30T15:21:56Z"
  },
  "sheet": {
    "id": "5009",
    "title": "ARITH. 2",
    "machine": "ND-500",
    "bus": "nd-500",
    "source": {
      "document": "ND-324153-F1-EN.pdf (the PDF is kept outside this repository, the pages are stored as original pages)"
    },
    "note": "Card file: the pages of the ND drawing as original pages, and the board facts and photos from the ND PCB catalogue. Nothing is read off the pages yet."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "5009",
    "partNumber": "324153",
    "title": "N-570 Arithmetic 2, fast",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "Arithmetic in the ND-500/2 CPU. The usage of this multiplier chip is mentioned in the Monolithic Memories - LSI DATABOOK \"as many as 34 parts used in one super-minicomputer (NORD-500 from Norsk Data). In an other chapter explaining floating-point multiply (IBM-long-format, 56 bits mantissa), as examples of computers using this format, we are listed together with mainframes as: Cray IBM S/360 and S/370 Amdahl 470 Data General Eclipse NORD-500 :-) Typical position is #24 in the ND-500/2 crate. Documentation",
    "printVersion": "F",
    "ecoVersion": "L",
    "printVersions": [
      {
        "print": "F",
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
        "color": "yellow",
        "text": "LD1 (yellow) - Floating point arithmetic active"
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
        "name": "03400A"
      },
      {
        "name": "03800B"
      },
      {
        "name": "09800A",
        "description": "x 16 pieces"
      },
      {
        "name": "09900A"
      },
      {
        "name": "AM25S558",
        "description": "Multiplier x 6 pieces.",
        "url": "http://sintran.com/library/libother/extern/AM25S558.pdf"
      },
      {
        "name": "MMI67558",
        "description": "Multiplier x 6 pieces."
      },
      {
        "name": "SN74S558",
        "description": "Multiplier x 6 pieces.",
        "url": "http://sintran.com/library/libother/extern/SN74S558.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "324153-5009-arith-2-files/sources/ND-324153-F1-EN-p-01.png",
      "title": "ND-324153-F1-EN, PDF page 1 of 1",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-324153-F1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "324153-5009-arith-2-files/photos/324153-component-side-F.jpg",
      "side": "component",
      "version": "F",
      "caption": "Component side, PCB version F",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read",
        "quote": "picture nd-324153-F1.jpg on the board's page"
      },
      "catalogueFile": "324153/324153-Component Side - PCB Version F.jpg"
    },
    {
      "file": "324153-5009-arith-2-files/photos/324153-solder-side-F.jpg",
      "side": "solder",
      "version": "F",
      "caption": "Solder side, PCB version F",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-324153.html",
        "confidence": "read",
        "quote": "picture nd-324153-F2.jpg on the board's page"
      },
      "catalogueFile": "324153/324153-Solder Side - PCB Version F.jpg"
    }
  ]
}
