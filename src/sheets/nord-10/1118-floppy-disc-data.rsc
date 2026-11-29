{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T21:26:09Z"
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
    }
  ]
}
