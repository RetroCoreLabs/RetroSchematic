{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2027-01-01T21:21:43Z"
  },
  "sheet": {
    "id": "5022",
    "title": "N-500 Memory Management",
    "machine": "ND-500",
    "bus": "nd-500",
    "source": {
      "document": "none: no drawing of this board is at hand"
    },
    "note": "Card file: board facts from the ND PCB catalogue, the photos as links. No drawing of ours and no original page yet."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "5022",
    "partNumber": "322522",
    "title": "N-500 Memory Management",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "The Memory Management System (MMS 2) in the ND-500/1 CPU. Maintains the physical segment and capability tables. Using 8 pieces of SRAM chip for the MMS tables, 4096 x 1 bit x 8 pieces (total 4 KB). Using 14 pieces of SRAM chip for the MMS tables, 1024 x 4 bits x 14 pieces (total 7 KB).",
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
        "name": "HM6147",
        "description": "SRAM x 8 pieces",
        "url": "http://sintran.com/library/libother/extern/HM6147.pdf"
      },
      {
        "name": "MCM6147",
        "description": "SRAM x 8 pieces",
        "url": "http://sintran.com/library/libother/extern/MCM6147.pdf"
      },
      {
        "name": "AM2148",
        "description": "SRAM x 14 pieces",
        "url": "http://sintran.com/library/libother/extern/AM2149.pdf"
      },
      {
        "name": "D/P2148",
        "description": "SRAM x 14 pieces",
        "url": "http://sintran.com/library/libother/extern/D2148.pdf"
      },
      {
        "name": "SN74154",
        "description": "Decoders/Demultiplexers x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74154.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322522-B1.jpg",
        "catalogueFile": "322522/322522-Component Side - PCB Version B.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322522-B2.jpg",
        "catalogueFile": "322522/322522-Solder Side - PCB Version B.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322522-E1.jpg",
        "catalogueFile": "322522/322522-Component Side - PCB Version E.jpg",
        "side": "component",
        "version": "E",
        "caption": "Component side, PCB version E"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322522-E2.jpg",
        "catalogueFile": "322522/322522-Solder Side - PCB Version E.jpg",
        "side": "solder",
        "version": "E",
        "caption": "Solder side, PCB version E"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322522.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      }
    ]
  }
}
