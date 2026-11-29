{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 2,
    "modified": "2026-11-29T19:05:04Z"
  },
  "sheet": {
    "id": "3006",
    "title": "N-100 PERTEC MT CTRL",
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
    "number": "3006",
    "partNumber": "322606",
    "title": "N-100 Pertec MT Ctrl",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "Pertec magtape controller",
    "printVersion": "G",
    "ecoVersion": "Q",
    "printVersions": [
      {
        "print": "C",
        "eco": "Q"
      },
      {
        "print": "G",
        "eco": "Q"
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
        "id": "LED1",
        "color": "yellow",
        "text": "LED1 (yellow), read"
      },
      {
        "id": "LED2",
        "color": "yellow",
        "text": "LED2 (yellow), write"
      },
      {
        "id": "LED3",
        "color": "yellow",
        "text": "LED3 (yellow), data clock"
      },
      {
        "id": "LED4",
        "color": "yellow",
        "text": "LED4 (yellow), active"
      }
    ],
    "switches": [
      {
        "text": "Device number"
      }
    ],
    "connectors": [
      {
        "id": "A",
        "text": "(A) Tape drive bus"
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
        "name": "01200B"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322606-C1.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322606-C2.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322606-G1.jpg",
        "side": "component",
        "version": "G",
        "caption": "Component side, PCB version G"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322606-G2.jpg",
        "side": "solder",
        "version": "G",
        "caption": "Solder side, PCB version G"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322606.html",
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
    "summary": "Card 3020 - STC magtape controller; Card 3006 - Pertec magtape controller",
    "role": "device",
    "addresses": [
      {
        "range": "520-527",
        "setting": "position 2, mag tape 1, logical 3 (as printed in IOS App. A)",
        "ident": "3",
        "levels": "11",
        "dma": "yes (not verified beyond the manual title)",
        "source": "IOS App. A; FD D.12 (3020); FD D.4 (3006)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "range": "530-537",
        "setting": "position 3, mag tape 2",
        "ident": "7",
        "levels": "11",
        "source": "IOS App. A; FD D.12; FD D.4",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "range": "RC 520-527 and 530-537",
        "setting": "RC thumbwheel 0, 1",
        "ident": "ParseIntValue(\"8\") for both = 177777 in octal mode (parse fails, -1), 10 octal in hex mode",
        "levels": "11",
        "source": "RC NDBusMagTape.cs",
        "confidence": "unknown",
        "status": "CONFLICT with manual (3 and 7)"
      }
    ],
    "facts": [
      {
        "text": "Research summary row: 3020 / 3006 mag tape; IOX at the default setting 520 / 530; ident 3 / 7; level 11; DMA yes; RetroCore NDBusMagTape (stub, not wired); nd100x none",
        "source": "the detailed tables below",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3020; part no: 322620; pcb.json title: N-100 STC MagTape Controller; ndSystem: 100; photos: 4/6; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322620.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3006; part no: 322606; pcb.json title: N-100 Pertec MT Ctrl; ndSystem: 100; photos: 2/4; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322606.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "RetroCore NDBusMagTape, RC\\NDBusMagTape.cs (108 lines). Comment says \"Controller 3020\". A stub: Read returns 0, Write only logs. NOT WIRED: no factory case; \"MT\" appears only in the name-mapping function RCM\\ND100Machine.cs:994-997; the class is used nowhere.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "nd100x: no magtape device (not in NX device folders, not in devicemanager.c). Not found.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      }
    ],
    "conflicts": [
      {
        "what": "address RC 520-527 and 530-537",
        "sides": [
          {
            "text": "CONFLICT with manual (3 and 7); RC NDBusMagTape.cs",
            "source": "RC NDBusMagTape.cs",
            "confidence": "unknown"
          }
        ]
      }
    ],
    "note": "Some research sections cover several cards; their rows are copied into each card's file. Read the row's own note to see which card it is for."
  }
}
