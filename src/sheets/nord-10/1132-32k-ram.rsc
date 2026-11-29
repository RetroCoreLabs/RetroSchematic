{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T21:28:52Z"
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
        "side": "component",
        "version": "D",
        "variant": "old, C2117",
        "caption": "Component side, PCB version D, old, C2117"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-2.jpg",
        "side": "solder",
        "version": "D",
        "variant": "old, C2117",
        "caption": "Solder side, PCB version D, old, C2117"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-3.jpg",
        "side": "component",
        "version": "D",
        "variant": "old, MK4116",
        "caption": "Component side, PCB version D, old, MK4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-4.jpg",
        "side": "solder",
        "version": "D",
        "variant": "old, MK4116",
        "caption": "Solder side, PCB version D, old, MK4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-5.jpg",
        "side": "component",
        "version": "D",
        "variant": "old, μPD416",
        "caption": "Component side, PCB version D, old, μPD416"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-6.jpg",
        "side": "solder",
        "version": "D",
        "variant": "old, μPD416",
        "caption": "Solder side, PCB version D, old, μPD416"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-17.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, C2117",
        "caption": "Component side, PCB version D, new, C2117"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-18.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, C2117",
        "caption": "Solder side, PCB version D, new, C2117"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-19.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, HM4716",
        "caption": "Component side, PCB version D, new, HM4716"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-20.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, HM4716",
        "caption": "Solder side, PCB version D, new, HM4716"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-7.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, MCM4116",
        "caption": "Component side, PCB version D, new, MCM4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-8.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, MCM4116",
        "caption": "Solder side, PCB version D, new, MCM4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-9.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, MK4116",
        "caption": "Component side, PCB version D, new, MK4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-10.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, MK4116",
        "caption": "Solder side, PCB version D, new, MK4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-11.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, MK4116",
        "caption": "Component side, PCB version D, new, MK4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-12.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, MK4116",
        "caption": "Solder side, PCB version D, new, MK4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-13.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, TMS4116",
        "caption": "Component side, PCB version D, new, TMS4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-14.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, TMS4116",
        "caption": "Solder side, PCB version D, new, TMS4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-15.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, TMS4116",
        "caption": "Component side, PCB version D, new, TMS4116"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322395-16.jpg",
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
    }
  ]
}
