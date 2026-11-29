{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-11-29T22:39:01Z"
  },
  "sheet": {
    "id": "2A02",
    "title": "REGISTERS",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 5
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1002",
    "partNumber": "322001",
    "title": "Registers",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Register block. Holds four bits for each of the 9 registers for all the 16 levels. Using nine RAM chips as the register storage, 16 x 4 bits x 9 pieces (total 72 bytes or 9 registers of 4 bits each on 16 levels). Using two of the famous and versatile ALU chip SN74181. Using four of the SN74150 as register selector.",
    "printVersion": "I",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "I",
        "eco": "0"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 149
      },
      "layers": 2
    },
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "SN74150",
        "description": "Data selector x 4 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74150.pdf"
      },
      {
        "name": "SN74181",
        "description": "ALU x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74181.pdf"
      },
      {
        "name": "DM8599",
        "description": "RAM x 9 pieces",
        "url": "http://sintran.com/library/libother/extern/DM8599.pdf"
      },
      {
        "name": "SN74189",
        "description": "RAM x 9 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74189.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1002-registers-files/sources/2A02-p5.png",
      "title": "2A02 REGISTERS (book page 5)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 5,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 5,
        "sheetNumber": "2A02",
        "revision": "1002",
        "title": "REGISTERS",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001-1.jpg",
        "side": "component",
        "version": "I",
        "variant": "old",
        "caption": "Component side, PCB version I, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001-2.jpg",
        "side": "solder",
        "version": "I",
        "variant": "old",
        "caption": "Solder side, PCB version I, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001-3.jpg",
        "side": "component",
        "version": "I",
        "variant": "new",
        "caption": "Component side, PCB version I, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001-4.jpg",
        "side": "solder",
        "version": "I",
        "variant": "new",
        "caption": "Solder side, PCB version I, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322001.html",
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
      "x": 3236,
      "y": 613,
      "width": 149,
      "height": 569,
      "kind": "chip",
      "code": "3C",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 611,
      "y": 1220,
      "width": 151,
      "height": 476,
      "kind": "chip",
      "code": "3C",
      "type": "7413",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2274,
      "y": 679,
      "width": 145,
      "height": 486,
      "kind": "chip",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2756,
      "y": 679,
      "width": 141,
      "height": 486,
      "kind": "chip",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1815,
      "y": 701,
      "width": 133,
      "height": 418,
      "kind": "chip",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1348,
      "y": 1904,
      "width": 116,
      "height": 412,
      "kind": "chip",
      "code": "15E",
      "score": 0.379,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 959,
      "y": 1265,
      "width": 119,
      "height": 394,
      "kind": "chip",
      "code": "3C",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 502,
      "y": 807,
      "width": 135,
      "height": 309,
      "kind": "chip",
      "code": "12D",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3054,
      "y": 241,
      "width": 129,
      "height": 323,
      "kind": "chip",
      "code": "10C",
      "type": "7485",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2927,
      "y": 1309,
      "width": 86,
      "height": 482,
      "kind": "chip",
      "code": "12B",
      "type": "74161",
      "score": 0.815,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1648,
      "y": 1278,
      "width": 85,
      "height": 479,
      "kind": "chip",
      "code": "17B",
      "score": 0.632,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 995,
      "y": 1934,
      "width": 110,
      "height": 353,
      "kind": "chip",
      "code": "17E",
      "type": "74151",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2559,
      "y": 1870,
      "width": 86,
      "height": 449,
      "kind": "chip",
      "code": "1A",
      "type": "74157",
      "score": 0.47,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2270,
      "y": 1284,
      "width": 80,
      "height": 469,
      "kind": "chip",
      "code": "8B",
      "type": "7474",
      "score": 0.792,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2286,
      "y": 1904,
      "width": 96,
      "height": 380,
      "kind": "chip",
      "code": "3A",
      "type": "7475",
      "score": 0.804,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 284,
      "y": 1945,
      "width": 116,
      "height": 314,
      "kind": "chip",
      "code": "5E",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 327,
      "y": 1232,
      "width": 86,
      "height": 389,
      "kind": "chip",
      "code": "19A",
      "score": 0.771,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1843,
      "y": 1913,
      "width": 94,
      "height": 355,
      "kind": "chip",
      "code": "5A",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1297,
      "y": 1260,
      "width": 81,
      "height": 396,
      "kind": "chip",
      "code": "1D",
      "type": "74157",
      "score": 0.842,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 643,
      "y": 1987,
      "width": 102,
      "height": 286,
      "kind": "chip",
      "code": "3E",
      "score": 0.475,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2559,
      "y": 1440,
      "width": 44,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "score": 0.67,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 266,
      "y": 828,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "score": 0.68,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 268,
      "y": 560,
      "width": 37,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "score": 0.704,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 532,
      "y": 1827,
      "width": 36,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "score": 0.617,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 236,
      "y": 741,
      "width": 36,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "score": 0.648,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 267,
      "y": 653,
      "width": 38,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "score": 0.779,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2563,
      "y": 1703,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2563,
      "y": 1322,
      "width": 37,
      "height": 47,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "score": 0.732,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2562,
      "y": 1589,
      "width": 39,
      "height": 43,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "score": 0.744,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2226,
      "y": 2273,
      "width": 38,
      "height": 44,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "score": 0.709,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
