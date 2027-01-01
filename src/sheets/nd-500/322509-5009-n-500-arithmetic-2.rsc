{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2027-01-01T21:21:38Z"
  },
  "sheet": {
    "id": "5009",
    "title": "N-500 Arithmetic 2",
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
    "number": "5009",
    "partNumber": "322509",
    "title": "N-500 Arithmetic 2",
    "ndSystem": "ND-500",
    "group": "1G",
    "description": "Arithmetic in the ND-500/1 CPU. The usage of the multiplier chip is mentioned in the Monolithic Memories - LSI DATABOOK \"as many as 34 parts used in one super-minicomputer (NORD-500 from Norsk Data). In an other chapter explaining floating-point multiply (IBM-long-format, 56 bits mantissa), as examples of computers using this format, we are listed together with mainframes like: Cray IBM S/360 and S/370 Amdahl 470 Data General Eclipse NORD-500 :-)",
    "printVersion": "F",
    "ecoVersion": "G",
    "printVersions": [
      {
        "print": "C",
        "eco": "G"
      },
      {
        "print": "F",
        "eco": "G"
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
        "description": "PROM x 16 pieces"
      },
      {
        "name": "03400A"
      },
      {
        "name": "03500A"
      },
      {
        "name": "03800B"
      },
      {
        "name": "AM25S10",
        "description": "4 bits shift register x 51 pieces",
        "url": "http://sintran.com/library/libother/extern/AM25S10.pdf"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-322509.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322509.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322509.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322509.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322509.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322509.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322509.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322509.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322509.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322509.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322509.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322509.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-500/nd-322509.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322509-C1.jpg",
        "catalogueFile": "322509/322509-Component Side - PCB Version C AMD.jpg",
        "side": "component",
        "version": "C",
        "variant": "AMD",
        "caption": "Component side, PCB version C, AMD"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322509-C2.jpg",
        "catalogueFile": "322509/322509-Solder Side - PCB Version C AMD.jpg",
        "side": "solder",
        "version": "C",
        "variant": "AMD",
        "caption": "Solder side, PCB version C, AMD"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322509-C3.jpg",
        "catalogueFile": "322509/322509-Component Side - PCB Version C MMI.jpg",
        "side": "component",
        "version": "C",
        "variant": "MMI",
        "caption": "Component side, PCB version C, MMI"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322509-C4.jpg",
        "catalogueFile": "322509/322509-Solder Side - PCB Version C MMI.jpg",
        "side": "solder",
        "version": "C",
        "variant": "MMI",
        "caption": "Solder side, PCB version C, MMI"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322509-F1.jpg",
        "catalogueFile": "322509/322509-Component Side - PCB Version F AMD.jpg",
        "side": "component",
        "version": "F",
        "variant": "AMD",
        "caption": "Component side, PCB version F, AMD"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322509-F2.jpg",
        "catalogueFile": "322509/322509-Solder Side - PCB Version F AMD.jpg",
        "side": "solder",
        "version": "F",
        "variant": "AMD",
        "caption": "Solder side, PCB version F, AMD"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322509-F3.jpg",
        "catalogueFile": "322509/322509-Component Side - PCB Version F MMI.jpg",
        "side": "component",
        "version": "F",
        "variant": "MMI",
        "caption": "Component side, PCB version F, MMI"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322509-F4.jpg",
        "catalogueFile": "322509/322509-Solder Side - PCB Version F MMI.jpg",
        "side": "solder",
        "version": "F",
        "variant": "MMI",
        "caption": "Solder side, PCB version F, MMI"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-500/nd-322509.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      }
    ]
  }
}
