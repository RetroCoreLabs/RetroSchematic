{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 8,
    "modified": "2027-01-01T21:23:55Z"
  },
  "sheet": {
    "id": "4A21",
    "title": "PANEL CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 143
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [
    {
      "ref": "14D",
      "type": "7442",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "12E",
      "type": "74157",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6E",
      "type": "74157",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8E",
      "type": "74157",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "14E",
      "type": "74157",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "10E",
      "type": "7442",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "8097",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "74120",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "8097",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "74120",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "8097",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "8097",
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
      "ref": "8C",
      "type": "7417",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "8C/1",
      "part": "8C",
      "kind": "buffer",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "inferred"
    },
    {
      "id": "8C/2",
      "part": "8C",
      "kind": "buffer",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "8C/3",
      "part": "8C",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "8C/4",
      "part": "8C",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "8C/5",
      "part": "8C",
      "kind": "buffer",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "8C/6",
      "part": "8C",
      "kind": "buffer",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "inferred"
    }
  ],
  "nets": [],
  "board": {
    "number": "1121",
    "partNumber": "322386",
    "title": "Panel Control",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "The panel controller. Remark that the old version of the PCB is \"Made in USA\".",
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
    "releaseDate": "01. Jan. 1981",
    "switches": [
      {
        "text": "Configuration (position E1), binary value (missing entries are illegal) SW4SW3SW2SW1"
      },
      {
        "text": "Configuration (position E3), binary value (missing entries are illegal) SW4SW3SW2SW1"
      },
      {
        "text": "Configuration (position E17), binary value (missing entries are illegal) SW4SW3SW2SW1"
      },
      {
        "text": "Configuration (position E19), binary value (missing entries are illegal) SW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1121-panel-control-files/sources/4A21-p143.png",
      "title": "4A21 PANEL CONTROL (book page 143)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 143,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "PANEL CONTROL",
      "source": 1,
      "sheetNumber": "4A21"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1975,
      "y": 549,
      "width": 87,
      "height": 331,
      "kind": "chip",
      "ref": "14D",
      "by": "tool",
      "score": 0.56
    },
    {
      "source": 1,
      "x": 2918,
      "y": 1083,
      "width": 88,
      "height": 354,
      "kind": "chip",
      "ref": "12E",
      "by": "tool",
      "score": 0.868
    },
    {
      "source": 1,
      "x": 2919,
      "y": 194,
      "width": 90,
      "height": 360,
      "kind": "chip",
      "ref": "6E",
      "by": "tool",
      "score": 0.867
    },
    {
      "source": 1,
      "x": 2917,
      "y": 640,
      "width": 91,
      "height": 357,
      "kind": "chip",
      "ref": "8E",
      "by": "tool",
      "score": 0.859
    },
    {
      "source": 1,
      "x": 2915,
      "y": 1522,
      "width": 89,
      "height": 354,
      "kind": "chip",
      "ref": "14E",
      "by": "tool",
      "score": 0.835
    },
    {
      "source": 1,
      "x": 1976,
      "y": 164,
      "width": 88,
      "height": 328,
      "kind": "chip",
      "ref": "10E",
      "by": "tool",
      "score": 0.825
    },
    {
      "source": 1,
      "x": 3127,
      "y": 268,
      "width": 58,
      "height": 240,
      "kind": "chip",
      "ref": "6D",
      "by": "tool",
      "score": 0.756
    },
    {
      "source": 1,
      "x": 3126,
      "y": 713,
      "width": 58,
      "height": 240,
      "kind": "chip",
      "ref": "6D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 505,
      "y": 665,
      "width": 88,
      "height": 182,
      "kind": "chip",
      "ref": "14A",
      "by": "tool",
      "score": 0.745
    },
    {
      "source": 1,
      "x": 504,
      "y": 960,
      "width": 88,
      "height": 182,
      "kind": "chip",
      "ref": "14A",
      "by": "tool",
      "score": 0.526
    },
    {
      "source": 1,
      "x": 3123,
      "y": 1595,
      "width": 59,
      "height": 238,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0.694
    },
    {
      "source": 1,
      "x": 503,
      "y": 1724,
      "width": 87,
      "height": 181,
      "kind": "chip",
      "ref": "16A",
      "by": "tool",
      "score": 0.422
    },
    {
      "source": 1,
      "x": 503,
      "y": 1961,
      "width": 87,
      "height": 179,
      "kind": "chip",
      "ref": "16A",
      "by": "tool",
      "score": 0.485
    },
    {
      "source": 1,
      "x": 975,
      "y": 1286,
      "width": 58,
      "height": 352,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.515
    },
    {
      "source": 1,
      "x": 3126,
      "y": 1157,
      "width": 58,
      "height": 237,
      "kind": "chip",
      "ref": "12D",
      "by": "tool",
      "score": 0.729
    },
    {
      "source": 1,
      "x": 1118,
      "y": 2108,
      "width": 59,
      "height": 122,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.364
    },
    {
      "source": 1,
      "x": 978,
      "y": 532,
      "width": 58,
      "height": 123,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1740,
      "y": 1082,
      "width": 58,
      "height": 120,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1563,
      "y": 1388,
      "width": 57,
      "height": 121,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 143,
        "sheetNumber": "4A21",
        "revision": "1121.C,D",
        "title": "PANEL CONTROL",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322386-1.jpg",
        "catalogueFile": "322386/322386-Component Side - PCB Version D old.jpg",
        "side": "component",
        "version": "D",
        "variant": "old",
        "caption": "Component side, PCB version D, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322386-2.jpg",
        "catalogueFile": "322386/322386-Solder Side - PCB Version D old.jpg",
        "side": "solder",
        "version": "D",
        "variant": "old",
        "caption": "Solder side, PCB version D, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322386-3.jpg",
        "catalogueFile": "322386/322386-Component Side - PCB Version D new.jpg",
        "side": "component",
        "version": "D",
        "variant": "new",
        "caption": "Component side, PCB version D, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322386-4.jpg",
        "catalogueFile": "322386/322386-Solder Side - PCB Version D new.jpg",
        "side": "solder",
        "version": "D",
        "variant": "new",
        "caption": "Solder side, PCB version D, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322386.html",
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
      "x": 1975,
      "y": 549,
      "width": 87,
      "height": 331,
      "kind": "chip",
      "code": "14D",
      "type": "7442",
      "readBy": "a person, 2026-12-24",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "decoder, type written in the block",
      "found": {
        "x": 1967,
        "y": 495,
        "width": 110,
        "height": 438
      }
    },
    {
      "source": 1,
      "x": 2918,
      "y": 1083,
      "width": 88,
      "height": 354,
      "kind": "chip",
      "code": "12E",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.868,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "selector, type written in the block",
      "found": {
        "x": 2923,
        "y": 1028,
        "width": 86,
        "height": 460
      }
    },
    {
      "source": 1,
      "x": 2919,
      "y": 194,
      "width": 90,
      "height": 360,
      "kind": "chip",
      "code": "6E",
      "type": "74157",
      "score": 0.867,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "selector, type written in the block",
      "found": {
        "x": 2921,
        "y": 135,
        "width": 83,
        "height": 470
      }
    },
    {
      "source": 1,
      "x": 2917,
      "y": 640,
      "width": 91,
      "height": 357,
      "kind": "chip",
      "code": "8E",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.859,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "selector, type written in the block",
      "found": {
        "x": 2919,
        "y": 599,
        "width": 86,
        "height": 438
      }
    },
    {
      "source": 1,
      "x": 2915,
      "y": 1522,
      "width": 89,
      "height": 354,
      "kind": "chip",
      "code": "14E",
      "type": "74157",
      "score": 0.835,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "selector, type written in the block",
      "found": {
        "x": 2921,
        "y": 1483,
        "width": 83,
        "height": 423
      }
    },
    {
      "source": 1,
      "x": 1976,
      "y": 164,
      "width": 88,
      "height": 328,
      "kind": "chip",
      "code": "10E",
      "type": "7442",
      "score": 0.825,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "decoder, type written in the block",
      "found": {
        "x": 1981,
        "y": 140,
        "width": 82,
        "height": 372
      }
    },
    {
      "source": 1,
      "x": 3127,
      "y": 268,
      "width": 58,
      "height": 240,
      "kind": "chip",
      "code": "6D",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.756,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of the bus driver, type written in the block",
      "found": {
        "x": 3123,
        "y": 194,
        "width": 72,
        "height": 384
      }
    },
    {
      "source": 1,
      "x": 505,
      "y": 665,
      "width": 88,
      "height": 182,
      "kind": "chip",
      "code": "14A",
      "type": "74120",
      "readBy": "a person, 2026-12-24",
      "score": 0.745,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual pulse synchronizer, type written in the block",
      "found": {
        "x": 504,
        "y": 605,
        "width": 91,
        "height": 298
      }
    },
    {
      "source": 1,
      "x": 3126,
      "y": 713,
      "width": 58,
      "height": 240,
      "kind": "chip",
      "code": "8D",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of the bus driver, type written in the block",
      "found": {
        "x": 3116,
        "y": 722,
        "width": 76,
        "height": 336
      }
    },
    {
      "source": 1,
      "x": 3123,
      "y": 1595,
      "width": 59,
      "height": 238,
      "kind": "chip",
      "code": "8D",
      "type": "8097",
      "score": 0.694,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of the bus driver, type written in the block",
      "found": {
        "x": 3121,
        "y": 1535,
        "width": 66,
        "height": 342
      }
    },
    {
      "source": 1,
      "x": 503,
      "y": 1724,
      "width": 87,
      "height": 181,
      "kind": "chip",
      "code": "16A",
      "type": "74120",
      "score": 0.422,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual pulse synchronizer, type written in the block",
      "found": {
        "x": 502,
        "y": 1690,
        "width": 88,
        "height": 241
      }
    },
    {
      "source": 1,
      "x": 504,
      "y": 960,
      "width": 88,
      "height": 182,
      "kind": "chip",
      "code": "14A",
      "type": "74120",
      "readBy": "a person, 2026-12-24",
      "score": 0.526,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual pulse synchronizer, type written in the block",
      "found": {
        "x": 502,
        "y": 932,
        "width": 89,
        "height": 229
      }
    },
    {
      "source": 1,
      "x": 503,
      "y": 1961,
      "width": 87,
      "height": 179,
      "kind": "chip",
      "code": "16A",
      "type": "74120",
      "score": 0.485,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual pulse synchronizer, type written in the block",
      "found": {
        "x": 503,
        "y": 1933,
        "width": 87,
        "height": 227
      }
    },
    {
      "source": 1,
      "x": 975,
      "y": 1286,
      "width": 58,
      "height": 352,
      "kind": "chip",
      "code": "12B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.515,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, type written in the block",
      "found": {
        "x": 975,
        "y": 1312,
        "width": 61,
        "height": 292
      }
    },
    {
      "source": 1,
      "x": 3126,
      "y": 1157,
      "width": 58,
      "height": 237,
      "kind": "chip",
      "code": "12D",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.729,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, type written in the block",
      "found": {
        "x": 3128,
        "y": 1135,
        "width": 59,
        "height": 294
      }
    },
    {
      "source": 1,
      "x": 1118,
      "y": 2108,
      "width": 59,
      "height": 122,
      "kind": "chip",
      "code": "4A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of the bus driver, type written in the block",
      "found": {
        "x": 1118,
        "y": 2078,
        "width": 65,
        "height": 200
      }
    },
    {
      "source": 1,
      "x": 710,
      "y": 1198,
      "width": 58,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "8B",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 710,
        "y": 1193,
        "width": 63,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1446,
      "y": 992,
      "width": 59,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "8B",
      "score": 0.409,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1447,
        "y": 988,
        "width": 62,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 531,
      "y": 1313,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "14B",
      "readBy": "a person, 2026-12-24",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate; the pins 2, 3, 4, 5 to 6 and 13, 1, 10, 9 to 8 are those of a 7451; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 529,
        "y": 1330,
        "width": 44,
        "height": 94
      }
    },
    {
      "source": 1,
      "x": 1121,
      "y": 1198,
      "width": 59,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "8B",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1094,
        "y": 1198,
        "width": 71,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1299,
      "y": 756,
      "width": 58,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1299,
        "y": 758,
        "width": 63,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1327,
      "y": 1417,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "readBy": "a person, 2026-12-24",
      "score": 0.507,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1323,
        "y": 1400,
        "width": 44,
        "height": 93
      }
    },
    {
      "source": 1,
      "x": 1299,
      "y": 1036,
      "width": 58,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0.417,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1300,
        "y": 1033,
        "width": 61,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 828,
      "y": 1094,
      "width": 30,
      "height": 121,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 811,
        "y": 1109,
        "width": 48,
        "height": 84
      }
    },
    {
      "source": 1,
      "x": 1299,
      "y": 903,
      "width": 58,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0.362,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1300,
        "y": 902,
        "width": 61,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 711,
      "y": 397,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "readBy": "a person, 2026-12-24",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 694,
        "y": 364,
        "width": 51,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 1384,
      "y": 1769,
      "width": 58,
      "height": 120,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "14B",
      "readBy": "a person, 2026-12-24",
      "score": 0.422,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate; the pins 2, 3, 4, 5 to 6 and 13, 1, 10, 9 to 8 are those of a 7451; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1381,
        "y": 1788,
        "width": 43,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 1149,
      "y": 1784,
      "width": 58,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "8B",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1148,
        "y": 1784,
        "width": 61,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1619,
      "y": 1962,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.476,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1605,
        "y": 1930,
        "width": 50,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 1298,
      "y": 1154,
      "width": 58,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "10B",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1301,
        "y": 1152,
        "width": 58,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 826,
      "y": 1505,
      "width": 30,
      "height": 90,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "readBy": "a person, 2026-12-24",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 822,
        "y": 1510,
        "width": 39,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 2210,
      "y": 935,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "readBy": "a person, 2026-12-24",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2189,
        "y": 922,
        "width": 43,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 942,
      "y": 1916,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 932,
        "y": 1892,
        "width": 45,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 710,
      "y": 888,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "10A",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 691,
        "y": 877,
        "width": 46,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1446,
      "y": 770,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "readBy": "a person, 2026-12-24",
      "score": 0.379,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1437,
        "y": 743,
        "width": 43,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1384,
      "y": 1975,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "readBy": "a person, 2026-12-24",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1383,
        "y": 1966,
        "width": 37,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 1427,
      "y": 1263,
      "width": 54,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the upper half of the NAND gate 10C and the wires above it; the gate has its own box"
    },
    {
      "source": 1,
      "x": 1445,
      "y": 1169,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "readBy": "a person, 2026-12-24",
      "score": 0.385,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1438,
        "y": 1176,
        "width": 49,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1706,
      "y": 1573,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "readBy": "a person, 2026-12-24",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1694,
        "y": 1548,
        "width": 41,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 594,
      "y": 235,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 581,
        "y": 229,
        "width": 42,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 796,
      "y": 1832,
      "width": 53,
      "height": 52,
      "kind": "gate",
      "gate": "buffer",
      "code": "1B",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the crossing wires between two gates of a latch, no symbol"
    },
    {
      "source": 1,
      "x": 1410,
      "y": 835,
      "width": 57,
      "height": 46,
      "kind": "gate",
      "gate": "buffer",
      "code": "10B",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the crossing wires between two gates of a latch, no symbol"
    },
    {
      "source": 1,
      "x": 828,
      "y": 976,
      "width": 29,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "readBy": "a person, 2026-12-24",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 818,
        "y": 952,
        "width": 43,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1593,
      "y": 1552,
      "width": 26,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1591,
        "y": 1547,
        "width": 37,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 795,
      "y": 573,
      "width": 62,
      "height": 41,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the crossing wires between two gates of a latch, no symbol"
    },
    {
      "source": 1,
      "x": 826,
      "y": 1886,
      "width": 29,
      "height": 91,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 821,
        "y": 1904,
        "width": 42,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1411,
      "y": 1239,
      "width": 55,
      "height": 44,
      "kind": "gate",
      "gate": "buffer",
      "code": "1D",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the crossing wires between two gates of a latch, no symbol"
    },
    {
      "source": 1,
      "x": 1408,
      "y": 1789,
      "width": 37,
      "height": 65,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "14A",
      "type": "74120",
      "readBy": "carried from chip box 8 at 14A, settled by a person",
      "score": 0.369,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the right half of the AND-OR-INVERT gate 14B; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 1434,
      "y": 1146,
      "width": 41,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the upper half of the NAND gate 10C and the space above it; the gate has its own box"
    },
    {
      "source": 1,
      "x": 705,
      "y": 2224,
      "width": 30,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.373,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 698,
        "y": 2205,
        "width": 40,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 977,
      "y": 1102,
      "width": 42,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a wire beside the circled pin 70, no symbol"
    },
    {
      "source": 1,
      "x": 1444,
      "y": 1415,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1444,
        "y": 1418,
        "width": 36,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1502,
      "y": 1902,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.564,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1502,
        "y": 1901,
        "width": 34,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1594,
      "y": 341,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.455,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1593,
        "y": 341,
        "width": 37,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1594,
      "y": 579,
      "width": 28,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1593,
        "y": 579,
        "width": 35,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1432,
      "y": 874,
      "width": 53,
      "height": 40,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the upper half of the NAND gate 10C and the wires above it; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2210,
      "y": 1038,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2210,
        "y": 1038,
        "width": 33,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 853,
      "y": 2139,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "readBy": "a person, 2026-12-24",
      "score": 0.514,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 854,
        "y": 2138,
        "width": 33,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1527,
      "y": 2269,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1530,
        "y": 2271,
        "width": 34,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 997,
      "y": 2224,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "score": 0.472,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 999,
        "y": 2227,
        "width": 37,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1595,
      "y": 223,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.601,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1595,
        "y": 227,
        "width": 38,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2327,
      "y": 948,
      "width": 30,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "readBy": "a person, 2026-12-24",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2325,
        "y": 948,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 710,
      "y": 233,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.606,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 712,
        "y": 238,
        "width": 35,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 535,
      "y": 413,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "10A",
      "score": 0.615,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 535,
        "y": 409,
        "width": 29,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1594,
      "y": 459,
      "width": 28,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.572,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1594,
        "y": 461,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 826,
      "y": 1768,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 819,
        "y": 1754,
        "width": 39,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 415,
      "y": 1329,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 416,
        "y": 1333,
        "width": 35,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 678,
      "y": 1342,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.566,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 680,
        "y": 1349,
        "width": 35,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 526,
      "y": 1295,
      "width": 33,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the upper left corner of the AND-OR-INVERT gate 14B; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 1445,
      "y": 1286,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "readBy": "a person, 2026-12-24",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1446,
        "y": 1289,
        "width": 30,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 826,
      "y": 1650,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "readBy": "a person, 2026-12-24",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 827,
        "y": 1652,
        "width": 29,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1265,
      "y": 2270,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "10A",
      "readBy": "a person, 2026-12-24",
      "score": 0.745,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1267,
        "y": 2272,
        "width": 29,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1534,
      "y": 1420,
      "width": 31,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "score": 0.349,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin numbers 1 and 3 at the left edge of the buffer block 8C; the block has its own box"
    },
    {
      "source": 1,
      "x": 947,
      "y": 769,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 939,
        "y": 757,
        "width": 38,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 830,
      "y": 442,
      "width": 30,
      "height": 122,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0.493,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 831,
        "y": 478,
        "width": 28,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1446,
      "y": 889,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "readBy": "a person, 2026-12-24",
      "score": 0.606,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1447,
        "y": 896,
        "width": 30,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1418,
      "y": 1182,
      "width": 30,
      "height": 39,
      "kind": "gate",
      "gate": "nand",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 2 beside the NAND gate 10C, no symbol"
    },
    {
      "source": 1,
      "x": 978,
      "y": 532,
      "width": 58,
      "height": 123,
      "kind": "chip",
      "code": "8C",
      "type": "7417",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "two of the six buffers of the pack drawn as one block, type written in the block"
    },
    {
      "source": 1,
      "x": 1740,
      "y": 1082,
      "width": 58,
      "height": 120,
      "kind": "chip",
      "code": "8C",
      "type": "7417",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "two of the six buffers of the pack drawn as one block, type written in the block"
    },
    {
      "source": 1,
      "x": 1563,
      "y": 1388,
      "width": 57,
      "height": 121,
      "kind": "chip",
      "code": "8C",
      "type": "7417",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "two of the six buffers of the pack drawn as one block, type written in the block"
    },
    {
      "source": 1,
      "x": 3126,
      "y": 713,
      "width": 58,
      "height": 240,
      "kind": "chip",
      "code": "6D",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one part of the bus driver, type written in the block"
    },
    {
      "source": 1,
      "x": 829,
      "y": 621,
      "width": 30,
      "height": 93,
      "kind": "gate",
      "code": "18A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; no type at the symbol and no parts list on the drawing, type left empty"
    }
  ]
}
