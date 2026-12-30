{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-12-30T15:21:52Z"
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
    "partNumber": "322511",
    "title": "N-500 Arithmetic 3",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "Arithmetic in the ND-500/1 CPU. The usage of this multiplier chip is mentioned in the Monolithic Memories - LSI DATABOOK \"as many as 34 parts used in one super-minicomputer (NORD-500 from Norsk Data). In an other chapter explaining floating-point multiply (IBM-long-format, 56 bits mantissa), as examples of computers using this format, we are listed together with mainframes as: Cray IBM S/360 and S/370 Amdahl 470 Data General Eclipse NORD-500 :-)",
    "printVersion": "C",
    "ecoVersion": "C",
    "printVersions": [
      {
        "print": "C",
        "eco": "C"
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
        "name": "03300A",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "322511-5011-arith-3-files/sources/ND-322511-C1-EN-p-01.png",
      "title": "ND-322511-C1-EN, PDF page 1 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-322511-C1-EN.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    },
    {
      "file": "322511-5011-arith-3-files/sources/ND-322511-C1-EN-p-02.png",
      "title": "ND-322511-C1-EN, PDF page 2 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-322511-C1-EN.pdf",
        "pdfPage": 2,
        "dpi": 300
      }
    },
    {
      "file": "322511-5011-arith-3-files/sources/ND-322511-C1-EN-p-03.png",
      "title": "ND-322511-C1-EN, PDF page 3 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-322511-C1-EN.pdf",
        "pdfPage": 3,
        "dpi": 300
      }
    },
    {
      "file": "322511-5011-arith-3-files/sources/ND-322511-C1-EN-p-04.png",
      "title": "ND-322511-C1-EN, PDF page 4 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2026); stored here at the owner's request (2026-12-30).",
      "original": {
        "file": "ND-322511-C1-EN.pdf",
        "pdfPage": 4,
        "dpi": 300
      }
    },
    {
      "file": "322511-5011-arith-3-files/sources/ND-322511-C1-EN-p-05.png",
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
      "file": "322511-5011-arith-3-files/photos/322511-component-side-C-using-AM25S558.jpg",
      "side": "component",
      "version": "C",
      "variant": "using AM25S558",
      "caption": "Component side, PCB version C, using AM25S558",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read",
        "quote": "picture nd-322511-C1.jpg on the board's page"
      },
      "catalogueFile": "322511/322511-Component Side - PCB Version C using AM25S558.jpg"
    },
    {
      "file": "322511-5011-arith-3-files/photos/322511-solder-side-C-using-AM25S558.jpg",
      "side": "solder",
      "version": "C",
      "variant": "using AM25S558",
      "caption": "Solder side, PCB version C, using AM25S558",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read",
        "quote": "picture nd-322511-C2.jpg on the board's page"
      },
      "catalogueFile": "322511/322511-Solder Side - PCB Version C using AM25S558.jpg"
    },
    {
      "file": "322511-5011-arith-3-files/photos/322511-component-side-C-using-MMI67558.jpg",
      "side": "component",
      "version": "C",
      "variant": "using MMI67558",
      "caption": "Component side, PCB version C, using MMI67558",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read",
        "quote": "picture nd-322511-C3.jpg on the board's page"
      },
      "catalogueFile": "322511/322511-Component Side - PCB Version C using MMI67558.jpg"
    },
    {
      "file": "322511-5011-arith-3-files/photos/322511-solder-side-C-using-MMI67558.jpg",
      "side": "solder",
      "version": "C",
      "variant": "using MMI67558",
      "caption": "Solder side, PCB version C, using MMI67558",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read",
        "quote": "picture nd-322511-C4.jpg on the board's page"
      },
      "catalogueFile": "322511/322511-Solder Side - PCB Version C using MMI67558.jpg"
    },
    {
      "file": "322511-5011-arith-3-files/photos/322511-component-side-C-using-SN74S558.jpg",
      "side": "component",
      "version": "C",
      "variant": "using SN74S558",
      "caption": "Component side, PCB version C, using SN74S558",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read",
        "quote": "picture nd-322511-C5.jpg on the board's page"
      },
      "catalogueFile": "322511/322511-Component Side - PCB Version C using SN74S558.jpg"
    },
    {
      "file": "322511-5011-arith-3-files/photos/322511-solder-side-C-using-SN74S558.jpg",
      "side": "solder",
      "version": "C",
      "variant": "using SN74S558",
      "caption": "Solder side, PCB version C, using SN74S558",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322511.html",
        "confidence": "read",
        "quote": "picture nd-322511-C6.jpg on the board's page"
      },
      "catalogueFile": "322511/322511-Solder Side - PCB Version C using SN74S558.jpg"
    }
  ]
}
