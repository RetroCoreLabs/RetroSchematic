{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-11-29T22:51:41Z"
  },
  "sheet": {
    "id": "4A13",
    "title": "WATCHDOG",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 131
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1113",
    "partNumber": "322354",
    "title": "Watchdog",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "The watchdog.",
    "printVersion": "I",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "I",
        "eco": "_"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 149
      },
      "layers": 2
    },
    "leds": [
      {
        "id": "LD1",
        "color": "red",
        "text": "LD1 (red) -"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "MCA255",
        "description": "Optocoupler",
        "url": "http://sintran.com/library/libother/extern/MCA255.pdf"
      },
      {
        "name": "VP12-12",
        "description": "DC-DC converter",
        "url": "http://sintran.com/library/libother/extern/VP12-12.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1113-watchdog-files/sources/4A13-p131.png",
      "title": "4A13 WATCHDOG (book page 131)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 131,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 131,
        "sheetNumber": "4A13",
        "revision": "1113",
        "title": "WATCHDOG",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322354-1.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322354-2.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322354.html",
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
        "text": "Cards with stated device number / ident: \"WATCH TIME 2.5 s, DEVICE NUMBER 1034\". \"IOX 1034 or master clear clears the counter\". Alarm when watch time reached, alarm lasts at least 0.4 s. 12.5 Hz oscillator, watch-time table T1-T7 (120 ms ... 10240 ms). Plug pins 61-56: BARK, +12V, +24V, COMMON, ALARM, GND",
        "source": "book p131",
        "confidence": "proven",
        "status": "proven. No interrupt seen"
      },
      {
        "text": "No interrupt: 1113 WATCHDOG: no interrupt output seen.",
        "source": "NORD-10 drawings book or ND-06.012.01, as the text says",
        "confidence": "unknown"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 2321,
      "y": 1184,
      "width": 103,
      "height": 275,
      "kind": "chip",
      "code": "18A",
      "score": 0.359,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 515,
      "y": 364,
      "width": 116,
      "height": 199,
      "kind": "chip",
      "code": "6A",
      "score": 0.365,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1265,
      "y": 1013,
      "width": 89,
      "height": 120,
      "kind": "gate",
      "gate": "and",
      "code": "1B",
      "score": 0.428,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 616,
      "y": 370,
      "width": 80,
      "height": 118,
      "kind": "gate",
      "gate": "and",
      "score": 0.587,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1483,
      "y": 875,
      "width": 91,
      "height": 98,
      "kind": "gate",
      "gate": "and",
      "code": "4B",
      "score": 0.426,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2068,
      "y": 284,
      "width": 94,
      "height": 70,
      "kind": "gate",
      "gate": "buffer",
      "code": "12A",
      "score": 0.317,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1495,
      "y": 937,
      "width": 67,
      "height": 88,
      "kind": "gate",
      "gate": "and",
      "code": "4B",
      "score": 0.41,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2484,
      "y": 474,
      "width": 86,
      "height": 64,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "2D",
      "score": 0.442,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2101,
      "y": 1015,
      "width": 65,
      "height": 58,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6B",
      "score": 0.346,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1190,
      "y": 748,
      "width": 53,
      "height": 64,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6B",
      "score": 0.489,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2311,
      "y": 299,
      "width": 85,
      "height": 39,
      "kind": "gate",
      "gate": "buffer",
      "code": "12A",
      "score": 0.438,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2118,
      "y": 1547,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "score": 0.324,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1373,
      "y": 326,
      "width": 41,
      "height": 53,
      "kind": "gate",
      "gate": "nand",
      "score": 0.544,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1727,
      "y": 1298,
      "width": 36,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "score": 0.353,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2428,
      "y": 570,
      "width": 30,
      "height": 44,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.304,
      "finder": "det-A, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
