{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 6,
    "modified": "2026-11-29T21:25:24Z"
  },
  "sheet": {
    "id": "3A11",
    "title": "FLOPPY DISC CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 127
    },
    "note": "Sheet id 3A11: the card is drawn on sheet 3A11 (book page 127, 1111.B,C) and on sheet 4A11 (book page 128, 1111.D,E). Card 1211 also has sheet number 3A11; that does not matter, a card is known by its card number and the file is named after it (owner rule 2026-11-29). Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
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
      "file": "1111-floppy-disc-control-files/sources/3A11-p127.png",
      "title": "3A11, 4A11 FLOPPY DISC CONTROL (book page 127)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 127,
        "dpi": 300
      }
    },
    {
      "file": "1111-floppy-disc-control-files/sources/3A11-p128.png",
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
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 426,
      "y": 681,
      "width": 88,
      "height": 523,
      "kind": "chip",
      "code": "8A",
      "type": "8160",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1993,
      "y": 662,
      "width": 90,
      "height": 496,
      "kind": "chip",
      "code": "2C",
      "type": "74157",
      "score": 0.878,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2742,
      "y": 35,
      "width": 88,
      "height": 413,
      "kind": "chip",
      "code": "16B",
      "type": "74157",
      "score": 0.916,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 518,
      "y": 30,
      "width": 88,
      "height": 393,
      "kind": "chip",
      "code": "6A",
      "score": 0.901,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 798,
      "y": 1536,
      "width": 87,
      "height": 323,
      "kind": "chip",
      "code": "4B",
      "type": "74164",
      "score": 0.641,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2534,
      "y": 898,
      "width": 89,
      "height": 288,
      "kind": "chip",
      "code": "6B",
      "type": "7474",
      "score": 0.351,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2995,
      "y": 1224,
      "width": 87,
      "height": 276,
      "kind": "chip",
      "code": "18B",
      "type": "74221",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1149,
      "y": 43,
      "width": 90,
      "height": 248,
      "kind": "chip",
      "code": "2E",
      "score": 0.357,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 799,
      "y": 1870,
      "width": 86,
      "height": 257,
      "kind": "chip",
      "code": "4C",
      "type": "7474",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1615,
      "y": 2073,
      "width": 86,
      "height": 248,
      "kind": "chip",
      "code": "18E",
      "type": "7474",
      "score": 0.457,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1912,
      "y": 1638,
      "width": 85,
      "height": 249,
      "kind": "chip",
      "code": "12E",
      "type": "7413",
      "score": 0.51,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1482,
      "y": 994,
      "width": 64,
      "height": 328,
      "kind": "chip",
      "code": "4A",
      "type": "7411",
      "score": 0.647,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 527,
      "y": 1471,
      "width": 88,
      "height": 238,
      "kind": "chip",
      "code": "14C",
      "type": "74221",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1327,
      "y": 57,
      "width": 87,
      "height": 211,
      "kind": "chip",
      "code": "2D",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1002,
      "y": 1044,
      "width": 65,
      "height": 213,
      "kind": "chip",
      "code": "4B",
      "score": 0.623,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2745,
      "y": 66,
      "width": 90,
      "height": 479,
      "kind": "chip",
      "code": "16B",
      "type": "74157",
      "score": 0.9,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 465,
      "y": 676,
      "width": 96,
      "height": 428,
      "kind": "chip",
      "code": "8A",
      "score": 0.384,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2004,
      "y": 712,
      "width": 92,
      "height": 436,
      "kind": "chip",
      "code": "2C",
      "score": 0.725,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 562,
      "y": 73,
      "width": 88,
      "height": 403,
      "kind": "chip",
      "code": "6A",
      "score": 0.867,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 825,
      "y": 1557,
      "width": 89,
      "height": 329,
      "kind": "chip",
      "code": "14B",
      "score": 0.547,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1356,
      "y": 69,
      "width": 100,
      "height": 274,
      "kind": "chip",
      "code": "2D",
      "score": 0.457,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1618,
      "y": 2052,
      "width": 87,
      "height": 308,
      "kind": "chip",
      "code": "18E",
      "type": "7474",
      "score": 0.577,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 563,
      "y": 1470,
      "width": 86,
      "height": 287,
      "kind": "chip",
      "code": "4C",
      "type": "7414",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1501,
      "y": 1023,
      "width": 66,
      "height": 340,
      "kind": "chip",
      "code": "4A",
      "score": 0.6,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1184,
      "y": 120,
      "width": 84,
      "height": 251,
      "kind": "chip",
      "code": "2E",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1915,
      "y": 1674,
      "width": 86,
      "height": 233,
      "kind": "chip",
      "code": "12E",
      "type": "7474",
      "score": 0.462,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1027,
      "y": 1056,
      "width": 71,
      "height": 253,
      "kind": "chip",
      "code": "4B",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
