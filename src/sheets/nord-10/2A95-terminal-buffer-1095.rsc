{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2026-11-29T19:19:21Z"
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
      "file": "2A95-terminal-buffer-1095-files/sources/2A95-p108.png",
      "title": "2A95 TERMINAL BUFFER (book page 108)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 108,
        "dpi": 300
      }
    },
    {
      "file": "2A95-terminal-buffer-1095-files/sources/2A95-p109.png",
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
  }
}
