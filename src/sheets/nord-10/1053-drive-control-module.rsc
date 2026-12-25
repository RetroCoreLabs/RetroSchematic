{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 7,
    "modified": "2026-12-25T20:01:09Z"
  },
  "sheet": {
    "id": "2A53",
    "title": "DRIVE CONTROL MODULE",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 67
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [
    {
      "ref": "16C",
      "type": "74157",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "74123",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "74123",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "7474",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "74123",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "74123",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7400",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "7486",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "7408",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "7408",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "7400",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7400",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7437",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "7428",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "7400",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "7400",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7400",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "7437",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7404",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "7414",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "74123",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "6A/1",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "6A/2",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "6A/3",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "6A/4",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "2B/1",
      "part": "2B",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "2B/2",
      "part": "2B",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "2B/3",
      "part": "2B",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "2B/4",
      "part": "2B",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "2A/1",
      "part": "2A",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "2A/2",
      "part": "2A",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "2A/3",
      "part": "2A",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "2A/4",
      "part": "2A",
      "kind": "and",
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
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "4C/2",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "4C/3",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "4C/4",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "8A/1",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "8A/2",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "8A/3",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "8A/4",
      "part": "8A",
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
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "18C/2",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "18C/3",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "18C/4",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "18A/1",
      "part": "18A",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "inferred"
    },
    {
      "id": "18A/2",
      "part": "18A",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "18A/3",
      "part": "18A",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "18A/4",
      "part": "18A",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "inferred"
    },
    {
      "id": "8B/1",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "8B/2",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "8B/3",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "8B/4",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "4B/1",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "4B/2",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "4B/3",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "4B/4",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "4A/1",
      "part": "4A",
      "kind": "nand",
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
      "kind": "nand",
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
      "kind": "nand",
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
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "18B/1",
      "part": "18B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "18B/2",
      "part": "18B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "18B/3",
      "part": "18B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "18B/4",
      "part": "18B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "10B/1",
      "part": "10B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "inferred"
    },
    {
      "id": "10B/2",
      "part": "10B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "10B/3",
      "part": "10B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "10B/4",
      "part": "10B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "10B/5",
      "part": "10B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "10B/6",
      "part": "10B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "inferred"
    },
    {
      "id": "14C/1",
      "part": "14C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "inferred"
    },
    {
      "id": "14C/2",
      "part": "14C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "14C/3",
      "part": "14C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "14C/4",
      "part": "14C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "14C/5",
      "part": "14C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "14C/6",
      "part": "14C",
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
    "number": "1053",
    "partNumber": "322052",
    "title": "Drive Control Module",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "SMD drive control module.",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1053-drive-control-module-files/sources/2A53-p67.png",
      "title": "2A53 DRIVE CONTROL MODULE (book page 67)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 67,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "DRIVE CONTROL MODULE",
      "source": 1,
      "sheetNumber": "2A53"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 3071,
      "y": 454,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.487
    },
    {
      "source": 1,
      "x": 2062,
      "y": 513,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 394,
      "y": 233,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0.407
    },
    {
      "source": 1,
      "x": 722,
      "y": 233,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 742,
      "y": 708,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.583
    },
    {
      "source": 1,
      "x": 1050,
      "y": 231,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2028,
      "y": 1621,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0.375
    },
    {
      "source": 1,
      "x": 1956,
      "y": 1319,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1330,
      "y": 835,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.346
    },
    {
      "source": 1,
      "x": 1329,
      "y": 1190,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 681,
      "y": 1108,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.367
    },
    {
      "source": 1,
      "x": 1614,
      "y": 457,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "6A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.322
    },
    {
      "source": 1,
      "x": 1764,
      "y": 573,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.336
    },
    {
      "source": 1,
      "x": 3249,
      "y": 558,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "6A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.36
    },
    {
      "source": 1,
      "x": 2561,
      "y": 1253,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.666
    },
    {
      "source": 1,
      "x": 2331,
      "y": 263,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.37
    },
    {
      "source": 1,
      "x": 327,
      "y": 797,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.708
    },
    {
      "source": 1,
      "x": 2439,
      "y": 1725,
      "width": 66,
      "height": 65,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.438
    },
    {
      "source": 1,
      "x": 1838,
      "y": 1102,
      "width": 65,
      "height": 63,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.525
    },
    {
      "source": 1,
      "x": 1839,
      "y": 894,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 1958,
      "y": 983,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "2B",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.462
    },
    {
      "source": 1,
      "x": 624,
      "y": 914,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "2A",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.487
    },
    {
      "source": 1,
      "x": 623,
      "y": 1284,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "2A",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.436
    },
    {
      "source": 1,
      "x": 2166,
      "y": 997,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "4C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 2165,
      "y": 1117,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "ref": "4C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.348
    },
    {
      "source": 1,
      "x": 1836,
      "y": 1229,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "4C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.473
    },
    {
      "source": 1,
      "x": 2077,
      "y": 1159,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.361
    },
    {
      "source": 1,
      "x": 2561,
      "y": 1371,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.335
    },
    {
      "source": 1,
      "x": 2768,
      "y": 1475,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.367
    },
    {
      "source": 1,
      "x": 2561,
      "y": 1490,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "8A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.41
    },
    {
      "source": 1,
      "x": 771,
      "y": 1299,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "8A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.487
    },
    {
      "source": 1,
      "x": 2508,
      "y": 722,
      "width": 45,
      "height": 62,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.388
    },
    {
      "source": 1,
      "x": 2507,
      "y": 901,
      "width": 49,
      "height": 61,
      "kind": "gate",
      "ref": "18C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.699
    },
    {
      "source": 1,
      "x": 773,
      "y": 1418,
      "width": 48,
      "height": 62,
      "kind": "gate",
      "ref": "18C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.71
    },
    {
      "source": 1,
      "x": 954,
      "y": 693,
      "width": 47,
      "height": 63,
      "kind": "gate",
      "ref": "18C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.49
    },
    {
      "source": 1,
      "x": 3130,
      "y": 1076,
      "width": 49,
      "height": 61,
      "kind": "gate",
      "ref": "18A",
      "gate": 1,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.564
    },
    {
      "source": 1,
      "x": 3131,
      "y": 958,
      "width": 46,
      "height": 62,
      "kind": "gate",
      "ref": "18A",
      "gate": 2,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.533
    },
    {
      "source": 1,
      "x": 951,
      "y": 1404,
      "width": 49,
      "height": 60,
      "kind": "gate",
      "ref": "18A",
      "gate": 3,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.636
    },
    {
      "source": 1,
      "x": 951,
      "y": 1316,
      "width": 50,
      "height": 59,
      "kind": "gate",
      "ref": "18A",
      "gate": 4,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.57
    },
    {
      "source": 1,
      "x": 2063,
      "y": 278,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.353
    },
    {
      "source": 1,
      "x": 1884,
      "y": 470,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.32
    },
    {
      "source": 1,
      "x": 1974,
      "y": 204,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "8B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.345
    },
    {
      "source": 1,
      "x": 1973,
      "y": 352,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "8B",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 534,
      "y": 1093,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "4B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 1569,
      "y": 1013,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "4B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.327
    },
    {
      "source": 1,
      "x": 325,
      "y": 1180,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "4B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.315
    },
    {
      "source": 1,
      "x": 1839,
      "y": 998,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.407
    },
    {
      "source": 1,
      "x": 595,
      "y": 709,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.322
    },
    {
      "source": 1,
      "x": 534,
      "y": 1004,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.312
    },
    {
      "source": 1,
      "x": 505,
      "y": 752,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 506,
      "y": 664,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.325
    },
    {
      "source": 1,
      "x": 2562,
      "y": 1608,
      "width": 48,
      "height": 62,
      "kind": "gate",
      "ref": "18B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.617
    },
    {
      "source": 1,
      "x": 2509,
      "y": 515,
      "width": 50,
      "height": 63,
      "kind": "gate",
      "ref": "18B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.654
    },
    {
      "source": 1,
      "x": 1764,
      "y": 337,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "10B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.398
    },
    {
      "source": 1,
      "x": 3010,
      "y": 940,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "10B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.541
    },
    {
      "source": 1,
      "x": 533,
      "y": 1176,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "ref": "10B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.587
    },
    {
      "source": 1,
      "x": 1614,
      "y": 337,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "10B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.611
    },
    {
      "source": 1,
      "x": 2268,
      "y": 1861,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "10B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 1615,
      "y": 219,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "10B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.666
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1337,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "14C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.448
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1574,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "14C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.499
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1221,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "14C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.484
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1457,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "14C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.492
    },
    {
      "source": 1,
      "x": 3249,
      "y": 643,
      "width": 36,
      "height": 69,
      "kind": "gate",
      "ref": "14C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 1188,
      "y": 1623,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1610,
      "y": 1622,
      "width": 93,
      "height": 184,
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
        "pdfPage": 67,
        "sheetNumber": "2A53",
        "revision": "1053",
        "title": "DRIVE CONTROL MODULE",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322052-1.jpg",
        "side": "component",
        "version": "A",
        "caption": "Component side, PCB version A"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322052-2.jpg",
        "side": "solder",
        "version": "A",
        "caption": "Solder side, PCB version A"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322052.html",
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
      "x": 3071,
      "y": 454,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "code": "16C",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.487,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written under the box",
      "found": {
        "x": 3068,
        "y": 446,
        "width": 107,
        "height": 312
      }
    },
    {
      "source": 1,
      "x": 2062,
      "y": 513,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "12C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74123, 123 written in the box",
      "found": {
        "x": 2065,
        "y": 493,
        "width": 90,
        "height": 243
      }
    },
    {
      "source": 1,
      "x": 394,
      "y": 233,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "code": "10C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74123, 123 written in the box",
      "found": {
        "x": 401,
        "y": 220,
        "width": 89,
        "height": 235
      }
    },
    {
      "source": 1,
      "x": 742,
      "y": 708,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "code": "6B",
      "type": "7474",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 746,
        "y": 700,
        "width": 94,
        "height": 204
      }
    },
    {
      "source": 1,
      "x": 2028,
      "y": 1621,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "6C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.375,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74123, 123 written in the box",
      "found": {
        "x": 2032,
        "y": 1624,
        "width": 85,
        "height": 204
      }
    },
    {
      "source": 1,
      "x": 1330,
      "y": 835,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "2C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74123, 123 written in the box",
      "found": {
        "x": 1340,
        "y": 818,
        "width": 75,
        "height": 215
      }
    },
    {
      "source": 1,
      "x": 681,
      "y": 1108,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 664,
        "y": 1063,
        "width": 60,
        "height": 101
      }
    },
    {
      "source": 1,
      "x": 2561,
      "y": 1253,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "10A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.666,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (= in the box); type from the parts list",
      "found": {
        "x": 2560,
        "y": 1244,
        "width": 63,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 1838,
      "y": 1102,
      "width": 65,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "2B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1837,
        "y": 1099,
        "width": 66,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 624,
      "y": 914,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.487,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 621,
        "y": 914,
        "width": 68,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1839,
      "y": 894,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "2B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1839,
        "y": 893,
        "width": 63,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2166,
      "y": 997,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2141,
        "y": 987,
        "width": 57,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2165,
      "y": 1117,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2144,
        "y": 1102,
        "width": 53,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 2561,
      "y": 1371,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.335,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2535,
        "y": 1359,
        "width": 54,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1614,
      "y": 457,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1598,
        "y": 429,
        "width": 57,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2508,
      "y": 722,
      "width": 45,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (2 pk 7437)",
      "found": {
        "x": 2492,
        "y": 692,
        "width": 54,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 3130,
      "y": 1076,
      "width": 49,
      "height": 61,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18A",
      "type": "7428",
      "readBy": "a person, 2026-12-24",
      "score": 0.564,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate with pointed output; type from the parts list (1 pk 7428)",
      "found": {
        "x": 3126,
        "y": 1072,
        "width": 54,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 623,
      "y": 1284,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.436,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 626,
        "y": 1282,
        "width": 56,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2768,
      "y": 1475,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2756,
        "y": 1444,
        "width": 47,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 2507,
      "y": 901,
      "width": 49,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.699,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (2 pk 7437)",
      "found": {
        "x": 2499,
        "y": 906,
        "width": 61,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 3131,
      "y": 958,
      "width": 46,
      "height": 62,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18A",
      "type": "7428",
      "readBy": "a person, 2026-12-24",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate with pointed output; type from the parts list (1 pk 7428)",
      "found": {
        "x": 3129,
        "y": 952,
        "width": 49,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2063,
      "y": 278,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2049,
        "y": 267,
        "width": 43,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 2126,
      "y": 1069,
      "width": 78,
      "height": 42,
      "kind": "gate",
      "gate": "buffer",
      "code": "11B",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the crossing wires between the two 4C gates, not a symbol"
    },
    {
      "source": 1,
      "x": 1958,
      "y": 983,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "2B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.462,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1965,
        "y": 978,
        "width": 51,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 534,
      "y": 1093,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 512,
        "y": 1082,
        "width": 51,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 773,
      "y": 1418,
      "width": 48,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.71,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (2 pk 7437)",
      "found": {
        "x": 764,
        "y": 1427,
        "width": 60,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1764,
      "y": 573,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1751,
        "y": 559,
        "width": 40,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 2331,
      "y": 263,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "10A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (= in the box); type from the parts list",
      "found": {
        "x": 2337,
        "y": 255,
        "width": 51,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1884,
      "y": 470,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1873,
        "y": 458,
        "width": 43,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 954,
      "y": 693,
      "width": 47,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.49,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (2 pk 7437)",
      "found": {
        "x": 950,
        "y": 702,
        "width": 56,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 595,
      "y": 709,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 583,
        "y": 682,
        "width": 48,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 534,
      "y": 1004,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 512,
        "y": 1000,
        "width": 51,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 951,
      "y": 1404,
      "width": 49,
      "height": 60,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18A",
      "type": "7428",
      "readBy": "a person, 2026-12-24",
      "score": 0.636,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate with pointed output; type from the parts list (1 pk 7428)",
      "found": {
        "x": 950,
        "y": 1403,
        "width": 48,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1569,
      "y": 1013,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1557,
        "y": 989,
        "width": 50,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 951,
      "y": 1316,
      "width": 50,
      "height": 59,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18A",
      "type": "7428",
      "readBy": "a person, 2026-12-24",
      "score": 0.57,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate with pointed output; type from the parts list (1 pk 7428)",
      "found": {
        "x": 950,
        "y": 1316,
        "width": 47,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 505,
      "y": 752,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 482,
        "y": 754,
        "width": 49,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 506,
      "y": 664,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 508,
        "y": 654,
        "width": 34,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 2562,
      "y": 1608,
      "width": 48,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.617,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (2 pk 7437)",
      "found": {
        "x": 2558,
        "y": 1619,
        "width": 49,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2509,
      "y": 515,
      "width": 50,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (2 pk 7437)",
      "found": {
        "x": 2506,
        "y": 524,
        "width": 47,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1836,
      "y": 1229,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1838,
        "y": 1238,
        "width": 39,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1764,
      "y": 337,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "10B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.398,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 10B stored as 7404 because 14C takes the cable signals",
      "found": {
        "x": 1766,
        "y": 335,
        "width": 35,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 3224,
      "y": 642,
      "width": 37,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "score": 0.362,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 3 beside inverter 14C, not a symbol"
    },
    {
      "source": 1,
      "x": 325,
      "y": 1180,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 320,
        "y": 1178,
        "width": 43,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2496,
      "y": 493,
      "width": 47,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "second box on a piece of gate 18B; the gate has its own box"
    },
    {
      "source": 1,
      "x": 3249,
      "y": 558,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 3241,
        "y": 542,
        "width": 41,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2561,
      "y": 1490,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2559,
        "y": 1492,
        "width": 38,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2553,
      "y": 1591,
      "width": 42,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "second box on a piece of gate 18B; the gate has its own box"
    },
    {
      "source": 1,
      "x": 3010,
      "y": 940,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "10B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.541,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 10B stored as 7404 because 14C takes the cable signals",
      "found": {
        "x": 3012,
        "y": 943,
        "width": 36,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 327,
      "y": 797,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "10A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.708,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (= in the box); type from the parts list",
      "found": {
        "x": 336,
        "y": 802,
        "width": 44,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1337,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 14C stored as 7414 because its inverters take the terminated cable signals",
      "found": {
        "x": 3218,
        "y": 1339,
        "width": 34,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1974,
      "y": 204,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.345,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1966,
        "y": 188,
        "width": 35,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 533,
      "y": 1176,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "10B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.587,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 10B stored as 7404 because 14C takes the cable signals",
      "found": {
        "x": 536,
        "y": 1182,
        "width": 36,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1574,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 14C stored as 7414 because its inverters take the terminated cable signals",
      "found": {
        "x": 3218,
        "y": 1576,
        "width": 33,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1614,
      "y": 337,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "10B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.611,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 10B stored as 7404 because 14C takes the cable signals",
      "found": {
        "x": 1618,
        "y": 341,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1839,
      "y": 998,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1839,
        "y": 1012,
        "width": 38,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2268,
      "y": 1861,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "10B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 10B stored as 7404 because 14C takes the cable signals",
      "found": {
        "x": 2271,
        "y": 1860,
        "width": 32,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1615,
      "y": 219,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "10B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.666,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 10B stored as 7404 because 14C takes the cable signals",
      "found": {
        "x": 1619,
        "y": 221,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1221,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.484,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 14C stored as 7414 because its inverters take the terminated cable signals",
      "found": {
        "x": 3219,
        "y": 1225,
        "width": 37,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 3216,
      "y": 1457,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.492,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 14C stored as 7414 because its inverters take the terminated cable signals",
      "found": {
        "x": 3218,
        "y": 1458,
        "width": 33,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2439,
      "y": 1725,
      "width": 66,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "10A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (= in the box); type from the parts list",
      "found": {
        "x": 2450,
        "y": 1733,
        "width": 43,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 771,
      "y": 1299,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.487,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 772,
        "y": 1303,
        "width": 34,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 3249,
      "y": 643,
      "width": 36,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list; the list has 1 pk 7404 and 1 pk 7414, 14C stored as 7414 because its inverters take the terminated cable signals",
      "found": {
        "x": 3252,
        "y": 654,
        "width": 35,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2077,
      "y": 1159,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2079,
        "y": 1164,
        "width": 30,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 722,
      "y": 233,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "code": "10C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 1329,
      "y": 1190,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "2C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 1956,
      "y": 1319,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "code": "6C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 1188,
      "y": 1623,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "code": "8C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 1610,
      "y": 1622,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "8C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 1050,
      "y": 231,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "code": "6B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 1973,
      "y": 352,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND gate; type from the parts list"
    }
  ]
}
