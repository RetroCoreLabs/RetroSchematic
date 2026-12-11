{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 13,
    "modified": "2026-12-11T00:43:35Z"
  },
  "sheet": {
    "id": "2A57",
    "title": "PROCESS-OUTPUT",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 71
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1057",
    "partNumber": "322056",
    "title": "Process Output",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "16 bits process output. A lot of the MCA255 optocouplers are missing on the PCB version III. The pull up resistor packages have also been replaced. Not connected to any interrupt level. Upto three interface cards can be installed PROCESS OUTPUT",
    "printVersion": "III",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "I",
        "eco": "1"
      },
      {
        "print": "III",
        "eco": "0"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 148
      },
      "layers": 2
    },
    "switches": [
      {
        "text": "First device number (position C3), binary value (missing entries are illegal) InterfaceDEVNOSW8SW7SW6SW5SW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "MCA255",
        "description": "optocouplers x 17 pieces.",
        "url": "http://sintran.com/library/libother/extern/MCA230_to_MCA255.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1057-process-output-files/sources/2A57-p71.png",
      "title": "2A57 PROCESS-OUTPUT (book page 71)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 71,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 71,
        "sheetNumber": "2A57",
        "revision": "1057/III",
        "title": "PROCESS-OUTPUT",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-1.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-2.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-3.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-4.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-5.jpg",
        "side": "component",
        "version": "III",
        "variant": "defect",
        "caption": "Component side, PCB version III, defect"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-6.jpg",
        "side": "solder",
        "version": "III",
        "variant": "defect",
        "caption": "Solder side, PCB version III, defect"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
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
        "text": "No interrupt: 1057 PROCESS-OUTPUT: the IDENT chain (pin 7 -> 6) and GRANT chain (pin 9 -> 8) are wired straight through, so the card takes no part in interrupts (proven from the drawing, p71; catalogue agrees).",
        "source": "NORD-10 drawings book or ND-06.012.01, as the text says",
        "confidence": "proven"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 1042,
      "y": 783,
      "width": 91,
      "height": 342,
      "kind": "chip",
      "code": "5A",
      "type": "74174",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.948,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1042,
        "y": 715,
        "width": 88,
        "height": 494
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 500,
      "y": 927,
      "width": 93,
      "height": 524,
      "kind": "chip",
      "code": "9A",
      "type": "8160",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 500,
        "y": 1033,
        "width": 91,
        "height": 458
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 501,
      "y": 292,
      "width": 91,
      "height": 445,
      "kind": "chip",
      "code": "9B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1048,
      "y": 1256,
      "width": 82,
      "height": 339,
      "kind": "chip",
      "code": "7A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.939,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1039,
        "y": 1224,
        "width": 94,
        "height": 404
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1043,
      "y": 304,
      "width": 84,
      "height": 349,
      "kind": "chip",
      "code": "3A",
      "type": "74174",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.926,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1043,
        "y": 269,
        "width": 85,
        "height": 443
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 510,
      "y": 1667,
      "width": 49,
      "height": 353,
      "kind": "chip",
      "code": "5D",
      "type": "8098",
      "readBy": "a person, 2026-12-10",
      "score": 0.774,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 499,
        "y": 1697,
        "width": 69,
        "height": 283
      }
    },
    {
      "source": 1,
      "x": 500,
      "y": 1721,
      "width": 67,
      "height": 57,
      "kind": "gate",
      "gate": "buffer",
      "code": "5D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.522,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1302,
      "y": 1532,
      "width": 57,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.467,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1302,
        "y": 1532,
        "width": 57,
        "height": 61
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1210,
      "y": 1352,
      "width": 50,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.406,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1212,
      "y": 888,
      "width": 51,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1207,
      "y": 527,
      "width": 55,
      "height": 74,
      "kind": "gate",
      "gate": "and",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.432,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1207,
        "y": 527,
        "width": 55,
        "height": 62
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1212,
      "y": 762,
      "width": 52,
      "height": 73,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1212,
        "y": 762,
        "width": 53,
        "height": 63
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1210,
      "y": 1000,
      "width": 49,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.39,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1303,
      "y": 1299,
      "width": 54,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.409,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1303,
        "y": 1299,
        "width": 53,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1298,
      "y": 351,
      "width": 57,
      "height": 72,
      "kind": "gate",
      "gate": "and",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.421,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1298,
        "y": 351,
        "width": 57,
        "height": 54
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1302,
      "y": 1416,
      "width": 57,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.429,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1302,
        "y": 1416,
        "width": 57,
        "height": 52
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1303,
      "y": 590,
      "width": 51,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.482,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1303,
        "y": 590,
        "width": 53,
        "height": 54
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1305,
      "y": 946,
      "width": 49,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.43,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1305,
        "y": 946,
        "width": 50,
        "height": 55
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1218,
      "y": 297,
      "width": 49,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.461,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1218,
        "y": 297,
        "width": 47,
        "height": 58
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1212,
      "y": 416,
      "width": 50,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1212,
        "y": 416,
        "width": 45,
        "height": 59
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1303,
      "y": 1066,
      "width": 52,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1303,
        "y": 1066,
        "width": 47,
        "height": 55
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1304,
      "y": 476,
      "width": 49,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.463,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1304,
        "y": 476,
        "width": 45,
        "height": 52
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1215,
      "y": 1242,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.68,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1217,
        "y": 1249,
        "width": 42,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1304,
      "y": 828,
      "width": 50,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.422,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1306,
        "y": 838,
        "width": 40,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    }
  ]
}
