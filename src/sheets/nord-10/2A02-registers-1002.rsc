{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2026-11-29T19:19:02Z"
  },
  "sheet": {
    "id": "2A02",
    "title": "REGISTERS",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 5
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1002",
    "partNumber": "322001",
    "title": "Registers",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Register block. Holds four bits for each of the 9 registers for all the 16 levels. Using nine RAM chips as the register storage, 16 x 4 bits x 9 pieces (total 72 bytes or 9 registers of 4 bits each on 16 levels). Using two of the famous and versatile ALU chip SN74181. Using four of the SN74150 as register selector.",
    "printVersion": "I",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "I",
        "eco": "0"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 149
      },
      "layers": 2
    },
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "SN74150",
        "description": "Data selector x 4 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74150.pdf"
      },
      {
        "name": "SN74181",
        "description": "ALU x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74181.pdf"
      },
      {
        "name": "DM8599",
        "description": "RAM x 9 pieces",
        "url": "http://sintran.com/library/libother/extern/DM8599.pdf"
      },
      {
        "name": "SN74189",
        "description": "RAM x 9 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74189.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "2A02-registers-1002-files/sources/2A02-p5.png",
      "title": "2A02 REGISTERS (book page 5)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 5,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 5,
        "sheetNumber": "2A02",
        "revision": "1002",
        "title": "REGISTERS",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001-1.jpg",
        "side": "component",
        "version": "I",
        "variant": "old",
        "caption": "Component side, PCB version I, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001-2.jpg",
        "side": "solder",
        "version": "I",
        "variant": "old",
        "caption": "Solder side, PCB version I, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001-3.jpg",
        "side": "component",
        "version": "I",
        "variant": "new",
        "caption": "Component side, PCB version I, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001-4.jpg",
        "side": "solder",
        "version": "I",
        "variant": "new",
        "caption": "Solder side, PCB version I, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      },
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the NORD-10 drawings book research; no drawing of ours yet."
  },
  "io": {
    "facts": [
      {
        "text": "Device address, IOX registers, interrupt level, ident and DMA: unknown from the sources read.",
        "source": "NORD-10 drawings book research, section 8 'Everything else'",
        "confidence": "unknown"
      }
    ]
  }
}
