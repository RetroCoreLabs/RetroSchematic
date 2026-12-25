{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 15,
    "modified": "2026-12-25T20:00:42Z"
  },
  "sheet": {
    "id": "2A18",
    "title": "TAPE READER INTERFACE",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 22
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [
    {
      "ref": "14B",
      "type": "74157",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "74S157",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "74191",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "74155",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "74191",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74153",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "8831",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "8831",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "74153",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "7474",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "8831",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "7474",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7486",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "7425",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "7430",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7432",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "7408",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7400",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "7402",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "7438",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7420",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "7413",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "7404",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "7404",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "7474",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "74123",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "10A/1",
      "part": "10A",
      "kind": "nand",
      "inputs": [
        1,
        2,
        3,
        4,
        5,
        6,
        11,
        12
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "4A/1",
      "part": "4A",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "4A/2",
      "part": "4A",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "4A/3",
      "part": "4A",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "4A/4",
      "part": "4A",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "14C/1",
      "part": "14C",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "14C/2",
      "part": "14C",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "14C/3",
      "part": "14C",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "14C/4",
      "part": "14C",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "10C/1",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "10C/2",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "10C/3",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "10C/4",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "4C/1",
      "part": "4C",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "inferred"
    },
    {
      "id": "4C/2",
      "part": "4C",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "4C/3",
      "part": "4C",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "4C/4",
      "part": "4C",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "inferred"
    },
    {
      "id": "2C/1",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "2C/2",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "2C/3",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "2C/4",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "18C/1",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        1,
        2,
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "18C/2",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        9,
        10,
        12,
        13
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "18A/1",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        1,
        2,
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "18A/2",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        9,
        10,
        12,
        13
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "8B/1",
      "part": "8B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "inferred"
    },
    {
      "id": "8B/2",
      "part": "8B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "8B/3",
      "part": "8B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "8B/4",
      "part": "8B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "8B/5",
      "part": "8B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "8B/6",
      "part": "8B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "inferred"
    },
    {
      "id": "2B/1",
      "part": "2B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "inferred"
    },
    {
      "id": "2B/2",
      "part": "2B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "2B/3",
      "part": "2B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "2B/4",
      "part": "2B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "2B/5",
      "part": "2B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "2B/6",
      "part": "2B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "inferred"
    }
  ],
  "nets": [],
  "board": {
    "number": "1018",
    "partNumber": "322017",
    "title": "Tape Reader Interface",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Tape reader interface. Using interrupt level 12. Upto two interface cards can be installed, cards without IDENT switch can only be used a Interface 1. PAPER TAPE READER",
    "printVersion": "VII",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "V",
        "eco": "_"
      },
      {
        "print": "VI",
        "eco": "_"
      },
      {
        "print": "VII",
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
    "switches": [
      {
        "text": "IDENT (position E15), binary value * 2 (missing entries are illegal) InterfaceIDENTSW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1018-tape-reader-interface-files/sources/2A18-p22.png",
      "title": "2A18 TAPE READER INTERFACE (book page 22)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 22,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "1018-tape-reader-interface-files/photos/322017-component-side-V-old.jpg",
      "side": "component",
      "version": "V",
      "variant": "old",
      "caption": "Component side, PCB version V, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-5.jpg on the board's page"
      },
      "chips": [
        {
          "x": 364,
          "y": 212,
          "width": 139,
          "height": 125,
          "code": "2?",
          "state": "rejected",
          "comment": "capacitor and bare board at the top corner - Claude, 2026-12-23"
        },
        {
          "x": 1930,
          "y": 490,
          "width": 100,
          "height": 385,
          "code": "14?",
          "print": "SN74191N 7344",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2145,
          "y": 212,
          "width": 341,
          "height": 192,
          "code": "16?",
          "state": "rejected",
          "comment": "transistor and resistors, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 2210,
          "y": 490,
          "width": 92,
          "height": 350,
          "code": "17?",
          "print": "SN74125N 7339",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box covered this chip and the SN7413N beside it - Claude, 2026-12-23"
        },
        {
          "x": 2290,
          "y": 871,
          "width": 136,
          "height": 186,
          "code": "17?",
          "state": "rejected",
          "comment": "resistor and board - Claude, 2026-12-23"
        },
        {
          "x": 2460,
          "y": 1075,
          "width": 110,
          "height": 345,
          "code": "17?",
          "print": "SN7474N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2185,
          "y": 1568,
          "width": 273,
          "height": 343,
          "code": "16?",
          "state": "rejected",
          "comment": "transistor, wire link and board - Claude, 2026-12-23"
        },
        {
          "x": 2440,
          "y": 1580,
          "width": 130,
          "height": 335,
          "code": "18?",
          "print": "SN7420N 7345",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2460,
          "y": 1980,
          "width": 110,
          "height": 385,
          "code": "18?",
          "print": "FLK 121 123 7312",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "16-pin, print partly hidden by a sticker - Claude, 2026-12-23"
        },
        {
          "x": 2570,
          "y": 539,
          "width": 160,
          "height": 273,
          "code": "19?",
          "state": "rejected",
          "comment": "capacitor and resistor at the edge - Claude, 2026-12-23"
        },
        {
          "x": 2570,
          "y": 1107,
          "width": 160,
          "height": 303,
          "code": "19?",
          "state": "rejected",
          "comment": "bare board at the edge - Claude, 2026-12-23"
        },
        {
          "x": 2570,
          "y": 1594,
          "width": 160,
          "height": 134,
          "code": "19?",
          "state": "rejected",
          "comment": "resistor at the edge - Claude, 2026-12-23"
        },
        {
          "x": 290,
          "y": 500,
          "width": 120,
          "height": 340,
          "code": "2?",
          "print": "SN74S157N 7340",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 565,
          "y": 480,
          "width": 135,
          "height": 350,
          "code": "3?",
          "print": "SN7432N 7340",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 291,
          "y": 947,
          "width": 160,
          "height": 110,
          "code": "2?",
          "state": "rejected",
          "comment": "red capacitor - Claude, 2026-12-23"
        },
        {
          "x": 737,
          "y": 1151,
          "width": 107,
          "height": 157,
          "code": "5?",
          "state": "rejected",
          "comment": "board between the two DM8831N - Claude, 2026-12-23"
        },
        {
          "x": 845,
          "y": 1075,
          "width": 110,
          "height": 415,
          "code": "6?",
          "print": "NS 321 DM8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 824,
          "y": 1308,
          "width": 125,
          "height": 206,
          "code": "6?",
          "state": "rejected",
          "comment": "lower half of the DM8831N, which chip 17 now covers - Claude, 2026-12-23"
        },
        {
          "x": 565,
          "y": 1075,
          "width": 125,
          "height": 415,
          "code": "3?",
          "print": "NS 321 DM8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1390,
          "y": 1080,
          "width": 100,
          "height": 380,
          "code": "10?",
          "print": "SN74153N 7348",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1655,
          "y": 1081,
          "width": 104,
          "height": 378,
          "code": "12?",
          "print": "SN74153N 7348",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1760,
          "y": 1081,
          "width": 142,
          "height": 378,
          "code": "13?",
          "state": "rejected",
          "comment": "board and tracks between two chips - Claude, 2026-12-23"
        },
        {
          "x": 1930,
          "y": 1080,
          "width": 105,
          "height": 375,
          "code": "14?",
          "print": "SN74157N 7405",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1655,
          "y": 1710,
          "width": 105,
          "height": 340,
          "code": "12?",
          "print": "SN74174N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1655,
          "y": 1839,
          "width": 102,
          "height": 209,
          "code": "12?",
          "state": "rejected",
          "comment": "lower half of the SN74174N, which chip 24 now covers - Claude, 2026-12-23"
        },
        {
          "x": 1390,
          "y": 1715,
          "width": 100,
          "height": 340,
          "code": "10?",
          "print": "SN7400N 7406",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 813,
          "y": 1710,
          "width": 154,
          "height": 99,
          "code": "6?",
          "state": "rejected",
          "comment": "top edge of the DM8831N, which chip 28 now covers - Claude, 2026-12-23"
        },
        {
          "x": 840,
          "y": 1715,
          "width": 115,
          "height": 380,
          "code": "6?",
          "print": "NS 321 DM8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1925,
          "y": 1710,
          "width": 105,
          "height": 340,
          "code": "14?",
          "print": "SN7408N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1850,
          "y": 1903,
          "width": 192,
          "height": 192,
          "code": "14?",
          "state": "rejected",
          "comment": "lower half of the SN7408N and board, chip 29 now covers it - Claude, 2026-12-23"
        },
        {
          "x": 570,
          "y": 1715,
          "width": 130,
          "height": 345,
          "code": "4?",
          "print": "SN7402N 74 06",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 290,
          "y": 1715,
          "width": 120,
          "height": 345,
          "code": "2?",
          "print": "SN7438AN 74 06",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1115,
          "y": 1715,
          "width": 110,
          "height": 380,
          "code": "8?",
          "print": "SN74155N 7244",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1115,
          "y": 490,
          "width": 110,
          "height": 345,
          "print": "SN7486N 7331",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1385,
          "y": 490,
          "width": 105,
          "height": 345,
          "print": "SN7430N 7051",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1660,
          "y": 490,
          "width": 100,
          "height": 380,
          "print": "SN74191N 7344",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2480,
          "y": 500,
          "width": 100,
          "height": 325,
          "print": "SN7413N 7245",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 295,
          "y": 1080,
          "width": 115,
          "height": 335,
          "print": "SN7404N 7404",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1120,
          "y": 1085,
          "width": 105,
          "height": 330,
          "print": "SN7404N 7404",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2205,
          "y": 1710,
          "width": 95,
          "height": 340,
          "print": "SN74174N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-solder-side-V-old.jpg",
      "side": "solder",
      "version": "V",
      "variant": "old",
      "caption": "Solder side, PCB version V, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-6.jpg on the board's page"
      }
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-component-side-VI-old.jpg",
      "side": "component",
      "version": "VI",
      "variant": "old",
      "caption": "Component side, PCB version VI, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-7.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2811,
          "y": 1127,
          "width": 120,
          "height": 532,
          "code": "19?",
          "state": "rejected",
          "comment": "resistor and board strip at the right edge - Claude, 2026-12-23"
        },
        {
          "x": 2300,
          "y": 1730,
          "width": 125,
          "height": 365,
          "code": "16?",
          "print": "NS 511 DM5474J",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2580,
          "y": 1595,
          "width": 115,
          "height": 355,
          "code": "18?",
          "print": "SN7420N F7540",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2276,
          "y": 2004,
          "width": 154,
          "height": 145,
          "code": "16?",
          "state": "rejected",
          "comment": "capacitor and wires - Claude, 2026-12-23"
        },
        {
          "x": 2580,
          "y": 2035,
          "width": 120,
          "height": 360,
          "code": "18?",
          "print": "SN74123N F 7532",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2580,
          "y": 470,
          "width": 120,
          "height": 360,
          "code": "18?",
          "print": "SN7413N 7345",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2300,
          "y": 475,
          "width": 115,
          "height": 385,
          "code": "16?",
          "print": "SN74125N 7449",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 630,
          "y": 470,
          "width": 120,
          "height": 355,
          "code": "4?",
          "print": "NS 415 DM7432N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1470,
          "y": 475,
          "width": 115,
          "height": 365,
          "code": "10?",
          "print": "S7441 N7430A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1200,
          "y": 475,
          "width": 105,
          "height": 360,
          "code": "8?",
          "print": "9N86/7486 PCF7519",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 350,
          "y": 490,
          "width": 120,
          "height": 340,
          "code": "2?",
          "print": "SN74S157N 7549",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1745,
          "y": 500,
          "width": 115,
          "height": 350,
          "code": "12?",
          "print": "SN74191N 7537",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2013,
          "y": 501,
          "width": 123,
          "height": 374,
          "code": "14?",
          "print": "SN74191N 7537",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 915,
          "y": 1080,
          "width": 115,
          "height": 395,
          "code": "6?",
          "print": "NS 535 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1200,
          "y": 1080,
          "width": 105,
          "height": 350,
          "code": "8?",
          "print": "9N04/7404 PCF7424",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 350,
          "y": 1075,
          "width": 120,
          "height": 355,
          "code": "2?",
          "print": "9N04/7404 PCF7424",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2580,
          "y": 1075,
          "width": 120,
          "height": 360,
          "code": "18?",
          "print": "NS 509 DM5474J",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 635,
          "y": 1080,
          "width": 115,
          "height": 395,
          "code": "4?",
          "print": "NS 535 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1472,
          "y": 1076,
          "width": 111,
          "height": 396,
          "code": "10?",
          "print": "NS 536 DM74153N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1741,
          "y": 1079,
          "width": 120,
          "height": 393,
          "code": "12?",
          "print": "NS 536 DM74153N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2020,
          "y": 1080,
          "width": 115,
          "height": 395,
          "code": "14?",
          "print": "NS 523 DM74157N 9322",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1465,
          "y": 1730,
          "width": 115,
          "height": 355,
          "code": "10?",
          "print": "9N00/7400 PCF7519",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2020,
          "y": 1735,
          "width": 115,
          "height": 350,
          "code": "14?",
          "print": "SN7408N F7545",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 910,
          "y": 1735,
          "width": 120,
          "height": 395,
          "code": "6?",
          "print": "NS 535 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 630,
          "y": 1730,
          "width": 115,
          "height": 355,
          "code": "4?",
          "print": "9N02/7402 PCF7512",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 345,
          "y": 1735,
          "width": 125,
          "height": 350,
          "code": "2?",
          "print": "NS 415 DM7438N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1185,
          "y": 1741,
          "width": 120,
          "height": 362,
          "code": "8?",
          "print": "SN74155N 7521",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1745,
          "y": 1730,
          "width": 115,
          "height": 365,
          "code": "12?",
          "print": "NS 509 DM5474J",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-solder-side-VI-old.jpg",
      "side": "solder",
      "version": "VI",
      "variant": "old",
      "caption": "Solder side, PCB version VI, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-8.jpg on the board's page"
      }
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-component-side-VII-old.jpg",
      "side": "component",
      "version": "VII",
      "variant": "old",
      "caption": "Component side, PCB version VII, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-1.jpg on the board's page"
      },
      "chips": [
        {
          "x": 1260,
          "y": 855,
          "width": 88,
          "height": 295,
          "code": "12?",
          "print": "NS 704 DM74153N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1460,
          "y": 855,
          "width": 95,
          "height": 295,
          "code": "14?",
          "print": "NS 722 DM74157N 9322",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 850,
          "y": 855,
          "width": 85,
          "height": 260,
          "code": "8?",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "print not readable on the photo - Claude, 2026-12-23"
        },
        {
          "x": 1055,
          "y": 855,
          "width": 88,
          "height": 295,
          "code": "10?",
          "print": "NS 704 DM74153N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1880,
          "y": 1230,
          "width": 90,
          "height": 270,
          "code": "18?",
          "print": "NS 611 DM7420N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1260,
          "y": 1335,
          "width": 88,
          "height": 264,
          "code": "12?",
          "print": "NS 727 DM7474N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1053,
          "y": 1337,
          "width": 88,
          "height": 259,
          "code": "10?",
          "print": "NS 704 DM7400N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1675,
          "y": 1337,
          "width": 88,
          "height": 257,
          "code": "16?",
          "print": "NS 727 DM7474N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 641,
          "y": 1340,
          "width": 86,
          "height": 292,
          "code": "6?",
          "print": "NS 721 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 854,
          "y": 1340,
          "width": 82,
          "height": 292,
          "code": "8?",
          "print": "NS 720 DM74155N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1466,
          "y": 1340,
          "width": 88,
          "height": 255,
          "code": "14?",
          "print": "NS 722 DM7408N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1877,
          "y": 1544,
          "width": 95,
          "height": 297,
          "code": "18?",
          "print": "NS 733 DM74123N",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 225,
          "y": 400,
          "width": 95,
          "height": 300,
          "print": "NS 703 DM74157N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 435,
          "y": 405,
          "width": 90,
          "height": 265,
          "print": "NS 720 DM7432N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 850,
          "y": 405,
          "width": 85,
          "height": 270,
          "print": "SN7486N 7727",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1055,
          "y": 405,
          "width": 90,
          "height": 265,
          "print": "SN7430N 7649",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1260,
          "y": 405,
          "width": 90,
          "height": 295,
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "NS chip, print not readable - Claude, 2026-12-23"
        },
        {
          "x": 1460,
          "y": 400,
          "width": 95,
          "height": 300,
          "print": "NS 722 DM74191N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1670,
          "y": 400,
          "width": 90,
          "height": 270,
          "print": "SN7425N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1880,
          "y": 400,
          "width": 90,
          "height": 265,
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "print not readable - Claude, 2026-12-23"
        },
        {
          "x": 225,
          "y": 855,
          "width": 95,
          "height": 260,
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "print not readable - Claude, 2026-12-23"
        },
        {
          "x": 435,
          "y": 855,
          "width": 90,
          "height": 295,
          "print": "NS 721 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 645,
          "y": 855,
          "width": 85,
          "height": 295,
          "print": "NS 721 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1880,
          "y": 850,
          "width": 90,
          "height": 260,
          "print": "NS 727 DM7474N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 225,
          "y": 1340,
          "width": 90,
          "height": 260,
          "print": "SN7438N 7718",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 435,
          "y": 1340,
          "width": 85,
          "height": 260,
          "print": "NS 626 DM7402N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-solder-side-VII-old.jpg",
      "side": "solder",
      "version": "VII",
      "variant": "old",
      "caption": "Solder side, PCB version VII, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-2.jpg on the board's page"
      }
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-component-side-VII-old-without-IDENT-switch.jpg",
      "side": "component",
      "version": "VII",
      "variant": "old, without IDENT switch",
      "caption": "Component side, PCB version VII, old, without IDENT switch",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-9.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2265,
          "y": 500,
          "width": 120,
          "height": 360,
          "code": "16?",
          "print": "SN74125N 7740",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2540,
          "y": 500,
          "width": 120,
          "height": 350,
          "code": "18?",
          "print": "SN7413N",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 345,
          "y": 490,
          "width": 125,
          "height": 395,
          "code": "2?",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "print not readable - Claude, 2026-12-23"
        },
        {
          "x": 1180,
          "y": 1095,
          "width": 115,
          "height": 345,
          "code": "8?",
          "print": "SN7404N M7705",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 350,
          "y": 1090,
          "width": 120,
          "height": 350,
          "code": "2?",
          "print": "SN7404N M7706",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2542,
          "y": 1093,
          "width": 115,
          "height": 347,
          "code": "18?",
          "print": "SN7474N M7714",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 905,
          "y": 1095,
          "width": 115,
          "height": 415,
          "code": "6?",
          "print": "NS 721 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2000,
          "y": 1100,
          "width": 110,
          "height": 385,
          "code": "14?",
          "print": "NS 720 DM74157N 9322",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1715,
          "y": 1115,
          "width": 120,
          "height": 345,
          "code": "12?",
          "print": "SN74153N 7714",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1455,
          "y": 1115,
          "width": 110,
          "height": 345,
          "code": "10?",
          "print": "SN74153N 7714",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2536,
          "y": 1598,
          "width": 121,
          "height": 344,
          "code": "18?",
          "print": "SN7420N M7710",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2000,
          "y": 1735,
          "width": 110,
          "height": 345,
          "code": "14?",
          "print": "SN7408N M7701",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1455,
          "y": 1730,
          "width": 110,
          "height": 345,
          "code": "10?",
          "print": "SN7400N 7718",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1725,
          "y": 1728,
          "width": 112,
          "height": 347,
          "code": "12?",
          "print": "SN7474N M7714",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 632,
          "y": 1731,
          "width": 112,
          "height": 341,
          "code": "4?",
          "print": "SN7402N F7627",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2260,
          "y": 1731,
          "width": 124,
          "height": 356,
          "code": "16?",
          "print": "SN7474N M7714",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 903,
          "y": 1734,
          "width": 112,
          "height": 386,
          "code": "6?",
          "print": "NS 721 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1173,
          "y": 1737,
          "width": 115,
          "height": 386,
          "code": "8?",
          "print": "NS 726 DM74155N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2539,
          "y": 2026,
          "width": 124,
          "height": 356,
          "code": "18?",
          "print": "SN74123N 7740",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 625,
          "y": 495,
          "width": 125,
          "height": 345,
          "print": "SN7432N 7731",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1180,
          "y": 500,
          "width": 120,
          "height": 355,
          "print": "SN7486N 7734",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1455,
          "y": 500,
          "width": 110,
          "height": 355,
          "print": "SN7430N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1705,
          "y": 500,
          "width": 135,
          "height": 390,
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "print not readable - Claude, 2026-12-23"
        },
        {
          "x": 2000,
          "y": 500,
          "width": 110,
          "height": 400,
          "print": "NS 722 DM74191N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 625,
          "y": 1095,
          "width": 120,
          "height": 415,
          "print": "NS 721 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 345,
          "y": 1730,
          "width": 120,
          "height": 355,
          "print": "SN7438N 7736",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-solder-side-VII-old-without-IDENT-switch.jpg",
      "side": "solder",
      "version": "VII",
      "variant": "old, without IDENT switch",
      "caption": "Solder side, PCB version VII, old, without IDENT switch",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-10.jpg on the board's page"
      }
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-component-side-VII-new.jpg",
      "side": "component",
      "version": "VII",
      "variant": "new",
      "caption": "Component side, PCB version VII, new",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-3.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2385,
          "y": 500,
          "width": 110,
          "height": 355,
          "code": "18?",
          "print": "SN7413N EL SALVADOR",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 545,
          "y": 510,
          "width": 110,
          "height": 345,
          "code": "4?",
          "print": "SN7432N EL SALVADOR 8022X",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2396,
          "y": 915,
          "width": 99,
          "height": 164,
          "code": "18?",
          "state": "rejected",
          "comment": "bare board - Claude, 2026-12-23"
        },
        {
          "x": 2385,
          "y": 1100,
          "width": 110,
          "height": 360,
          "code": "18?",
          "print": "F 7474PC",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2495,
          "y": 1161,
          "width": 152,
          "height": 271,
          "code": "19?",
          "state": "rejected",
          "comment": "bare board at the right edge - Claude, 2026-12-23"
        },
        {
          "x": 805,
          "y": 1100,
          "width": 110,
          "height": 380,
          "code": "6?",
          "print": "NS 7841 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2501,
          "y": 2379,
          "width": 175,
          "height": 130,
          "code": "19?",
          "state": "rejected",
          "comment": "resistor - Claude, 2026-12-23"
        },
        {
          "x": 2461,
          "y": 2510,
          "width": 215,
          "height": 144,
          "code": "19?",
          "state": "rejected",
          "comment": "bare board - Claude, 2026-12-23"
        },
        {
          "x": 504,
          "y": 2461,
          "width": 277,
          "height": 133,
          "code": "4?",
          "state": "rejected",
          "comment": "bare board - Claude, 2026-12-23"
        },
        {
          "x": 1022,
          "y": 2334,
          "width": 541,
          "height": 186,
          "code": "9?",
          "state": "rejected",
          "comment": "bare board and ND logo - Claude, 2026-12-23"
        },
        {
          "x": 1685,
          "y": 2459,
          "width": 269,
          "height": 107,
          "code": "13?",
          "state": "rejected",
          "comment": "board text, bare board - Claude, 2026-12-23"
        },
        {
          "x": 286,
          "y": 2467,
          "width": 161,
          "height": 104,
          "code": "2?",
          "state": "rejected",
          "comment": "bare board - Claude, 2026-12-23"
        },
        {
          "x": 2116,
          "y": 2444,
          "width": 96,
          "height": 138,
          "code": "16?",
          "state": "rejected",
          "comment": "bare board beside the switch block - Claude, 2026-12-23"
        },
        {
          "x": 2252,
          "y": 2507,
          "width": 99,
          "height": 133,
          "code": "17?",
          "state": "rejected",
          "comment": "bare board - Claude, 2026-12-23"
        },
        {
          "x": 275,
          "y": 525,
          "width": 110,
          "height": 340,
          "print": "F 74S157PC 8005 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1070,
          "y": 515,
          "width": 100,
          "height": 340,
          "print": "SN7486N 7814 UK",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1330,
          "y": 515,
          "width": 110,
          "height": 345,
          "print": "F 7430PC",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1590,
          "y": 530,
          "width": 110,
          "height": 350,
          "print": "SN74191N UK 7823",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1850,
          "y": 530,
          "width": 110,
          "height": 350,
          "print": "F 74191PC",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2120,
          "y": 510,
          "width": 110,
          "height": 340,
          "print": "SN74125N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 285,
          "y": 1100,
          "width": 110,
          "height": 330,
          "print": "SN7404N 8018 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 545,
          "y": 1100,
          "width": 110,
          "height": 370,
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "print not readable - Claude, 2026-12-23"
        },
        {
          "x": 1070,
          "y": 1100,
          "width": 105,
          "height": 330,
          "print": "SN7404N 8018 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1330,
          "y": 1120,
          "width": 110,
          "height": 340,
          "print": "SN74153N 8035 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1590,
          "y": 1120,
          "width": 110,
          "height": 340,
          "print": "SN74153N 8035 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1850,
          "y": 1120,
          "width": 110,
          "height": 340,
          "print": "SN74157N 8009 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 285,
          "y": 1720,
          "width": 100,
          "height": 330,
          "print": "SN7438N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 545,
          "y": 1715,
          "width": 110,
          "height": 335,
          "print": "F 7402PC 7831 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 805,
          "y": 1715,
          "width": 110,
          "height": 385,
          "print": "NS 7841 DS8831N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1070,
          "y": 1740,
          "width": 105,
          "height": 330,
          "print": "F 74155PC 7948 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1330,
          "y": 1715,
          "width": 110,
          "height": 335,
          "print": "F 7400PC 8001 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1590,
          "y": 1715,
          "width": 110,
          "height": 345,
          "print": "F 7474PC 7818 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1850,
          "y": 1720,
          "width": 110,
          "height": 345,
          "print": "F 7408PC 8001 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2120,
          "y": 1720,
          "width": 110,
          "height": 340,
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "print not readable - Claude, 2026-12-23"
        },
        {
          "x": 2385,
          "y": 1590,
          "width": 110,
          "height": 340,
          "print": "F 7420PC QM 7818 SINGAPORE",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2390,
          "y": 2010,
          "width": 110,
          "height": 340,
          "print": "SN74123N F 7801",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-solder-side-VII-new.jpg",
      "side": "solder",
      "version": "VII",
      "variant": "new",
      "caption": "Solder side, PCB version VII, new",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-4.jpg on the board's page"
      }
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-component-side-VII-new-without-IDENT-switch.jpg",
      "side": "component",
      "version": "VII",
      "variant": "new, without IDENT switch",
      "caption": "Component side, PCB version VII, new, without IDENT switch",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-11.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2460,
          "y": 480,
          "width": 115,
          "height": 340,
          "code": "18?",
          "print": "SN7413N EL SALVADOR 227X",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 300,
          "y": 500,
          "width": 120,
          "height": 340,
          "code": "2?",
          "print": "SN74S157N 7915",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1110,
          "y": 490,
          "width": 120,
          "height": 335,
          "code": "8?",
          "print": "F 7486PC 8040 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1380,
          "y": 500,
          "width": 120,
          "height": 330,
          "code": "10?",
          "print": "NS P8338 DM7430N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1910,
          "y": 510,
          "width": 125,
          "height": 340,
          "code": "14?",
          "print": "SN74191N 8035 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1640,
          "y": 505,
          "width": 120,
          "height": 340,
          "code": "12?",
          "print": "SN74191N 8035 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2190,
          "y": 490,
          "width": 115,
          "height": 340,
          "code": "16?",
          "print": "F 74125PC 11343 SINGAPORE",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 310,
          "y": 1070,
          "width": 120,
          "height": 330,
          "code": "2?",
          "print": "SN7404N 240B ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2460,
          "y": 1070,
          "width": 115,
          "height": 330,
          "code": "18?",
          "print": "F 7474PC 11216 SINGAPORE",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1120,
          "y": 1075,
          "width": 110,
          "height": 330,
          "code": "8?",
          "print": "SN7404N 240B ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 585,
          "y": 1095,
          "width": 115,
          "height": 330,
          "code": "4?",
          "print": "DS8831N MALAYSIA 7945X",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 850,
          "y": 1095,
          "width": 115,
          "height": 335,
          "code": "6?",
          "print": "DS8831N MALAYSIA 7945X",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1646,
          "y": 1091,
          "width": 128,
          "height": 354,
          "code": "12?",
          "print": "SN74153N 8201X ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1385,
          "y": 1100,
          "width": 115,
          "height": 330,
          "code": "10?",
          "print": "SN74153N 8201X ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1382,
          "y": 1227,
          "width": 128,
          "height": 221,
          "code": "10?",
          "state": "rejected",
          "comment": "half-chip box, the same chip as box 14 - Claude, 2026-12-23"
        },
        {
          "x": 1914,
          "y": 1094,
          "width": 133,
          "height": 349,
          "code": "14?",
          "print": "SN74157N 306X ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2447,
          "y": 1562,
          "width": 145,
          "height": 340,
          "code": "18?",
          "print": "SN7420N EL SALVADOR 319A",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1910,
          "y": 1700,
          "width": 120,
          "height": 340,
          "code": "14?",
          "print": "SN7408N EL SALVADOR 245A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 305,
          "y": 1705,
          "width": 115,
          "height": 335,
          "code": "2?",
          "print": "SN7438N PHILIPPINES 406D",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 581,
          "y": 1693,
          "width": 139,
          "height": 337,
          "code": "4?",
          "print": "SN7402N EL SALVADOR 245B",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1643,
          "y": 1693,
          "width": 145,
          "height": 337,
          "code": "12?",
          "print": "F 7474PC 11216 SINGAPORE",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 845,
          "y": 1715,
          "width": 130,
          "height": 345,
          "code": "6?",
          "print": "DS8831N MALAYSIA 7945X",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 849,
          "y": 1899,
          "width": 136,
          "height": 160,
          "code": "6?",
          "state": "rejected",
          "comment": "half-chip box, the same chip as box 22 - Claude, 2026-12-23"
        },
        {
          "x": 2176,
          "y": 1696,
          "width": 139,
          "height": 346,
          "code": "16?",
          "print": "F 7474PC 11216 SINGAPORE",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1117,
          "y": 1722,
          "width": 142,
          "height": 334,
          "code": "8?",
          "print": "SN74155N 8124",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2441,
          "y": 1990,
          "width": 148,
          "height": 369,
          "code": "18?",
          "print": "F 74123PC 8235 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 580,
          "y": 495,
          "width": 115,
          "height": 325,
          "print": "SN7432N 8019",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1380,
          "y": 1700,
          "width": 120,
          "height": 340,
          "print": "SN7400N PORTUGAL 8249B",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1018-tape-reader-interface-files/photos/322017-solder-side-VII-new-without-IDENT-switch.jpg",
      "side": "solder",
      "version": "VII",
      "variant": "new, without IDENT switch",
      "caption": "Solder side, PCB version VII, new, without IDENT switch",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
        "confidence": "read",
        "quote": "picture nd-322017-12.jpg on the board's page"
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "TAPE READER INTERFACE",
      "source": 1,
      "sheetNumber": "2A18"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2447,
      "y": 845,
      "width": 86,
      "height": 352,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.919
    },
    {
      "source": 1,
      "x": 2509,
      "y": 258,
      "width": 89,
      "height": 353,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.911
    },
    {
      "source": 1,
      "x": 1978,
      "y": 1663,
      "width": 87,
      "height": 352,
      "kind": "chip",
      "ref": "14A",
      "by": "tool",
      "score": 0.83
    },
    {
      "source": 1,
      "x": 515,
      "y": 269,
      "width": 88,
      "height": 294,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.511
    },
    {
      "source": 1,
      "x": 1982,
      "y": 1163,
      "width": 87,
      "height": 354,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.855
    },
    {
      "source": 1,
      "x": 2443,
      "y": 1373,
      "width": 87,
      "height": 294,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.796
    },
    {
      "source": 1,
      "x": 3130,
      "y": 1353,
      "width": 85,
      "height": 320,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.721
    },
    {
      "source": 1,
      "x": 3128,
      "y": 163,
      "width": 89,
      "height": 327,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0.674
    },
    {
      "source": 1,
      "x": 2439,
      "y": 1810,
      "width": 89,
      "height": 293,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.413
    },
    {
      "source": 1,
      "x": 1245,
      "y": 1393,
      "width": 88,
      "height": 176,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.403
    },
    {
      "source": 1,
      "x": 1242,
      "y": 1803,
      "width": 89,
      "height": 177,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.339
    },
    {
      "source": 1,
      "x": 3132,
      "y": 851,
      "width": 88,
      "height": 322,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.818
    },
    {
      "source": 1,
      "x": 682,
      "y": 1800,
      "width": 88,
      "height": 177,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.376
    },
    {
      "source": 1,
      "x": 510,
      "y": 740,
      "width": 63,
      "height": 60,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.752
    },
    {
      "source": 1,
      "x": 511,
      "y": 1093,
      "width": 60,
      "height": 60,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.748
    },
    {
      "source": 1,
      "x": 511,
      "y": 977,
      "width": 60,
      "height": 58,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.722
    },
    {
      "source": 1,
      "x": 511,
      "y": 860,
      "width": 60,
      "height": 55,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.72
    },
    {
      "source": 1,
      "x": 1371,
      "y": 728,
      "width": 32,
      "height": 119,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.313
    },
    {
      "source": 1,
      "x": 1371,
      "y": 910,
      "width": 32,
      "height": 113,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.362
    },
    {
      "source": 1,
      "x": 745,
      "y": 1067,
      "width": 32,
      "height": 235,
      "kind": "gate",
      "ref": "10A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.461
    },
    {
      "source": 1,
      "x": 1125,
      "y": 1597,
      "width": 62,
      "height": 58,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.424
    },
    {
      "source": 1,
      "x": 508,
      "y": 1447,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.383
    },
    {
      "source": 1,
      "x": 2683,
      "y": 628,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.352
    },
    {
      "source": 1,
      "x": 895,
      "y": 950,
      "width": 58,
      "height": 58,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.301
    },
    {
      "source": 1,
      "x": 683,
      "y": 1521,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "ref": "14C",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.365
    },
    {
      "source": 1,
      "x": 1015,
      "y": 418,
      "width": 60,
      "height": 59,
      "kind": "gate",
      "ref": "14C",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.457
    },
    {
      "source": 1,
      "x": 1819,
      "y": 375,
      "width": 55,
      "height": 62,
      "kind": "gate",
      "ref": "14C",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.494
    },
    {
      "source": 1,
      "x": 507,
      "y": 1710,
      "width": 58,
      "height": 59,
      "kind": "gate",
      "ref": "14C",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.589
    },
    {
      "source": 1,
      "x": 2157,
      "y": 343,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.371
    },
    {
      "source": 1,
      "x": 2275,
      "y": 167,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "ref": "10C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.424
    },
    {
      "source": 1,
      "x": 1017,
      "y": 271,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "ref": "10C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.412
    },
    {
      "source": 1,
      "x": 2273,
      "y": 549,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "ref": "4C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.374
    },
    {
      "source": 1,
      "x": 1460,
      "y": 130,
      "width": 28,
      "height": 65,
      "kind": "gate",
      "ref": "4C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.338
    },
    {
      "source": 1,
      "x": 1549,
      "y": 225,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "ref": "4C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 1010,
      "y": 1138,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "4C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.359
    },
    {
      "source": 1,
      "x": 2422,
      "y": 152,
      "width": 45,
      "height": 60,
      "kind": "gate",
      "ref": "2C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.525
    },
    {
      "source": 1,
      "x": 1845,
      "y": 701,
      "width": 30,
      "height": 119,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 1491,
      "y": 715,
      "width": 32,
      "height": 118,
      "kind": "gate",
      "ref": "18A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 1375,
      "y": 520,
      "width": 30,
      "height": 120,
      "kind": "gate",
      "ref": "18A",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3013,
      "y": 1058,
      "width": 32,
      "height": 57,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.492
    },
    {
      "source": 1,
      "x": 3011,
      "y": 1353,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.608
    },
    {
      "source": 1,
      "x": 693,
      "y": 182,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "ref": "8B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.596
    },
    {
      "source": 1,
      "x": 3013,
      "y": 853,
      "width": 32,
      "height": 54,
      "kind": "gate",
      "ref": "8B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.585
    },
    {
      "source": 1,
      "x": 3010,
      "y": 1557,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "ref": "8B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.566
    },
    {
      "source": 1,
      "x": 2682,
      "y": 453,
      "width": 35,
      "height": 55,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.634
    },
    {
      "source": 1,
      "x": 2851,
      "y": 409,
      "width": 36,
      "height": 60,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.589
    },
    {
      "source": 1,
      "x": 2683,
      "y": 275,
      "width": 34,
      "height": 55,
      "kind": "gate",
      "ref": "2B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.647
    },
    {
      "source": 1,
      "x": 1120,
      "y": 1201,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "ref": "2B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.533
    },
    {
      "source": 1,
      "x": 2851,
      "y": 319,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "ref": "2B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.696
    },
    {
      "source": 1,
      "x": 1581,
      "y": 495,
      "width": 88,
      "height": 175,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1905,
      "y": 495,
      "width": 88,
      "height": 176,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1578,
      "y": 907,
      "width": 89,
      "height": 176,
      "kind": "chip",
      "ref": "18D",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 22,
        "sheetNumber": "2A18",
        "revision": "1018/VII",
        "title": "TAPE READER INTERFACE",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-5.jpg",
        "side": "component",
        "version": "V",
        "variant": "old",
        "caption": "Component side, PCB version V, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-6.jpg",
        "side": "solder",
        "version": "V",
        "variant": "old",
        "caption": "Solder side, PCB version V, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-7.jpg",
        "side": "component",
        "version": "VI",
        "variant": "old",
        "caption": "Component side, PCB version VI, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-8.jpg",
        "side": "solder",
        "version": "VI",
        "variant": "old",
        "caption": "Solder side, PCB version VI, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-1.jpg",
        "side": "component",
        "version": "VII",
        "variant": "old",
        "caption": "Component side, PCB version VII, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-2.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "old",
        "caption": "Solder side, PCB version VII, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-9.jpg",
        "side": "component",
        "version": "VII",
        "variant": "old, without IDENT switch",
        "caption": "Component side, PCB version VII, old, without IDENT switch"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-10.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "old, without IDENT switch",
        "caption": "Solder side, PCB version VII, old, without IDENT switch"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-3.jpg",
        "side": "component",
        "version": "VII",
        "variant": "new",
        "caption": "Component side, PCB version VII, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-4.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "new",
        "caption": "Solder side, PCB version VII, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-11.jpg",
        "side": "component",
        "version": "VII",
        "variant": "new, without IDENT switch",
        "caption": "Component side, PCB version VII, new, without IDENT switch"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017-12.jpg",
        "side": "solder",
        "version": "VII",
        "variant": "new, without IDENT switch",
        "caption": "Solder side, PCB version VII, new, without IDENT switch"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322017.html",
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
        "text": "Cards with only interrupt signal names (level inferred from the name): the drawing shows BINT12 pin 35; the catalogue says level 12",
        "source": "NORD-10 drawings book",
        "confidence": "inferred",
        "status": "level inferred from the interrupt signal name"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 2447,
      "y": 845,
      "width": 86,
      "height": 352,
      "kind": "chip",
      "code": "14B",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.919,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157 (1 pk in the parts list)",
      "found": {
        "x": 2438,
        "y": 724,
        "width": 113,
        "height": 603
      }
    },
    {
      "source": 1,
      "x": 2509,
      "y": 258,
      "width": 89,
      "height": 353,
      "kind": "chip",
      "code": "2A",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.911,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S157 (1 pk in the parts list)",
      "found": {
        "x": 2507,
        "y": 206,
        "width": 93,
        "height": 471
      }
    },
    {
      "source": 1,
      "x": 1978,
      "y": 1663,
      "width": 87,
      "height": 352,
      "kind": "chip",
      "code": "14A",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.83,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74191 (2 pk in the parts list: 12A, 14A)",
      "found": {
        "x": 1978,
        "y": 1620,
        "width": 88,
        "height": 444
      }
    },
    {
      "source": 1,
      "x": 515,
      "y": 269,
      "width": 88,
      "height": 294,
      "kind": "chip",
      "code": "8C",
      "type": "74155",
      "readBy": "a person, 2026-12-24",
      "score": 0.511,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74155 (1 pk in the parts list)",
      "found": {
        "x": 507,
        "y": 237,
        "width": 110,
        "height": 324
      }
    },
    {
      "source": 1,
      "x": 1982,
      "y": 1163,
      "width": 87,
      "height": 354,
      "kind": "chip",
      "code": "12A",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.855,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74191 (2 pk in the parts list: 12A, 14A)",
      "found": {
        "x": 1986,
        "y": 1142,
        "width": 81,
        "height": 431
      }
    },
    {
      "source": 1,
      "x": 2443,
      "y": 1373,
      "width": 87,
      "height": 294,
      "kind": "chip",
      "code": "12B",
      "type": "74153",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.796,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153 (2 pk in the parts list: 12B, 10B)",
      "found": {
        "x": 2442,
        "y": 1327,
        "width": 87,
        "height": 397
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3130,
      "y": 1353,
      "width": 85,
      "height": 320,
      "kind": "chip",
      "code": "6B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.721,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM8831 (3 pk in the parts list: 6C, 4B, 6B)",
      "found": {
        "x": 3127,
        "y": 1346,
        "width": 87,
        "height": 329
      }
    },
    {
      "source": 1,
      "x": 3128,
      "y": 163,
      "width": 89,
      "height": 327,
      "kind": "chip",
      "code": "6C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM8831 (3 pk in the parts list: 6C, 4B, 6B)",
      "found": {
        "x": 3125,
        "y": 169,
        "width": 91,
        "height": 307
      }
    },
    {
      "source": 1,
      "x": 2439,
      "y": 1810,
      "width": 89,
      "height": 293,
      "kind": "chip",
      "code": "10B",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153 (2 pk in the parts list: 12B, 10B)",
      "found": {
        "x": 2441,
        "y": 1786,
        "width": 89,
        "height": 305
      }
    },
    {
      "source": 1,
      "x": 1245,
      "y": 1393,
      "width": 88,
      "height": 176,
      "kind": "chip",
      "code": "16C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7474 (3 pk in the parts list: 18B, 16C, 12C)",
      "found": {
        "x": 1246,
        "y": 1361,
        "width": 88,
        "height": 274
      }
    },
    {
      "source": 1,
      "x": 1242,
      "y": 1803,
      "width": 89,
      "height": 177,
      "kind": "chip",
      "code": "16C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7474 (3 pk in the parts list: 18B, 16C, 12C)",
      "found": {
        "x": 1244,
        "y": 1776,
        "width": 92,
        "height": 259
      }
    },
    {
      "source": 1,
      "x": 3132,
      "y": 851,
      "width": 88,
      "height": 322,
      "kind": "chip",
      "code": "4B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.818,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM8831 (3 pk in the parts list: 6C, 4B, 6B)",
      "found": {
        "x": 3134,
        "y": 877,
        "width": 88,
        "height": 267
      }
    },
    {
      "source": 1,
      "x": 682,
      "y": 1800,
      "width": 88,
      "height": 177,
      "kind": "chip",
      "code": "12C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.376,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7474 (3 pk in the parts list: 18B, 16C, 12C)",
      "found": {
        "x": 685,
        "y": 1790,
        "width": 91,
        "height": 216
      }
    },
    {
      "source": 1,
      "x": 510,
      "y": 740,
      "width": 63,
      "height": 60,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.752,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign, 2 inputs: 7486 exclusive-OR (1 pk in the parts list: 8A)",
      "found": {
        "x": 506,
        "y": 739,
        "width": 69,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1371,
      "y": 728,
      "width": 32,
      "height": 119,
      "kind": "gate",
      "gate": "nor",
      "code": "16A",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input box with a cross: 7425 NOR with strobe (1 pk in the parts list: 16A)",
      "found": {
        "x": 1348,
        "y": 737,
        "width": 52,
        "height": 90
      }
    },
    {
      "source": 1,
      "x": 745,
      "y": 1067,
      "width": 32,
      "height": 235,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.461,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8-input NAND: 7430 (1 pk in the parts list: 10A)",
      "found": {
        "x": 741,
        "y": 1130,
        "width": 40,
        "height": 111
      }
    },
    {
      "source": 1,
      "x": 1125,
      "y": 1597,
      "width": 62,
      "height": 58,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.424,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR (1 pk in the parts list: 4A)",
      "found": {
        "x": 1125,
        "y": 1593,
        "width": 65,
        "height": 66
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1371,
      "y": 910,
      "width": 32,
      "height": 113,
      "kind": "gate",
      "gate": "nor",
      "code": "16A",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.362,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input box with a cross: 7425 NOR with strobe (1 pk in the parts list: 16A)",
      "found": {
        "x": 1369,
        "y": 910,
        "width": 40,
        "height": 105
      }
    },
    {
      "source": 1,
      "x": 508,
      "y": 1447,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.383,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR (1 pk in the parts list: 4A)",
      "found": {
        "x": 506,
        "y": 1447,
        "width": 66,
        "height": 63
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2683,
      "y": 628,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.352,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR (1 pk in the parts list: 4A)",
      "found": {
        "x": 2683,
        "y": 627,
        "width": 62,
        "height": 63
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 683,
      "y": 1521,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "14C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.365,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half, 2 inputs: 7408 AND (1 pk in the parts list: 14C)",
      "found": {
        "x": 669,
        "y": 1528,
        "width": 65,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1015,
      "y": 418,
      "width": 60,
      "height": 59,
      "kind": "gate",
      "gate": "and",
      "code": "14C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.457,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half, 2 inputs: 7408 AND (1 pk in the parts list: 14C)",
      "found": {
        "x": 1015,
        "y": 416,
        "width": 61,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1819,
      "y": 375,
      "width": 55,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "14C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half, 2 inputs: 7408 AND (1 pk in the parts list: 14C)",
      "found": {
        "x": 1820,
        "y": 374,
        "width": 53,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 511,
      "y": 1093,
      "width": 60,
      "height": 60,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.748,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign, 2 inputs: 7486 exclusive-OR (1 pk in the parts list: 8A)",
      "found": {
        "x": 514,
        "y": 1090,
        "width": 50,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2157,
      "y": 343,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (1 pk in the parts list: 10C)",
      "found": {
        "x": 2148,
        "y": 352,
        "width": 51,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2273,
      "y": 549,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 4C)",
      "found": {
        "x": 2250,
        "y": 543,
        "width": 47,
        "height": 61
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1460,
      "y": 130,
      "width": 28,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "4C",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 4C)",
      "found": {
        "x": 1446,
        "y": 123,
        "width": 40,
        "height": 71
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 511,
      "y": 977,
      "width": 60,
      "height": 58,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.722,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign, 2 inputs: 7486 exclusive-OR (1 pk in the parts list: 8A)",
      "found": {
        "x": 516,
        "y": 977,
        "width": 48,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2422,
      "y": 152,
      "width": 45,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a centre line and a pointed end, 2 inputs: 7438 NAND buffer, open collector (1 pk in the parts list: 2C)",
      "found": {
        "x": 2415,
        "y": 152,
        "width": 46,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 507,
      "y": 1710,
      "width": 58,
      "height": 59,
      "kind": "gate",
      "gate": "and",
      "code": "14C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.589,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half, 2 inputs: 7408 AND (1 pk in the parts list: 14C)",
      "found": {
        "x": 508,
        "y": 1712,
        "width": 53,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1549,
      "y": 225,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "4C",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 4C)",
      "found": {
        "x": 1532,
        "y": 221,
        "width": 45,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 895,
      "y": 950,
      "width": 58,
      "height": 58,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR (1 pk in the parts list: 4A)",
      "found": {
        "x": 910,
        "y": 951,
        "width": 54,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1845,
      "y": 701,
      "width": 30,
      "height": 119,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input NAND: 7420 (1 pk in the parts list: 18C; one half drawn)",
      "found": {
        "x": 1844,
        "y": 720,
        "width": 34,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 1010,
      "y": 1138,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "4C",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.359,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 4C)",
      "found": {
        "x": 1008,
        "y": 1135,
        "width": 35,
        "height": 69
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1491,
      "y": 715,
      "width": 32,
      "height": 118,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input Schmitt NAND: 7413 (1 pk in the parts list: 18A)",
      "found": {
        "x": 1488,
        "y": 746,
        "width": 36,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 3013,
      "y": 1058,
      "width": 32,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.492,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 3011,
        "y": 1057,
        "width": 39,
        "height": 59
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2682,
      "y": 453,
      "width": 35,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 2680,
        "y": 453,
        "width": 45,
        "height": 50
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2851,
      "y": 409,
      "width": 36,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.589,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 2851,
        "y": 410,
        "width": 38,
        "height": 58
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2394,
      "y": 95,
      "width": 41,
      "height": 53,
      "kind": "gate",
      "gate": "or",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.3,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: pin number 1 and the code text of the buffer 2C",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2683,
      "y": 275,
      "width": 34,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.647,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 2683,
        "y": 274,
        "width": 38,
        "height": 56
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2275,
      "y": 167,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.424,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (1 pk in the parts list: 10C)",
      "found": {
        "x": 2274,
        "y": 166,
        "width": 32,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 3011,
      "y": 1353,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.608,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 3010,
        "y": 1353,
        "width": 40,
        "height": 51
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 693,
      "y": 182,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.596,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 693,
        "y": 182,
        "width": 34,
        "height": 58
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1120,
      "y": 1201,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 1121,
        "y": 1204,
        "width": 37,
        "height": 53
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 511,
      "y": 860,
      "width": 60,
      "height": 55,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.72,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign, 2 inputs: 7486 exclusive-OR (1 pk in the parts list: 8A)",
      "found": {
        "x": 518,
        "y": 865,
        "width": 45,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 1017,
      "y": 271,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.412,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (1 pk in the parts list: 10C)",
      "found": {
        "x": 1018,
        "y": 271,
        "width": 31,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 3013,
      "y": 853,
      "width": 32,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.585,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 3012,
        "y": 856,
        "width": 42,
        "height": 45
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2851,
      "y": 319,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.696,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 2852,
        "y": 321,
        "width": 37,
        "height": 51
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3010,
      "y": 1557,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.566,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (2 pk in the parts list: 8B, 2B)",
      "found": {
        "x": 3011,
        "y": 1557,
        "width": 32,
        "height": 57
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1581,
      "y": 495,
      "width": 88,
      "height": 175,
      "kind": "chip",
      "code": "18B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 7474 (3 pk in the parts list: 18B, 16C, 12C)"
    },
    {
      "source": 1,
      "x": 1905,
      "y": 495,
      "width": 88,
      "height": 176,
      "kind": "chip",
      "code": "18B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 7474 (3 pk in the parts list: 18B, 16C, 12C)"
    },
    {
      "source": 1,
      "x": 1578,
      "y": 907,
      "width": 89,
      "height": 176,
      "kind": "chip",
      "code": "18D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot 74123 (1 pk in the parts list: 18D; one half drawn)"
    },
    {
      "source": 1,
      "x": 1080,
      "y": 928,
      "width": 80,
      "height": 132,
      "kind": "chip",
      "code": "15E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "switch block with 4 levers, counted as 1 pk SWITCH in the parts list; no catalogue file, type left empty"
    },
    {
      "source": 1,
      "x": 1375,
      "y": 520,
      "width": 30,
      "height": 120,
      "kind": "gate",
      "code": "18A",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; 4-input Schmitt NAND: 7413 (1 pk in the parts list: 18A)"
    }
  ]
}
