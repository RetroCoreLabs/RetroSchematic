{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T21:13:06Z"
  },
  "sheet": {
    "id": "2A40",
    "title": "PAGING",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 50
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1040",
    "partNumber": "322039",
    "title": "Paging",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Paging. The card is equipped with 512 bytes of memory for the paging tables. The card without components are used as a dummy card. It is inserted in the IO crate (in the place where an IO-card is removed), to not break the interrupt lines. Using 16 pieces of high speed TTL RAM chips, 256 x 1 bit x 16 pieces (total 512 bytes).",
    "printVersion": "F",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "II",
        "eco": "_"
      },
      {
        "print": "IV",
        "eco": "3"
      },
      {
        "print": "V",
        "eco": "1"
      },
      {
        "print": "F",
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
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "MMI6531",
        "description": "RAM x 16 pieces",
        "url": "http://sintran.com/library/libother/extern/MMI6531.pdf"
      },
      {
        "name": "93421",
        "description": "RAM x 16 pieces",
        "url": "http://sintran.com/library/libother/extern/93421.pdf"
      },
      {
        "name": "P3106",
        "description": "RAM x 16 pieces",
        "url": "http://sintran.com/library/libother/extern/RAM.pdf"
      },
      {
        "name": "DM/SN74200",
        "description": "RAM x 16 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74200.pdf"
      },
      {
        "name": "DM/SN74201",
        "description": "RAM x 16 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74201.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322039.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322039.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322039.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322039.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322039.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322039.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322039.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322039.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322039.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322039.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322039.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322039.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322039.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1040-paging-files/sources/2A40-p50.png",
      "title": "2A40 PAGING (book page 50)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 50,
        "dpi": 300
      }
    },
    {
      "file": "1040-paging-files/sources/2A40-p51.png",
      "title": "2A40 PAGING (book page 51)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 51,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 50,
        "sheetNumber": "2A40",
        "revision": "1040/IV",
        "title": "PAGING",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 51,
        "sheetNumber": "2A40",
        "revision": "1040/V,F",
        "title": "PAGING",
        "source": 2,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322039-1.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322039-2.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322039-3.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322039-4.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322039-9.jpg",
        "side": "component",
        "version": "IV",
        "variant": "dummy card",
        "caption": "Component side, PCB version IV, dummy card"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322039-10.jpg",
        "side": "solder",
        "version": "IV",
        "variant": "dummy card",
        "caption": "Solder side, PCB version IV, dummy card"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322039-5.jpg",
        "side": "component",
        "version": "V",
        "variant": "MMI6531",
        "caption": "Component side, PCB version V, MMI6531"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322039-6.jpg",
        "side": "solder",
        "version": "V",
        "variant": "MMI6531",
        "caption": "Solder side, PCB version V, MMI6531"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322039-7.jpg",
        "side": "component",
        "version": "V",
        "variant": "DM74200",
        "caption": "Component side, PCB version V, DM74200"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322039-8.jpg",
        "side": "solder",
        "version": "V",
        "variant": "DM74200",
        "caption": "Solder side, PCB version V, DM74200"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322039-11.jpg",
        "side": "component",
        "version": "F",
        "variant": "SN74201",
        "caption": "Component side, PCB version F, SN74201"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322039-12.jpg",
        "side": "solder",
        "version": "F",
        "variant": "SN74201",
        "caption": "Solder side, PCB version F, SN74201"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322039.html",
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
      "x": 2850,
      "y": 1101,
      "width": 97,
      "height": 426,
      "kind": "chip",
      "code": "9D",
      "type": "74174",
      "score": 0.897,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2619,
      "y": 1461,
      "width": 86,
      "height": 443,
      "kind": "chip",
      "code": "1D",
      "type": "74175",
      "score": 0.916,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 391,
      "y": 172,
      "width": 89,
      "height": 405,
      "kind": "chip",
      "code": "9B",
      "type": "74S157",
      "score": 0.905,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 731,
      "y": 1242,
      "width": 86,
      "height": 398,
      "kind": "chip",
      "code": "1B",
      "type": "7413",
      "score": 0.43,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1335,
      "y": 1977,
      "width": 87,
      "height": 386,
      "kind": "chip",
      "code": "11E",
      "type": "7413",
      "score": 0.626,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 406,
      "y": 2009,
      "width": 97,
      "height": 338,
      "kind": "chip",
      "code": "1D",
      "type": "7413",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 737,
      "y": 1719,
      "width": 82,
      "height": 389,
      "kind": "chip",
      "code": "1C",
      "score": 0.595,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1965,
      "y": 31,
      "width": 75,
      "height": 423,
      "kind": "chip",
      "code": "3A",
      "type": "8097",
      "score": 0.911,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1688,
      "y": 1541,
      "width": 84,
      "height": 362,
      "kind": "chip",
      "code": "1E",
      "type": "74200",
      "score": 0.516,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 838,
      "y": 776,
      "width": 71,
      "height": 421,
      "kind": "chip",
      "code": "9E",
      "score": 0.916,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 398,
      "y": 1139,
      "width": 90,
      "height": 319,
      "kind": "chip",
      "code": "3A",
      "type": "74153",
      "score": 0.691,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 411,
      "y": 1534,
      "width": 85,
      "height": 336,
      "kind": "chip",
      "code": "1A",
      "type": "7413",
      "score": 0.542,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3087,
      "y": 511,
      "width": 86,
      "height": 326,
      "kind": "chip",
      "code": "13C",
      "type": "74153",
      "score": 0.85,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 396,
      "y": 662,
      "width": 82,
      "height": 329,
      "kind": "chip",
      "code": "1C",
      "score": 0.922,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1975,
      "y": 495,
      "width": 94,
      "height": 269,
      "kind": "chip",
      "code": "15C",
      "type": "7475",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1340,
      "y": 73,
      "width": 76,
      "height": 322,
      "kind": "chip",
      "code": "13D",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1350,
      "y": 748,
      "width": 64,
      "height": 366,
      "kind": "chip",
      "code": "7C",
      "score": 0.918,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 839,
      "y": 452,
      "width": 62,
      "height": 365,
      "kind": "chip",
      "code": "11A",
      "score": 0.562,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3177,
      "y": 1178,
      "width": 65,
      "height": 273,
      "kind": "chip",
      "code": "7D",
      "score": 0.892,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3273,
      "y": 1606,
      "width": 63,
      "height": 232,
      "kind": "chip",
      "code": "7E",
      "score": 0.829,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 837,
      "y": 162,
      "width": 57,
      "height": 249,
      "kind": "chip",
      "code": "9A",
      "score": 0.743,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2893,
      "y": 1653,
      "width": 56,
      "height": 153,
      "kind": "chip",
      "code": "1E",
      "score": 0.852,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2505,
      "y": 1996,
      "width": 57,
      "height": 132,
      "kind": "chip",
      "code": "7B",
      "score": 0.732,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2867,
      "y": 1124,
      "width": 96,
      "height": 454,
      "kind": "chip",
      "code": "9D",
      "type": "74174",
      "score": 0.907,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 440,
      "y": 187,
      "width": 92,
      "height": 423,
      "kind": "chip",
      "code": "9B",
      "type": "74S157",
      "score": 0.905,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2730,
      "y": 512,
      "width": 96,
      "height": 396,
      "kind": "chip",
      "code": "13B",
      "type": "8599",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3103,
      "y": 497,
      "width": 87,
      "height": 410,
      "kind": "chip",
      "code": "13C",
      "type": "74153",
      "score": 0.743,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1357,
      "y": 1996,
      "width": 91,
      "height": 388,
      "kind": "chip",
      "code": "14E",
      "type": "74200",
      "score": 0.743,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 772,
      "y": 1275,
      "width": 92,
      "height": 374,
      "kind": "chip",
      "code": "1B",
      "type": "7413",
      "score": 0.404,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 444,
      "y": 648,
      "width": 84,
      "height": 396,
      "kind": "chip",
      "code": "11C",
      "type": "74S157",
      "score": 0.887,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1713,
      "y": 1525,
      "width": 82,
      "height": 395,
      "kind": "chip",
      "code": "1E",
      "type": "74200",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 445,
      "y": 1590,
      "width": 97,
      "height": 320,
      "kind": "chip",
      "code": "1A",
      "type": "7420",
      "score": 0.516,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2636,
      "y": 1540,
      "width": 84,
      "height": 348,
      "kind": "chip",
      "code": "11D",
      "type": "74175",
      "score": 0.924,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 769,
      "y": 1761,
      "width": 90,
      "height": 321,
      "kind": "chip",
      "code": "1C",
      "score": 0.545,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 443,
      "y": 1161,
      "width": 88,
      "height": 306,
      "kind": "chip",
      "code": "3A",
      "type": "74153",
      "score": 0.606,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3186,
      "y": 1160,
      "width": 72,
      "height": 356,
      "kind": "chip",
      "code": "7D",
      "score": 0.658,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 880,
      "y": 826,
      "width": 69,
      "height": 368,
      "kind": "chip",
      "code": "9E",
      "score": 0.869,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2004,
      "y": 528,
      "width": 93,
      "height": 268,
      "kind": "chip",
      "code": "15C",
      "type": "7413",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 451,
      "y": 2077,
      "width": 80,
      "height": 306,
      "kind": "chip",
      "code": "1D",
      "score": 0.743,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1385,
      "y": 796,
      "width": 66,
      "height": 317,
      "kind": "chip",
      "code": "7C",
      "score": 0.933,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1999,
      "y": 140,
      "width": 80,
      "height": 236,
      "kind": "chip",
      "code": "13A",
      "type": "8097",
      "score": 0.625,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1384,
      "y": 127,
      "width": 68,
      "height": 271,
      "kind": "chip",
      "code": "3D",
      "score": 0.721,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 883,
      "y": 163,
      "width": 62,
      "height": 296,
      "kind": "chip",
      "code": "9A",
      "score": 0.823,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3283,
      "y": 1642,
      "width": 60,
      "height": 241,
      "kind": "chip",
      "code": "7E",
      "score": 0.856,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 881,
      "y": 547,
      "width": 73,
      "height": 175,
      "kind": "chip",
      "code": "11A",
      "score": 0.3,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1662,
      "y": 1137,
      "width": 55,
      "height": 227,
      "kind": "chip",
      "type": "7416",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2903,
      "y": 1674,
      "width": 59,
      "height": 184,
      "kind": "chip",
      "code": "1E",
      "type": "7411",
      "score": 0.874,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2517,
      "y": 2014,
      "width": 65,
      "height": 160,
      "kind": "chip",
      "code": "7B",
      "score": 0.725,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
