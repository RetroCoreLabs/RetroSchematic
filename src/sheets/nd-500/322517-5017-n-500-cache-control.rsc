{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2027-01-01T21:21:41Z"
  },
  "sheet": {
    "id": "5017",
    "title": "N-500 Cache Control",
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
    "number": "5017",
    "partNumber": "322517",
    "title": "N-500 Cache Control",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "Data or Instruction cache controller in the ND-500/1 CPU. The cards have an interesting ECO in the upper left corner (ECO level T, ECO no. 146 - Marginal timing when read status after cache clear. Symptom: Failing in cache clear test in GMENT). When the W (Write Enable signal) goes from low to high, the low Ea (Enable input a on the SN74S139) will be stretched with a few ns before going high, just enough for the read status to be completed. The original direct track from W to Ea is cut on the solder side of the PCB. Maintains a 4K of 27 bits width logical segment address directory by using static RAM chips, 4096 x 1 bit x 27 pieces (total 13.5 KB). Contains 4 PROMs with instruction cache logic, 32 x 8 bits x 4 pieces (total 128 bytes). The PCB version E has a lot of ECO wiring",
    "printVersion": "P",
    "ecoVersion": "U",
    "printVersions": [
      {
        "print": "E",
        "eco": "U"
      },
      {
        "print": "G",
        "eco": "U"
      },
      {
        "print": "L",
        "eco": "U"
      },
      {
        "print": "P",
        "eco": "U"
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
        "name": "05100A"
      },
      {
        "name": "05101A"
      },
      {
        "name": "05102A"
      },
      {
        "name": "05103A"
      },
      {
        "name": "D2147",
        "description": "SRAM x 27 pieces",
        "url": "http://sintran.com/library/libother/extern/D2147.pdf"
      },
      {
        "name": "HM6147",
        "description": "SRAM x 27 pieces",
        "url": "http://sintran.com/library/libother/extern/HM6147.pdf"
      },
      {
        "name": "SY2147",
        "description": "SRAM x 27 pieces",
        "url": "http://sintran.com/library/libother/extern/SY2147.pdf"
      },
      {
        "name": "SN74S288",
        "description": "PROM x 4 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74S288.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-322517.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322517.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322517.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322517.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322517.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322517.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322517.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322517.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322517.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322517.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322517.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322517.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322517.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517-E1.jpg",
        "catalogueFile": "322517/322517-Component Side - PCB Version E using D2147.jpg",
        "side": "component",
        "version": "E",
        "variant": "using D2147",
        "caption": "Component side, PCB version E, using D2147"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517-E2.jpg",
        "catalogueFile": "322517/322517-Solder Side - PCB Version E using D2147.jpg",
        "side": "solder",
        "version": "E",
        "variant": "using D2147",
        "caption": "Solder side - 1981, PCB version E, using D2147"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517-E3.jpg",
        "catalogueFile": "322517/322517-Component Side - PCB Version E using HM6147.jpg",
        "side": "component",
        "version": "E",
        "variant": "using HM6147",
        "caption": "Component side, PCB version E, using HM6147"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517-E4.jpg",
        "catalogueFile": "322517/322517-Solder Side - PCB Version E using HM6147.jpg",
        "side": "solder",
        "version": "E",
        "variant": "using HM6147",
        "caption": "Solder side, PCB version E, using HM6147"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517-G1.jpg",
        "catalogueFile": "322517/322517-Component Side - PCB Version G.jpg",
        "side": "component",
        "version": "G",
        "caption": "Component side, PCB version G"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517-G2.jpg",
        "catalogueFile": "322517/322517-Solder Side - PCB Version G.jpg",
        "side": "solder",
        "version": "G",
        "caption": "Solder side, PCB version G"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517-L1.jpg",
        "side": "component",
        "version": "L",
        "caption": "Component side, PCB version L",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517-L2.jpg",
        "side": "solder",
        "version": "L",
        "caption": "Solder side, PCB version L",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517-P1.jpg",
        "catalogueFile": "322517/322517-Component Side - PCB Version P D2147.jpg",
        "side": "component",
        "version": "P",
        "variant": "D2147",
        "caption": "Component side, PCB version P, D2147"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517-P2.jpg",
        "catalogueFile": "322517/322517-Solder Side - PCB Version P D2147.jpg",
        "side": "solder",
        "version": "P",
        "variant": "D2147",
        "caption": "Solder side, PCB version P, D2147"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517-P3.jpg",
        "catalogueFile": "322517/322517-Component Side - PCB Version P HM6147.jpg",
        "side": "component",
        "version": "P",
        "variant": "HM6147",
        "caption": "Component side, PCB version P, HM6147"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517-P4.jpg",
        "catalogueFile": "322517/322517-Solder Side - PCB Version P HM6147.jpg",
        "side": "solder",
        "version": "P",
        "variant": "HM6147",
        "caption": "Solder side, PCB version P, HM6147"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517-P5.jpg",
        "catalogueFile": "322517/322517-Component Side - PCB Version P SY2147.jpg",
        "side": "component",
        "version": "P",
        "variant": "SY2147",
        "caption": "Component side, PCB version P, SY2147"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517-P6.jpg",
        "catalogueFile": "322517/322517-Solder Side - PCB Version P SY2147.jpg",
        "side": "solder",
        "version": "P",
        "variant": "SY2147",
        "caption": "Solder side, PCB version P, SY2147"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322517.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      }
    ]
  }
}
