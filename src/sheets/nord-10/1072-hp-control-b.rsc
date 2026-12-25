{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 7,
    "modified": "2026-12-25T20:01:19Z"
  },
  "sheet": {
    "id": "2A72",
    "title": "HP CONTROL B",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 85
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [
    {
      "ref": "15D",
      "type": "7474",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "74123",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "7474",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "74121",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "74123",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "7451",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "7451",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7408",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "7410",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "7400",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "7400",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "7408",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "74H11",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "7400",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "7402",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "7400",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "7402",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "7402",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7430",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "7404",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "7404",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7404",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "7404",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "8C/1",
      "part": "8C",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "8C/2",
      "part": "8C",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "8C/3",
      "part": "8C",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "8C/4",
      "part": "8C",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "5C/1",
      "part": "5C",
      "kind": "nand",
      "inputs": [
        3,
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "5C/2",
      "part": "5C",
      "kind": "nand",
      "inputs": [
        9,
        10,
        11
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "5C/3",
      "part": "5C",
      "kind": "nand",
      "inputs": [
        1,
        2,
        13
      ],
      "output": 12,
      "confidence": "inferred"
    },
    {
      "id": "3A/1",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "3A/2",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "3A/3",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "3A/4",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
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
      "id": "5D/1",
      "part": "5D",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "5D/2",
      "part": "5D",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "5D/3",
      "part": "5D",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "5D/4",
      "part": "5D",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "13B/1",
      "part": "13B",
      "kind": "and",
      "inputs": [
        3,
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "13B/2",
      "part": "13B",
      "kind": "and",
      "inputs": [
        9,
        10,
        11
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "13B/3",
      "part": "13B",
      "kind": "and",
      "inputs": [
        1,
        2,
        13
      ],
      "output": 12,
      "confidence": "inferred"
    },
    {
      "id": "6B/1",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "6B/2",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "6B/3",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "6B/4",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "13A/1",
      "part": "13A",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "inferred"
    },
    {
      "id": "13A/2",
      "part": "13A",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "13A/3",
      "part": "13A",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "13A/4",
      "part": "13A",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "inferred"
    },
    {
      "id": "17A/1",
      "part": "17A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "17A/2",
      "part": "17A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "17A/3",
      "part": "17A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "17A/4",
      "part": "17A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "1B/1",
      "part": "1B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "inferred"
    },
    {
      "id": "1B/2",
      "part": "1B",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "1B/3",
      "part": "1B",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "1B/4",
      "part": "1B",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "inferred"
    },
    {
      "id": "2D/1",
      "part": "2D",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "inferred"
    },
    {
      "id": "2D/2",
      "part": "2D",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "2D/3",
      "part": "2D",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "2D/4",
      "part": "2D",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "inferred"
    },
    {
      "id": "6A/1",
      "part": "6A",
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
      "id": "12C/1",
      "part": "12C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "inferred"
    },
    {
      "id": "12C/2",
      "part": "12C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "12C/3",
      "part": "12C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "12C/4",
      "part": "12C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "12C/5",
      "part": "12C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "12C/6",
      "part": "12C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "inferred"
    },
    {
      "id": "9B/1",
      "part": "9B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "inferred"
    },
    {
      "id": "9B/2",
      "part": "9B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "9B/3",
      "part": "9B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "9B/4",
      "part": "9B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "9B/5",
      "part": "9B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "9B/6",
      "part": "9B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "inferred"
    },
    {
      "id": "18C/1",
      "part": "18C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "inferred"
    },
    {
      "id": "18C/2",
      "part": "18C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "18C/3",
      "part": "18C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "18C/4",
      "part": "18C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "18C/5",
      "part": "18C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "18C/6",
      "part": "18C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "inferred"
    },
    {
      "id": "3B/1",
      "part": "3B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "inferred"
    },
    {
      "id": "3B/2",
      "part": "3B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "3B/3",
      "part": "3B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "3B/4",
      "part": "3B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "3B/5",
      "part": "3B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "3B/6",
      "part": "3B",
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
    "number": "1072",
    "partNumber": "322153",
    "title": "HP Control B",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "HP control B.",
    "printVersion": "V",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "IV",
        "eco": "_"
      },
      {
        "print": "V",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1072-hp-control-b-files/sources/2A72-p85.png",
      "title": "2A72 HP CONTROL B (book page 85)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 85,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "HP CONTROL B",
      "source": 1,
      "sheetNumber": "2A72"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1364,
      "y": 742,
      "width": 95,
      "height": 180,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0.597
    },
    {
      "source": 1,
      "x": 1365,
      "y": 287,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0.618
    },
    {
      "source": 1,
      "x": 3048,
      "y": 277,
      "width": 93,
      "height": 181,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0.318
    },
    {
      "source": 1,
      "x": 2638,
      "y": 277,
      "width": 93,
      "height": 180,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1360,
      "y": 1153,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "15C",
      "by": "tool",
      "score": 0.426
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1303,
      "width": 94,
      "height": 182,
      "kind": "chip",
      "ref": "15C",
      "by": "tool",
      "score": 0.461
    },
    {
      "source": 1,
      "x": 2636,
      "y": 952,
      "width": 91,
      "height": 181,
      "kind": "chip",
      "ref": "18D",
      "by": "tool",
      "score": 0.317
    },
    {
      "source": 1,
      "x": 800,
      "y": 933,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 2632,
      "y": 1304,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2159,
      "y": 2129,
      "width": 65,
      "height": 123,
      "kind": "gate",
      "ref": "9A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.455
    },
    {
      "source": 1,
      "x": 2657,
      "y": 1645,
      "width": 63,
      "height": 124,
      "kind": "gate",
      "ref": "9A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.529
    },
    {
      "source": 1,
      "x": 417,
      "y": 723,
      "width": 66,
      "height": 123,
      "kind": "gate",
      "ref": "18B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.378
    },
    {
      "source": 1,
      "x": 2902,
      "y": 320,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.384
    },
    {
      "source": 1,
      "x": 1034,
      "y": 1196,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.408
    },
    {
      "source": 1,
      "x": 1033,
      "y": 1387,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "8C",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.437
    },
    {
      "source": 1,
      "x": 1276,
      "y": 537,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "8C",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.413
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1892,
      "width": 33,
      "height": 94,
      "kind": "gate",
      "ref": "5C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.358
    },
    {
      "source": 1,
      "x": 979,
      "y": 549,
      "width": 33,
      "height": 93,
      "kind": "gate",
      "ref": "5C",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1774,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "ref": "5C",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3076,
      "y": 835,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "3A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.445
    },
    {
      "source": 1,
      "x": 687,
      "y": 180,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "3A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.35
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1626,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "3A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.394
    },
    {
      "source": 1,
      "x": 685,
      "y": 445,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "3A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.494
    },
    {
      "source": 1,
      "x": 2161,
      "y": 1642,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "2C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.301
    },
    {
      "source": 1,
      "x": 832,
      "y": 535,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "2C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 2012,
      "y": 1819,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "2C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.43
    },
    {
      "source": 1,
      "x": 831,
      "y": 623,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "2C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.624
    },
    {
      "source": 1,
      "x": 2017,
      "y": 921,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "ref": "5D",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.37
    },
    {
      "source": 1,
      "x": 2872,
      "y": 613,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "ref": "5D",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.372
    },
    {
      "source": 1,
      "x": 3223,
      "y": 644,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "5D",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.3
    },
    {
      "source": 1,
      "x": 2667,
      "y": 628,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "ref": "5D",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.374
    },
    {
      "source": 1,
      "x": 1359,
      "y": 1594,
      "width": 63,
      "height": 94,
      "kind": "gate",
      "ref": "13B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 2491,
      "y": 349,
      "width": 65,
      "height": 91,
      "kind": "gate",
      "ref": "13B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.339
    },
    {
      "source": 1,
      "x": 739,
      "y": 1371,
      "width": 62,
      "height": 94,
      "kind": "gate",
      "ref": "13B",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2425,
      "y": 1834,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.357
    },
    {
      "source": 1,
      "x": 416,
      "y": 972,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 1208,
      "y": 1799,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.537
    },
    {
      "source": 1,
      "x": 2278,
      "y": 1847,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 915,
      "y": 1404,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "ref": "13A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.34
    },
    {
      "source": 1,
      "x": 1212,
      "y": 1211,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "13A",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.649
    },
    {
      "source": 1,
      "x": 1157,
      "y": 551,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "13A",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.676
    },
    {
      "source": 1,
      "x": 416,
      "y": 1091,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "13A",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.679
    },
    {
      "source": 1,
      "x": 2429,
      "y": 1010,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "17A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.354
    },
    {
      "source": 1,
      "x": 1328,
      "y": 1021,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "17A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.593
    },
    {
      "source": 1,
      "x": 271,
      "y": 649,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "17A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.646
    },
    {
      "source": 1,
      "x": 1211,
      "y": 1402,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "17A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.504
    },
    {
      "source": 1,
      "x": 835,
      "y": 196,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "1B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.367
    },
    {
      "source": 1,
      "x": 1158,
      "y": 345,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "1B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.551
    },
    {
      "source": 1,
      "x": 536,
      "y": 636,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "1B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.542
    },
    {
      "source": 1,
      "x": 1037,
      "y": 432,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "1B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.602
    },
    {
      "source": 1,
      "x": 2871,
      "y": 718,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "2D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 2046,
      "y": 1010,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "2D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.659
    },
    {
      "source": 1,
      "x": 3077,
      "y": 629,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "2D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.687
    },
    {
      "source": 1,
      "x": 2165,
      "y": 995,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "ref": "2D",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.622
    },
    {
      "source": 1,
      "x": 1207,
      "y": 2035,
      "width": 34,
      "height": 240,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.355
    },
    {
      "source": 1,
      "x": 1540,
      "y": 1067,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "12C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.541
    },
    {
      "source": 1,
      "x": 1540,
      "y": 1153,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "12C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.524
    },
    {
      "source": 1,
      "x": 2281,
      "y": 993,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "12C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.587
    },
    {
      "source": 1,
      "x": 1541,
      "y": 743,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "12C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.559
    },
    {
      "source": 1,
      "x": 269,
      "y": 959,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "ref": "12C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.645
    },
    {
      "source": 1,
      "x": 2014,
      "y": 2140,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "9B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.489
    },
    {
      "source": 1,
      "x": 2545,
      "y": 1820,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "9B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.504
    },
    {
      "source": 1,
      "x": 1209,
      "y": 1579,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "9B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 825,
      "y": 1503,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "9B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.597
    },
    {
      "source": 1,
      "x": 2011,
      "y": 2055,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "ref": "9B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.55
    },
    {
      "source": 1,
      "x": 2013,
      "y": 2228,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "9B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.609
    },
    {
      "source": 1,
      "x": 270,
      "y": 737,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.53
    },
    {
      "source": 1,
      "x": 1545,
      "y": 196,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.598
    },
    {
      "source": 1,
      "x": 1545,
      "y": 289,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "ref": "18C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.676
    },
    {
      "source": 1,
      "x": 1328,
      "y": 1401,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.61
    },
    {
      "source": 1,
      "x": 1447,
      "y": 1021,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.638
    },
    {
      "source": 1,
      "x": 2077,
      "y": 539,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "18C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.664
    },
    {
      "source": 1,
      "x": 1354,
      "y": 2124,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "3B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.597
    },
    {
      "source": 1,
      "x": 686,
      "y": 268,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "3B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.674
    },
    {
      "source": 1,
      "x": 686,
      "y": 357,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "3B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.657
    },
    {
      "source": 1,
      "x": 563,
      "y": 1353,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "3B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.642
    },
    {
      "source": 1,
      "x": 949,
      "y": 374,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "3B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.676
    },
    {
      "source": 1,
      "x": 561,
      "y": 1560,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "3B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.603
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 85,
        "sheetNumber": "2A72",
        "revision": "1072/IV,V",
        "title": "HP CONTROL B",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "ND-12.008.01 NORD-10 HP 7970 Mag Tape Interface (PDF kept outside the repository)",
        "pdfPage": 29,
        "sheetNumber": "2A72",
        "revision": "HP CONTROL B 1072/IV,V",
        "confidence": "proven",
        "note": "a copy of the drawing in another document"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322153-1.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322153-2.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322153-3.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322153-4.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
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
      "x": 1364,
      "y": 742,
      "width": 95,
      "height": 180,
      "kind": "chip",
      "code": "15D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a flip-flop pack, no type in the box; type from the parts list (2 pk 7474: 15D, 15C)",
      "found": {
        "x": 1370,
        "y": 690,
        "width": 88,
        "height": 312
      }
    },
    {
      "source": 1,
      "x": 1365,
      "y": 287,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "15D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a flip-flop pack, no type in the box; type from the parts list (2 pk 7474: 15D, 15C)",
      "found": {
        "x": 1373,
        "y": 239,
        "width": 82,
        "height": 309
      }
    },
    {
      "source": 1,
      "x": 3048,
      "y": 277,
      "width": 93,
      "height": 181,
      "kind": "chip",
      "code": "11D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a one-shot, 123 written in the box",
      "found": {
        "x": 3050,
        "y": 236,
        "width": 88,
        "height": 269
      }
    },
    {
      "source": 1,
      "x": 1360,
      "y": 1153,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "15C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a flip-flop pack, no type in the box; type from the parts list (2 pk 7474: 15D, 15C)",
      "found": {
        "x": 1365,
        "y": 1131,
        "width": 90,
        "height": 254
      }
    },
    {
      "source": 1,
      "x": 2636,
      "y": 952,
      "width": 91,
      "height": 181,
      "kind": "chip",
      "code": "18D",
      "type": "74121",
      "readBy": "a person, 2026-12-24",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one-shot, 121 written in the box",
      "found": {
        "x": 2643,
        "y": 913,
        "width": 86,
        "height": 258
      }
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1303,
      "width": 94,
      "height": 182,
      "kind": "chip",
      "code": "15C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.461,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a flip-flop pack, no type in the box; type from the parts list (2 pk 7474: 15D, 15C)",
      "found": {
        "x": 2020,
        "y": 1293,
        "width": 92,
        "height": 226
      }
    },
    {
      "source": 1,
      "x": 800,
      "y": 933,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "code": "8D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a one-shot, 123 written in the box",
      "found": {
        "x": 802,
        "y": 922,
        "width": 88,
        "height": 201
      }
    },
    {
      "source": 1,
      "x": 800,
      "y": 923,
      "width": 91,
      "height": 206,
      "kind": "gate",
      "gate": "other",
      "code": "8D",
      "type": "74123",
      "readBy": "carried from chip box 7 at 8D, settled by a person",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "second box on one-shot 8D, found as a gate; the one-shot half has its own chip box"
    },
    {
      "source": 1,
      "x": 2159,
      "y": 2129,
      "width": 65,
      "height": 123,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "9A",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.455,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate; type from the parts list (2 pk 7451: 18B, 9A)",
      "found": {
        "x": 2157,
        "y": 2138,
        "width": 49,
        "height": 112
      }
    },
    {
      "source": 1,
      "x": 417,
      "y": 723,
      "width": 66,
      "height": 123,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18B",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.378,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate; type from the parts list (2 pk 7451: 18B, 9A)",
      "found": {
        "x": 415,
        "y": 738,
        "width": 47,
        "height": 103
      }
    },
    {
      "source": 1,
      "x": 2902,
      "y": 320,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "8C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.384,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 2901,
        "y": 315,
        "width": 66,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1892,
      "width": 33,
      "height": 94,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list (1 pk 7410)",
      "found": {
        "x": 2156,
        "y": 1909,
        "width": 53,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 3076,
      "y": 835,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 3071,
        "y": 816,
        "width": 46,
        "height": 92
      }
    },
    {
      "source": 1,
      "x": 2161,
      "y": 1642,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 2142,
        "y": 1609,
        "width": 57,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 2017,
      "y": 921,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "5D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 2019,
        "y": 920,
        "width": 62,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1034,
      "y": 1196,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "8C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.408,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 1030,
        "y": 1199,
        "width": 65,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2657,
      "y": 1645,
      "width": 63,
      "height": 124,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "9A",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.529,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate; type from the parts list (2 pk 7451: 18B, 9A)",
      "found": {
        "x": 2656,
        "y": 1669,
        "width": 43,
        "height": 88
      }
    },
    {
      "source": 1,
      "x": 2872,
      "y": 613,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "5D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.372,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 2867,
        "y": 620,
        "width": 63,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1033,
      "y": 1387,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "8C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.437,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 1036,
        "y": 1386,
        "width": 60,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1359,
      "y": 1594,
      "width": 63,
      "height": 94,
      "kind": "gate",
      "gate": "and",
      "code": "13B",
      "type": "74H11",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate; type from the parts list (1 pk 74H11)",
      "found": {
        "x": 1365,
        "y": 1591,
        "width": 48,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 687,
      "y": 180,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 683,
        "y": 170,
        "width": 45,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 1276,
      "y": 537,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "8C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 1272,
        "y": 541,
        "width": 62,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 3223,
      "y": 644,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "5D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.3,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 3222,
        "y": 646,
        "width": 58,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2425,
      "y": 1834,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.357,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 2412,
        "y": 1818,
        "width": 45,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 2667,
      "y": 628,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "5D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 2671,
        "y": 629,
        "width": 54,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 915,
      "y": 1404,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 898,
        "y": 1395,
        "width": 49,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2429,
      "y": 1010,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "17A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 2422,
        "y": 987,
        "width": 42,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 835,
      "y": 196,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "1B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 820,
        "y": 190,
        "width": 45,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2871,
      "y": 718,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "2D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 2856,
        "y": 710,
        "width": 45,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 832,
      "y": 535,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 828,
        "y": 530,
        "width": 44,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1207,
      "y": 2035,
      "width": 34,
      "height": 240,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input NAND gate; type from the parts list (1 pk 7430)",
      "found": {
        "x": 1207,
        "y": 2120,
        "width": 36,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 1328,
      "y": 1021,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "17A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.593,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 1326,
        "y": 1017,
        "width": 39,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2684,
      "y": 1667,
      "width": 37,
      "height": 70,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "right half of AND-OR-INVERT gate 9A found as a gate of its own; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1626,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.394,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 2009,
        "y": 1627,
        "width": 41,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2491,
      "y": 349,
      "width": 65,
      "height": 91,
      "kind": "gate",
      "gate": "and",
      "code": "13B",
      "type": "74H11",
      "readBy": "a person, 2026-12-24",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate; type from the parts list (1 pk 74H11)",
      "found": {
        "x": 2500,
        "y": 358,
        "width": 45,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2012,
      "y": 1819,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.43,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 2006,
        "y": 1817,
        "width": 48,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 416,
      "y": 972,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 418,
        "y": 979,
        "width": 39,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1540,
      "y": 1067,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.541,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1541,
        "y": 1065,
        "width": 35,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1208,
      "y": 1799,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.537,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 1209,
        "y": 1795,
        "width": 33,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 271,
      "y": 649,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "17A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.646,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 271,
        "y": 646,
        "width": 36,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1211,
      "y": 1402,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "17A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 1212,
        "y": 1398,
        "width": 35,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2014,
      "y": 2140,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 2013,
        "y": 2142,
        "width": 35,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1158,
      "y": 345,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "1B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.551,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 1157,
        "y": 342,
        "width": 34,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2545,
      "y": 1820,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 2545,
        "y": 1823,
        "width": 36,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1209,
      "y": 1579,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1210,
        "y": 1581,
        "width": 38,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 412,
      "y": 705,
      "width": 37,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin number 1 and the top left corner of AND-OR-INVERT gate 18B; the gate has its own box"
    },
    {
      "source": 1,
      "x": 270,
      "y": 737,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 269,
        "y": 740,
        "width": 41,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1354,
      "y": 2124,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1357,
        "y": 2123,
        "width": 35,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 685,
      "y": 445,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 688,
        "y": 447,
        "width": 34,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 536,
      "y": 636,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "1B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.542,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 535,
        "y": 637,
        "width": 36,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1540,
      "y": 1153,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1542,
        "y": 1155,
        "width": 33,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2281,
      "y": 993,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.587,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 2284,
        "y": 998,
        "width": 36,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1212,
      "y": 1211,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.649,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 1214,
        "y": 1210,
        "width": 32,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1545,
      "y": 196,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.598,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1547,
        "y": 203,
        "width": 37,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2046,
      "y": 1010,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "2D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.659,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 2048,
        "y": 1012,
        "width": 33,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1541,
      "y": 743,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1543,
        "y": 748,
        "width": 38,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1545,
      "y": 289,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1545,
        "y": 294,
        "width": 41,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 1328,
      "y": 1401,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.61,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1331,
        "y": 1405,
        "width": 33,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 686,
      "y": 268,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 689,
        "y": 271,
        "width": 36,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 686,
      "y": 357,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.657,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 688,
        "y": 362,
        "width": 36,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1157,
      "y": 551,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 1159,
        "y": 550,
        "width": 30,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 3077,
      "y": 629,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "2D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.687,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 3078,
        "y": 629,
        "width": 32,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1447,
      "y": 1021,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.638,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1450,
        "y": 1027,
        "width": 34,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2077,
      "y": 539,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.664,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 2079,
        "y": 545,
        "width": 38,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2165,
      "y": 995,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "2D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.622,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 2166,
        "y": 995,
        "width": 30,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 825,
      "y": 1503,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 827,
        "y": 1506,
        "width": 33,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 563,
      "y": 1353,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.642,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 565,
        "y": 1359,
        "width": 34,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2011,
      "y": 2055,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.55,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 2014,
        "y": 2058,
        "width": 33,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 949,
      "y": 374,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 952,
        "y": 381,
        "width": 36,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 416,
      "y": 1091,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.679,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 418,
        "y": 1091,
        "width": 30,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2013,
      "y": 2228,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.609,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 2015,
        "y": 2233,
        "width": 32,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 269,
      "y": 959,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.645,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 271,
        "y": 963,
        "width": 37,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 831,
      "y": 623,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 833,
        "y": 627,
        "width": 32,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 561,
      "y": 1560,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.603,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 563,
        "y": 1567,
        "width": 36,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1037,
      "y": 432,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "1B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 1040,
        "y": 437,
        "width": 28,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2632,
      "y": 1304,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "code": "8D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a one-shot, 123 written in the box"
    },
    {
      "source": 1,
      "x": 2638,
      "y": 277,
      "width": 93,
      "height": 180,
      "kind": "chip",
      "code": "11D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a one-shot, 123 written in the box"
    },
    {
      "source": 1,
      "x": 2278,
      "y": 1847,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)"
    },
    {
      "source": 1,
      "x": 979,
      "y": 549,
      "width": 33,
      "height": 93,
      "kind": "gate",
      "code": "5C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (1 pk 7410)"
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1774,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "code": "5C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (1 pk 7410)"
    },
    {
      "source": 1,
      "x": 739,
      "y": 1371,
      "width": 62,
      "height": 94,
      "kind": "gate",
      "code": "13B",
      "type": "74H11",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: and; three-input AND gate; type from the parts list (1 pk 74H11)"
    }
  ]
}
