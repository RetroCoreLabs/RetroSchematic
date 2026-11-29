{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T21:29:31Z"
  },
  "sheet": {
    "id": "4A37",
    "title": "PS-DATA OUT",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 167
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1137",
    "partNumber": "322071",
    "title": "PS-2 Data Out",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "PS-2 data output.",
    "printVersion": "B",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "B",
        "eco": "_"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322071.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322071.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322071.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322071.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322071.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322071.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322071.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322071.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322071.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322071.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322071.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322071.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1137-ps-data-out-files/sources/4A37-p167.png",
      "title": "4A37 PS-DATA OUT (book page 167)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 167,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 167,
        "sheetNumber": "4A37",
        "revision": "1137.B",
        "title": "PS-DATA OUT",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322071-B1.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322071-B2.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322071.html",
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
      "x": 974,
      "y": 883,
      "width": 128,
      "height": 326,
      "kind": "chip",
      "code": "6C",
      "type": "74173",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 990,
      "y": 148,
      "width": 105,
      "height": 363,
      "kind": "chip",
      "code": "6A",
      "type": "74173",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 977,
      "y": 536,
      "width": 122,
      "height": 308,
      "kind": "chip",
      "code": "6B",
      "type": "74191",
      "score": 0.39,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 411,
      "y": 1257,
      "width": 118,
      "height": 259,
      "kind": "chip",
      "code": "3D",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 417,
      "y": 904,
      "width": 106,
      "height": 269,
      "kind": "chip",
      "code": "3C",
      "type": "74173",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 980,
      "y": 1275,
      "width": 109,
      "height": 247,
      "kind": "chip",
      "code": "6D",
      "type": "74173",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 422,
      "y": 559,
      "width": 104,
      "height": 246,
      "kind": "chip",
      "code": "3B",
      "type": "74173",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 425,
      "y": 200,
      "width": 98,
      "height": 244,
      "kind": "chip",
      "code": "3A",
      "type": "74173",
      "score": 0.772,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1560,
      "y": 1340,
      "width": 61,
      "height": 301,
      "kind": "chip",
      "code": "12B",
      "score": 0.594,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2954,
      "y": 406,
      "width": 64,
      "height": 273,
      "kind": "chip",
      "code": "17A",
      "score": 0.769,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1563,
      "y": 177,
      "width": 68,
      "height": 243,
      "kind": "chip",
      "code": "2A",
      "score": 0.472,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2244,
      "y": 181,
      "width": 66,
      "height": 243,
      "kind": "chip",
      "code": "12C",
      "score": 0.505,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2236,
      "y": 1379,
      "width": 68,
      "height": 231,
      "kind": "chip",
      "code": "12D",
      "score": 0.534,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2955,
      "y": 655,
      "width": 62,
      "height": 247,
      "kind": "chip",
      "code": "17C",
      "score": 0.645,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2243,
      "y": 659,
      "width": 62,
      "height": 246,
      "kind": "chip",
      "code": "4C",
      "score": 0.608,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1554,
      "y": 1857,
      "width": 71,
      "height": 209,
      "kind": "chip",
      "code": "14B",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2946,
      "y": 919,
      "width": 74,
      "height": 198,
      "kind": "chip",
      "code": "17B",
      "score": 0.636,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1561,
      "y": 1143,
      "width": 65,
      "height": 222,
      "kind": "chip",
      "code": "12B",
      "score": 0.51,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2950,
      "y": 1145,
      "width": 63,
      "height": 219,
      "kind": "chip",
      "code": "17A",
      "score": 0.572,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2234,
      "y": 1621,
      "width": 65,
      "height": 211,
      "kind": "chip",
      "code": "4D",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2956,
      "y": 218,
      "width": 68,
      "height": 200,
      "kind": "chip",
      "code": "17C",
      "score": 0.682,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1561,
      "y": 935,
      "width": 66,
      "height": 189,
      "kind": "chip",
      "code": "14A",
      "score": 0.612,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1561,
      "y": 702,
      "width": 66,
      "height": 184,
      "kind": "chip",
      "code": "14A",
      "score": 0.527,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1565,
      "y": 434,
      "width": 58,
      "height": 200,
      "kind": "chip",
      "code": "12A",
      "score": 0.541,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2239,
      "y": 1162,
      "width": 62,
      "height": 184,
      "kind": "chip",
      "code": "12D",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2243,
      "y": 927,
      "width": 61,
      "height": 183,
      "kind": "chip",
      "code": "14C",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1558,
      "y": 1651,
      "width": 64,
      "height": 173,
      "kind": "chip",
      "code": "14B",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2237,
      "y": 1906,
      "width": 65,
      "height": 144,
      "kind": "chip",
      "code": "4D",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2245,
      "y": 485,
      "width": 58,
      "height": 128,
      "kind": "chip",
      "code": "12C",
      "score": 0.652,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
