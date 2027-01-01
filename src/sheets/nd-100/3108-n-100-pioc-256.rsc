{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2027-01-01T21:21:20Z"
  },
  "sheet": {
    "id": "3108",
    "title": "N-100 PIOC/256",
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
    "number": "3108",
    "partNumber": "324008",
    "title": "N-100 PIOC/256",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "PIOC (Programmable IO Controller) with 256K words of memory. One memory word is 22 bits as for ordinary ND-100 memory (16 data bits + 6 ECC bits). Using 22 pieces of DRAM chip for the memory, 262144 x 1 bit x 22 pieces (total 704 KB).",
    "printVersion": "K",
    "ecoVersion": "R",
    "printVersions": [
      {
        "print": "C",
        "eco": "R"
      },
      {
        "print": "K",
        "eco": "R"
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
        "id": "LD2",
        "color": "red",
        "text": "LD2 - HALT (red), MC68000 halt"
      },
      {
        "id": "LD1",
        "color": "red",
        "text": "LD1 - RESET (red), MC68000 reset"
      },
      {
        "id": "LD3",
        "color": "yellow",
        "text": "LD3 - MCYC (yellow), active memory cycle"
      }
    ],
    "switches": [
      {
        "id": "TH1",
        "text": "TH1 - Device number"
      },
      {
        "id": "TH2",
        "text": "TH2 - Lower memory address limit, low value"
      },
      {
        "id": "TH3",
        "text": "TH3 - Lower memory address limit, high value"
      }
    ],
    "connectors": [
      {
        "id": "A",
        "text": "(A) Channels 2 and 3"
      },
      {
        "id": "B",
        "text": "(B) Channels 0 and 1"
      },
      {
        "id": "C",
        "text": "(C) Standard ND-100 system bus"
      }
    ],
    "chipset": [
      {
        "name": "07200A"
      },
      {
        "name": "07201A"
      },
      {
        "name": "07300A"
      },
      {
        "name": "31600A"
      },
      {
        "name": "31700B"
      },
      {
        "name": "31800B"
      },
      {
        "name": "31900A"
      },
      {
        "name": "35600A"
      },
      {
        "name": "36300C"
      },
      {
        "name": "AM9513",
        "description": "Timing Controller",
        "url": "http://sintran.com/library/libother/extern/AM9513.pdf"
      },
      {
        "name": "AM9517",
        "description": "DMA Controller x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/AM9517.pdf"
      },
      {
        "name": "AM9519",
        "description": "Interrupt Controller",
        "url": "http://sintran.com/library/libother/extern/AM9519.pdf"
      },
      {
        "name": "MC68000",
        "description": "Microprocessor",
        "url": "http://sintran.com/library/libother/extern/MC68000UM.pdf"
      },
      {
        "name": "MK3884",
        "description": "ASIO x 4 pieces",
        "url": "http://sintran.com/library/libother/extern/MK3884.pdf"
      },
      {
        "name": "Z8440",
        "description": "ASIO x 4 pieces",
        "url": "http://sintran.com/library/libother/extern/Z8440.pdf"
      },
      {
        "name": "SN74S409",
        "description": "DRAM controller",
        "url": "http://sintran.com/library/libother/extern/SN74S409.pdf"
      },
      {
        "name": "SN74LS630",
        "description": "EDAC x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74LS630.pdf"
      },
      {
        "name": "HM50256",
        "description": "DRAM x 22 pieces",
        "url": "http://sintran.com/library/libother/extern/HM50256.pdf"
      },
      {
        "name": "KM41256",
        "description": "DRAM x 22 pieces",
        "url": "http://sintran.com/library/libother/extern/KM41256.pdf"
      },
      {
        "name": "TMS4256",
        "description": "DRAM x 22 pieces",
        "url": "http://sintran.com/library/libother/extern/TMS4256.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324008-C1.jpg",
        "catalogueFile": "324008/324008-Component Side - PCB Version C.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324008-C2.jpg",
        "catalogueFile": "324008/324008-Solder Side - PCB Version C.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324008-K1.jpg",
        "catalogueFile": "324008/324008-Component Side - PCB Version K.jpg",
        "side": "component",
        "version": "K",
        "caption": "Component side, PCB version K"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324008-K2.jpg",
        "catalogueFile": "324008/324008-Solder Side - PCB Version K.jpg",
        "side": "solder",
        "version": "K",
        "caption": "Solder side, PCB version K"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      },
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the research on the ND-100 cards emulated in RetroCore and nd100x; no drawing of ours and no original schematic in the repository. The catalogue has 2 boards with card number 3108 (part numbers 324008, 324110); the board section is the first."
  },
  "io": {
    "summary": "Card 3101 - N-100 PIOC  /  Card 3108 - N-100 PIOC/256 and PIOC/64",
    "role": "device",
    "addresses": [
      {
        "range": "140020",
        "setting": "0",
        "ident": "140002",
        "levels": "12",
        "source": "FD D.28.1 (12285-12293), FD D.33.1; S4 9969 140020, S4 63657 8PC01; 140002",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "140024",
        "setting": "1",
        "ident": "140003",
        "levels": "12",
        "source": "FD; S4 9977, 63658",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "140030",
        "setting": "2",
        "ident": "140004",
        "levels": "12",
        "source": "FD; S4 9986, 63659",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "140034",
        "setting": "3",
        "ident": "140005",
        "levels": "12",
        "source": "FD; S4 9995, 63660",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "140040, 140044",
        "setting": "4, 5",
        "ident": "140006, 140007",
        "source": "FD only",
        "confidence": "proven",
        "status": "PROVEN (no SINTRAN datafield in this listing)",
        "note": "Addressing"
      },
      {
        "range": "not used",
        "setting": "6-15",
        "source": "FD",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      }
    ],
    "facts": [
      {
        "text": "Identity: card number: 3101; ND part number: 324001; pcb.json title: N-100 PIOC; ndSystem: 100; photos: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324001.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Identity: card number: 3108; ND part number: 324008; pcb.json title: N-100 PIOC/256; ndSystem: 100; photos: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324008.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Identity: card number: 3108; ND part number: 324110; pcb.json title: N-100 PIOC/64; ndSystem: 100; photos: 2/4; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324110.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Identity: card number: (plug); ND part number: 322894 / 350328; pcb.json title: Plug terminator for PIOC / PIOC plug board; ndSystem: other; photos: 1/1, 3/3; sourceUrl: nd-322894.html / nd-350328.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Identity: card number: (backwiring); ND part number: 325533; pcb.json title: ND-100 backwiring, PIOC, 5000M; ndSystem: other; photos: 2/2; sourceUrl: nd-325533.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: NOT EMULATED in either emulator. Searched RetroCore Emulated.HW and Emulated.Machines and nd100x src",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: for \"pioc\" and for IOX 140020 / 140024 / ident 140002: the only hits are the Ethernet II card (which",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: SINTRAN drives with the PIOC driver), the MON 255 PIOC monitor call in RetroCore's SINTRAN layer, and",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: memory-type names. No device answers at 140020-140044.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: Level 12: from the SINTRAN ident table ITE12 (S4 63653-63664) - MATCHES-SINTRAN; the FD switch pages do not",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Addressing: state the level. Memory bank: switches 7J and 9J, bank = 7J x 16 + 9J; PIOC/256 rules in FD D.33.2.2 -",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: PROVEN. Register set: SINTRAN uses the same driver and the same IOXT sequence as for the Ethernet II",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Addressing: (status at +0 shifted right 8 = bank, control at +3 with 60 / 0 / 11 / bit 0 / bit 2), so the",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: control/status layout above is MATCHES-SINTRAN for the PIOC; the PIOC hardware manuals ND-02.003 and",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Addressing: ND-02.004 (catalogue ND-40.004.7 lines 1573-1589, 5170-5171) are NOT on disk.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      }
    ],
    "documents": [
      "FD D.28 (3101) and D.33 (3108), FD 12275-12790. On disk.",
      "ND-02.003 PIOC Hardware Reference Manual, ND-02.004 (ND-865/867), ND-60.161 PIOC Software Guide: NOT on disk.",
      "SINTRAN: MP-P2-PIOC-DRIV.NPL (driver PDRIV), RP-P2-PIOC.NPL (MON PIOC: load, start, stop, kick); datafields S4 9955-10040."
    ],
    "note": "Some research sections cover several cards; their rows are copied into each card's file. Read the row's own note to see which card it is for."
  }
}
