{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-11-29T22:49:09Z"
  },
  "sheet": {
    "id": "2A95",
    "title": "TERMINAL BUFFER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 108
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1095",
    "partNumber": "322176",
    "title": "Terminal Buffer",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Terminal buffer, interface. One card (PCB version E) has a modification to handle the Tally line printer correctly. Using interrupt level 10 and 12. Upto 32 interface cards can be installed using additional I/O crates. TERMINAL BUFFER",
    "printVersion": "H",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "D",
        "eco": "7"
      },
      {
        "print": "E",
        "eco": "6"
      },
      {
        "print": "F",
        "eco": "_"
      },
      {
        "print": "H",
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
    "switches": [
      {
        "text": "IDENT (position B9), binary value (missing entries are illegal) InterfaceIDENTSW6SW5SW4SW3SW2SW1"
      },
      {
        "text": "First device number (position E1), binary value * 8 (missing entries are illegal) InterfaceDEVNOSW7SW6SW5SW4SW3SW2SW1"
      },
      {
        "text": "Configuration (position E15), binary value (missing entries are illegal) SW8SW7SW6SW5SW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "IM6402",
        "description": "UART",
        "url": "http://sintran.com/library/libother/extern/IM6402.pdf"
      },
      {
        "name": "AY-5-1013",
        "description": "UART",
        "url": "http://sintran.com/library/libother/extern/AY-5-1013.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1095-terminal-buffer-files/sources/2A95-p108.png",
      "title": "2A95 TERMINAL BUFFER (book page 108)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 108,
        "dpi": 300
      }
    },
    {
      "file": "1095-terminal-buffer-files/sources/2A95-p109.png",
      "title": "2A95 TERMINAL BUFFER (book page 109)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 109,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 108,
        "sheetNumber": "2A95",
        "revision": "1095.F,G",
        "title": "TERMINAL BUFFER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 109,
        "sheetNumber": "2A95",
        "revision": "1095.H",
        "title": "TERMINAL BUFFER",
        "source": 2,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "ND-06.012.01 NORD-10/S Input/Output System, May 1978 (PDF kept outside the repository)",
        "pdfPage": 95,
        "sheetNumber": "2A95",
        "revision": "TERMINAL BUFFER 1095.H",
        "confidence": "proven",
        "note": "a copy of the drawing in another document"
      },
      {
        "document": "Tab 03 Logic Diagrams.pdf (kept outside the repository)",
        "pdfPage": 35,
        "sheetNumber": "2A95",
        "revision": "TERMINAL BUFFER 1095.F,G,H",
        "confidence": "proven",
        "note": "a copy of the drawing in another document; ECO 10-618, 08/04/80"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322176-1.jpg",
        "side": "component",
        "version": "D",
        "caption": "Component side, PCB version D"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322176-2.jpg",
        "side": "solder",
        "version": "D",
        "caption": "Solder side, PCB version D"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322176-3.jpg",
        "side": "component",
        "version": "E",
        "caption": "Component side, PCB version E"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322176-4.jpg",
        "side": "solder",
        "version": "E",
        "caption": "Solder side, PCB version E"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322176-5.jpg",
        "side": "component",
        "version": "E",
        "variant": "Tally",
        "caption": "Component side, PCB version E, Tally"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322176-6.jpg",
        "side": "solder",
        "version": "E",
        "variant": "Tally",
        "caption": "Solder side, PCB version E, Tally"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322176-9.jpg",
        "side": "component",
        "version": "F",
        "caption": "Component side, PCB version F"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322176-10.jpg",
        "side": "solder",
        "version": "F",
        "caption": "Solder side, PCB version F"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322176-7.jpg",
        "side": "component",
        "version": "H",
        "caption": "Component side, PCB version H"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322176-8.jpg",
        "side": "solder",
        "version": "H",
        "caption": "Solder side, PCB version H"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322176.html",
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
        "text": "Cards with stated device number / ident: IOX dev+0 read data, +1 baud-rate selection (the text says data rate is selectable on 1122, 1147 and 1095), +2 read status, +3 write control; input on level 12 (D.1 lists terminal 1 at 300-303 octal). LEV12 pin 35, LEV10 pin 27; switch TTN0-4 at 9B5 (terminal number), IDENT0-6 at 1E1",
        "source": "ND-06.012.01 Appendix D.1 heading; book p109 (1095.H)",
        "confidence": "proven",
        "status": "register list and level 12 proven from D.1 headings; output level 10 inferred from LEV10; only headings of D.1 read, bit layouts in Figure 2.7.2 not read"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 2794,
      "y": 606,
      "width": 71,
      "height": 290,
      "kind": "chip",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1782,
      "y": 408,
      "width": 70,
      "height": 282,
      "kind": "chip",
      "code": "13E",
      "type": "7417",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2794,
      "y": 206,
      "width": 70,
      "height": 254,
      "kind": "chip",
      "score": 0.345,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 920,
      "y": 228,
      "width": 70,
      "height": 194,
      "kind": "chip",
      "code": "11B",
      "score": 0.493,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3133,
      "y": 792,
      "width": 63,
      "height": 206,
      "kind": "chip",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3141,
      "y": 348,
      "width": 48,
      "height": 194,
      "kind": "chip",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1789,
      "y": 769,
      "width": 51,
      "height": 67,
      "kind": "chip",
      "code": "9C",
      "score": 0.3,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1455,
      "y": 1025,
      "width": 93,
      "height": 450,
      "kind": "chip",
      "code": "19C",
      "score": 0.791,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2348,
      "y": 914,
      "width": 84,
      "height": 472,
      "kind": "chip",
      "code": "11A",
      "type": "74157",
      "score": 0.795,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1198,
      "y": 418,
      "width": 87,
      "height": 440,
      "kind": "chip",
      "code": "13A",
      "type": "7411",
      "score": 0.914,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1852,
      "y": 1011,
      "width": 107,
      "height": 333,
      "kind": "chip",
      "code": "17C",
      "type": "7451",
      "score": 0.561,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 855,
      "y": 1487,
      "width": 86,
      "height": 398,
      "kind": "chip",
      "code": "15C",
      "type": "74298",
      "score": 0.762,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 852,
      "y": 1942,
      "width": 84,
      "height": 392,
      "kind": "chip",
      "code": "15D",
      "type": "7474",
      "score": 0.735,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2635,
      "y": 1487,
      "width": 86,
      "height": 382,
      "kind": "chip",
      "code": "13C",
      "type": "74157",
      "score": 0.801,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1843,
      "y": 1701,
      "width": 110,
      "height": 297,
      "kind": "chip",
      "code": "17D",
      "type": "7411",
      "score": 0.5,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 957,
      "y": 137,
      "width": 97,
      "height": 330,
      "kind": "chip",
      "code": "11B",
      "type": "7442",
      "score": 0.805,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 663,
      "y": 214,
      "width": 87,
      "height": 367,
      "kind": "chip",
      "code": "9A",
      "score": 0.547,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 310,
      "y": 1029,
      "width": 97,
      "height": 321,
      "kind": "chip",
      "code": "6C",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1455,
      "y": 1732,
      "width": 86,
      "height": 348,
      "kind": "chip",
      "code": "19D",
      "score": 0.875,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3168,
      "y": 1126,
      "width": 85,
      "height": 351,
      "kind": "chip",
      "code": "9D",
      "score": 0.841,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2820,
      "y": 185,
      "width": 85,
      "height": 339,
      "kind": "chip",
      "code": "1C",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2495,
      "y": 580,
      "width": 88,
      "height": 317,
      "kind": "chip",
      "code": "3D",
      "type": "7453",
      "score": 0.594,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2819,
      "y": 605,
      "width": 86,
      "height": 323,
      "kind": "chip",
      "code": "3C",
      "type": "74153",
      "score": 0.663,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1221,
      "y": 1392,
      "width": 82,
      "height": 324,
      "kind": "chip",
      "code": "15B",
      "type": "74153",
      "score": 0.697,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3169,
      "y": 230,
      "width": 76,
      "height": 345,
      "kind": "chip",
      "code": "3A",
      "score": 0.819,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2500,
      "y": 199,
      "width": 83,
      "height": 303,
      "kind": "chip",
      "code": "11D",
      "type": "7453",
      "score": 0.742,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2071,
      "y": 1750,
      "width": 94,
      "height": 263,
      "kind": "chip",
      "code": "19E",
      "type": "7413",
      "score": 0.421,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1176,
      "y": 1780,
      "width": 99,
      "height": 243,
      "kind": "chip",
      "code": "2D",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3168,
      "y": 699,
      "width": 68,
      "height": 351,
      "kind": "chip",
      "code": "9C",
      "type": "7413",
      "score": 0.806,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2079,
      "y": 1100,
      "width": 88,
      "height": 213,
      "kind": "chip",
      "code": "19E",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1442,
      "y": 142,
      "width": 81,
      "height": 200,
      "kind": "chip",
      "code": "3E",
      "type": "7474",
      "score": 0.44,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1825,
      "y": 458,
      "width": 82,
      "height": 192,
      "kind": "chip",
      "code": "9E",
      "type": "7474",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2124,
      "y": 320,
      "width": 46,
      "height": 30,
      "kind": "gate",
      "gate": "not",
      "score": 0.471,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2504,
      "y": 1891,
      "width": 37,
      "height": 31,
      "kind": "gate",
      "gate": "or",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3078,
      "y": 1509,
      "width": 30,
      "height": 36,
      "kind": "gate",
      "gate": "not",
      "score": 0.488,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 819,
      "y": 1116,
      "width": 31,
      "height": 34,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 784,
      "y": 439,
      "width": 30,
      "height": 33,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "score": 0.451,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 276,
      "y": 2093,
      "width": 30,
      "height": 32,
      "kind": "gate",
      "gate": "not",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2693,
      "y": 992,
      "width": 35,
      "height": 26,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.369,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3165,
      "y": 148,
      "width": 36,
      "height": 26,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.642,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2224,
      "y": 468,
      "width": 25,
      "height": 37,
      "kind": "gate",
      "gate": "nor",
      "code": "13D",
      "score": 0.679,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 574,
      "y": 777,
      "width": 33,
      "height": 27,
      "kind": "gate",
      "gate": "not",
      "score": 0.52,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1922,
      "y": 1592,
      "width": 26,
      "height": 34,
      "kind": "gate",
      "gate": "nor",
      "score": 0.526,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2099,
      "y": 442,
      "width": 31,
      "height": 28,
      "kind": "gate",
      "gate": "not",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 160,
      "y": 380,
      "width": 38,
      "height": 23,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3162,
      "y": 684,
      "width": 38,
      "height": 22,
      "kind": "gate",
      "gate": "not",
      "score": 0.415,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 576,
      "y": 866,
      "width": 30,
      "height": 29,
      "kind": "gate",
      "gate": "not",
      "score": 0.447,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 542,
      "y": 1714,
      "width": 38,
      "height": 22,
      "kind": "gate",
      "gate": "not",
      "score": 0.555,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 540,
      "y": 1742,
      "width": 38,
      "height": 22,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.401,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 164,
      "y": 204,
      "width": 39,
      "height": 22,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2719,
      "y": 1008,
      "width": 33,
      "height": 25,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2484,
      "y": 1465,
      "width": 30,
      "height": 25,
      "kind": "gate",
      "gate": "buffer",
      "code": "4A",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 541,
      "y": 1772,
      "width": 36,
      "height": 22,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.57,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 545,
      "y": 1936,
      "width": 41,
      "height": 18,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2719,
      "y": 1098,
      "width": 33,
      "height": 22,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.349,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 292,
      "y": 346,
      "width": 30,
      "height": 26,
      "kind": "gate",
      "gate": "and",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3259,
      "y": 918,
      "width": 25,
      "height": 30,
      "kind": "gate",
      "gate": "not",
      "score": 0.3,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1293,
      "y": 1080,
      "width": 33,
      "height": 22,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 660,
      "y": 1933,
      "width": 29,
      "height": 25,
      "kind": "gate",
      "gate": "not",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3282,
      "y": 894,
      "width": 26,
      "height": 26,
      "kind": "gate",
      "gate": "and",
      "score": 0.439,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1266,
      "y": 278,
      "width": 26,
      "height": 26,
      "kind": "gate",
      "gate": "not",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2510,
      "y": 1615,
      "width": 33,
      "height": 20,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 932,
      "y": 592,
      "width": 26,
      "height": 23,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 165,
      "y": 502,
      "width": 33,
      "height": 18,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.517,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 166,
      "y": 532,
      "width": 33,
      "height": 18,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.359,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2068,
      "y": 1615,
      "width": 29,
      "height": 21,
      "kind": "gate",
      "gate": "buffer",
      "code": "4A",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 112,
      "y": 1916,
      "width": 26,
      "height": 22,
      "kind": "gate",
      "gate": "and",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2009,
      "y": 1466,
      "width": 24,
      "height": 23,
      "kind": "gate",
      "gate": "not",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 168,
      "y": 176,
      "width": 30,
      "height": 18,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2413,
      "y": 2051,
      "width": 21,
      "height": 25,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 168,
      "y": 413,
      "width": 30,
      "height": 17,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.493,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3318,
      "y": 1664,
      "width": 26,
      "height": 18,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.399,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 132,
      "y": 2098,
      "width": 22,
      "height": 19,
      "kind": "gate",
      "gate": "and",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2114,
      "y": 436,
      "width": 63,
      "height": 75,
      "kind": "gate",
      "gate": "and",
      "score": 0.493,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1989,
      "y": 850,
      "width": 67,
      "height": 70,
      "kind": "gate",
      "gate": "and",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1340,
      "y": 816,
      "width": 67,
      "height": 68,
      "kind": "gate",
      "gate": "or",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3165,
      "y": 136,
      "width": 81,
      "height": 55,
      "kind": "gate",
      "gate": "buffer",
      "code": "3A",
      "score": 0.595,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2005,
      "y": 2117,
      "width": 67,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "19B",
      "score": 0.435,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 835,
      "y": 1003,
      "width": 61,
      "height": 71,
      "kind": "gate",
      "gate": "or",
      "code": "1A",
      "score": 0.395,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2511,
      "y": 1675,
      "width": 62,
      "height": 69,
      "kind": "gate",
      "gate": "and",
      "code": "5A",
      "score": 0.412,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3171,
      "y": 339,
      "width": 70,
      "height": 61,
      "kind": "gate",
      "gate": "buffer",
      "code": "3A",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 829,
      "y": 1265,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "score": 0.462,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1288,
      "y": 267,
      "width": 60,
      "height": 70,
      "kind": "gate",
      "gate": "and",
      "score": 0.486,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1683,
      "y": 1998,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "19B",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 830,
      "y": 919,
      "width": 64,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "1A",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 826,
      "y": 1359,
      "width": 64,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "score": 0.516,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1474,
      "y": 2275,
      "width": 64,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "11A",
      "score": 0.349,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3175,
      "y": 461,
      "width": 61,
      "height": 65,
      "kind": "gate",
      "gate": "buffer",
      "code": "3A",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1829,
      "y": 2295,
      "width": 65,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "1A",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2134,
      "y": 852,
      "width": 46,
      "height": 85,
      "kind": "gate",
      "gate": "nand",
      "code": "7A",
      "score": 0.434,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1700,
      "y": 350,
      "width": 42,
      "height": 89,
      "kind": "gate",
      "gate": "nand",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2007,
      "y": 2209,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "19B",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2518,
      "y": 1284,
      "width": 63,
      "height": 59,
      "kind": "gate",
      "gate": "and",
      "score": 0.498,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1622,
      "y": 2260,
      "width": 40,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2056,
      "y": 180,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "5B",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 676,
      "y": 1915,
      "width": 59,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2238,
      "y": 446,
      "width": 56,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "13D",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 832,
      "y": 1185,
      "width": 61,
      "height": 58,
      "kind": "gate",
      "gate": "or",
      "code": "19B",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2353,
      "y": 104,
      "width": 58,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "score": 0.485,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3082,
      "y": 991,
      "width": 56,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "score": 0.594,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2019,
      "y": 1454,
      "width": 54,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "score": 0.681,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1934,
      "y": 1563,
      "width": 49,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "13D",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1999,
      "y": 589,
      "width": 53,
      "height": 58,
      "kind": "gate",
      "gate": "and",
      "score": 0.405,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 959,
      "y": 654,
      "width": 54,
      "height": 56,
      "kind": "gate",
      "gate": "and",
      "code": "6B",
      "score": 0.5,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1396,
      "y": 593,
      "width": 45,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "7A",
      "score": 0.605,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1396,
      "y": 682,
      "width": 44,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "7A",
      "score": 0.485,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2137,
      "y": 598,
      "width": 43,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "7A",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2885,
      "y": 1470,
      "width": 42,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2052,
      "y": 302,
      "width": 37,
      "height": 73,
      "kind": "gate",
      "gate": "nor",
      "code": "5B",
      "score": 0.405,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 857,
      "y": 1075,
      "width": 43,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "19B",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1608,
      "y": 447,
      "width": 37,
      "height": 70,
      "kind": "gate",
      "gate": "nor",
      "code": "5B",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2515,
      "y": 1463,
      "width": 61,
      "height": 41,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.397,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1689,
      "y": 1340,
      "width": 48,
      "height": 51,
      "kind": "gate",
      "gate": "or",
      "code": "19B",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 513,
      "y": 642,
      "width": 33,
      "height": 74,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 212,
      "y": 334,
      "width": 58,
      "height": 42,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2218,
      "y": 1671,
      "width": 33,
      "height": 71,
      "kind": "gate",
      "gate": "nand",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 396,
      "y": 632,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "13D",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3048,
      "y": 1254,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 322,
      "y": 2058,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "score": 0.566,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2778,
      "y": 1503,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "3D",
      "score": 0.457,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 323,
      "y": 1970,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "score": 0.491,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 322,
      "y": 2149,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2223,
      "y": 1526,
      "width": 30,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "score": 0.5,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 326,
      "y": 1796,
      "width": 33,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "score": 0.542,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 629,
      "y": 843,
      "width": 34,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "score": 0.479,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 838,
      "y": 422,
      "width": 38,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "score": 0.534,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 324,
      "y": 1885,
      "width": 35,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 322,
      "y": 2239,
      "width": 33,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "score": 0.658,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3104,
      "y": 1499,
      "width": 38,
      "height": 47,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "score": 0.626,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 630,
      "y": 756,
      "width": 33,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "score": 0.596,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2175,
      "y": 314,
      "width": 37,
      "height": 47,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "score": 0.619,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2781,
      "y": 1399,
      "width": 27,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "3D",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 958,
      "y": 570,
      "width": 46,
      "height": 35,
      "kind": "gate",
      "gate": "buffer",
      "code": "6B",
      "score": 0.399,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2154,
      "y": 309,
      "width": 24,
      "height": 35,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2518,
      "y": 1610,
      "width": 35,
      "height": 23,
      "kind": "gate",
      "gate": "buffer",
      "code": "5A",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2514,
      "y": 1890,
      "width": 35,
      "height": 23,
      "kind": "gate",
      "gate": "buffer",
      "code": "5D",
      "score": 0.415,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
