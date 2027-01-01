{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2027-01-01T21:21:34Z"
  },
  "sheet": {
    "id": "5006",
    "title": "N-500 Cache Module",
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
    "number": "5006",
    "partNumber": "322506",
    "title": "N-500 Cache Module",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "Data or Instruction cache module in the ND-500/1 CPU. Maintains 4K cached data/instruction words of 36 bits each (a 32 bits word + 4 status bits) Using 36 pieces of SRAM chips for the cache, 4096 x 1 bit x 36 pieces (total 18 KB).",
    "printVersion": "A",
    "ecoVersion": "D",
    "printVersions": [
      {
        "print": "A",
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
    "leds": [
      {
        "id": "LED 1",
        "color": "yellow",
        "text": "LED 1 (yellow) - Enable for read data directly from cache (no alignment)"
      },
      {
        "id": "LED 2",
        "color": "yellow",
        "text": "LED 2 (yellow) - Cache parity error detected"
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
        "name": "03200A"
      },
      {
        "name": "03201A"
      },
      {
        "name": "03202A"
      },
      {
        "name": "03203A"
      },
      {
        "name": "03204A"
      },
      {
        "name": "HM6147",
        "description": "SRAM x 36 pieces",
        "url": "http://sintran.com/library/libother/extern/HM6147.pdf"
      },
      {
        "name": "MCM6147",
        "description": "SRAM x 36 pieces",
        "url": "http://sintran.com/library/libother/extern/MCM6147.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322506-A1.jpg",
        "catalogueFile": "322506/322506-Component Side - PCB Version A HM6147.jpg",
        "side": "component",
        "version": "A",
        "variant": "HM6147",
        "caption": "Component side, PCB version A, HM6147"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322506-A2.jpg",
        "catalogueFile": "322506/322506-Solder Side - PCB Version A HM6147.jpg",
        "side": "solder",
        "version": "A",
        "variant": "HM6147",
        "caption": "Solder side, PCB version A, HM6147"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322506-A3.jpg",
        "catalogueFile": "322506/322506-Component Side - PCB Version A MCM6147.jpg",
        "side": "component",
        "version": "A",
        "variant": "MCM6147",
        "caption": "Component side, PCB version A, MCM6147"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322506-A4.jpg",
        "catalogueFile": "322506/322506-Solder Side - PCB Version A MCM6147.jpg",
        "side": "solder",
        "version": "A",
        "variant": "MCM6147",
        "caption": "Solder side, PCB version A, MCM6147"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322506.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      }
    ]
  }
}
