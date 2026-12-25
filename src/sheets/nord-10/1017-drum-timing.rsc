{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 6,
    "modified": "2026-12-25T20:00:42Z"
  },
  "sheet": {
    "id": "2A17",
    "title": "DRUM TIMING",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 21
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [
    {
      "ref": "5B",
      "type": "7476",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "74107",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "74123",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "74123",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "74107",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "7476",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "7476",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "7476",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "7474",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "7451",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "7430",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "7413",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "7432",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "7400",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "7400",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "7400",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "74132",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "9A",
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
    },
    {
      "ref": "17C",
      "type": "74123",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "74123",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "3A/1",
      "part": "3A",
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
      "id": "7C/1",
      "part": "7C",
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
      "id": "7C/2",
      "part": "7C",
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
      "id": "5C/1",
      "part": "5C",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "5C/2",
      "part": "5C",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "5C/3",
      "part": "5C",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "5C/4",
      "part": "5C",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "3C/1",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "3C/2",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "3C/3",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "3C/4",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "11C/1",
      "part": "11C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "11C/2",
      "part": "11C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "11C/3",
      "part": "11C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "11C/4",
      "part": "11C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "15A/1",
      "part": "15A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "15A/2",
      "part": "15A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "15A/3",
      "part": "15A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "15A/4",
      "part": "15A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "17B/1",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "inferred"
    },
    {
      "id": "17B/2",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "17B/3",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "17B/4",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "inferred"
    },
    {
      "id": "9A/1",
      "part": "9A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "inferred"
    },
    {
      "id": "9A/2",
      "part": "9A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "9A/3",
      "part": "9A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "9A/4",
      "part": "9A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "9A/5",
      "part": "9A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "9A/6",
      "part": "9A",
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
    "number": "1017",
    "title": "DRUM TIMING",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1017-drum-timing-files/sources/2A17-p21.png",
      "title": "2A17 DRUM TIMING (book page 21)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 21,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "DRUM TIMING",
      "source": 1,
      "sheetNumber": "2A17"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 459,
      "y": 1515,
      "width": 86,
      "height": 180,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0.357
    },
    {
      "source": 1,
      "x": 460,
      "y": 1248,
      "width": 87,
      "height": 177,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 2870,
      "y": 1140,
      "width": 91,
      "height": 177,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0.371
    },
    {
      "source": 1,
      "x": 3078,
      "y": 1141,
      "width": 91,
      "height": 177,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0.492
    },
    {
      "source": 1,
      "x": 1107,
      "y": 1338,
      "width": 88,
      "height": 179,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0.374
    },
    {
      "source": 1,
      "x": 1430,
      "y": 1340,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1435,
      "y": 619,
      "width": 87,
      "height": 178,
      "kind": "chip",
      "ref": "9C",
      "by": "tool",
      "score": 0.322
    },
    {
      "source": 1,
      "x": 1433,
      "y": 987,
      "width": 88,
      "height": 175,
      "kind": "chip",
      "ref": "9C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3082,
      "y": 731,
      "width": 89,
      "height": 176,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0.312
    },
    {
      "source": 1,
      "x": 1427,
      "y": 1698,
      "width": 91,
      "height": 180,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 465,
      "y": 453,
      "width": 88,
      "height": 176,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 467,
      "y": 187,
      "width": 88,
      "height": 178,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 458,
      "y": 1785,
      "width": 87,
      "height": 180,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.52
    },
    {
      "source": 1,
      "x": 455,
      "y": 2053,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 461,
      "y": 981,
      "width": 88,
      "height": 177,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0.38
    },
    {
      "source": 1,
      "x": 462,
      "y": 718,
      "width": 87,
      "height": 175,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2255,
      "y": 1345,
      "width": 87,
      "height": 177,
      "kind": "chip",
      "ref": "9B",
      "by": "tool",
      "score": 0.361
    },
    {
      "source": 1,
      "x": 2518,
      "y": 1347,
      "width": 89,
      "height": 175,
      "kind": "chip",
      "ref": "9B",
      "by": "tool",
      "score": 0.306
    },
    {
      "source": 1,
      "x": 1989,
      "y": 1313,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "ref": "11A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.336
    },
    {
      "source": 1,
      "x": 1897,
      "y": 1760,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "ref": "11A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.542
    },
    {
      "source": 1,
      "x": 1023,
      "y": 189,
      "width": 33,
      "height": 236,
      "kind": "gate",
      "ref": "3A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.595
    },
    {
      "source": 1,
      "x": 1193,
      "y": 1725,
      "width": 29,
      "height": 122,
      "kind": "gate",
      "ref": "7C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.347
    },
    {
      "source": 1,
      "x": 1897,
      "y": 1940,
      "width": 31,
      "height": 118,
      "kind": "gate",
      "ref": "7C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.546
    },
    {
      "source": 1,
      "x": 1637,
      "y": 970,
      "width": 65,
      "height": 63,
      "kind": "gate",
      "ref": "5C",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.379
    },
    {
      "source": 1,
      "x": 2395,
      "y": 2239,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "ref": "5C",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.413
    },
    {
      "source": 1,
      "x": 2075,
      "y": 1803,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "ref": "5C",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.389
    },
    {
      "source": 1,
      "x": 1291,
      "y": 265,
      "width": 59,
      "height": 60,
      "kind": "gate",
      "ref": "5C",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.456
    },
    {
      "source": 1,
      "x": 1190,
      "y": 2115,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "ref": "3C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.337
    },
    {
      "source": 1,
      "x": 1043,
      "y": 2039,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "ref": "3C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.32
    },
    {
      "source": 1,
      "x": 1190,
      "y": 2027,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "ref": "3C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.656
    },
    {
      "source": 1,
      "x": 1338,
      "y": 2100,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "3C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.605
    },
    {
      "source": 1,
      "x": 1140,
      "y": 602,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "ref": "11C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.363
    },
    {
      "source": 1,
      "x": 1138,
      "y": 970,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "ref": "11C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.448
    },
    {
      "source": 1,
      "x": 1287,
      "y": 705,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "ref": "11C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.33
    },
    {
      "source": 1,
      "x": 1285,
      "y": 1073,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "ref": "11C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.529
    },
    {
      "source": 1,
      "x": 1900,
      "y": 1580,
      "width": 30,
      "height": 57,
      "kind": "gate",
      "ref": "15A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.341
    },
    {
      "source": 1,
      "x": 2018,
      "y": 1491,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "ref": "15A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.344
    },
    {
      "source": 1,
      "x": 2458,
      "y": 1593,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "ref": "15A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.635
    },
    {
      "source": 1,
      "x": 1900,
      "y": 1475,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "17B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.42
    },
    {
      "source": 1,
      "x": 1139,
      "y": 719,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "ref": "17B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.449
    },
    {
      "source": 1,
      "x": 957,
      "y": 1455,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "ref": "17B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.33
    },
    {
      "source": 1,
      "x": 1138,
      "y": 1085,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "ref": "17B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.311
    },
    {
      "source": 1,
      "x": 1309,
      "y": 1757,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "ref": "9A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.574
    },
    {
      "source": 1,
      "x": 2575,
      "y": 1601,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "ref": "9A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.576
    },
    {
      "source": 1,
      "x": 2962,
      "y": 729,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "ref": "9A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.565
    },
    {
      "source": 1,
      "x": 2425,
      "y": 2122,
      "width": 33,
      "height": 56,
      "kind": "gate",
      "ref": "9A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.654
    },
    {
      "source": 1,
      "x": 2137,
      "y": 1495,
      "width": 33,
      "height": 55,
      "kind": "gate",
      "ref": "9A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.572
    },
    {
      "source": 1,
      "x": 2137,
      "y": 1345,
      "width": 33,
      "height": 56,
      "kind": "gate",
      "ref": "9A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.667
    },
    {
      "source": 1,
      "x": 2425,
      "y": 2002,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "ref": "3B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.568
    },
    {
      "source": 1,
      "x": 1142,
      "y": 280,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "3B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.478
    },
    {
      "source": 1,
      "x": 2753,
      "y": 1139,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "ref": "3B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.53
    },
    {
      "source": 1,
      "x": 2693,
      "y": 1465,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "ref": "3B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.594
    },
    {
      "source": 1,
      "x": 2340,
      "y": 1583,
      "width": 31,
      "height": 54,
      "kind": "gate",
      "ref": "3B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.608
    },
    {
      "source": 1,
      "x": 1749,
      "y": 2057,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "ref": "3B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.575
    },
    {
      "source": 1,
      "x": 2258,
      "y": 431,
      "width": 89,
      "height": 178,
      "kind": "chip",
      "ref": "17C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2551,
      "y": 433,
      "width": 90,
      "height": 177,
      "kind": "chip",
      "ref": "17C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2257,
      "y": 815,
      "width": 88,
      "height": 175,
      "kind": "chip",
      "ref": "15C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2549,
      "y": 817,
      "width": 89,
      "height": 176,
      "kind": "chip",
      "ref": "15C",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 21,
        "sheetNumber": "2A17",
        "revision": "1017/III",
        "title": "DRUM TIMING",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the NORD-10 drawings book research; no drawing of ours yet. Catalogue: not in catalogue."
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
      "x": 459,
      "y": 1515,
      "width": 86,
      "height": 180,
      "kind": "chip",
      "code": "5B",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0.357,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)",
      "found": {
        "x": 460,
        "y": 1485,
        "width": 85,
        "height": 274
      }
    },
    {
      "source": 1,
      "x": 2870,
      "y": 1140,
      "width": 91,
      "height": 177,
      "kind": "chip",
      "code": "13B",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 74107 (written in the box)",
      "found": {
        "x": 2871,
        "y": 1108,
        "width": 95,
        "height": 245
      }
    },
    {
      "source": 1,
      "x": 1107,
      "y": 1338,
      "width": 88,
      "height": 179,
      "kind": "chip",
      "code": "13C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)",
      "found": {
        "x": 1105,
        "y": 1313,
        "width": 90,
        "height": 243
      }
    },
    {
      "source": 1,
      "x": 1435,
      "y": 619,
      "width": 87,
      "height": 178,
      "kind": "chip",
      "code": "9C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)",
      "found": {
        "x": 1435,
        "y": 588,
        "width": 86,
        "height": 245
      }
    },
    {
      "source": 1,
      "x": 3082,
      "y": 731,
      "width": 89,
      "height": 176,
      "kind": "chip",
      "code": "13A",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 74107 (written in the box)",
      "found": {
        "x": 3084,
        "y": 715,
        "width": 83,
        "height": 246
      }
    },
    {
      "source": 1,
      "x": 3078,
      "y": 1141,
      "width": 91,
      "height": 177,
      "kind": "chip",
      "code": "13B",
      "type": "74107",
      "score": 0.492,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 74107 (written in the box)",
      "found": {
        "x": 3077,
        "y": 1131,
        "width": 91,
        "height": 223
      }
    },
    {
      "source": 1,
      "x": 2406,
      "y": 810,
      "width": 111,
      "height": 175,
      "kind": "chip",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no chip here: wires between the two halves of the one-shot 15C"
    },
    {
      "source": 1,
      "x": 465,
      "y": 453,
      "width": 88,
      "height": 176,
      "kind": "chip",
      "code": "7A",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)",
      "found": {
        "x": 465,
        "y": 458,
        "width": 89,
        "height": 208
      }
    },
    {
      "source": 1,
      "x": 458,
      "y": 1785,
      "width": 87,
      "height": 180,
      "kind": "chip",
      "code": "5A",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0.52,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)",
      "found": {
        "x": 461,
        "y": 1775,
        "width": 77,
        "height": 231
      }
    },
    {
      "source": 1,
      "x": 461,
      "y": 981,
      "width": 88,
      "height": 177,
      "kind": "chip",
      "code": "7B",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0.38,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)",
      "found": {
        "x": 462,
        "y": 982,
        "width": 89,
        "height": 199
      }
    },
    {
      "source": 1,
      "x": 460,
      "y": 1248,
      "width": 87,
      "height": 177,
      "kind": "chip",
      "code": "5B",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)",
      "found": {
        "x": 461,
        "y": 1263,
        "width": 81,
        "height": 174
      }
    },
    {
      "source": 1,
      "x": 2255,
      "y": 1345,
      "width": 87,
      "height": 177,
      "kind": "chip",
      "code": "9B",
      "type": "7474",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7474 (written in the box)",
      "found": {
        "x": 2257,
        "y": 1363,
        "width": 81,
        "height": 159
      }
    },
    {
      "source": 1,
      "x": 2518,
      "y": 1347,
      "width": 89,
      "height": 175,
      "kind": "chip",
      "code": "9B",
      "type": "7474",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7474 (written in the box)",
      "found": {
        "x": 2524,
        "y": 1373,
        "width": 77,
        "height": 147
      }
    },
    {
      "source": 1,
      "x": 2520,
      "y": 1360,
      "width": 85,
      "height": 188,
      "kind": "gate",
      "gate": "other",
      "code": "9A",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "not a gate: one half of the flip-flop 9B (7474), which has its own chip box"
    },
    {
      "source": 1,
      "x": 1989,
      "y": 1313,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "11A",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR gate, two 2-input AND parts: 7451; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1981,
        "y": 1322,
        "width": 50,
        "height": 112
      }
    },
    {
      "source": 1,
      "x": 1023,
      "y": 189,
      "width": 33,
      "height": 236,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.595,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8-input NAND, pins 1-6, 11, 12 to 8: 7430; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1019,
        "y": 250,
        "width": 43,
        "height": 120
      }
    },
    {
      "source": 1,
      "x": 1193,
      "y": 1725,
      "width": 29,
      "height": 122,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.347,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input box with the top edge run on to the right and the bottom edge to the left: 7413 Schmitt NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1181,
        "y": 1735,
        "width": 49,
        "height": 102
      }
    },
    {
      "source": 1,
      "x": 1637,
      "y": 970,
      "width": 65,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "5C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.379,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1637,
        "y": 969,
        "width": 65,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1897,
      "y": 1760,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "11A",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.542,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR gate, two 2-input AND parts: 7451; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1895,
        "y": 1779,
        "width": 45,
        "height": 94
      }
    },
    {
      "source": 1,
      "x": 1897,
      "y": 1940,
      "width": 31,
      "height": 118,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input box with the top edge run on to the right and the bottom edge to the left: 7413 Schmitt NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1892,
        "y": 1951,
        "width": 44,
        "height": 94
      }
    },
    {
      "source": 1,
      "x": 2395,
      "y": 2239,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "5C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2395,
        "y": 2238,
        "width": 62,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1190,
      "y": 2115,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1171,
        "y": 2084,
        "width": 57,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2075,
      "y": 1803,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "5C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2075,
        "y": 1803,
        "width": 62,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1140,
      "y": 602,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1131,
        "y": 607,
        "width": 53,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1291,
      "y": 265,
      "width": 59,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "5C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1292,
        "y": 264,
        "width": 59,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1043,
      "y": 2039,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1015,
        "y": 2029,
        "width": 54,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1900,
      "y": 1580,
      "width": 30,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1886,
        "y": 1550,
        "width": 49,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 1138,
      "y": 970,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1130,
        "y": 974,
        "width": 49,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2018,
      "y": 1491,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2009,
        "y": 1463,
        "width": 43,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1287,
      "y": 705,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1279,
        "y": 677,
        "width": 40,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 1900,
      "y": 1475,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with the top edge run on to the right and the bottom edge to the left: 74132 Schmitt NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1891,
        "y": 1449,
        "width": 40,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 1190,
      "y": 2027,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.656,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1189,
        "y": 2026,
        "width": 42,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1332,
      "width": 39,
      "height": 76,
      "kind": "gate",
      "gate": "nor",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the right half of the AND-OR gate 11A, which has its own box"
    },
    {
      "source": 1,
      "x": 1139,
      "y": 719,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.449,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with the top edge run on to the right and the bottom edge to the left: 74132 Schmitt NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1131,
        "y": 694,
        "width": 40,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 1285,
      "y": 1073,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.529,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1279,
        "y": 1078,
        "width": 45,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 957,
      "y": 1455,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with the top edge run on to the right and the bottom edge to the left: 74132 Schmitt NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 948,
        "y": 1432,
        "width": 37,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1138,
      "y": 1085,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with the top edge run on to the right and the bottom edge to the left: 74132 Schmitt NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1130,
        "y": 1070,
        "width": 42,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2458,
      "y": 1593,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.635,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2457,
        "y": 1593,
        "width": 33,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1132,
      "y": 577,
      "width": 37,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the upper part of the NAND 11C, which has its own box"
    },
    {
      "source": 1,
      "x": 1309,
      "y": 1757,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.574,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1309,
        "y": 1757,
        "width": 36,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1269,
      "y": 212,
      "width": 40,
      "height": 52,
      "kind": "gate",
      "gate": "or",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: pin number 2 and a wire corner"
    },
    {
      "source": 1,
      "x": 2425,
      "y": 2002,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2426,
        "y": 2003,
        "width": 34,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1142,
      "y": 280,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1142,
        "y": 279,
        "width": 33,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2753,
      "y": 1139,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2754,
        "y": 1139,
        "width": 33,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2575,
      "y": 1601,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.576,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2575,
        "y": 1601,
        "width": 38,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2962,
      "y": 729,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.565,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2962,
        "y": 729,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2693,
      "y": 1465,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.594,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2694,
        "y": 1465,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2425,
      "y": 2122,
      "width": 33,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2426,
        "y": 2122,
        "width": 34,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2340,
      "y": 1583,
      "width": 31,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.608,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2340,
        "y": 1584,
        "width": 35,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1749,
      "y": 2057,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.575,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1750,
        "y": 2057,
        "width": 32,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2137,
      "y": 1495,
      "width": 33,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.572,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2137,
        "y": 1496,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2137,
      "y": 1345,
      "width": 33,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.667,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2137,
        "y": 1347,
        "width": 34,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1338,
      "y": 2100,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.605,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1338,
        "y": 2108,
        "width": 31,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2433,
      "y": 1612,
      "width": 26,
      "height": 34,
      "kind": "gate",
      "gate": "nand",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: pin number 9 of the NAND 15A"
    },
    {
      "source": 1,
      "x": 1165,
      "y": 1774,
      "width": 27,
      "height": 32,
      "kind": "gate",
      "gate": "nand",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: pin number 12 of the Schmitt NAND 7C"
    },
    {
      "source": 1,
      "x": 467,
      "y": 187,
      "width": 88,
      "height": 178,
      "kind": "chip",
      "code": "7A",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)"
    },
    {
      "source": 1,
      "x": 462,
      "y": 718,
      "width": 87,
      "height": 175,
      "kind": "chip",
      "code": "7B",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)"
    },
    {
      "source": 1,
      "x": 455,
      "y": 2053,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "code": "5A",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)"
    },
    {
      "source": 1,
      "x": 1433,
      "y": 987,
      "width": 88,
      "height": 175,
      "kind": "chip",
      "code": "9C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)"
    },
    {
      "source": 1,
      "x": 1430,
      "y": 1340,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "code": "13C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)"
    },
    {
      "source": 1,
      "x": 2258,
      "y": 431,
      "width": 89,
      "height": 178,
      "kind": "chip",
      "code": "17C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)"
    },
    {
      "source": 1,
      "x": 2551,
      "y": 433,
      "width": 90,
      "height": 177,
      "kind": "chip",
      "code": "17C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)"
    },
    {
      "source": 1,
      "x": 2257,
      "y": 815,
      "width": 88,
      "height": 175,
      "kind": "chip",
      "code": "15C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)"
    },
    {
      "source": 1,
      "x": 2549,
      "y": 817,
      "width": 89,
      "height": 176,
      "kind": "chip",
      "code": "15C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)"
    },
    {
      "source": 1,
      "x": 1427,
      "y": 1698,
      "width": 91,
      "height": 180,
      "kind": "chip",
      "code": "13A",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 74107 (written in the box)"
    }
  ]
}
