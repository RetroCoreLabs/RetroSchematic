{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2026-11-30T00:56:15Z"
  },
  "sheet": {
    "id": "3027",
    "title": "N-100 FLOPPY DISC CONTROLLER",
    "machine": "ND-100",
    "bus": "nd-100",
    "company": "Norsk Data A.S.",
    "source": {
      "document": "no original schematic in the repository; facts from the ND manuals, SINTRAN and the emulators named in the io section"
    },
    "note": "Card file: facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "3027",
    "partNumber": "322627",
    "title": "N-100 Floppy Disc Controller",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "Floppy disc (both 8\" and 5¼\") controller. Up to 3 floppy disc drives can be connected, unit 0, 1 and 2. Connected to hardware interrupt level 11. Using 2 pieces of SRAM chips, 2048 x 8 bits x 2 piece (total 4 KB).",
    "printVersion": "F",
    "ecoVersion": "M",
    "printVersions": [
      {
        "print": "C",
        "eco": "M"
      },
      {
        "print": "E",
        "eco": "M"
      },
      {
        "print": "F",
        "eco": "M"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 367,
        "heightMm": 280
      },
      "layers": 4
    },
    "leds": [
      {
        "text": "Floppy drive error status"
      }
    ],
    "switches": [
      {
        "id": "TH1 (J8)",
        "text": "TH1 (J8) - Device number (missing entries are illegal): No.Device nameDevice no.Ident.Log. dev. no."
      }
    ],
    "connectors": [
      {
        "id": "A",
        "text": "(A) Floppy drive(s)"
      },
      {
        "id": "B",
        "text": "(B) Not present"
      },
      {
        "id": "C",
        "text": "(C) Standard ND-100 system bus"
      }
    ],
    "chipset": [
      {
        "name": "00900B"
      },
      {
        "name": "05600D"
      },
      {
        "name": "05601D"
      },
      {
        "name": "05602D"
      },
      {
        "name": "05700A"
      },
      {
        "name": "05800A"
      },
      {
        "name": "AD558",
        "description": "DAC",
        "url": "http://sintran.com/library/libother/extern/AD558.pdf"
      },
      {
        "name": "AM9517",
        "description": "DMA controller",
        "url": "http://sintran.com/library/libother/extern/AM9517.pdf"
      },
      {
        "name": "FD1797",
        "description": "Floppy Disc controller",
        "url": "http://sintran.com/library/libother/extern/FD1797.pdf"
      },
      {
        "name": "HM6116",
        "description": "SRAM x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/HM6116.pdf"
      },
      {
        "name": "Z80 CPU",
        "description": "CPU",
        "url": "http://sintran.com/library/libother/extern/Z80CPU-2016.pdf"
      },
      {
        "name": "Z80 CTC",
        "description": "CTC",
        "url": "http://sintran.com/library/libother/extern/Z80CTC.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322627-C1.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322627-C2.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322627-E1.jpg",
        "side": "component",
        "version": "E",
        "caption": "Component side, PCB version E",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322627-E2.jpg",
        "side": "solder",
        "version": "E",
        "caption": "Solder side, PCB version E",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322627-F1.jpg",
        "side": "component",
        "version": "F",
        "caption": "Component side, PCB version F"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322627-F2.jpg",
        "side": "solder",
        "version": "F",
        "caption": "Solder side, PCB version F"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      },
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the research on the ND-100 cards emulated in RetroCore and nd100x; no drawing of ours and no original schematic in the repository."
  },
  "io": {
    "summary": "Card 3027 - N-100 Floppy Disc Controller (DMA, predecessor of 3106/3112)",
    "role": "device",
    "addresses": [
      {
        "range": "1560-1567",
        "setting": "0",
        "ident": "21",
        "levels": "not given in D.17",
        "dma": "yes (\"FOR DMA\")",
        "source": "ND-06.015.02 D.17 page 337 (l.11421-11435)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "range": "1570-1577",
        "setting": "1",
        "ident": "22",
        "levels": "not given",
        "dma": "yes",
        "source": "same",
        "confidence": "proven",
        "status": "PROVEN"
      }
    ],
    "registers": [
      {
        "offset": "0",
        "iox": "1560",
        "access": "read",
        "name": "read data register",
        "meaning": "read data from floppy controller",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      },
      {
        "offset": "1",
        "iox": "1561",
        "access": "unknown",
        "name": "not used",
        "meaning": "not used",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      },
      {
        "offset": "2",
        "iox": "1562",
        "access": "read",
        "name": "read status register 1",
        "meaning": "bits 1 IE, 2 active, 3 ready, 4 error OR, 5 deleted record / EOF, 6 internal retry, 7 hard error, 8-14 error code, 15 dual density",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      },
      {
        "offset": "3",
        "iox": "1563",
        "access": "write",
        "name": "load control word",
        "meaning": "bits 1 IE, 2 autoload, 3 test, 4 device clear, 5 enable streamer, 8 execute command, 9-13 test data",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      },
      {
        "offset": "4",
        "iox": "1564",
        "access": "read",
        "name": "read status register 2",
        "meaning": "bits 0-1 bytes per sector, 2 double sided, 3 double density",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      },
      {
        "offset": "5",
        "iox": "1565",
        "access": "write",
        "name": "load pointer high",
        "meaning": "command block pointer bits 16-23",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      },
      {
        "offset": "6",
        "iox": "1566",
        "access": "unknown",
        "name": "not used",
        "meaning": "not used",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      },
      {
        "offset": "7",
        "iox": "1567",
        "access": "write",
        "name": "load pointer low / load data",
        "meaning": "command block pointer bits 0-15",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      }
    ],
    "facts": [
      {
        "text": "Card number: 3027; ND part number(s): 322627; pcb.json title: N-100 Floppy Disc Controller; ndSystem: 100; Photos present/total: 2/6; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "io-devices.json has one floppy DMA type at 1560-1567 and 1570-1577 and names no card; its registers are those of the command-block controller (3106/3112). Whether 3027 uses the same registers is not known: these entries are tied to 3027 only by its IOX range.",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced"
      }
    ],
    "documents": [
      "nd100-definitions specs/io-devices.json (owner's device list, read only, no source given for any fact): compared 2026-11-30, see docs/IO-DEVICES-COMPARE.md."
    ],
    "note": "Some research sections cover several cards; their rows are copied into each card's file. Read the row's own note to see which card it is for."
  }
}
