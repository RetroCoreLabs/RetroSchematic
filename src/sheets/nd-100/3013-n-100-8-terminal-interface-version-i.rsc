{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 2,
    "modified": "2026-11-29T19:05:05Z"
  },
  "sheet": {
    "id": "3013",
    "title": "N-100 8-TERMINAL INTERFACE VERSION I",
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
    "number": "3013",
    "partNumber": "322613",
    "title": "N-100 8-Terminal Interface version I",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "8 terminal interface, version I. RS-232 or Current Loop",
    "printVersion": "M",
    "ecoVersion": "N",
    "printVersions": [
      {
        "print": "B",
        "eco": "N"
      },
      {
        "print": "H",
        "eco": "N"
      },
      {
        "print": "L",
        "eco": "N"
      },
      {
        "print": "M",
        "eco": "N"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 367,
        "heightMm": 280
      },
      "layers": 2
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
        "text": "TH3 - Device numbers for group B"
      },
      {
        "id": "TH4",
        "text": "TH4 - Device numbers for group A"
      },
      {
        "id": "SW1",
        "text": "SW1 - RS232/CL switch, group A, channel 0, ON (1) = RS232, OFF (0) = Current Loop"
      },
      {
        "id": "SW2",
        "text": "SW2 - RS232/CL switch, group A, channel 1, ON (1) = RS232, OFF (0) = Current Loop"
      },
      {
        "id": "SW3",
        "text": "SW3 - RS232/CL switch, group A, channel 2, ON (1) = RS232, OFF (0) = Current Loop"
      },
      {
        "id": "SW4",
        "text": "SW4 - RS232/CL switch, group A, channel 3, ON (1) = RS232, OFF (0) = Current Loop"
      },
      {
        "id": "SW5",
        "text": "SW5 - RS232/CL switch, group B, channel 0, ON (1) = RS232, OFF (0) = Current Loop"
      },
      {
        "id": "SW6",
        "text": "SW6 - RS232/CL switch, group B, channel 1, ON (1) = RS232, OFF (0) = Current Loop"
      },
      {
        "id": "SW7",
        "text": "SW7 - RS232/CL switch, group B, channel 2, ON (1) = RS232, OFF (0) = Current Loop"
      },
      {
        "id": "SW8",
        "text": "SW8 - RS232/CL switch, group B, channel 3, ON (1) = RS232, OFF (0) = Current Loop"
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
        "name": "00800A",
        "description": "x 2 pieces"
      },
      {
        "name": "4702",
        "description": "Programmable Bit Rate Generator x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/4702.pdf"
      },
      {
        "name": "IM6402",
        "description": "UART x 8 pieces",
        "url": "http://sintran.com/library/libother/extern/IM6402.pdf"
      },
      {
        "name": "TR1863",
        "description": "UART x 8 pieces",
        "url": "http://sintran.com/library/libother/extern/TR1863.pdf"
      },
      {
        "name": "CNY17",
        "description": "Optocoupler x 8 pieces",
        "url": "http://sintran.com/library/libother/extern/CNY17.pdf"
      },
      {
        "name": "SFH600",
        "description": "Optocoupler x 8 pieces",
        "url": "http://sintran.com/library/libother/extern/SFH600.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322613-B1.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322613-B2.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322613-H1.jpg",
        "side": "component",
        "version": "H",
        "caption": "Component side, PCB version H"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322613-H2.jpg",
        "side": "solder",
        "version": "H",
        "caption": "Solder side, PCB version H"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322613-L1.jpg",
        "side": "component",
        "version": "L",
        "caption": "Component side, PCB version L"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322613-L2.jpg",
        "side": "solder",
        "version": "L",
        "caption": "Solder side, PCB version L"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322613-M1.jpg",
        "side": "component",
        "version": "M",
        "caption": "Component side, PCB version M",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322613-M2.jpg",
        "side": "solder",
        "version": "M",
        "caption": "Solder side, PCB version M",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      },
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the research on the ND-100 cards emulated in RetroCore and nd100x; no drawing of ours and no original schematic in the repository. The catalogue has 2 boards with card number 3013 (part numbers 322613, 322641); the board section is the first."
  },
  "io": {
    "summary": "Card 3013 - 8-Terminal Interface",
    "role": "device",
    "facts": [
      {
        "text": "Research summary row: 3010 / 3013 extra terminals; IOX at the default setting thumbwheel table (52-entry table in both emulators); ident 5/6/7 (RetroCore) vs 121-123 (nd100x) for terminals 2-4: CONFLICT; level 10/12; DMA no; RetroCore NDBusTerminal; nd100x terminal",
        "source": "the detailed tables below",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3013; part no(s): 322613; pcb.json title: N-100 8-Terminal Interface version I; ndSystem: 100; photos: 4/8; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322613.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3013; part no(s): 322641; pcb.json title: N-100 4-NTB + 4-terminal; ndSystem: 100; photos: 2/6; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322641.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      }
    ]
  }
}
