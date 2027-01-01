{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 6,
    "modified": "2027-01-01T21:23:58Z"
  },
  "sheet": {
    "id": "4A26",
    "title": "CACHE",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 152
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1126",
    "partNumber": "322389",
    "title": "Cache",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Program and data cache. 1K with 24 bits words, 16 bits for code/data + 8 bits for paging information using 24 pieces of high speed SRAM, 1024 x 1 bit x 24 pieces (total 3 KB). With a maximum of 45 ns access time.",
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
      "layers": 2
    },
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "D2125",
        "description": "SRAM x 24 pieces",
        "url": "http://sintran.com/library/libother/extern/D2149.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322389.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322389.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322389.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322389.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322389.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322389.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322389.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322389.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322389.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322389.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322389.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322389.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322389.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1126-cache-files/sources/4A26-p152.png",
      "title": "4A26 CACHE (book page 152)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 152,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 152,
        "sheetNumber": "4A26",
        "revision": "1126.B,C,D",
        "title": "CACHE",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322389-1.jpg",
        "catalogueFile": "322389/322389-Component Side - PCB Version D old.jpg",
        "side": "component",
        "version": "D",
        "variant": "old",
        "caption": "Component side, PCB version D, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322389-2.jpg",
        "catalogueFile": "322389/322389-Solder Side - PCB Version D old.jpg",
        "side": "solder",
        "version": "D",
        "variant": "old",
        "caption": "Solder side, PCB version D, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322389-3.jpg",
        "catalogueFile": "322389/322389-Component Side - PCB Version D new.jpg",
        "side": "component",
        "version": "D",
        "variant": "new",
        "caption": "Component side, PCB version D, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322389-4.jpg",
        "catalogueFile": "322389/322389-Solder Side - PCB Version D new.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new",
        "caption": "Solder side, PCB version D, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322389.html",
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
      "x": 1033,
      "y": 892,
      "width": 90,
      "height": 444,
      "kind": "chip",
      "code": "1D",
      "type": "74174",
      "score": 0.643,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3238,
      "y": 835,
      "width": 112,
      "height": 351,
      "kind": "chip",
      "code": "5E",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1205,
      "y": 1822,
      "width": 90,
      "height": 415,
      "kind": "chip",
      "code": "17E",
      "score": 0.496,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1739,
      "y": 912,
      "width": 87,
      "height": 412,
      "kind": "chip",
      "code": "7E",
      "type": "74175",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1390,
      "y": 893,
      "width": 81,
      "height": 435,
      "kind": "chip",
      "code": "3D",
      "type": "74174",
      "score": 0.649,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 648,
      "y": 1399,
      "width": 85,
      "height": 391,
      "kind": "chip",
      "code": "17B",
      "type": "74S157",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3240,
      "y": 1339,
      "width": 109,
      "height": 293,
      "kind": "chip",
      "code": "5E",
      "type": "7414",
      "score": 0.411,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 645,
      "y": 1865,
      "width": 89,
      "height": 346,
      "kind": "chip",
      "code": "19B",
      "score": 0.475,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 202,
      "y": 107,
      "width": 89,
      "height": 302,
      "kind": "chip",
      "code": "15C",
      "score": 0.513,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 416,
      "y": 1406,
      "width": 84,
      "height": 273,
      "kind": "chip",
      "code": "17C",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1644,
      "y": 1807,
      "width": 92,
      "height": 247,
      "kind": "chip",
      "code": "19E",
      "type": "74S74",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1006,
      "y": 1889,
      "width": 88,
      "height": 251,
      "kind": "chip",
      "code": "19E",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2177,
      "y": 1811,
      "width": 90,
      "height": 238,
      "kind": "chip",
      "code": "17E",
      "type": "7474",
      "score": 0.39,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 416,
      "y": 1860,
      "width": 84,
      "height": 252,
      "kind": "chip",
      "code": "19C",
      "type": "74161",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 353,
      "y": 989,
      "width": 66,
      "height": 298,
      "kind": "chip",
      "code": "11A",
      "score": 0.517,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 767,
      "y": 295,
      "width": 93,
      "height": 205,
      "kind": "chip",
      "code": "15D",
      "score": 0.357,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 942,
      "y": 299,
      "width": 89,
      "height": 198,
      "kind": "chip",
      "code": "13D",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3146,
      "y": 440,
      "width": 64,
      "height": 266,
      "kind": "chip",
      "code": "1A",
      "score": 0.385,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2820,
      "y": 387,
      "width": 67,
      "height": 246,
      "kind": "chip",
      "code": "3A",
      "score": 0.345,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2465,
      "y": 386,
      "width": 65,
      "height": 247,
      "kind": "chip",
      "code": "5A",
      "score": 0.442,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1297,
      "y": 314,
      "width": 88,
      "height": 169,
      "kind": "chip",
      "code": "9D",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1650,
      "y": 312,
      "width": 88,
      "height": 164,
      "kind": "chip",
      "code": "5D",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 353,
      "y": 650,
      "width": 57,
      "height": 241,
      "kind": "chip",
      "code": "9A",
      "score": 0.727,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 590,
      "y": 320,
      "width": 87,
      "height": 157,
      "kind": "chip",
      "code": "7D",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1498,
      "y": 596,
      "width": 95,
      "height": 195,
      "kind": "gate",
      "gate": "other",
      "code": "19E",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2176,
      "y": 1854,
      "width": 91,
      "height": 177,
      "kind": "gate",
      "gate": "other",
      "code": "17E",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1295,
      "y": 76,
      "width": 93,
      "height": 172,
      "kind": "gate",
      "gate": "other",
      "code": "3C",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 941,
      "y": 77,
      "width": 91,
      "height": 170,
      "kind": "gate",
      "gate": "other",
      "code": "7C",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 761,
      "y": 77,
      "width": 90,
      "height": 171,
      "kind": "gate",
      "gate": "other",
      "code": "9C",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1470,
      "y": 321,
      "width": 90,
      "height": 161,
      "kind": "gate",
      "gate": "other",
      "code": "7D",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1294,
      "y": 322,
      "width": 90,
      "height": 160,
      "kind": "gate",
      "gate": "other",
      "code": "9D",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2351,
      "y": 87,
      "width": 87,
      "height": 151,
      "kind": "gate",
      "gate": "other",
      "code": "7B",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1476,
      "y": 2297,
      "width": 59,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "13E",
      "score": 0.349,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1561,
      "y": 2033,
      "width": 59,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "15B",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1299,
      "y": 1294,
      "width": 61,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "score": 0.398,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2149,
      "y": 921,
      "width": 57,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "11E",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1478,
      "y": 2209,
      "width": 54,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "13E",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 355,
      "y": 820,
      "width": 59,
      "height": 59,
      "kind": "gate",
      "gate": "buffer",
      "code": "9A",
      "score": 0.538,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 887,
      "y": 2273,
      "width": 55,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "13E",
      "score": 0.39,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2329,
      "y": 1294,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "score": 0.493,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 354,
      "y": 649,
      "width": 61,
      "height": 51,
      "kind": "gate",
      "gate": "buffer",
      "code": "9A",
      "score": 0.538,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1386,
      "y": 674,
      "width": 55,
      "height": 55,
      "kind": "gate",
      "gate": "and",
      "score": 0.412,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1260,
      "y": 576,
      "width": 43,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "score": 0.607,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2094,
      "y": 2226,
      "width": 49,
      "height": 57,
      "kind": "gate",
      "gate": "and",
      "score": 0.696,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 356,
      "y": 889,
      "width": 55,
      "height": 49,
      "kind": "gate",
      "gate": "buffer",
      "code": "9A",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1677,
      "y": 1147,
      "width": 43,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "9E",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1994,
      "y": 2155,
      "width": 48,
      "height": 55,
      "kind": "gate",
      "gate": "and",
      "score": 0.384,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1670,
      "y": 811,
      "width": 48,
      "height": 54,
      "kind": "gate",
      "gate": "and",
      "code": "13B",
      "score": 0.408,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1682,
      "y": 2113,
      "width": 48,
      "height": 50,
      "kind": "gate",
      "gate": "or",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1677,
      "y": 1239,
      "width": 43,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "9E",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2029,
      "y": 489,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "11E",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 731,
      "y": 742,
      "width": 39,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2203,
      "y": 445,
      "width": 36,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "score": 0.49,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1942,
      "y": 582,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "11E",
      "score": 0.687,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 736,
      "y": 944,
      "width": 36,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.805,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2117,
      "y": 1078,
      "width": 35,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "9E",
      "score": 0.647,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2178,
      "y": 835,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "11E",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 738,
      "y": 585,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.768,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 738,
      "y": 1125,
      "width": 38,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "9E",
      "score": 0.789,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 738,
      "y": 1213,
      "width": 38,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "9E",
      "score": 0.854,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2266,
      "y": 2182,
      "width": 33,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "11E",
      "score": 0.596,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1114,
      "y": 863,
      "width": 34,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "11E",
      "score": 0.749,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2294,
      "y": 1077,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "11E",
      "score": 0.682,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1149,
      "y": 677,
      "width": 35,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "9E",
      "score": 0.638,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 737,
      "y": 856,
      "width": 35,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.829,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2352,
      "y": 1892,
      "width": 35,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "score": 0.691,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 738,
      "y": 1036,
      "width": 33,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "9E",
      "score": 0.8,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 736,
      "y": 678,
      "width": 35,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.835,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2119,
      "y": 1299,
      "width": 30,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "score": 0.591,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1856,
      "y": 2172,
      "width": 28,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2383,
      "y": 947,
      "width": 28,
      "height": 53,
      "kind": "gate",
      "gate": "nand",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2056,
      "y": 659,
      "width": 29,
      "height": 47,
      "kind": "gate",
      "gate": "nand",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2117,
      "y": 1181,
      "width": 25,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "code": "15C",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2061,
      "y": 688,
      "width": 24,
      "height": 38,
      "kind": "gate",
      "gate": "nand",
      "score": 0.526,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
