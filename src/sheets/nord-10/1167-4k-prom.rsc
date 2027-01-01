{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 6,
    "modified": "2027-01-01T21:24:39Z"
  },
  "sheet": {
    "id": "4A67",
    "title": "4K PROM",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 223
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1167",
    "partNumber": "322417",
    "title": "4K PROM",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "4K PROM board, organized as 4K of 32 bits (4 bytes) words. Using 32 pieces of PROM chips, 1024 x 4 bits x 32 pieces (total 16 KB). This is the microprogram for the NORD-10 CPU. The microprogram has normally a 48bits floating point arithmetic, but a 32bits version exists (PROMs are missing on my card).",
    "printVersion": "D",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "D",
        "eco": "0"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 179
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
        "name": "00..31",
        "description": "D3625 or F93453 - PROM x 32 pieces"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1167-4k-prom-files/sources/4A67-p223.png",
      "title": "4A67 4K PROM (book page 223)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 223,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 223,
        "sheetNumber": "4A67",
        "revision": "1167.D",
        "title": "4K PROM",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322417-1.jpg",
        "catalogueFile": "322417/322417-Component Side - PCB Version D old, 48bits.jpg",
        "side": "component",
        "version": "D",
        "variant": "old, 48bits",
        "caption": "Component side, PCB version D, old, 48bits"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322417-2.jpg",
        "catalogueFile": "322417/322417-Solder Side - PCB Version D old, 48bits.jpg",
        "side": "solder",
        "version": "D",
        "variant": "old, 48bits",
        "caption": "Solder side, PCB version D, old, 48bits"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322417-3.jpg",
        "catalogueFile": "322417/322417-Component Side - PCB Version D new, 48bits.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, 48bits",
        "caption": "Component side, PCB version D, new, 48bits"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322417-4.jpg",
        "catalogueFile": "322417/322417-Solder Side - PCB Version D new, 48bits.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, 48bits",
        "caption": "Solder side, PCB version D, new, 48bits"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322417-5.jpg",
        "catalogueFile": "322417/322417-Component Side - PCB Version D new, 32bits.jpg",
        "side": "component",
        "version": "D",
        "variant": "new, 32bits",
        "caption": "Component side, PCB version D, new, 32bits"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322417-6.jpg",
        "catalogueFile": "322417/322417-Solder Side - PCB Version D new, 32bits.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new, 32bits",
        "caption": "Solder side, PCB version D, new, 32bits"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322417.html",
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
      "x": 3220,
      "y": 606,
      "width": 141,
      "height": 328,
      "kind": "chip",
      "score": 0.479,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2769,
      "y": 1019,
      "width": 106,
      "height": 359,
      "kind": "chip",
      "score": 0.657,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 301,
      "y": 925,
      "width": 90,
      "height": 347,
      "kind": "chip",
      "code": "10A",
      "type": "7438",
      "score": 0.814,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 309,
      "y": 419,
      "width": 91,
      "height": 343,
      "kind": "chip",
      "code": "8A",
      "type": "7438",
      "score": 0.685,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2207,
      "y": 724,
      "width": 112,
      "height": 260,
      "kind": "chip",
      "code": "14D",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1155,
      "y": 189,
      "width": 135,
      "height": 211,
      "kind": "chip",
      "code": "6B",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2225,
      "y": 180,
      "width": 106,
      "height": 267,
      "kind": "chip",
      "code": "14B",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1662,
      "y": 1565,
      "width": 105,
      "height": 266,
      "kind": "chip",
      "code": "12C",
      "score": 0.381,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 628,
      "y": 422,
      "width": 108,
      "height": 250,
      "kind": "chip",
      "code": "2C",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2190,
      "y": 1809,
      "width": 96,
      "height": 280,
      "kind": "chip",
      "code": "16D",
      "type": "8160",
      "score": 0.335,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1133,
      "y": 1558,
      "width": 106,
      "height": 248,
      "kind": "chip",
      "code": "8C",
      "type": "7411",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 634,
      "y": 91,
      "width": 102,
      "height": 247,
      "kind": "chip",
      "code": "2B",
      "score": 0.729,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2221,
      "y": 489,
      "width": 98,
      "height": 257,
      "kind": "chip",
      "code": "4C",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1126,
      "y": 1828,
      "width": 103,
      "height": 244,
      "kind": "chip",
      "code": "8D",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1688,
      "y": 728,
      "width": 93,
      "height": 268,
      "kind": "chip",
      "code": "10D",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 594,
      "y": 1808,
      "width": 112,
      "height": 222,
      "kind": "chip",
      "code": "4D",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2207,
      "y": 1024,
      "width": 95,
      "height": 260,
      "kind": "chip",
      "code": "14E",
      "score": 0.444,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1661,
      "y": 1841,
      "width": 97,
      "height": 251,
      "kind": "chip",
      "code": "12D",
      "score": 0.471,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1118,
      "y": 2096,
      "width": 114,
      "height": 213,
      "kind": "chip",
      "code": "8E",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1153,
      "y": 727,
      "width": 98,
      "height": 246,
      "kind": "chip",
      "code": "6D",
      "score": 0.373,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2182,
      "y": 2114,
      "width": 94,
      "height": 256,
      "kind": "chip",
      "code": "16E",
      "score": 0.399,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1656,
      "y": 2114,
      "width": 92,
      "height": 256,
      "kind": "chip",
      "code": "12E",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2700,
      "y": 609,
      "width": 84,
      "height": 273,
      "kind": "chip",
      "code": "18A",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 610,
      "y": 1292,
      "width": 97,
      "height": 228,
      "kind": "chip",
      "code": "4B",
      "score": 0.335,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2204,
      "y": 1334,
      "width": 92,
      "height": 240,
      "kind": "chip",
      "code": "16B",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1692,
      "y": 487,
      "width": 92,
      "height": 237,
      "kind": "chip",
      "code": "10C",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 625,
      "y": 723,
      "width": 90,
      "height": 231,
      "kind": "chip",
      "code": "2D",
      "score": 0.417,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 608,
      "y": 1562,
      "width": 98,
      "height": 207,
      "kind": "chip",
      "code": "4C",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1160,
      "y": 480,
      "width": 100,
      "height": 196,
      "kind": "chip",
      "code": "6C",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 599,
      "y": 2099,
      "width": 102,
      "height": 183,
      "kind": "chip",
      "code": "4E",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1672,
      "y": 1306,
      "width": 92,
      "height": 201,
      "kind": "chip",
      "code": "12B",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1708,
      "y": 199,
      "width": 83,
      "height": 206,
      "kind": "chip",
      "code": "19B",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1145,
      "y": 1329,
      "width": 97,
      "height": 148,
      "kind": "chip",
      "code": "8B",
      "score": 0.422,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2206,
      "y": 1603,
      "width": 81,
      "height": 168,
      "kind": "chip",
      "code": "16C",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1953,
      "y": 845,
      "width": 40,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1405,
      "y": 1638,
      "width": 42,
      "height": 41,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.471,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3103,
      "y": 916,
      "width": 38,
      "height": 43,
      "kind": "gate",
      "gate": "nand",
      "score": 0.443,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2500,
      "y": 262,
      "width": 37,
      "height": 41,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "score": 0.73,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1944,
      "y": 1362,
      "width": 37,
      "height": 41,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "score": 0.62,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1946,
      "y": 1151,
      "width": 38,
      "height": 39,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.632,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2472,
      "y": 1374,
      "width": 38,
      "height": 39,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.569,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1414,
      "y": 1348,
      "width": 41,
      "height": 36,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.65,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2482,
      "y": 860,
      "width": 40,
      "height": 36,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1439,
      "y": 240,
      "width": 38,
      "height": 37,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 863,
      "y": 2227,
      "width": 37,
      "height": 38,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "score": 0.614,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1967,
      "y": 253,
      "width": 39,
      "height": 36,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.66,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3192,
      "y": 922,
      "width": 35,
      "height": 40,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 907,
      "y": 168,
      "width": 38,
      "height": 36,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.628,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2459,
      "y": 1964,
      "width": 38,
      "height": 36,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1961,
      "y": 551,
      "width": 35,
      "height": 38,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3046,
      "y": 801,
      "width": 39,
      "height": 34,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.545,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1934,
      "y": 1657,
      "width": 40,
      "height": 33,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.433,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1420,
      "y": 1139,
      "width": 35,
      "height": 37,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "score": 0.613,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2477,
      "y": 1164,
      "width": 35,
      "height": 37,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.668,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1927,
      "y": 1953,
      "width": 38,
      "height": 34,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.458,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 888,
      "y": 1128,
      "width": 35,
      "height": 36,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.744,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2452,
      "y": 2265,
      "width": 36,
      "height": 35,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.607,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2491,
      "y": 565,
      "width": 37,
      "height": 34,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "score": 0.464,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 876,
      "y": 1632,
      "width": 35,
      "height": 35,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.573,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1427,
      "y": 838,
      "width": 36,
      "height": 34,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "score": 0.576,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 882,
      "y": 1336,
      "width": 33,
      "height": 37,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.614,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 893,
      "y": 825,
      "width": 34,
      "height": 35,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2466,
      "y": 1668,
      "width": 33,
      "height": 36,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.629,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 901,
      "y": 529,
      "width": 33,
      "height": 35,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.683,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1923,
      "y": 2252,
      "width": 30,
      "height": 37,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "score": 0.488,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1403,
      "y": 1941,
      "width": 31,
      "height": 34,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.535,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1435,
      "y": 542,
      "width": 30,
      "height": 33,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1398,
      "y": 2244,
      "width": 31,
      "height": 29,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.591,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2849,
      "y": 469,
      "width": 27,
      "height": 33,
      "kind": "gate",
      "gate": "nand",
      "score": 0.385,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 871,
      "y": 1932,
      "width": 31,
      "height": 28,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "score": 0.562,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
