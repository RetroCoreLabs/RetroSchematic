{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-11-29T19:20:27Z"
  },
  "sheet": {
    "id": "4A11",
    "title": "FLOPPY DISC CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 127
    },
    "note": "Sheet id 4A11: the card is drawn on sheet 3A11 (book page 127, 1111.B,C) and on sheet 4A11 (book page 128, 1111.D,E); card 1211 also has sheet number 3A11, so this file takes the newer sheet number. Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1111",
    "partNumber": "322368",
    "title": "Floppy Disc Control",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "The floppy disc controller. Using interrupt level 11. Upto two interface cards can be installed. FLOPPY DISC PIO/DMA",
    "printVersion": "E",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "B",
        "eco": "_"
      },
      {
        "print": "C",
        "eco": "4"
      },
      {
        "print": "D",
        "eco": "1"
      },
      {
        "print": "E",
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
        "text": "First device number (position E4), binary value * 8 (missing entries are illegal) InterfaceDEVNOSW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322368.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322368.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322368.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322368.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322368.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322368.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322368.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322368.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322368.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322368.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322368.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322368.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322368.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "4A11-floppy-disc-control-1111-files/sources/3A11-p127.png",
      "title": "3A11, 4A11 FLOPPY DISC CONTROL (book page 127)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 127,
        "dpi": 300
      }
    },
    {
      "file": "4A11-floppy-disc-control-1111-files/sources/3A11-p128.png",
      "title": "3A11, 4A11 FLOPPY DISC CONTROL (book page 128)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 128,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 127,
        "sheetNumber": "3A11, 4A11",
        "revision": "1111.B,C",
        "title": "FLOPPY DISC CONTROL",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 128,
        "sheetNumber": "3A11, 4A11",
        "revision": "1111.D,E",
        "title": "FLOPPY DISC CONTROL",
        "source": 2,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-1.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-2.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-3.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-4.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-5.jpg",
        "side": "component",
        "version": "D",
        "variant": "old",
        "caption": "Component side, PCB version D, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-6.jpg",
        "side": "solder",
        "version": "D",
        "variant": "old",
        "caption": "Solder side, PCB version D, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-7.jpg",
        "side": "component",
        "version": "D",
        "variant": "new",
        "caption": "Component side, PCB version D, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-8.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new",
        "caption": "Solder side, PCB version D, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-9.jpg",
        "side": "component",
        "version": "E",
        "variant": "old",
        "caption": "Component side, PCB version E, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-10.jpg",
        "side": "solder",
        "version": "E",
        "variant": "old",
        "caption": "Solder side, PCB version E, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-11.jpg",
        "side": "component",
        "version": "E",
        "variant": "new",
        "caption": "Component side, PCB version E, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-12.jpg",
        "side": "solder",
        "version": "E",
        "variant": "new",
        "caption": "Solder side, PCB version E, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368.html",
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
        "text": "Cards with stated device number / ident: Table \"Disc sys 1: H L L = dev.no. 1560, ident 21; Disc sys 2: L H H = 1570, ident 22 (L closed, H open)\". INT11 on pin 31",
        "source": "book p128 (1111.D,E)",
        "confidence": "proven",
        "status": "device and ident proven; level 11 inferred, agrees with Appendix B floppy 1/2"
      },
      {
        "text": "Cards with only interrupt signal names (level inferred from the name): the drawing shows INT11 pin 31; the catalogue says level 11",
        "source": "NORD-10 drawings book",
        "confidence": "inferred",
        "status": "level inferred from the interrupt signal name"
      }
    ]
  }
}
