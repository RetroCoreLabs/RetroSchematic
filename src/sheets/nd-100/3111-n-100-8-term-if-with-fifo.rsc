{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2027-01-01T21:21:22Z"
  },
  "sheet": {
    "id": "3111",
    "title": "N-100 8-TERM IF WITH FIFO",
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
    "number": "3111",
    "partNumber": "324011",
    "title": "N-100 8-Term If with FIFO",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "8 terminal interface with FIFO RS-232 or Current Loop Using 16 pieces of the FIFO chips to make a 64 bytes deep input buffer for each channel.",
    "printVersion": "C",
    "ecoVersion": "D",
    "printVersions": [
      {
        "print": "A",
        "eco": "C"
      },
      {
        "print": "C",
        "eco": "D"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 367,
        "heightMm": 280
      },
      "layers": 4
    },
    "releaseDate": "19. May. 1986",
    "switches": [
      {
        "id": "TH1",
        "text": "TH1 - Baud rate group A"
      },
      {
        "id": "TH2",
        "text": "TH2 - Baud rate group B"
      },
      {
        "id": "TH3",
        "text": "TH3 - Device numbers for group A, low value"
      },
      {
        "id": "TH4",
        "text": "TH4 - Device numbers for group A, high value"
      },
      {
        "id": "TH5",
        "text": "TH5 - Device numbers for group B, low value"
      },
      {
        "id": "TH6",
        "text": "TH6 - Device numbers for group B, high value"
      },
      {
        "id": "SW3",
        "text": "SW3 - RS232/CL switch, group A, channel 0 and 1, ON = RS232, OFF = Current Loop"
      },
      {
        "id": "SW2",
        "text": "SW2 - RS232/CL switch, group A, channel 2 and 3, ON = RS232, OFF = Current Loop"
      },
      {
        "id": "SW1",
        "text": "SW1 - RS232/CL switch, group B, channel 0 and 1, ON = RS232, OFF = Current Loop"
      },
      {
        "id": "SW4",
        "text": "SW4 - RS232/CL switch, group B, channel 2 and 3, ON = RS232, OFF = Current Loop"
      }
    ],
    "connectors": [
      {
        "id": "A",
        "text": "(A) Terminal group A"
      },
      {
        "id": "B",
        "text": "(B) Terminal group B"
      },
      {
        "id": "C",
        "text": "(C) Standard ND-100 system bus"
      }
    ],
    "chipset": [
      {
        "name": "09300A",
        "description": "x 2 pieces"
      },
      {
        "name": "09400A",
        "description": "x 2 pieces"
      },
      {
        "name": "09500A"
      },
      {
        "name": "35800A"
      },
      {
        "name": "35900A"
      },
      {
        "name": "36000A",
        "description": "x 2 pieces"
      },
      {
        "name": "36100A",
        "description": "x 4 pieces"
      },
      {
        "name": "36200B",
        "description": "x 8 pieces"
      },
      {
        "name": "4702",
        "description": "Programmable Bit Rate Generator x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/4702.pdf"
      },
      {
        "name": "CNY17",
        "description": "Optocoupler x 8 pieces",
        "url": "http://sintran.com/library/libother/extern/CNY17.pdf"
      },
      {
        "name": "CY7C401",
        "description": "FIFO x 16 pieces",
        "url": "http://sintran.com/library/libother/extern/CY7C401.pdf"
      },
      {
        "name": "MMI67401",
        "description": "FIFO x 16 pieces",
        "url": "http://sintran.com/library/libother/extern/MMI67401.pdf"
      },
      {
        "name": "IM6402",
        "description": "UART x 8 pieces",
        "url": "http://sintran.com/library/libother/extern/IM6402.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324011-A1.jpg",
        "side": "component",
        "version": "A",
        "caption": "Component side, PCB version A",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324011-A2.jpg",
        "side": "solder",
        "version": "A",
        "caption": "Solder side, PCB version A",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324011-C1.jpg",
        "catalogueFile": "324011/324011-Component Side - PCB Version C.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324011-C2.jpg",
        "catalogueFile": "324011/324011-Solder Side - PCB Version C.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      },
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the research on the ND-100 cards emulated in RetroCore and nd100x; no drawing of ours and no original schematic in the repository. The catalogue has 2 boards with card number 3111 (part numbers 324011, 324119); the board section is the first."
  },
  "io": {
    "summary": "Card 3105 - 8-Telex interface; Card 3107 - 8-Terminal; Card 3111 - 8-Terminal with buffer (FIFO)",
    "role": "device",
    "facts": [
      {
        "text": "card no: 3105; part no(s): 324005; pcb.json title: N-100 8-Term Telex If; ndSystem: 100; photos: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324005.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3107; pcb.json title: not found in pcb.json (searched number 3107 in pcb-all.tsv)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3111; part no(s): 324011; pcb.json title: N-100 8-Term If with FIFO; ndSystem: 100; photos: 2/4; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3111; part no(s): 324119; pcb.json title: N-100 8-Term FIFO If 19.2 kBd; ndSystem: 100; photos: 2/4; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324119.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "FD D.30 (12351) 3105: same group table plus an extended range; thumbwheel value 1 selects terminals 65-128 at 140400-141377, reachable only with IOXT. PROVEN.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "FD D.32 (12557) 3107 8-Terminal. PROVEN that it exists.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "FD D.34 (12800) 3111: \"similar to 3013 and 3107\", with the extended range. OCR prints \"56-68\" for group 0, which should read 65-68 (doubtful OCR).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Ident codes for 3105/3107/3111 extended terminals: not found in the OCR text (searched FD D.30-D.34).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "FIFO lock: SINTRAN uses input control bit 2 to lock / unlock the FIFO (MP-P2-TERM-DRIV.NPL:1283-1294, XONREAD) and a 5FIFO bit in TINFO. MATCHES-SINTRAN; no manual text found for the bit; neither emulator models it (RetroCore --rxfifo/--txfifo are host buffers, EMULATOR-ONLY).",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Emulator code: none specific; terminals 65-128 not in either table.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      }
    ],
    "note": "Some research sections cover several cards; their rows are copied into each card's file. Read the row's own note to see which card it is for."
  }
}
