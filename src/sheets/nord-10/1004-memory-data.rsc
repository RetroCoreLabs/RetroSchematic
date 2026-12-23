{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 7,
    "modified": "2026-12-23T23:12:25Z"
  },
  "sheet": {
    "id": "2A04",
    "title": "MEMORY DATA",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 7
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1004",
    "partNumber": "322003",
    "title": "Memory Data",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Memory data.",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1004-memory-data-files/sources/2A04-p7.png",
      "title": "2A04 MEMORY DATA (book page 7)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 7,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 7,
        "sheetNumber": "2A04",
        "revision": "1004",
        "title": "MEMORY DATA",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322003-1.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322003-2.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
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
      "x": 1505,
      "y": 432,
      "width": 150,
      "height": 330,
      "kind": "chip",
      "code": "15A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.735,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1516,
        "y": 362,
        "width": 141,
        "height": 479
      }
    },
    {
      "source": 1,
      "x": 1505,
      "y": 1325,
      "width": 150,
      "height": 325,
      "kind": "chip",
      "code": "18A",
      "type": "8831",
      "score": 0.703,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1512,
        "y": 1263,
        "width": 141,
        "height": 469
      }
    },
    {
      "source": 1,
      "x": 1505,
      "y": 878,
      "width": 150,
      "height": 327,
      "kind": "chip",
      "code": "15B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.709,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1510,
        "y": 838,
        "width": 144,
        "height": 432
      }
    },
    {
      "source": 1,
      "x": 1505,
      "y": 1770,
      "width": 150,
      "height": 325,
      "kind": "chip",
      "code": "18B",
      "type": "8831",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1513,
        "y": 1721,
        "width": 138,
        "height": 441
      }
    },
    {
      "source": 1,
      "x": 2192,
      "y": 1878,
      "width": 150,
      "height": 330,
      "kind": "chip",
      "code": "5D",
      "type": "8831",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 2197,
        "y": 1841,
        "width": 137,
        "height": 409
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 1609,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.537,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 672,
        "y": 1593,
        "width": 45,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 2371,
      "y": 857,
      "width": 56,
      "height": 67,
      "kind": "gate",
      "gate": "other",
      "code": "2C",
      "score": 0.758,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 677,
      "y": 896,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.485,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 671,
        "y": 885,
        "width": 45,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 451,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 660,
        "y": 433,
        "width": 45,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 2370,
      "y": 474,
      "width": 57,
      "height": 63,
      "kind": "gate",
      "gate": "other",
      "code": "2C",
      "score": 0.648,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2481,
      "y": 1414,
      "width": 57,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "1 pk 7437 in the parts list"
    },
    {
      "source": 1,
      "x": 2192,
      "y": 1077,
      "width": 54,
      "height": 66,
      "kind": "gate",
      "gate": "other",
      "code": "5B",
      "score": 0.643,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2193,
      "y": 605,
      "width": 53,
      "height": 67,
      "kind": "gate",
      "gate": "other",
      "code": "2B",
      "score": 0.811,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 677,
      "y": 1520,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "12A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 677,
        "y": 1523,
        "width": 65,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 1074,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 679,
        "y": 1058,
        "width": 46,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 1698,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.649,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 672,
        "y": 1689,
        "width": 43,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 2483,
      "y": 1653,
      "width": 54,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.547,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "1 pk 7437 in the parts list"
    },
    {
      "source": 1,
      "x": 677,
      "y": 1252,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 672,
        "y": 1246,
        "width": 43,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 1341,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 672,
        "y": 1335,
        "width": 43,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 1431,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.619,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 673,
        "y": 1421,
        "width": 41,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 985,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.594,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 673,
        "y": 982,
        "width": 42,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 718,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.552,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 671,
        "y": 718,
        "width": 46,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2195,
      "y": 816,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "gate": "other",
      "code": "5B",
      "score": 0.724,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 677,
      "y": 807,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 674,
        "y": 798,
        "width": 40,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 2184,
      "y": 1414,
      "width": 53,
      "height": 55,
      "kind": "gate",
      "gate": "and",
      "score": 0.65,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "gate drawn without code and without pin numbers, output to an empty circle; nothing written, so nothing filled in"
    },
    {
      "source": 1,
      "x": 677,
      "y": 1163,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.59,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 670,
        "y": 1155,
        "width": 41,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2195,
      "y": 992,
      "width": 47,
      "height": 61,
      "kind": "gate",
      "gate": "other",
      "code": "5B",
      "score": 0.715,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2374,
      "y": 1042,
      "width": 51,
      "height": 56,
      "kind": "gate",
      "gate": "other",
      "code": "2C",
      "score": 0.748,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2555,
      "y": 565,
      "width": 49,
      "height": 58,
      "kind": "gate",
      "gate": "other",
      "code": "5C",
      "score": 0.662,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2195,
      "y": 905,
      "width": 48,
      "height": 59,
      "kind": "gate",
      "gate": "other",
      "code": "5B",
      "score": 0.75,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 677,
      "y": 1876,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 672,
        "y": 1874,
        "width": 44,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 540,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.731,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 673,
        "y": 537,
        "width": 41,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 629,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.695,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 674,
        "y": 626,
        "width": 41,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 1787,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 673,
        "y": 1786,
        "width": 43,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2195,
      "y": 523,
      "width": 49,
      "height": 54,
      "kind": "gate",
      "gate": "other",
      "code": "2B",
      "score": 0.747,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2855,
      "y": 835,
      "width": 48,
      "height": 55,
      "kind": "gate",
      "gate": "other",
      "code": "5C",
      "score": 0.679,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2555,
      "y": 951,
      "width": 48,
      "height": 55,
      "kind": "gate",
      "gate": "other",
      "code": "5C",
      "score": 0.718,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2859,
      "y": 682,
      "width": 46,
      "height": 56,
      "kind": "gate",
      "gate": "other",
      "code": "5C",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2199,
      "y": 689,
      "width": 44,
      "height": 58,
      "kind": "gate",
      "gate": "other",
      "code": "2B",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 677,
      "y": 1965,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.698,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 674,
        "y": 1963,
        "width": 40,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 468,
      "y": 793,
      "width": 38,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.698,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 467,
      "y": 1593,
      "width": 38,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.622,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2376,
      "y": 660,
      "width": 47,
      "height": 51,
      "kind": "gate",
      "gate": "other",
      "code": "2C",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2188,
      "y": 1662,
      "width": 47,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.706,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "1 pk 7437 in the parts list"
    },
    {
      "source": 1,
      "x": 466,
      "y": 1065,
      "width": 39,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 527,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.614,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 972,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.622,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 470,
      "y": 1683,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.569,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 470,
      "y": 1772,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.642,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 470,
      "y": 1864,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.531,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 1417,
      "width": 35,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.582,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 1240,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.656,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 1149,
      "width": 35,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 470,
      "y": 885,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.613,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 470,
      "y": 1328,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.688,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 618,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 438,
      "width": 35,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.511,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 470,
      "y": 1506,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 707,
      "width": 34,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 470,
      "y": 1958,
      "width": 38,
      "height": 48,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.541,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2189,
      "y": 430,
      "width": 65,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "2B",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty",
      "found": {
        "x": 2201,
        "y": 439,
        "width": 40,
        "height": 39
      }
    }
  ]
}
