{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T21:22:25Z"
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
    }
  ]
}
