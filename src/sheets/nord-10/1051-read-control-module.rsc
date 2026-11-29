{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-11-29T22:43:28Z"
  },
  "sheet": {
    "id": "2A51",
    "title": "READ CONTROL MODULE",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 65
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1051",
    "partNumber": "322050",
    "title": "Read Control Module",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "SMD read control module.",
    "printVersion": "A",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "A",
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
    "releaseDate": "01. Jan. 1981",
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1051-read-control-module-files/sources/2A51-p65.png",
      "title": "2A51 READ CONTROL MODULE (book page 65)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 65,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 65,
        "sheetNumber": "2A51",
        "revision": "1051",
        "title": "READ CONTROL MODULE",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322050-1.jpg",
        "side": "component",
        "version": "A",
        "caption": "Component side, PCB version A"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322050-2.jpg",
        "side": "solder",
        "version": "A",
        "caption": "Solder side, PCB version A"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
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
      "x": 3208,
      "y": 1217,
      "width": 115,
      "height": 442,
      "kind": "chip",
      "code": "13A",
      "score": 0.778,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 325,
      "y": 890,
      "width": 99,
      "height": 513,
      "kind": "chip",
      "code": "5C",
      "type": "74118",
      "score": 0.915,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2652,
      "y": 1247,
      "width": 124,
      "height": 391,
      "kind": "chip",
      "code": "3C",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 726,
      "y": 905,
      "width": 95,
      "height": 474,
      "kind": "chip",
      "code": "15A",
      "score": 0.905,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1987,
      "y": 1489,
      "width": 94,
      "height": 442,
      "kind": "chip",
      "code": "4C",
      "type": "7411",
      "score": 0.776,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 731,
      "y": 1400,
      "width": 86,
      "height": 460,
      "kind": "chip",
      "code": "6B",
      "score": 0.942,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 326,
      "y": 1423,
      "width": 96,
      "height": 398,
      "kind": "chip",
      "code": "6B",
      "score": 0.855,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 331,
      "y": 329,
      "width": 94,
      "height": 402,
      "kind": "chip",
      "code": "4B",
      "type": "7414",
      "score": 0.89,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 419,
      "y": 2111,
      "width": 149,
      "height": 214,
      "kind": "chip",
      "type": "7413",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1271,
      "y": 2064,
      "width": 93,
      "height": 331,
      "kind": "chip",
      "code": "5D",
      "score": 0.532,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1293,
      "y": 145,
      "width": 75,
      "height": 402,
      "kind": "chip",
      "code": "3B",
      "score": 0.908,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1877,
      "y": 239,
      "width": 106,
      "height": 271,
      "kind": "chip",
      "code": "3D",
      "score": 0.902,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1878,
      "y": 658,
      "width": 111,
      "height": 249,
      "kind": "chip",
      "code": "5D",
      "type": "7474",
      "score": 0.838,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1294,
      "y": 1113,
      "width": 72,
      "height": 338,
      "kind": "chip",
      "code": "7A",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1882,
      "y": 1095,
      "width": 104,
      "height": 230,
      "kind": "chip",
      "code": "7D",
      "score": 0.848,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1295,
      "y": 1609,
      "width": 70,
      "height": 299,
      "kind": "chip",
      "code": "8B",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3200,
      "y": 435,
      "width": 93,
      "height": 222,
      "kind": "chip",
      "code": "15D",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1298,
      "y": 742,
      "width": 57,
      "height": 159,
      "kind": "chip",
      "code": "4A",
      "score": 0.915,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3102,
      "y": 1711,
      "width": 55,
      "height": 164,
      "kind": "gate",
      "gate": "nor",
      "code": "10B",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3227,
      "y": 902,
      "width": 70,
      "height": 71,
      "kind": "gate",
      "gate": "and",
      "code": "11A",
      "score": 0.54,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3176,
      "y": 1001,
      "width": 68,
      "height": 73,
      "kind": "gate",
      "gate": "or",
      "code": "11A",
      "score": 0.39,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 323,
      "y": 784,
      "width": 70,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "score": 0.582,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2959,
      "y": 721,
      "width": 70,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "9A",
      "score": 0.405,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2841,
      "y": 823,
      "width": 65,
      "height": 70,
      "kind": "gate",
      "gate": "or",
      "code": "9A",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2841,
      "y": 949,
      "width": 66,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "9A",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 302,
      "y": 175,
      "width": 54,
      "height": 79,
      "kind": "gate",
      "gate": "nor",
      "code": "11C",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 326,
      "y": 1885,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1825,
      "y": 1855,
      "width": 67,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "score": 0.653,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1795,
      "y": 2169,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2404,
      "y": 1059,
      "width": 43,
      "height": 94,
      "kind": "gate",
      "gate": "nand",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2830,
      "y": 747,
      "width": 65,
      "height": 57,
      "kind": "gate",
      "gate": "and",
      "code": "9A",
      "score": 0.496,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3171,
      "y": 1099,
      "width": 61,
      "height": 54,
      "kind": "gate",
      "gate": "or",
      "code": "1A",
      "score": 0.405,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2649,
      "y": 533,
      "width": 41,
      "height": 80,
      "kind": "gate",
      "gate": "nand",
      "code": "9B",
      "score": 0.501,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3115,
      "y": 814,
      "width": 54,
      "height": 57,
      "kind": "gate",
      "gate": "or",
      "code": "9A",
      "score": 0.598,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2553,
      "y": 1071,
      "width": 42,
      "height": 70,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1843,
      "y": 1756,
      "width": 45,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2405,
      "y": 837,
      "width": 42,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "score": 0.714,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2405,
      "y": 926,
      "width": 42,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "score": 0.686,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2336,
      "y": 2348,
      "width": 52,
      "height": 43,
      "kind": "gate",
      "gate": "nand",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2529,
      "y": 1074,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "score": 0.507,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2292,
      "y": 1657,
      "width": 44,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2409,
      "y": 747,
      "width": 36,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "score": 0.637,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1989,
      "y": 2269,
      "width": 36,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2817,
      "y": 894,
      "width": 42,
      "height": 48,
      "kind": "gate",
      "gate": "or",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2410,
      "y": 569,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "score": 0.591,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2408,
      "y": 660,
      "width": 37,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "score": 0.544,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2075,
      "y": 169,
      "width": 39,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.625,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2078,
      "y": 1330,
      "width": 34,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
