{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 6,
    "modified": "2027-01-01T21:24:01Z"
  },
  "sheet": {
    "id": "4A32",
    "title": "32K RAM",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 159
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1132",
    "partNumber": "322395",
    "title": "32K RAM",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "32K with dynamic memory (21 bits each, 16 bits NORD-10 word + 5 ECC bits). Using 42 pieces of high speed MOS DRAM chips, 16384 x 1 bit x 42 pieces (total 84 KB). Notice on the \"PCB version D, new, TMS4116\" one of the TMS4116 memory chips has been replaced by a MK4116.",
    "printVersion": "D",
    "ecoVersion": "1",
    "printVersions": [
      {
        "print": "D",
        "eco": "1"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 179
      },
      "layers": 4
    },
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "C2117",
        "description": "DRAM x 42 pieces",
        "url": "http://sintran.com/library/libother/extern/C2117.pdf"
      },
      {
        "name": "HM4716",
        "description": "DRAM x 42 pieces",
        "url": "http://sintran.com/library/libother/extern/HM4716.pdf"
      },
      {
        "name": "MCM4116",
        "description": "DRAM x 42 pieces",
        "url": "http://sintran.com/library/libother/extern/MCM4116.pdf"
      },
      {
        "name": "MK4116",
        "description": "DRAM x 42 pieces",
        "url": "http://sintran.com/library/libother/extern/MK4116.pdf"
      },
      {
        "name": "TMS4116",
        "description": "DRAM x 42 pieces",
        "url": "http://sintran.com/library/libother/extern/TMS4116.pdf"
      },
      {
        "name": "μPD416",
        "description": "DRAM x 42 pieces",
        "url": "http://sintran.com/library/libother/extern/uPD416.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322395.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322395.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322395.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322395.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322395.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322395.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322395.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322395.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322395.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322395.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322395.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322395.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322395.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1132-32k-ram-files/sources/4A32-p159.png",
      "title": "4A32 32K RAM (book page 159)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 159,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 159,
        "sheetNumber": "4A32",
        "revision": "1132.D",
        "title": "32K RAM",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-1.jpg",
        "catalogueFile": "322395/322395-Component Side - PCB Version D old, C2117.jpg",
        "side": "component",
        "version": "D",
        "variant": "old, C2117",
        "caption": "Component side, PCB version D, old, C2117"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-2.jpg",
        "catalogueFile": "322395/322395-Solder Side - PCB Version D old, C2117.jpg",
        "side": "solder",
        "version": "D",
        "variant": "old, C2117",
        "caption": "Solder side, PCB version D, old, C2117"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-3.jpg",
        "catalogueFile": "322395/322395-Component Side - PCB Version D old, MK4116.jpg",
        "side": "component",
        "version": "D",
        "variant": "old, MK4116",
        "caption": "Component side, PCB version D, old, MK4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-4.jpg",
        "catalogueFile": "322395/322395-Solder Side - PCB Version D old, MK4116.jpg",
        "side": "solder",
        "version": "D",
        "variant": "old, MK4116",
        "caption": "Solder side, PCB version D, old, MK4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-5.jpg",
        "catalogueFile": "322395/322395-Component Side - PCB Version D old, μPD416.jpg",
        "side": "component",
        "version": "D",
        "variant": "old, μPD416",
        "caption": "Component side, PCB version D, old, μPD416"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-6.jpg",
        "catalogueFile": "322395/322395-Solder Side - PCB Version D old, μPD416.jpg",
        "side": "solder",
        "version": "D",
        "variant": "old, μPD416",
        "caption": "Solder side, PCB version D, old, μPD416"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-17.jpg",
        "catalogueFile": "322395/322395-Component Side - PCB Version D new, C2117.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, C2117",
        "caption": "Component side, PCB version D, new, C2117"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-18.jpg",
        "catalogueFile": "322395/322395-Solder Side - PCB Version D new, C2117.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, C2117",
        "caption": "Solder side, PCB version D, new, C2117"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-19.jpg",
        "catalogueFile": "322395/322395-Component Side - PCB Version D new, HM4716.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, HM4716",
        "caption": "Component side, PCB version D, new, HM4716"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-20.jpg",
        "catalogueFile": "322395/322395-Solder Side - PCB Version D new, HM4716.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, HM4716",
        "caption": "Solder side, PCB version D, new, HM4716"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-7.jpg",
        "catalogueFile": "322395/322395-Component Side - PCB Version D new, MCM4116.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, MCM4116",
        "caption": "Component side, PCB version D, new, MCM4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-8.jpg",
        "catalogueFile": "322395/322395-Solder Side - PCB Version D new, MCM4116.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, MCM4116",
        "caption": "Solder side, PCB version D, new, MCM4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-9.jpg",
        "catalogueFile": "322395/322395-Component Side - PCB Version D new, MK4116.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, MK4116",
        "caption": "Component side, PCB version D, new, MK4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-10.jpg",
        "catalogueFile": "322395/322395-Solder Side - PCB Version D new, MK4116.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, MK4116",
        "caption": "Solder side, PCB version D, new, MK4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-11.jpg",
        "catalogueFile": "322395/322395-Component Side - PCB Version D new, MK4116 (nd-322395-11).jpg",
        "side": "component",
        "version": "D",
        "variant": "new, MK4116",
        "caption": "Component side, PCB version D, new, MK4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-12.jpg",
        "catalogueFile": "322395/322395-Solder Side - PCB Version D new, MK4116 (nd-322395-12).jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, MK4116",
        "caption": "Solder side, PCB version D, new, MK4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-13.jpg",
        "catalogueFile": "322395/322395-Component Side - PCB Version D new, TMS4116.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, TMS4116",
        "caption": "Component side, PCB version D, new, TMS4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-14.jpg",
        "catalogueFile": "322395/322395-Solder Side - PCB Version D new, TMS4116.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, TMS4116",
        "caption": "Solder side, PCB version D, new, TMS4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-15.jpg",
        "catalogueFile": "322395/322395-Component Side - PCB Version D new, TMS4116 (nd-322395-15).jpg",
        "side": "component",
        "version": "D",
        "variant": "new, TMS4116",
        "caption": "Component side, PCB version D, new, TMS4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-16.jpg",
        "catalogueFile": "322395/322395-Solder Side - PCB Version D new, TMS4116 (nd-322395-16).jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, TMS4116",
        "caption": "Solder side, PCB version D, new, TMS4116"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395.html",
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
        "text": "Device address, IOX registers, interrupt level, ident and DMA: unknown from the sources read.",
        "source": "NORD-10 drawings book research, section 8 'Everything else'",
        "confidence": "unknown"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 1151,
      "y": 496,
      "width": 96,
      "height": 468,
      "kind": "chip",
      "code": "17D",
      "score": 0.847,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1614,
      "y": 1809,
      "width": 88,
      "height": 474,
      "kind": "chip",
      "code": "4A",
      "type": "8835",
      "score": 0.868,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 797,
      "y": 517,
      "width": 92,
      "height": 419,
      "kind": "chip",
      "code": "7B",
      "score": 0.848,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2063,
      "y": 1826,
      "width": 85,
      "height": 448,
      "kind": "chip",
      "code": "3A",
      "type": "8835",
      "score": 0.885,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 290,
      "y": 1794,
      "width": 79,
      "height": 479,
      "kind": "chip",
      "code": "10A",
      "type": "8835",
      "score": 0.885,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1172,
      "y": 1824,
      "width": 84,
      "height": 436,
      "kind": "chip",
      "code": "7A",
      "type": "8835",
      "score": 0.862,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 728,
      "y": 1864,
      "width": 84,
      "height": 404,
      "kind": "chip",
      "code": "9A",
      "type": "8835",
      "score": 0.866,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 802,
      "y": 107,
      "width": 90,
      "height": 375,
      "kind": "chip",
      "code": "6B",
      "score": 0.87,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1160,
      "y": 106,
      "width": 84,
      "height": 385,
      "kind": "chip",
      "code": "16D",
      "type": "8160",
      "score": 0.85,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3112,
      "y": 1159,
      "width": 83,
      "height": 359,
      "kind": "chip",
      "code": "4E",
      "score": 0.859,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1590,
      "y": 1364,
      "width": 80,
      "height": 363,
      "kind": "chip",
      "code": "16E",
      "score": 0.689,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 852,
      "y": 1225,
      "width": 92,
      "height": 274,
      "kind": "chip",
      "code": "4A",
      "score": 0.541,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 852,
      "y": 1397,
      "width": 84,
      "height": 282,
      "kind": "chip",
      "code": "14A",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1115,
      "y": 1141,
      "width": 63,
      "height": 146,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2592,
      "y": 1456,
      "width": 51,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2702,
      "y": 1101,
      "width": 57,
      "height": 76,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2594,
      "y": 1338,
      "width": 47,
      "height": 89,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.439,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2335,
      "y": 1136,
      "width": 45,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "score": 0.497,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2460,
      "y": 2179,
      "width": 52,
      "height": 77,
      "kind": "gate",
      "gate": "not",
      "score": 0.61,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2590,
      "y": 1701,
      "width": 48,
      "height": 82,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2447,
      "y": 2127,
      "width": 61,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "score": 0.453,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1437,
      "y": 1734,
      "width": 58,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2435,
      "y": 2002,
      "width": 68,
      "height": 49,
      "kind": "gate",
      "gate": "buffer",
      "code": "1A",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2847,
      "y": 1139,
      "width": 45,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1414,
      "y": 1651,
      "width": 49,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "score": 0.552,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 980,
      "y": 1705,
      "width": 45,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2091,
      "y": 1430,
      "width": 37,
      "height": 80,
      "kind": "gate",
      "gate": "nor",
      "code": "3E",
      "score": 0.387,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2337,
      "y": 990,
      "width": 34,
      "height": 87,
      "kind": "gate",
      "gate": "nand",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3114,
      "y": 1694,
      "width": 57,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2599,
      "y": 1059,
      "width": 45,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "9E",
      "score": 0.527,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3126,
      "y": 1724,
      "width": 47,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3131,
      "y": 1589,
      "width": 37,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "score": 0.522,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2889,
      "y": 1623,
      "width": 42,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.665,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2957,
      "y": 1496,
      "width": 34,
      "height": 77,
      "kind": "gate",
      "gate": "nor",
      "code": "11D",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2481,
      "y": 1398,
      "width": 41,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "9E",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1976,
      "y": 1208,
      "width": 42,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 388,
      "y": 476,
      "width": 37,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.497,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1586,
      "y": 1179,
      "width": 41,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "score": 0.479,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 387,
      "y": 659,
      "width": 38,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.495,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 384,
      "y": 838,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "score": 0.49,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3078,
      "y": 1058,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 396,
      "y": 109,
      "width": 37,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "score": 0.666,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2413,
      "y": 1593,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "9E",
      "score": 0.534,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 388,
      "y": 568,
      "width": 36,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.497,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 383,
      "y": 1015,
      "width": 39,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 381,
      "y": 1280,
      "width": 35,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "score": 0.488,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 394,
      "y": 212,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "score": 0.534,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 381,
      "y": 1196,
      "width": 39,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "score": 0.551,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 391,
      "y": 304,
      "width": 38,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "score": 0.588,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 380,
      "y": 1370,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "score": 0.54,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 382,
      "y": 1105,
      "width": 39,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.503,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 384,
      "y": 927,
      "width": 36,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.677,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 788,
      "y": 1719,
      "width": 36,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "score": 0.551,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 391,
      "y": 392,
      "width": 37,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "score": 0.502,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2482,
      "y": 1488,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "9E",
      "score": 0.717,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 387,
      "y": 752,
      "width": 37,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2574,
      "y": 1608,
      "width": 47,
      "height": 37,
      "kind": "gate",
      "gate": "buffer",
      "code": "1D",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
