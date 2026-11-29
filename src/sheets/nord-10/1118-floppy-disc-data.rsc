{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-11-29T22:52:07Z"
  },
  "sheet": {
    "id": "3A18",
    "title": "FLOPPY DISC DATA",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 138
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1118",
    "partNumber": "322373",
    "title": "Floppy Disc Data",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Floppy disc controller, data. Using 16 pieces of SRAM chips, 1024 x 1 bit x 16 pieces (total 2 KB). The memory size is enough for at least one sector, independent of which floppy format that is used. The controller can hold one Sintran III file system allocation block (a page, which is always 2 KB).",
    "printVersion": "D",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "C",
        "eco": "1"
      },
      {
        "print": "D",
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
        "name": "MM2102",
        "description": "SRAM x 16 pieces",
        "url": "http://sintran.com/library/libother/extern/MM2102.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322373.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322373.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322373.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322373.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322373.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322373.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322373.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322373.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322373.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322373.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322373.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322373.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322373.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1118-floppy-disc-data-files/sources/3A18-p138.png",
      "title": "3A18, 4A18 FLOPPY DISC DATA (book page 138)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 138,
        "dpi": 300
      }
    },
    {
      "file": "1118-floppy-disc-data-files/sources/3A18-p139.png",
      "title": "3A18, 4A18 FLOPPY DISC DATA (book page 139)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 139,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 138,
        "sheetNumber": "3A18, 4A18",
        "revision": "1118.C",
        "title": "FLOPPY DISC DATA",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 139,
        "sheetNumber": "3A18, 4A18",
        "revision": "1118.D",
        "title": "FLOPPY DISC DATA",
        "source": 2,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322373-1.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322373-2.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322373-3.jpg",
        "side": "component",
        "version": "D",
        "caption": "Component side, PCB version D"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322373-4.jpg",
        "side": "solder",
        "version": "D",
        "caption": "Solder side, PCB version D"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322373.html",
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
      "x": 2102,
      "y": 1865,
      "width": 95,
      "height": 402,
      "kind": "chip",
      "code": "12A",
      "type": "7442",
      "score": 0.756,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1474,
      "y": 1873,
      "width": 119,
      "height": 290,
      "kind": "chip",
      "code": "1A",
      "type": "74173",
      "score": 0.626,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3118,
      "y": 660,
      "width": 89,
      "height": 371,
      "kind": "chip",
      "code": "17A",
      "type": "8833",
      "score": 0.437,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 313,
      "y": 122,
      "width": 91,
      "height": 360,
      "kind": "chip",
      "code": "4A",
      "type": "8833",
      "score": 0.693,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 322,
      "y": 991,
      "width": 87,
      "height": 351,
      "kind": "chip",
      "code": "8A",
      "type": "7433",
      "score": 0.491,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 320,
      "y": 577,
      "width": 85,
      "height": 355,
      "kind": "chip",
      "code": "6A",
      "type": "8833",
      "score": 0.503,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3119,
      "y": 179,
      "width": 85,
      "height": 350,
      "kind": "chip",
      "code": "15A",
      "type": "8833",
      "score": 0.531,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 321,
      "y": 1411,
      "width": 83,
      "height": 358,
      "kind": "chip",
      "type": "8833",
      "score": 0.462,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1600,
      "y": 1221,
      "width": 101,
      "height": 242,
      "kind": "chip",
      "type": "7416",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1402,
      "y": 673,
      "width": 64,
      "height": 249,
      "kind": "chip",
      "code": "11E",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1402,
      "y": 185,
      "width": 64,
      "height": 234,
      "kind": "chip",
      "code": "13E",
      "type": "7411",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 446,
      "y": 1806,
      "width": 63,
      "height": 233,
      "kind": "chip",
      "code": "6D",
      "type": "7411",
      "score": 0.47,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2493,
      "y": 205,
      "width": 90,
      "height": 101,
      "kind": "chip",
      "code": "19C",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2080,
      "y": 1952,
      "width": 92,
      "height": 364,
      "kind": "chip",
      "code": "12A",
      "type": "7474",
      "score": 0.665,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 338,
      "y": 1476,
      "width": 96,
      "height": 348,
      "kind": "chip",
      "code": "10A",
      "type": "8833",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 348,
      "y": 1051,
      "width": 85,
      "height": 367,
      "kind": "chip",
      "code": "8A",
      "type": "8833",
      "score": 0.713,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 353,
      "y": 634,
      "width": 81,
      "height": 361,
      "kind": "chip",
      "code": "6A",
      "type": "8833",
      "score": 0.625,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3087,
      "y": 787,
      "width": 87,
      "height": 327,
      "kind": "chip",
      "code": "17A",
      "type": "8833",
      "score": 0.511,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3091,
      "y": 312,
      "width": 85,
      "height": 316,
      "kind": "chip",
      "code": "15A",
      "type": "8833",
      "score": 0.442,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 348,
      "y": 240,
      "width": 91,
      "height": 292,
      "kind": "chip",
      "code": "4A",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1471,
      "y": 1960,
      "width": 103,
      "height": 245,
      "kind": "chip",
      "code": "1A",
      "type": "74173",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 459,
      "y": 1823,
      "width": 70,
      "height": 293,
      "kind": "chip",
      "code": "16D",
      "type": "8160",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1409,
      "y": 748,
      "width": 65,
      "height": 259,
      "kind": "chip",
      "code": "1E",
      "score": 0.3,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1824,
      "y": 280,
      "width": 59,
      "height": 157,
      "kind": "chip",
      "code": "15E",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1416,
      "y": 282,
      "width": 60,
      "height": 152,
      "kind": "chip",
      "code": "13E",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 318,
      "y": 582,
      "width": 90,
      "height": 201,
      "kind": "gate",
      "gate": "other",
      "code": "6A",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 991,
      "y": 1865,
      "width": 67,
      "height": 82,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.392,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 985,
      "y": 360,
      "width": 64,
      "height": 83,
      "kind": "gate",
      "gate": "buffer",
      "code": "7E",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2824,
      "y": 81,
      "width": 69,
      "height": 73,
      "kind": "gate",
      "gate": "and",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 977,
      "y": 242,
      "width": 65,
      "height": 71,
      "kind": "gate",
      "gate": "buffer",
      "code": "7E",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1820,
      "y": 237,
      "width": 61,
      "height": 73,
      "kind": "gate",
      "gate": "buffer",
      "code": "15E",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 444,
      "y": 2025,
      "width": 59,
      "height": 74,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1400,
      "y": 306,
      "width": 67,
      "height": 63,
      "kind": "gate",
      "gate": "buffer",
      "code": "13E",
      "score": 0.385,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1819,
      "y": 367,
      "width": 69,
      "height": 61,
      "kind": "gate",
      "gate": "buffer",
      "code": "15E",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2558,
      "y": 2061,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "1E",
      "score": 0.391,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1484,
      "y": -9,
      "width": 67,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 986,
      "y": 304,
      "width": 62,
      "height": 67,
      "kind": "gate",
      "gate": "buffer",
      "code": "7E",
      "score": 0.48,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1825,
      "y": 302,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "buffer",
      "code": "15E",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 992,
      "y": 911,
      "width": 58,
      "height": 69,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 440,
      "y": 1974,
      "width": 68,
      "height": 56,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.726,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1308,
      "y": 1067,
      "width": 60,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "11E",
      "score": 0.357,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 776,
      "y": 1115,
      "width": 59,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "1E",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 986,
      "y": 1337,
      "width": 64,
      "height": 58,
      "kind": "gate",
      "gate": "buffer",
      "code": "9E",
      "score": 0.384,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 985,
      "y": 1279,
      "width": 58,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "9E",
      "score": 0.454,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 992,
      "y": 1455,
      "width": 57,
      "height": 61,
      "kind": "gate",
      "gate": "buffer",
      "code": "9E",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1733,
      "y": 93,
      "width": 58,
      "height": 59,
      "kind": "gate",
      "gate": "or",
      "code": "11E",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 927,
      "y": 1131,
      "width": 55,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3030,
      "y": 545,
      "width": 57,
      "height": 58,
      "kind": "gate",
      "gate": "and",
      "score": 0.577,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2693,
      "y": 5,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "score": 0.463,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 990,
      "y": 1944,
      "width": 62,
      "height": 50,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.411,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 710,
      "y": 12,
      "width": 55,
      "height": 52,
      "kind": "gate",
      "gate": "and",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2446,
      "y": 146,
      "width": 47,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2932,
      "y": 621,
      "width": 43,
      "height": 51,
      "kind": "gate",
      "gate": "and",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3077,
      "y": 111,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "19B",
      "score": 0.54,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2960,
      "y": 134,
      "width": 36,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2361,
      "y": 366,
      "width": 35,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2362,
      "y": 122,
      "width": 34,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "score": 0.576,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2436,
      "y": 2053,
      "width": 36,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "score": 0.57,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2316,
      "y": 2054,
      "width": 36,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "score": 0.636,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 263,
      "y": 1861,
      "width": 31,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "code": "1E",
      "score": 0.757,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 265,
      "y": 1955,
      "width": 32,
      "height": 47,
      "kind": "gate",
      "gate": "nand",
      "code": "1E",
      "score": 0.698,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 261,
      "y": 2041,
      "width": 35,
      "height": 42,
      "kind": "gate",
      "gate": "nand",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 347,
      "y": 660,
      "width": 95,
      "height": 205,
      "kind": "gate",
      "gate": "other",
      "code": "6A",
      "score": 0.422,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1403,
      "y": 938,
      "width": 70,
      "height": 71,
      "kind": "gate",
      "gate": "buffer",
      "code": "1E",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1404,
      "y": 879,
      "width": 69,
      "height": 69,
      "kind": "gate",
      "gate": "buffer",
      "code": "1E",
      "score": 0.369,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 995,
      "y": 1350,
      "width": 62,
      "height": 71,
      "kind": "gate",
      "gate": "buffer",
      "code": "9E",
      "score": 0.365,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 997,
      "y": 1934,
      "width": 62,
      "height": 71,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.415,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1410,
      "y": 400,
      "width": 65,
      "height": 67,
      "kind": "gate",
      "gate": "buffer",
      "code": "13E",
      "score": 0.376,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1003,
      "y": 937,
      "width": 59,
      "height": 73,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.347,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 461,
      "y": 2080,
      "width": 57,
      "height": 75,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 789,
      "y": 1194,
      "width": 66,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "1E",
      "score": 0.415,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1821,
      "y": 402,
      "width": 65,
      "height": 63,
      "kind": "gate",
      "gate": "buffer",
      "code": "15E",
      "score": 0.455,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1819,
      "y": 468,
      "width": 69,
      "height": 59,
      "kind": "gate",
      "gate": "buffer",
      "code": "15E",
      "score": 0.451,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1500,
      "y": 96,
      "width": 60,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1323,
      "y": 1151,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "1E",
      "score": 0.404,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2822,
      "y": 197,
      "width": 56,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 941,
      "y": 1206,
      "width": 56,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "15B",
      "score": 0.382,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1003,
      "y": 405,
      "width": 61,
      "height": 56,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.603,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3001,
      "y": 654,
      "width": 58,
      "height": 56,
      "kind": "gate",
      "gate": "and",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1741,
      "y": 202,
      "width": 56,
      "height": 56,
      "kind": "gate",
      "gate": "or",
      "code": "1E",
      "score": 0.384,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2527,
      "y": 2139,
      "width": 54,
      "height": 55,
      "kind": "gate",
      "gate": "or",
      "code": "1E",
      "score": 0.379,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2885,
      "y": 721,
      "width": 51,
      "height": 57,
      "kind": "gate",
      "gate": "and",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 736,
      "y": 114,
      "width": 59,
      "height": 48,
      "kind": "gate",
      "gate": "and",
      "score": 0.497,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 997,
      "y": 2005,
      "width": 55,
      "height": 51,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2678,
      "y": 127,
      "width": 48,
      "height": 55,
      "kind": "gate",
      "gate": "and",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2937,
      "y": 255,
      "width": 41,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2405,
      "y": 2123,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "score": 0.582,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3055,
      "y": 232,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "score": 0.532,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2289,
      "y": 2127,
      "width": 34,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "score": 0.78,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2355,
      "y": 236,
      "width": 32,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2354,
      "y": 473,
      "width": 33,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "score": 0.622,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 287,
      "y": 1917,
      "width": 31,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "code": "19A",
      "score": 0.812,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 286,
      "y": 2095,
      "width": 31,
      "height": 45,
      "kind": "gate",
      "gate": "nand",
      "code": "19A",
      "score": 0.665,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 286,
      "y": 2009,
      "width": 31,
      "height": 42,
      "kind": "gate",
      "gate": "nand",
      "code": "19A",
      "score": 0.871,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
