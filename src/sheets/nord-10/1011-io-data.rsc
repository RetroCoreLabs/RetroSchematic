{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-11-29T22:39:42Z"
  },
  "sheet": {
    "id": "2A11",
    "title": "IO DATA",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 14
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1011",
    "partNumber": "322010",
    "title": "I/O Data",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "The I/O data buffer.",
    "printVersion": "II",
    "ecoVersion": "1",
    "printVersions": [
      {
        "print": "II",
        "eco": "1"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1011-io-data-files/sources/2A11-p14.png",
      "title": "2A11/II IO DATA (book page 14)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 14,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 14,
        "sheetNumber": "2A11/II",
        "revision": "1011/II",
        "title": "IO DATA",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322010-1.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322010-2.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322010.html",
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
      "x": 1385,
      "y": 125,
      "width": 99,
      "height": 465,
      "kind": "chip",
      "code": "8D",
      "type": "74175",
      "score": 0.817,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 307,
      "y": 1972,
      "width": 103,
      "height": 436,
      "kind": "chip",
      "code": "6D",
      "type": "7475",
      "score": 0.623,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3056,
      "y": 1083,
      "width": 100,
      "height": 422,
      "kind": "chip",
      "code": "8D",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2573,
      "y": 620,
      "width": 91,
      "height": 453,
      "kind": "chip",
      "code": "4D",
      "score": 0.599,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2153,
      "y": 154,
      "width": 91,
      "height": 449,
      "kind": "chip",
      "code": "8C",
      "type": "74S74",
      "score": 0.742,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2246,
      "y": 1087,
      "width": 88,
      "height": 455,
      "kind": "chip",
      "code": "18A",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 880,
      "y": 148,
      "width": 92,
      "height": 435,
      "kind": "chip",
      "code": "14A",
      "type": "8820",
      "score": 0.544,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 307,
      "y": 1081,
      "width": 94,
      "height": 425,
      "kind": "chip",
      "code": "2D",
      "type": "7475",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 307,
      "y": 1535,
      "width": 94,
      "height": 413,
      "kind": "chip",
      "code": "4D",
      "type": "7475",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2246,
      "y": 1537,
      "width": 89,
      "height": 434,
      "kind": "chip",
      "code": "18B",
      "type": "8820",
      "score": 0.467,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 882,
      "y": 627,
      "width": 88,
      "height": 430,
      "kind": "chip",
      "code": "4B",
      "type": "8820",
      "score": 0.446,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1714,
      "y": 627,
      "width": 87,
      "height": 430,
      "kind": "chip",
      "code": "14C",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1384,
      "y": 648,
      "width": 92,
      "height": 396,
      "kind": "chip",
      "code": "2C",
      "type": "8831",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2245,
      "y": 1995,
      "width": 90,
      "height": 398,
      "kind": "chip",
      "code": "8C",
      "type": "8820",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1773,
      "y": 153,
      "width": 82,
      "height": 426,
      "kind": "chip",
      "code": "8A",
      "score": 0.55,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 706,
      "y": 1548,
      "width": 82,
      "height": 421,
      "kind": "chip",
      "code": "4A",
      "type": "8831",
      "score": 0.637,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1093,
      "y": 2024,
      "width": 91,
      "height": 373,
      "kind": "chip",
      "code": "6C",
      "score": 0.513,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 549,
      "y": 663,
      "width": 90,
      "height": 367,
      "kind": "chip",
      "code": "12B",
      "type": "8831",
      "score": 0.59,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1092,
      "y": 1145,
      "width": 85,
      "height": 371,
      "kind": "chip",
      "code": "2C",
      "score": 0.621,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2245,
      "y": 660,
      "width": 83,
      "height": 372,
      "kind": "chip",
      "code": "2D",
      "type": "8831",
      "score": 0.754,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1094,
      "y": 1586,
      "width": 81,
      "height": 377,
      "kind": "chip",
      "code": "4C",
      "type": "7417",
      "score": 0.573,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2725,
      "y": 1141,
      "width": 91,
      "height": 330,
      "kind": "chip",
      "code": "16D",
      "type": "8831",
      "score": 0.675,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 549,
      "y": 204,
      "width": 90,
      "height": 332,
      "kind": "chip",
      "code": "12A",
      "type": "8831",
      "score": 0.75,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 706,
      "y": 1130,
      "width": 80,
      "height": 368,
      "kind": "chip",
      "code": "2A",
      "type": "8831",
      "score": 0.632,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1925,
      "y": 2028,
      "width": 81,
      "height": 341,
      "kind": "chip",
      "code": "16C",
      "score": 0.572,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1394,
      "y": 1134,
      "width": 80,
      "height": 343,
      "kind": "chip",
      "code": "2B",
      "type": "8831",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1394,
      "y": 2030,
      "width": 81,
      "height": 336,
      "kind": "chip",
      "code": "6B",
      "type": "8831",
      "score": 0.502,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1927,
      "y": 1110,
      "width": 86,
      "height": 312,
      "kind": "chip",
      "code": "16A",
      "score": 0.626,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1927,
      "y": 1542,
      "width": 80,
      "height": 329,
      "kind": "chip",
      "code": "6B",
      "score": 0.73,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 710,
      "y": 2034,
      "width": 80,
      "height": 329,
      "kind": "chip",
      "code": "6A",
      "type": "8831",
      "score": 0.591,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2455,
      "y": 163,
      "width": 87,
      "height": 301,
      "kind": "chip",
      "code": "8B",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1394,
      "y": 1588,
      "width": 80,
      "height": 323,
      "kind": "chip",
      "code": "4B",
      "type": "8831",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2243,
      "y": 1137,
      "width": 94,
      "height": 203,
      "kind": "gate",
      "gate": "other",
      "code": "18A",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2245,
      "y": 1578,
      "width": 91,
      "height": 191,
      "kind": "gate",
      "gate": "other",
      "code": "18B",
      "score": 0.461,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 706,
      "y": 1577,
      "width": 88,
      "height": 194,
      "kind": "gate",
      "gate": "other",
      "code": "4A",
      "score": 0.439,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2448,
      "y": 191,
      "width": 92,
      "height": 181,
      "kind": "gate",
      "gate": "other",
      "code": "8B",
      "score": 0.451,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1394,
      "y": 1141,
      "width": 88,
      "height": 187,
      "kind": "gate",
      "gate": "other",
      "code": "2B",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 705,
      "y": 2034,
      "width": 89,
      "height": 177,
      "kind": "gate",
      "gate": "other",
      "code": "6A",
      "score": 0.471,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 704,
      "y": 1148,
      "width": 84,
      "height": 172,
      "kind": "gate",
      "gate": "other",
      "code": "2A",
      "score": 0.472,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1394,
      "y": 1589,
      "width": 82,
      "height": 170,
      "kind": "gate",
      "gate": "other",
      "code": "4B",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
