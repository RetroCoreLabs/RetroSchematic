{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-01T21:23:48Z"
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
  "parts": [
    {
      "ref": "8A",
      "type": "8160",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "74157",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "74157",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7442",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "74164",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "7474",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "74221",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "2E",
      "type": "74393",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "7474",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "18E",
      "type": "7474",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "12E",
      "type": "7474",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "8097",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "74221",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "74393",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "8097",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "74221",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "7454",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages; the chip type is the one the check comment names.",
      "page": "1"
    }
  ],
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
  "pages": [
    {
      "id": "1",
      "title": "FLOPPY DISC CONTROL",
      "source": 1,
      "sheetNumber": "3A11"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 425,
      "y": 574,
      "width": 94,
      "height": 551,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.45
    },
    {
      "source": 2,
      "x": 470,
      "y": 617,
      "width": 93,
      "height": 538,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.384
    },
    {
      "source": 1,
      "x": 1990,
      "y": 716,
      "width": 94,
      "height": 367,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.878
    },
    {
      "source": 2,
      "x": 2003,
      "y": 765,
      "width": 92,
      "height": 360,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.725
    },
    {
      "source": 1,
      "x": 2740,
      "y": 47,
      "width": 94,
      "height": 365,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.916
    },
    {
      "source": 2,
      "x": 2744,
      "y": 116,
      "width": 91,
      "height": 356,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.9
    },
    {
      "source": 1,
      "x": 512,
      "y": 63,
      "width": 94,
      "height": 334,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.901
    },
    {
      "source": 2,
      "x": 562,
      "y": 115,
      "width": 92,
      "height": 327,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.867
    },
    {
      "source": 1,
      "x": 791,
      "y": 1565,
      "width": 95,
      "height": 273,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.641
    },
    {
      "source": 2,
      "x": 822,
      "y": 1591,
      "width": 92,
      "height": 265,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.547
    },
    {
      "source": 1,
      "x": 2532,
      "y": 925,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.351
    },
    {
      "source": 1,
      "x": 2106,
      "y": 353,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 2121,
      "y": 410,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 2533,
      "y": 972,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2987,
      "y": 1254,
      "width": 94,
      "height": 180,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0.313
    },
    {
      "source": 1,
      "x": 2569,
      "y": 1671,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 2973,
      "y": 1297,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 2559,
      "y": 1709,
      "width": 92,
      "height": 177,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1144,
      "y": 32,
      "width": 94,
      "height": 271,
      "kind": "chip",
      "ref": "2E",
      "by": "tool",
      "score": 0.357
    },
    {
      "source": 2,
      "x": 1179,
      "y": 85,
      "width": 93,
      "height": 268,
      "kind": "chip",
      "ref": "2E",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 795,
      "y": 1895,
      "width": 93,
      "height": 186,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 1,
      "x": 1776,
      "y": 263,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 1798,
      "y": 320,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 823,
      "y": 1912,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1611,
      "y": 2101,
      "width": 92,
      "height": 184,
      "kind": "chip",
      "ref": "18E",
      "by": "tool",
      "score": 0.457
    },
    {
      "source": 2,
      "x": 1617,
      "y": 2115,
      "width": 91,
      "height": 176,
      "kind": "chip",
      "ref": "18E",
      "by": "tool",
      "score": 0.577
    },
    {
      "source": 1,
      "x": 2931,
      "y": 1637,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "18E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 2913,
      "y": 1679,
      "width": 93,
      "height": 176,
      "kind": "chip",
      "ref": "18E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1906,
      "y": 1660,
      "width": 93,
      "height": 187,
      "kind": "chip",
      "ref": "12E",
      "by": "tool",
      "score": 0.51
    },
    {
      "source": 2,
      "x": 1912,
      "y": 1693,
      "width": 90,
      "height": 179,
      "kind": "chip",
      "ref": "12E",
      "by": "tool",
      "score": 0.462
    },
    {
      "source": 1,
      "x": 1426,
      "y": 1740,
      "width": 92,
      "height": 184,
      "kind": "chip",
      "ref": "12E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 1441,
      "y": 1766,
      "width": 90,
      "height": 179,
      "kind": "chip",
      "ref": "12E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1481,
      "y": 993,
      "width": 64,
      "height": 365,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.647
    },
    {
      "source": 2,
      "x": 1501,
      "y": 1033,
      "width": 63,
      "height": 357,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.6
    },
    {
      "source": 1,
      "x": 520,
      "y": 1478,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 2,
      "x": 558,
      "y": 1504,
      "width": 92,
      "height": 178,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.315
    },
    {
      "source": 1,
      "x": 617,
      "y": 2109,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 645,
      "y": 2115,
      "width": 91,
      "height": 178,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1324,
      "y": 50,
      "width": 94,
      "height": 252,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0.546
    },
    {
      "source": 2,
      "x": 1356,
      "y": 102,
      "width": 94,
      "height": 251,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0.457
    },
    {
      "source": 1,
      "x": 1001,
      "y": 997,
      "width": 63,
      "height": 364,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.623
    },
    {
      "source": 2,
      "x": 1030,
      "y": 1034,
      "width": 62,
      "height": 356,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.536
    },
    {
      "source": 1,
      "x": 3166,
      "y": 1458,
      "width": 94,
      "height": 182,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 2,
      "x": 3147,
      "y": 1502,
      "width": 91,
      "height": 179,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 217,
      "y": 1540,
      "width": 63,
      "height": 210,
      "kind": "gate",
      "ref": "12B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.44
    },
    {
      "source": 2,
      "x": 260,
      "y": 1563,
      "width": 62,
      "height": 209,
      "kind": "gate",
      "ref": "12B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.311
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
        "catalogueFile": "322368/322368-Component Side - PCB Version B.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-2.jpg",
        "catalogueFile": "322368/322368-Solder Side - PCB Version B.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-3.jpg",
        "catalogueFile": "322368/322368-Component Side - PCB Version C.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-4.jpg",
        "catalogueFile": "322368/322368-Solder Side - PCB Version C.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-5.jpg",
        "catalogueFile": "322368/322368-Component Side - PCB Version D old.jpg",
        "side": "component",
        "version": "D",
        "variant": "old",
        "caption": "Component side, PCB version D, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-6.jpg",
        "catalogueFile": "322368/322368-Solder Side - PCB Version D old.jpg",
        "side": "solder",
        "version": "D",
        "variant": "old",
        "caption": "Solder side, PCB version D, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-7.jpg",
        "catalogueFile": "322368/322368-Component Side - PCB Version D new.jpg",
        "side": "component",
        "version": "D",
        "variant": "new",
        "caption": "Component side, PCB version D, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-8.jpg",
        "catalogueFile": "322368/322368-Solder Side - PCB Version D new.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new",
        "caption": "Solder side, PCB version D, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-9.jpg",
        "catalogueFile": "322368/322368-Component Side - PCB Version E old.jpg",
        "side": "component",
        "version": "E",
        "variant": "old",
        "caption": "Component side, PCB version E, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-10.jpg",
        "catalogueFile": "322368/322368-Solder Side - PCB Version E old.jpg",
        "side": "solder",
        "version": "E",
        "variant": "old",
        "caption": "Solder side, PCB version E, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-11.jpg",
        "catalogueFile": "322368/322368-Component Side - PCB Version E new.jpg",
        "side": "component",
        "version": "E",
        "variant": "new",
        "caption": "Component side, PCB version E, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322368-12.jpg",
        "catalogueFile": "322368/322368-Solder Side - PCB Version E new.jpg",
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
      "x": 425,
      "y": 574,
      "width": 94,
      "height": 551,
      "kind": "chip",
      "code": "8A",
      "type": "8160",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "comparator; DM 8160 is written in the box",
      "found": {
        "x": 426,
        "y": 681,
        "width": 88,
        "height": 523
      }
    },
    {
      "source": 1,
      "x": 1990,
      "y": 716,
      "width": 94,
      "height": 367,
      "kind": "chip",
      "code": "2C",
      "type": "74157",
      "score": 0.878,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "selector; the type is written in the box",
      "found": {
        "x": 1993,
        "y": 662,
        "width": 90,
        "height": 496
      }
    },
    {
      "source": 1,
      "x": 2740,
      "y": 47,
      "width": 94,
      "height": 365,
      "kind": "chip",
      "code": "16B",
      "type": "74157",
      "score": 0.916,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "selector; the type is written in the box",
      "found": {
        "x": 2742,
        "y": 35,
        "width": 88,
        "height": 413
      }
    },
    {
      "source": 1,
      "x": 512,
      "y": 63,
      "width": 94,
      "height": 334,
      "kind": "chip",
      "code": "6A",
      "type": "7442",
      "readBy": "a person, 2026-12-24",
      "score": 0.901,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "decoder; the type is written in the box",
      "found": {
        "x": 518,
        "y": 30,
        "width": 88,
        "height": 393
      }
    },
    {
      "source": 1,
      "x": 791,
      "y": 1565,
      "width": 95,
      "height": 273,
      "kind": "chip",
      "code": "14B",
      "type": "74164",
      "readBy": "a person, 2026-12-24",
      "score": 0.641,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "shift register; the type is written in the box",
      "found": {
        "x": 798,
        "y": 1536,
        "width": 87,
        "height": 323
      }
    },
    {
      "source": 1,
      "x": 2532,
      "y": 925,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "6B",
      "type": "7474",
      "score": 0.351,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "flip-flop half TEST; the type is written in the box",
      "found": {
        "x": 2534,
        "y": 898,
        "width": 89,
        "height": 288
      }
    },
    {
      "source": 1,
      "x": 2987,
      "y": 1254,
      "width": 94,
      "height": 180,
      "kind": "chip",
      "code": "18B",
      "type": "74221",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one-shot half, 3-5 us; 221 is written in the box",
      "found": {
        "x": 2995,
        "y": 1224,
        "width": 87,
        "height": 276
      }
    },
    {
      "source": 1,
      "x": 1144,
      "y": 32,
      "width": 94,
      "height": 271,
      "kind": "chip",
      "code": "2E",
      "type": "74393",
      "readBy": "a person, 2026-12-24",
      "score": 0.357,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "dual counter, both halves drawn as one box; the type is written in the box",
      "found": {
        "x": 1149,
        "y": 43,
        "width": 90,
        "height": 248
      }
    },
    {
      "source": 1,
      "x": 795,
      "y": 1895,
      "width": 93,
      "height": 186,
      "kind": "chip",
      "code": "4C",
      "type": "7474",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "flip-flop half AUTO LOAD; the type is written in the box",
      "found": {
        "x": 799,
        "y": 1870,
        "width": 86,
        "height": 257
      }
    },
    {
      "source": 1,
      "x": 1611,
      "y": 2101,
      "width": 92,
      "height": 184,
      "kind": "chip",
      "code": "18E",
      "type": "7474",
      "score": 0.457,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "flip-flop half; the type is written in the box",
      "found": {
        "x": 1615,
        "y": 2073,
        "width": 86,
        "height": 248
      }
    },
    {
      "source": 1,
      "x": 1906,
      "y": 1660,
      "width": 93,
      "height": 187,
      "kind": "chip",
      "code": "12E",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.51,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "flip-flop half; the type is written in the box",
      "found": {
        "x": 1912,
        "y": 1638,
        "width": 85,
        "height": 249
      }
    },
    {
      "source": 1,
      "x": 1481,
      "y": 993,
      "width": 64,
      "height": 365,
      "kind": "chip",
      "code": "4A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.647,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver; the type is written in the box",
      "found": {
        "x": 1482,
        "y": 994,
        "width": 64,
        "height": 328
      }
    },
    {
      "source": 1,
      "x": 520,
      "y": 1478,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "code": "14C",
      "type": "74221",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one-shot half, 0.7-1.3 us; 221 is written in the box",
      "found": {
        "x": 527,
        "y": 1471,
        "width": 88,
        "height": 238
      }
    },
    {
      "source": 1,
      "x": 1324,
      "y": 50,
      "width": 94,
      "height": 252,
      "kind": "chip",
      "code": "2D",
      "type": "74393",
      "readBy": "a person, 2026-12-24",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "dual counter, both halves drawn as one box; the type is written in the box",
      "found": {
        "x": 1327,
        "y": 57,
        "width": 87,
        "height": 211
      }
    },
    {
      "source": 1,
      "x": 1001,
      "y": 997,
      "width": 63,
      "height": 364,
      "kind": "chip",
      "code": "4B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.623,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver; the type is written in the box",
      "found": {
        "x": 1002,
        "y": 1044,
        "width": 65,
        "height": 213
      }
    },
    {
      "source": 2,
      "x": 2744,
      "y": 116,
      "width": 91,
      "height": 356,
      "kind": "chip",
      "code": "16B",
      "type": "74157",
      "score": 0.9,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "selector; the type is written in the box",
      "found": {
        "x": 2745,
        "y": 66,
        "width": 90,
        "height": 479
      }
    },
    {
      "source": 2,
      "x": 470,
      "y": 617,
      "width": 93,
      "height": 538,
      "kind": "chip",
      "code": "8A",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0.384,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "comparator; DM 8160 is written in the box",
      "found": {
        "x": 465,
        "y": 676,
        "width": 96,
        "height": 428
      }
    },
    {
      "source": 2,
      "x": 2003,
      "y": 765,
      "width": 92,
      "height": 360,
      "kind": "chip",
      "code": "2C",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.725,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "selector; the type is written in the box",
      "found": {
        "x": 2004,
        "y": 712,
        "width": 92,
        "height": 436
      }
    },
    {
      "source": 2,
      "x": 562,
      "y": 115,
      "width": 92,
      "height": 327,
      "kind": "chip",
      "code": "6A",
      "type": "7442",
      "readBy": "a person, 2026-12-24",
      "score": 0.867,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "decoder; the type is written in the box",
      "found": {
        "x": 562,
        "y": 73,
        "width": 88,
        "height": 403
      }
    },
    {
      "source": 2,
      "x": 822,
      "y": 1591,
      "width": 92,
      "height": 265,
      "kind": "chip",
      "code": "14B",
      "type": "74164",
      "readBy": "a person, 2026-12-24",
      "score": 0.547,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "shift register; the type is written in the box",
      "found": {
        "x": 825,
        "y": 1557,
        "width": 89,
        "height": 329
      }
    },
    {
      "source": 2,
      "x": 1356,
      "y": 102,
      "width": 94,
      "height": 251,
      "kind": "chip",
      "code": "2D",
      "type": "74393",
      "readBy": "a person, 2026-12-24",
      "score": 0.457,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "dual counter, both halves drawn as one box; the type is written in the box",
      "found": {
        "x": 1356,
        "y": 69,
        "width": 100,
        "height": 274
      }
    },
    {
      "source": 2,
      "x": 1617,
      "y": 2115,
      "width": 91,
      "height": 176,
      "kind": "chip",
      "code": "18E",
      "type": "7474",
      "score": 0.577,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "flip-flop half; the type is written in the box",
      "found": {
        "x": 1618,
        "y": 2052,
        "width": 87,
        "height": 308
      }
    },
    {
      "source": 2,
      "x": 558,
      "y": 1504,
      "width": 92,
      "height": 178,
      "kind": "chip",
      "code": "14C",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one-shot half, 0.7-1.3 us; 221 is written in the box",
      "found": {
        "x": 563,
        "y": 1470,
        "width": 86,
        "height": 287
      }
    },
    {
      "source": 2,
      "x": 1501,
      "y": 1033,
      "width": 63,
      "height": 357,
      "kind": "chip",
      "code": "4A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.6,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver; the type is written in the box",
      "found": {
        "x": 1501,
        "y": 1023,
        "width": 66,
        "height": 340
      }
    },
    {
      "source": 2,
      "x": 1179,
      "y": 85,
      "width": 93,
      "height": 268,
      "kind": "chip",
      "code": "2E",
      "type": "74393",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "dual counter, both halves drawn as one box; the type is written in the box",
      "found": {
        "x": 1184,
        "y": 120,
        "width": 84,
        "height": 251
      }
    },
    {
      "source": 2,
      "x": 1912,
      "y": 1693,
      "width": 90,
      "height": 179,
      "kind": "chip",
      "code": "12E",
      "type": "7474",
      "score": 0.462,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "flip-flop half; the type is written in the box",
      "found": {
        "x": 1915,
        "y": 1674,
        "width": 86,
        "height": 233
      }
    },
    {
      "source": 2,
      "x": 1030,
      "y": 1034,
      "width": 62,
      "height": 356,
      "kind": "chip",
      "code": "4B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver; the type is written in the box",
      "found": {
        "x": 1027,
        "y": 1056,
        "width": 71,
        "height": 253
      }
    },
    {
      "source": 1,
      "x": 1325,
      "y": 59,
      "width": 98,
      "height": 222,
      "kind": "gate",
      "gate": "other",
      "code": "2D",
      "type": "74393",
      "readBy": "carried from chip box 14 at 2D, settled by a person",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "counter 2D found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 217,
      "y": 1540,
      "width": 63,
      "height": 210,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "12B",
      "readBy": "a person, 2026-12-24",
      "score": 0.44,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate, four AND pairs; 7454 is written under the symbol; the catalogue has no 7454 file, type left empty",
      "found": {
        "x": 214,
        "y": 1557,
        "width": 72,
        "height": 193
      }
    },
    {
      "source": 1,
      "x": 3227,
      "y": 1117,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "10C",
      "readBy": "a person, 2026-12-24",
      "score": 0.345,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 3228,
        "y": 1117,
        "width": 67,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 991,
      "y": 27,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "readBy": "a person, 2026-12-24",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 989,
        "y": 27,
        "width": 66,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1545,
      "y": 1500,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "8E",
      "readBy": "a person, 2026-12-24",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1547,
        "y": 1497,
        "width": 60,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 1843,
      "y": 1277,
      "width": 61,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "8E",
      "readBy": "a person, 2026-12-24",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1848,
        "y": 1272,
        "width": 59,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 2561,
      "y": 412,
      "width": 61,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "10C",
      "readBy": "a person, 2026-12-24",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2561,
        "y": 413,
        "width": 65,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2269,
      "y": 1916,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "10E",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2268,
        "y": 1918,
        "width": 67,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 581,
      "y": 1765,
      "width": 33,
      "height": 82,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "readBy": "a person, 2026-12-24",
      "score": 0.378,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate with strobe; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 562,
        "y": 1761,
        "width": 47,
        "height": 90
      }
    },
    {
      "source": 1,
      "x": 1965,
      "y": 1439,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "2B",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1966,
        "y": 1437,
        "width": 63,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2253,
      "y": 34,
      "width": 61,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "2B",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2255,
        "y": 32,
        "width": 62,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1665,
      "y": 1618,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "16D",
      "readBy": "a person, 2026-12-24",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1667,
        "y": 1619,
        "width": 61,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1037,
      "y": 2075,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.551,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1041,
        "y": 2074,
        "width": 59,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2925,
      "y": 605,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2919,
        "y": 605,
        "width": 62,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1392,
      "y": 1489,
      "width": 64,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "10E",
      "readBy": "a person, 2026-12-24",
      "score": 0.492,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1395,
        "y": 1490,
        "width": 62,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2181,
      "y": 2189,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "readBy": "a person, 2026-12-24",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2184,
        "y": 2188,
        "width": 59,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2922,
      "y": 499,
      "width": 57,
      "height": 78,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "readBy": "a person, 2026-12-24",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2917,
        "y": 504,
        "width": 58,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2920,
      "y": 64,
      "width": 47,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0.401,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2915,
        "y": 54,
        "width": 62,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1603,
      "y": 1799,
      "width": 65,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "10E",
      "readBy": "a person, 2026-12-24",
      "score": 0.4,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1607,
        "y": 1799,
        "width": 62,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2294,
      "y": 1200,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "8E",
      "readBy": "a person, 2026-12-24",
      "score": 0.516,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2295,
        "y": 1202,
        "width": 61,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1037,
      "y": 1909,
      "width": 61,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.437,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1041,
        "y": 1908,
        "width": 57,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1954,
      "y": 189,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1938,
        "y": 174,
        "width": 49,
        "height": 79
      }
    },
    {
      "source": 1,
      "x": 2862,
      "y": 1863,
      "width": 64,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0.507,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2863,
        "y": 1868,
        "width": 63,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2421,
      "y": 2202,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "16D",
      "readBy": "a person, 2026-12-24",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2427,
        "y": 2203,
        "width": 54,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2922,
      "y": 244,
      "width": 47,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2919,
        "y": 244,
        "width": 55,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1206,
      "y": 404,
      "width": 64,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "10C",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1213,
        "y": 403,
        "width": 58,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2286,
      "y": 339,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "readBy": "a person, 2026-12-24",
      "score": 0.496,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2290,
        "y": 337,
        "width": 56,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2141,
      "y": 1094,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "2B",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2144,
        "y": 1097,
        "width": 59,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2113,
      "y": 1454,
      "width": 64,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "12C",
      "readBy": "a person, 2026-12-24",
      "score": 0.515,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2116,
        "y": 1457,
        "width": 61,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1357,
      "y": 523,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "readBy": "a person, 2026-12-24",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1337,
        "y": 512,
        "width": 51,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1007,
      "y": 1056,
      "width": 58,
      "height": 60,
      "kind": "gate",
      "gate": "buffer",
      "code": "4B",
      "type": "8097",
      "readBy": "carried from chip box 15 at 4B, settled by a person",
      "score": 0.357,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of bus driver 4B"
    },
    {
      "source": 1,
      "x": 217,
      "y": 1825,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "12C",
      "readBy": "a person, 2026-12-24",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 217,
        "y": 1830,
        "width": 60,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1188,
      "y": 2197,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0.6,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1194,
        "y": 2199,
        "width": 56,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2173,
      "y": 1275,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8D",
      "readBy": "a person, 2026-12-24",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2147,
        "y": 1254,
        "width": 47,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 2922,
      "y": 334,
      "width": 45,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "score": 0.404,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2920,
        "y": 334,
        "width": 52,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 218,
      "y": 1437,
      "width": 61,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "12C",
      "readBy": "a person, 2026-12-24",
      "score": 0.551,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 219,
        "y": 1440,
        "width": 56,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 896,
      "y": 938,
      "width": 45,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 897,
        "y": 940,
        "width": 44,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 2295,
      "y": 1290,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "10E",
      "readBy": "a person, 2026-12-24",
      "score": 0.375,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2299,
        "y": 1293,
        "width": 55,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1809,
      "y": 840,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "6D",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1815,
        "y": 844,
        "width": 54,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2107,
      "y": 206,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2102,
        "y": 212,
        "width": 48,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2597,
      "y": 1522,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "8E",
      "readBy": "a person, 2026-12-24",
      "score": 0.584,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2603,
        "y": 1525,
        "width": 55,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2923,
      "y": 424,
      "width": 41,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "score": 0.397,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2921,
        "y": 422,
        "width": 50,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2627,
      "y": 1437,
      "width": 41,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "6E",
      "score": 0.659,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate, pointed with a double line; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2624,
        "y": 1430,
        "width": 43,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 222,
      "y": 2053,
      "width": 40,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 220,
        "y": 2059,
        "width": 51,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2017,
      "y": 566,
      "width": 64,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0.488,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2023,
        "y": 570,
        "width": 54,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2589,
      "y": 139,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "4D",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2572,
        "y": 132,
        "width": 45,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2920,
      "y": 154,
      "width": 44,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2922,
        "y": 151,
        "width": 48,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 897,
      "y": 1357,
      "width": 48,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 891,
        "y": 1350,
        "width": 46,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 3227,
      "y": 995,
      "width": 66,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 3248,
        "y": 998,
        "width": 52,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 579,
      "y": 1197,
      "width": 34,
      "height": 100,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "10A",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate with strobe; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 572,
        "y": 1225,
        "width": 44,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1189,
      "y": 2060,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1174,
        "y": 2052,
        "width": 41,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1336,
      "y": 1952,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0.592,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1340,
        "y": 1960,
        "width": 54,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 3316,
      "y": 1384,
      "width": 65,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.486,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 3319,
        "y": 1397,
        "width": 55,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 3201,
      "y": 821,
      "width": 34,
      "height": 81,
      "kind": "gate",
      "gate": "not",
      "code": "18D",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 9 and a piece of inverter 18D; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 2146,
      "y": 1795,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "16D",
      "readBy": "a person, 2026-12-24",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2154,
        "y": 1798,
        "width": 50,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1450,
      "y": 662,
      "width": 37,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "6E",
      "score": 0.688,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate, pointed with a double line; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1445,
        "y": 658,
        "width": 42,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1356,
      "y": 390,
      "width": 41,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "6E",
      "score": 0.74,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate, pointed with a double line; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1354,
        "y": 387,
        "width": 41,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2591,
      "y": 591,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0.369,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2582,
        "y": 571,
        "width": 41,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 222,
      "y": 2145,
      "width": 44,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 224,
        "y": 2145,
        "width": 51,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 3108,
      "y": 829,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0.51,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 3108,
        "y": 829,
        "width": 37,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1236,
      "y": 512,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "readBy": "a person, 2026-12-24",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1236,
        "y": 521,
        "width": 44,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2925,
      "y": 695,
      "width": 58,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "readBy": "a person, 2026-12-24",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2924,
        "y": 701,
        "width": 51,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 826,
      "y": 2212,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 821,
        "y": 2198,
        "width": 44,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2330,
      "y": 2261,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "14D",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2323,
        "y": 2244,
        "width": 39,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2542,
      "y": 2064,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "16E",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2545,
        "y": 2065,
        "width": 36,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 333,
      "y": 516,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "score": 0.515,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 333,
        "y": 522,
        "width": 42,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 3105,
      "y": 1010,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 3107,
        "y": 1016,
        "width": 39,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 210,
      "y": 516,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "score": 0.514,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 212,
        "y": 522,
        "width": 42,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2373,
      "y": 123,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "8D",
      "score": 0.457,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2375,
        "y": 128,
        "width": 39,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2741,
      "y": 772,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0.488,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2744,
        "y": 775,
        "width": 37,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1791,
      "y": 2206,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "14D",
      "readBy": "a person, 2026-12-24",
      "score": 0.455,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1791,
        "y": 2211,
        "width": 37,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2800,
      "y": 513,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "score": 0.417,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2801,
        "y": 515,
        "width": 36,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2800,
      "y": 604,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2803,
        "y": 608,
        "width": 37,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 223,
      "y": 2235,
      "width": 37,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 216,
        "y": 2238,
        "width": 46,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 2712,
      "y": 925,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "18D",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2717,
        "y": 926,
        "width": 35,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2148,
      "y": 1674,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "14D",
      "readBy": "a person, 2026-12-24",
      "score": 0.462,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2147,
        "y": 1671,
        "width": 31,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2811,
      "y": 1699,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "16E",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2812,
        "y": 1701,
        "width": 37,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 790,
      "y": 1316,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "score": 0.653,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 793,
        "y": 1318,
        "width": 35,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 368,
      "y": 1627,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "16E",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 372,
        "y": 1632,
        "width": 36,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2587,
      "y": 49,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "4D",
      "score": 0.755,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2589,
        "y": 50,
        "width": 33,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2721,
      "y": 1789,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "18D",
      "score": 0.55,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2725,
        "y": 1791,
        "width": 34,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1277,
      "y": 1803,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "8D",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1277,
        "y": 1804,
        "width": 35,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 3227,
      "y": 828,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "18D",
      "score": 0.527,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 3229,
        "y": 836,
        "width": 40,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 3106,
      "y": 923,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0.541,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 3110,
        "y": 923,
        "width": 34,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1655,
      "y": 328,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "score": 0.44,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1657,
        "y": 329,
        "width": 35,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 700,
      "y": 1479,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "8D",
      "score": 0.515,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 703,
        "y": 1482,
        "width": 38,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2589,
      "y": 498,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "score": 0.547,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2593,
        "y": 503,
        "width": 34,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 358,
      "y": 334,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 361,
        "y": 336,
        "width": 33,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1963,
      "y": 1277,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "16E",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1966,
        "y": 1280,
        "width": 33,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2267,
      "y": 1673,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "18D",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2269,
        "y": 1677,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 390,
      "y": 64,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "score": 0.591,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 392,
        "y": 69,
        "width": 35,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1744,
      "y": 116,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "4D",
      "score": 0.7,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1746,
        "y": 119,
        "width": 32,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2057,
      "y": 1857,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2058,
        "y": 1859,
        "width": 32,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1065,
      "y": 1803,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "score": 0.628,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1067,
        "y": 1810,
        "width": 36,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 992,
      "y": 329,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "4D",
      "score": 0.71,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 994,
        "y": 333,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2441,
      "y": 821,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8D",
      "score": 0.592,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2443,
        "y": 827,
        "width": 36,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 3106,
      "y": 1103,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 3109,
        "y": 1106,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 219,
      "y": 1961,
      "width": 43,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.599,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 222,
        "y": 1967,
        "width": 43,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 2299,
      "y": 2021,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "18D",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2303,
        "y": 2026,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 606,
      "y": 819,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "score": 0.475,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 610,
        "y": 822,
        "width": 34,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2588,
      "y": 291,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "16E",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2591,
        "y": 297,
        "width": 37,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2200,
      "y": 823,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "score": 0.553,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2203,
        "y": 830,
        "width": 37,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1788,
      "y": 2085,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "14D",
      "readBy": "a person, 2026-12-24",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1792,
        "y": 2088,
        "width": 30,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2721,
      "y": 765,
      "width": 42,
      "height": 42,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7442",
      "readBy": "carried from chip box 4 at 6A, settled by a person",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 5 and a piece of inverter 16A; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 268,
      "y": 67,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "readBy": "a person, 2026-12-24",
      "score": 0.659,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 272,
        "y": 75,
        "width": 34,
        "height": 46
      }
    },
    {
      "source": 2,
      "x": 1357,
      "y": 120,
      "width": 96,
      "height": 212,
      "kind": "gate",
      "gate": "other",
      "code": "2D",
      "type": "74393",
      "readBy": "carried from chip box 14 at 2D, settled by a person",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "counter 2D found as a gate; the chip has its own box"
    },
    {
      "source": 2,
      "x": 260,
      "y": 1563,
      "width": 62,
      "height": 209,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "12B",
      "readBy": "a person, 2026-12-24",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate, four AND pairs; 7454 is written under the symbol; the catalogue has no 7454 file, type left empty",
      "found": {
        "x": 261,
        "y": 1575,
        "width": 66,
        "height": 190
      }
    },
    {
      "source": 2,
      "x": 261,
      "y": 1461,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "12C",
      "readBy": "a person, 2026-12-24",
      "score": 0.566,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 260,
        "y": 1458,
        "width": 67,
        "height": 72
      }
    },
    {
      "source": 2,
      "x": 2146,
      "y": 1824,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "16D",
      "readBy": "a person, 2026-12-24",
      "score": 0.409,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2144,
        "y": 1823,
        "width": 68,
        "height": 70
      }
    },
    {
      "source": 2,
      "x": 2299,
      "y": 394,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "readBy": "a person, 2026-12-24",
      "score": 0.444,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2297,
        "y": 393,
        "width": 65,
        "height": 73
      }
    },
    {
      "source": 2,
      "x": 1411,
      "y": 1520,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "10E",
      "score": 0.38,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1412,
        "y": 1520,
        "width": 67,
        "height": 68
      }
    },
    {
      "source": 2,
      "x": 2262,
      "y": 1942,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "10E",
      "readBy": "a person, 2026-12-24",
      "score": 0.373,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2264,
        "y": 1940,
        "width": 68,
        "height": 67
      }
    },
    {
      "source": 2,
      "x": 2919,
      "y": 660,
      "width": 52,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0.447,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2907,
        "y": 653,
        "width": 77,
        "height": 59
      }
    },
    {
      "source": 2,
      "x": 2148,
      "y": 1136,
      "width": 61,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "2B",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2148,
        "y": 1136,
        "width": 67,
        "height": 67
      }
    },
    {
      "source": 2,
      "x": 1032,
      "y": 84,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1028,
        "y": 81,
        "width": 67,
        "height": 65
      }
    },
    {
      "source": 2,
      "x": 1238,
      "y": 452,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "10C",
      "readBy": "a person, 2026-12-24",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1241,
        "y": 453,
        "width": 65,
        "height": 66
      }
    },
    {
      "source": 2,
      "x": 2267,
      "y": 99,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "2B",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2269,
        "y": 98,
        "width": 66,
        "height": 64
      }
    },
    {
      "source": 2,
      "x": 1351,
      "y": 1970,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0.539,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1349,
        "y": 1969,
        "width": 64,
        "height": 65
      }
    },
    {
      "source": 2,
      "x": 2619,
      "y": 1477,
      "width": 42,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "6E",
      "score": 0.612,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate, pointed with a double line; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2612,
        "y": 1467,
        "width": 51,
        "height": 78
      }
    },
    {
      "source": 2,
      "x": 1826,
      "y": 885,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "6D",
      "readBy": "a person, 2026-12-24",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1828,
        "y": 885,
        "width": 59,
        "height": 66
      }
    },
    {
      "source": 2,
      "x": 1853,
      "y": 1312,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "8E",
      "readBy": "a person, 2026-12-24",
      "score": 0.446,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1849,
        "y": 1322,
        "width": 68,
        "height": 56
      }
    },
    {
      "source": 2,
      "x": 2589,
      "y": 1563,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "8E",
      "readBy": "a person, 2026-12-24",
      "score": 0.398,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2592,
        "y": 1562,
        "width": 60,
        "height": 63
      }
    },
    {
      "source": 2,
      "x": 2316,
      "y": 2036,
      "width": 44,
      "height": 84,
      "kind": "gate",
      "gate": "nand",
      "code": "8D",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 12 beside inverter 18D, no symbol"
    },
    {
      "source": 2,
      "x": 2117,
      "y": 1491,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "12C",
      "readBy": "a person, 2026-12-24",
      "score": 0.479,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2113,
        "y": 1494,
        "width": 66,
        "height": 55
      }
    },
    {
      "source": 2,
      "x": 2919,
      "y": 572,
      "width": 52,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "readBy": "a person, 2026-12-24",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2909,
        "y": 574,
        "width": 57,
        "height": 62
      }
    },
    {
      "source": 2,
      "x": 1266,
      "y": 558,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "readBy": "a person, 2026-12-24",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1256,
        "y": 528,
        "width": 46,
        "height": 76
      }
    },
    {
      "source": 2,
      "x": 2175,
      "y": 2203,
      "width": 61,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "readBy": "a person, 2026-12-24",
      "score": 0.418,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2176,
        "y": 2204,
        "width": 59,
        "height": 59
      }
    },
    {
      "source": 2,
      "x": 258,
      "y": 1839,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "12C",
      "readBy": "a person, 2026-12-24",
      "score": 0.475,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 260,
        "y": 1837,
        "width": 60,
        "height": 58
      }
    },
    {
      "source": 2,
      "x": 2844,
      "y": 1893,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0.66,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2846,
        "y": 1895,
        "width": 56,
        "height": 62
      }
    },
    {
      "source": 2,
      "x": 615,
      "y": 1778,
      "width": 33,
      "height": 75,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate with strobe; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 593,
        "y": 1791,
        "width": 50,
        "height": 69
      }
    },
    {
      "source": 2,
      "x": 2294,
      "y": 1242,
      "width": 64,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "code": "8E",
      "readBy": "a person, 2026-12-24",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2290,
        "y": 1252,
        "width": 66,
        "height": 52
      }
    },
    {
      "source": 2,
      "x": 1792,
      "y": 2217,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "14D",
      "readBy": "a person, 2026-12-24",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1776,
        "y": 2189,
        "width": 52,
        "height": 66
      }
    },
    {
      "source": 2,
      "x": 2921,
      "y": 306,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "score": 0.44,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2916,
        "y": 301,
        "width": 59,
        "height": 57
      }
    },
    {
      "source": 2,
      "x": 1057,
      "y": 1926,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1058,
        "y": 1928,
        "width": 57,
        "height": 59
      }
    },
    {
      "source": 2,
      "x": 1384,
      "y": 439,
      "width": 38,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "6E",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate, pointed with a double line; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1385,
        "y": 422,
        "width": 42,
        "height": 80
      }
    },
    {
      "source": 2,
      "x": 2032,
      "y": 617,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0.572,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2032,
        "y": 624,
        "width": 60,
        "height": 53
      }
    },
    {
      "source": 2,
      "x": 2921,
      "y": 483,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "readBy": "a person, 2026-12-24",
      "score": 0.38,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2914,
        "y": 479,
        "width": 50,
        "height": 63
      }
    },
    {
      "source": 2,
      "x": 1677,
      "y": 1649,
      "width": 60,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "16D",
      "readBy": "a person, 2026-12-24",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1681,
        "y": 1647,
        "width": 50,
        "height": 63
      }
    },
    {
      "source": 2,
      "x": 2294,
      "y": 1329,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "10E",
      "score": 0.392,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2290,
        "y": 1333,
        "width": 55,
        "height": 57
      }
    },
    {
      "source": 2,
      "x": 1203,
      "y": 2203,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0.502,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1206,
        "y": 2206,
        "width": 57,
        "height": 55
      }
    },
    {
      "source": 2,
      "x": 382,
      "y": 1640,
      "width": 41,
      "height": 76,
      "kind": "gate",
      "gate": "not",
      "code": "16E",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 5 and a piece of inverter 16E; the whole symbol has its own box"
    },
    {
      "source": 2,
      "x": 1204,
      "y": 2073,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1189,
        "y": 2062,
        "width": 42,
        "height": 73
      }
    },
    {
      "source": 2,
      "x": 1976,
      "y": 246,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "readBy": "a person, 2026-12-24",
      "score": 0.441,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1968,
        "y": 255,
        "width": 51,
        "height": 60
      }
    },
    {
      "source": 2,
      "x": 1559,
      "y": 1533,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "8E",
      "readBy": "a person, 2026-12-24",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1563,
        "y": 1534,
        "width": 54,
        "height": 55
      }
    },
    {
      "source": 2,
      "x": 2410,
      "y": 2217,
      "width": 61,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "code": "16D",
      "readBy": "a person, 2026-12-24",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2407,
        "y": 2226,
        "width": 54,
        "height": 55
      }
    },
    {
      "source": 2,
      "x": 2921,
      "y": 218,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "readBy": "a person, 2026-12-24",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2921,
        "y": 216,
        "width": 50,
        "height": 59
      }
    },
    {
      "source": 2,
      "x": 3215,
      "y": 1046,
      "width": 64,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 3233,
        "y": 1048,
        "width": 50,
        "height": 59
      }
    },
    {
      "source": 2,
      "x": 1971,
      "y": 1476,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "2B",
      "score": 0.447,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1972,
        "y": 1478,
        "width": 51,
        "height": 57
      }
    },
    {
      "source": 2,
      "x": 2147,
      "y": 1708,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "14D",
      "readBy": "a person, 2026-12-24",
      "score": 0.435,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2136,
        "y": 1681,
        "width": 44,
        "height": 66
      }
    },
    {
      "source": 2,
      "x": 2921,
      "y": 394,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "readBy": "a person, 2026-12-24",
      "score": 0.43,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2921,
        "y": 389,
        "width": 50,
        "height": 58
      }
    },
    {
      "source": 2,
      "x": 619,
      "y": 1225,
      "width": 32,
      "height": 104,
      "kind": "gate",
      "gate": "nor",
      "code": "10A",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate with strobe; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 614,
        "y": 1251,
        "width": 41,
        "height": 70
      }
    },
    {
      "source": 2,
      "x": 2564,
      "y": 469,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "10C",
      "readBy": "a person, 2026-12-24",
      "score": 0.378,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2563,
        "y": 475,
        "width": 53,
        "height": 54
      }
    },
    {
      "source": 2,
      "x": 2921,
      "y": 131,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0.464,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2920,
        "y": 129,
        "width": 50,
        "height": 57
      }
    },
    {
      "source": 2,
      "x": 1614,
      "y": 1824,
      "width": 64,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "10E",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1633,
        "y": 1829,
        "width": 57,
        "height": 50
      }
    },
    {
      "source": 2,
      "x": 1770,
      "y": 174,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "4D",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1757,
        "y": 170,
        "width": 43,
        "height": 65
      }
    },
    {
      "source": 2,
      "x": 1057,
      "y": 2086,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.462,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1061,
        "y": 2087,
        "width": 51,
        "height": 53
      }
    },
    {
      "source": 2,
      "x": 2176,
      "y": 1313,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "8D",
      "score": 0.387,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2175,
        "y": 1317,
        "width": 46,
        "height": 58
      }
    },
    {
      "source": 2,
      "x": 928,
      "y": 1389,
      "width": 47,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0.3,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 932,
        "y": 1369,
        "width": 45,
        "height": 58
      }
    },
    {
      "source": 2,
      "x": 3095,
      "y": 882,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 3091,
        "y": 887,
        "width": 47,
        "height": 55
      }
    },
    {
      "source": 2,
      "x": 2595,
      "y": 115,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "4D",
      "score": 0.726,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2594,
        "y": 113,
        "width": 38,
        "height": 67
      }
    },
    {
      "source": 2,
      "x": 2709,
      "y": 972,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "18D",
      "score": 0.688,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2710,
        "y": 975,
        "width": 41,
        "height": 62
      }
    },
    {
      "source": 2,
      "x": 1472,
      "y": 706,
      "width": 44,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "6E",
      "score": 0.613,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate, pointed with a double line; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1469,
        "y": 704,
        "width": 42,
        "height": 60
      }
    },
    {
      "source": 2,
      "x": 942,
      "y": 976,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 938,
        "y": 955,
        "width": 40,
        "height": 62
      }
    },
    {
      "source": 2,
      "x": 2472,
      "y": 1316,
      "width": 33,
      "height": 72,
      "kind": "gate",
      "gate": "nand",
      "code": "14E",
      "readBy": "a person, 2026-12-24",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2471,
        "y": 1325,
        "width": 38,
        "height": 65
      }
    },
    {
      "source": 2,
      "x": 2796,
      "y": 1736,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "16E",
      "readBy": "a person, 2026-12-24",
      "score": 0.516,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2796,
        "y": 1736,
        "width": 37,
        "height": 66
      }
    },
    {
      "source": 2,
      "x": 2529,
      "y": 2085,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "16E",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2531,
        "y": 2088,
        "width": 39,
        "height": 61
      }
    },
    {
      "source": 2,
      "x": 2321,
      "y": 2273,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "14D",
      "readBy": "a person, 2026-12-24",
      "score": 0.436,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2320,
        "y": 2274,
        "width": 37,
        "height": 64
      }
    },
    {
      "source": 2,
      "x": 2594,
      "y": 556,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "score": 0.605,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2589,
        "y": 562,
        "width": 49,
        "height": 48
      }
    },
    {
      "source": 2,
      "x": 1972,
      "y": 1313,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "16E",
      "score": 0.545,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1973,
        "y": 1313,
        "width": 35,
        "height": 67
      }
    },
    {
      "source": 2,
      "x": 2263,
      "y": 1708,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "18D",
      "readBy": "a person, 2026-12-24",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2263,
        "y": 1711,
        "width": 38,
        "height": 60
      }
    },
    {
      "source": 2,
      "x": 3213,
      "y": 882,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "18D",
      "score": 0.551,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 3211,
        "y": 889,
        "width": 45,
        "height": 50
      }
    },
    {
      "source": 2,
      "x": 1384,
      "y": 572,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "readBy": "a person, 2026-12-24",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1385,
        "y": 571,
        "width": 33,
        "height": 68
      }
    },
    {
      "source": 2,
      "x": 260,
      "y": 2144,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 257,
        "y": 2152,
        "width": 52,
        "height": 43
      }
    },
    {
      "source": 2,
      "x": 1680,
      "y": 381,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "score": 0.532,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1681,
        "y": 384,
        "width": 41,
        "height": 54
      }
    },
    {
      "source": 2,
      "x": 288,
      "y": 565,
      "width": 43,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "score": 0.381,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 10 beside inverter 8B, no symbol"
    },
    {
      "source": 2,
      "x": 442,
      "y": 114,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 444,
        "y": 117,
        "width": 37,
        "height": 59
      }
    },
    {
      "source": 2,
      "x": 2595,
      "y": 349,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "16E",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2596,
        "y": 352,
        "width": 36,
        "height": 60
      }
    },
    {
      "source": 2,
      "x": 2292,
      "y": 2043,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "18D",
      "readBy": "a person, 2026-12-24",
      "score": 0.604,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2291,
        "y": 2049,
        "width": 44,
        "height": 49
      }
    },
    {
      "source": 2,
      "x": 2798,
      "y": 571,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2799,
        "y": 575,
        "width": 39,
        "height": 55
      }
    },
    {
      "source": 2,
      "x": 1292,
      "y": 1826,
      "width": 33,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "8D",
      "score": 0.47,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1294,
        "y": 1826,
        "width": 33,
        "height": 65
      }
    },
    {
      "source": 2,
      "x": 2738,
      "y": 823,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2740,
        "y": 827,
        "width": 38,
        "height": 56
      }
    },
    {
      "source": 2,
      "x": 850,
      "y": 2215,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0.357,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 844,
        "y": 2198,
        "width": 37,
        "height": 57
      }
    },
    {
      "source": 2,
      "x": 324,
      "y": 115,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "score": 0.498,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 326,
        "y": 116,
        "width": 34,
        "height": 62
      }
    },
    {
      "source": 2,
      "x": 263,
      "y": 559,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "score": 0.584,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 266,
        "y": 559,
        "width": 34,
        "height": 62
      }
    },
    {
      "source": 2,
      "x": 1794,
      "y": 2099,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "14D",
      "readBy": "a person, 2026-12-24",
      "score": 0.669,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1793,
        "y": 2099,
        "width": 34,
        "height": 62
      }
    },
    {
      "source": 2,
      "x": 2385,
      "y": 186,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "8D",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2387,
        "y": 191,
        "width": 38,
        "height": 55
      }
    },
    {
      "source": 2,
      "x": 734,
      "y": 1503,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8D",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 736,
        "y": 1506,
        "width": 36,
        "height": 58
      }
    },
    {
      "source": 2,
      "x": 1030,
      "y": 377,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "4D",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1030,
        "y": 382,
        "width": 37,
        "height": 56
      }
    },
    {
      "source": 2,
      "x": 408,
      "y": 1649,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "16E",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 411,
        "y": 1651,
        "width": 33,
        "height": 62
      }
    },
    {
      "source": 2,
      "x": 409,
      "y": 380,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 411,
        "y": 383,
        "width": 36,
        "height": 56
      }
    },
    {
      "source": 2,
      "x": 2058,
      "y": 1882,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "score": 0.645,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2058,
        "y": 1883,
        "width": 32,
        "height": 63
      }
    },
    {
      "source": 2,
      "x": 2444,
      "y": 870,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "8D",
      "score": 0.578,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2446,
        "y": 876,
        "width": 38,
        "height": 53
      }
    },
    {
      "source": 2,
      "x": 649,
      "y": 855,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "score": 0.575,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 649,
        "y": 862,
        "width": 41,
        "height": 49
      }
    },
    {
      "source": 2,
      "x": 2798,
      "y": 660,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0.488,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2799,
        "y": 665,
        "width": 38,
        "height": 52
      }
    },
    {
      "source": 2,
      "x": 260,
      "y": 2058,
      "width": 48,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 258,
        "y": 2066,
        "width": 49,
        "height": 40
      }
    },
    {
      "source": 2,
      "x": 2707,
      "y": 1822,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "18D",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2709,
        "y": 1827,
        "width": 40,
        "height": 48
      }
    },
    {
      "source": 2,
      "x": 1086,
      "y": 1824,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "score": 0.596,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1088,
        "y": 1828,
        "width": 36,
        "height": 53
      }
    },
    {
      "source": 2,
      "x": 2122,
      "y": 263,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "readBy": "a person, 2026-12-24",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2123,
        "y": 272,
        "width": 37,
        "height": 51
      }
    },
    {
      "source": 2,
      "x": 2208,
      "y": 869,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2210,
        "y": 877,
        "width": 38,
        "height": 49
      }
    },
    {
      "source": 2,
      "x": 826,
      "y": 1343,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "score": 0.63,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 826,
        "y": 1350,
        "width": 38,
        "height": 48
      }
    },
    {
      "source": 2,
      "x": 259,
      "y": 1970,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 261,
        "y": 1976,
        "width": 42,
        "height": 43
      }
    },
    {
      "source": 2,
      "x": 383,
      "y": 558,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 385,
        "y": 564,
        "width": 34,
        "height": 53
      }
    },
    {
      "source": 2,
      "x": 2595,
      "y": 201,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "4D",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2598,
        "y": 206,
        "width": 31,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1776,
      "y": 263,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "code": "4C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "flip-flop half; the type is written in the box"
    },
    {
      "source": 1,
      "x": 2106,
      "y": 353,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "6B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "flip-flop half INT EN; the type is written in the box"
    },
    {
      "source": 1,
      "x": 617,
      "y": 2109,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "code": "14C",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one-shot half, 3-5 us; 221 is written in the box"
    },
    {
      "source": 1,
      "x": 1426,
      "y": 1740,
      "width": 92,
      "height": 184,
      "kind": "chip",
      "code": "12E",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "flip-flop half; the type is written in the box"
    },
    {
      "source": 1,
      "x": 2569,
      "y": 1671,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "code": "18B",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one-shot half, 3-500 ns; 221 is written in the box"
    },
    {
      "source": 1,
      "x": 2931,
      "y": 1637,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "18E",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "flip-flop half BUSY; the type is written in the box"
    },
    {
      "source": 1,
      "x": 3166,
      "y": 1458,
      "width": 94,
      "height": 182,
      "kind": "chip",
      "code": "18A",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one-shot half, 0.7-1.3 us; 221 is written in the box"
    },
    {
      "source": 1,
      "x": 1837,
      "y": 534,
      "width": 34,
      "height": 95,
      "kind": "gate",
      "code": "14E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; no type at the symbol and no parts list on the drawing, type left empty"
    },
    {
      "source": 1,
      "x": 2474,
      "y": 1281,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "code": "14E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; no type at the symbol and no parts list on the drawing, type left empty"
    },
    {
      "source": 1,
      "x": 2449,
      "y": 1974,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "code": "14E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; no type at the symbol and no parts list on the drawing, type left empty"
    },
    {
      "source": 2,
      "x": 1798,
      "y": 320,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "code": "4C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "flip-flop half; the type is written in the box"
    },
    {
      "source": 2,
      "x": 2121,
      "y": 410,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "code": "6B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "flip-flop half INT EN; the type is written in the box"
    },
    {
      "source": 2,
      "x": 2533,
      "y": 972,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "code": "6B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "flip-flop half TEST; the type is written in the box"
    },
    {
      "source": 2,
      "x": 2973,
      "y": 1297,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "code": "18B",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one-shot half, 3-5 us; 221 is written in the box"
    },
    {
      "source": 2,
      "x": 823,
      "y": 1912,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "code": "4C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "flip-flop half AUTO LOAD; the type is written in the box"
    },
    {
      "source": 2,
      "x": 645,
      "y": 2115,
      "width": 91,
      "height": 178,
      "kind": "chip",
      "code": "14C",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one-shot half, 3-5 us; 221 is written in the box"
    },
    {
      "source": 2,
      "x": 1441,
      "y": 1766,
      "width": 90,
      "height": 179,
      "kind": "chip",
      "code": "12E",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "flip-flop half; the type is written in the box"
    },
    {
      "source": 2,
      "x": 2559,
      "y": 1709,
      "width": 92,
      "height": 177,
      "kind": "chip",
      "code": "18B",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one-shot half, 3-500 ns; 221 is written in the box"
    },
    {
      "source": 2,
      "x": 2913,
      "y": 1679,
      "width": 93,
      "height": 176,
      "kind": "chip",
      "code": "18E",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "flip-flop half BUSY; the type is written in the box"
    },
    {
      "source": 2,
      "x": 3147,
      "y": 1502,
      "width": 91,
      "height": 179,
      "kind": "chip",
      "code": "18A",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one-shot half, 0.7-1.3 us; 221 is written in the box"
    },
    {
      "source": 2,
      "x": 3085,
      "y": 973,
      "width": 42,
      "height": 62,
      "kind": "gate",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: not; inverter; no type at the symbol and no parts list on the drawing, type left empty"
    },
    {
      "source": 2,
      "x": 3086,
      "y": 1054,
      "width": 40,
      "height": 70,
      "kind": "gate",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: not; inverter; no type at the symbol and no parts list on the drawing, type left empty"
    },
    {
      "source": 2,
      "x": 3093,
      "y": 1150,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: not; inverter; no type at the symbol and no parts list on the drawing, type left empty"
    },
    {
      "source": 2,
      "x": 2593,
      "y": 648,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND gate; no type at the symbol and no parts list on the drawing, type left empty"
    },
    {
      "source": 2,
      "x": 1856,
      "y": 587,
      "width": 34,
      "height": 91,
      "kind": "gate",
      "code": "14E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; no type at the symbol and no parts list on the drawing, type left empty"
    },
    {
      "source": 2,
      "x": 2440,
      "y": 2000,
      "width": 33,
      "height": 90,
      "kind": "gate",
      "code": "14E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; no type at the symbol and no parts list on the drawing, type left empty"
    },
    {
      "source": 2,
      "x": 3211,
      "y": 1165,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "code": "10C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: or; OR gate; no type at the symbol and no parts list on the drawing, type left empty"
    },
    {
      "source": 2,
      "x": 3302,
      "y": 1429,
      "width": 53,
      "height": 63,
      "kind": "gate",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: and; AND gate; no type at the symbol and no parts list on the drawing, type left empty"
    },
    {
      "source": 2,
      "x": 260,
      "y": 2231,
      "width": 48,
      "height": 59,
      "kind": "gate",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty"
    },
    {
      "source": 2,
      "x": 2921,
      "y": 752,
      "width": 54,
      "height": 58,
      "kind": "gate",
      "code": "14A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; inverting driver, pointed box with a diagonal; no type at the symbol and no parts list on the drawing, type left empty"
    }
  ]
}
