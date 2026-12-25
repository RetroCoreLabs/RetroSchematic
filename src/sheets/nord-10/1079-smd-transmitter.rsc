{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 7,
    "modified": "2026-12-25T20:01:24Z"
  },
  "sheet": {
    "id": "2A79",
    "title": "SMD TRANSMITTER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 95
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [
    {
      "ref": "8B",
      "type": "74165",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "74164",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "74165",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "7442",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "8098",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "8097",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "74161",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "8098",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "8098",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "7410",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7403",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "7404",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6B",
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
      "ref": "4D",
      "type": "74123",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7410",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "6C/1",
      "part": "6C",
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
      "id": "6C/2",
      "part": "6C",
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
      "id": "6C/3",
      "part": "6C",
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
      "id": "2D/1",
      "part": "2D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "inferred"
    },
    {
      "id": "2D/2",
      "part": "2D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "2D/3",
      "part": "2D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "2D/4",
      "part": "2D",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "2D/5",
      "part": "2D",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "2D/6",
      "part": "2D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "inferred"
    },
    {
      "id": "6B/1",
      "part": "6B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "inferred"
    },
    {
      "id": "6B/2",
      "part": "6B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "inferred"
    },
    {
      "id": "6B/3",
      "part": "6B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "inferred"
    },
    {
      "id": "6B/4",
      "part": "6B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "inferred"
    },
    {
      "id": "6B/5",
      "part": "6B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "inferred"
    },
    {
      "id": "6B/6",
      "part": "6B",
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
    },
    {
      "id": "8C/1",
      "part": "8C",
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
      "id": "8C/2",
      "part": "8C",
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
      "id": "8C/3",
      "part": "8C",
      "kind": "nand",
      "inputs": [
        1,
        2,
        13
      ],
      "output": 12,
      "confidence": "inferred"
    }
  ],
  "nets": [],
  "board": {
    "number": "1079",
    "partNumber": "322160",
    "title": "SMD Transmitter",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "SMD transmitter.",
    "printVersion": "V",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "V",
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
    "leds": [
      {
        "id": "LED1",
        "color": "red",
        "text": "LED1 (red) -"
      },
      {
        "id": "LED2",
        "color": "red",
        "text": "LED2 (red) -"
      },
      {
        "id": "LED3",
        "color": "red",
        "text": "LED3 (red) -"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1079-smd-transmitter-files/sources/2A79-p95.png",
      "title": "2A79 SMD TRANSMITTER (book page 95)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 95,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "SMD TRANSMITTER",
      "source": 1,
      "sheetNumber": "2A79"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 479,
      "y": 176,
      "width": 126,
      "height": 478,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.723
    },
    {
      "source": 1,
      "x": 1164,
      "y": 183,
      "width": 123,
      "height": 477,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.829
    },
    {
      "source": 1,
      "x": 472,
      "y": 826,
      "width": 125,
      "height": 474,
      "kind": "chip",
      "ref": "11B",
      "by": "tool",
      "score": 0.868
    },
    {
      "source": 1,
      "x": 1855,
      "y": 1867,
      "width": 93,
      "height": 330,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0.762
    },
    {
      "source": 1,
      "x": 467,
      "y": 1473,
      "width": 63,
      "height": 355,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0.896
    },
    {
      "source": 1,
      "x": 974,
      "y": 1476,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "ref": "13D",
      "by": "tool",
      "score": 0.528
    },
    {
      "source": 1,
      "x": 1621,
      "y": 1865,
      "width": 91,
      "height": 358,
      "kind": "chip",
      "ref": "6D",
      "by": "tool",
      "score": 0.54
    },
    {
      "source": 1,
      "x": 970,
      "y": 1917,
      "width": 63,
      "height": 255,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0.736
    },
    {
      "source": 1,
      "x": 968,
      "y": 2168,
      "width": 64,
      "height": 107,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 464,
      "y": 1913,
      "width": 63,
      "height": 245,
      "kind": "chip",
      "ref": "11C",
      "by": "tool",
      "score": 0.759
    },
    {
      "source": 1,
      "x": 462,
      "y": 2159,
      "width": 64,
      "height": 109,
      "kind": "chip",
      "ref": "11C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2833,
      "y": 1198,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "ref": "6C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.35
    },
    {
      "source": 1,
      "x": 2829,
      "y": 1491,
      "width": 33,
      "height": 94,
      "kind": "gate",
      "ref": "6C",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1831,
      "y": 1500,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.484
    },
    {
      "source": 1,
      "x": 1157,
      "y": 1273,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "2D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.62
    },
    {
      "source": 1,
      "x": 829,
      "y": 917,
      "width": 37,
      "height": 65,
      "kind": "gate",
      "ref": "2D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 1840,
      "y": 587,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "2D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.57
    },
    {
      "source": 1,
      "x": 1502,
      "y": 2160,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "2D",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.514
    },
    {
      "source": 1,
      "x": 1158,
      "y": 1037,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "2D",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.694
    },
    {
      "source": 1,
      "x": 1157,
      "y": 1156,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "2D",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.655
    },
    {
      "source": 1,
      "x": 1740,
      "y": 1777,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.473
    },
    {
      "source": 1,
      "x": 832,
      "y": 1005,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.52
    },
    {
      "source": 1,
      "x": 1048,
      "y": 181,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.631
    },
    {
      "source": 1,
      "x": 1294,
      "y": 2233,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.58
    },
    {
      "source": 1,
      "x": 1425,
      "y": 879,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.606
    },
    {
      "source": 1,
      "x": 1545,
      "y": 717,
      "width": 33,
      "height": 59,
      "kind": "gate",
      "ref": "6B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.619
    },
    {
      "source": 1,
      "x": 1549,
      "y": 363,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.638
    },
    {
      "source": 1,
      "x": 1399,
      "y": 539,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.624
    },
    {
      "source": 1,
      "x": 1547,
      "y": 599,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "2B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.554
    },
    {
      "source": 1,
      "x": 1716,
      "y": 1395,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "ref": "2B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.672
    },
    {
      "source": 1,
      "x": 1402,
      "y": 302,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "2B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.674
    },
    {
      "source": 1,
      "x": 1597,
      "y": 1568,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "2B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.564
    },
    {
      "source": 1,
      "x": 1842,
      "y": 323,
      "width": 91,
      "height": 181,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1838,
      "y": 779,
      "width": 92,
      "height": 183,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1600,
      "y": 896,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2833,
      "y": 1051,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2830,
      "y": 1344,
      "width": 35,
      "height": 95,
      "kind": "gate",
      "ref": "8C",
      "gate": 3,
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 95,
        "sheetNumber": "2A79",
        "revision": "1079/V",
        "title": "SMD TRANSMITTER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322160-1.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322160-2.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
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
      "x": 479,
      "y": 176,
      "width": 126,
      "height": 478,
      "kind": "chip",
      "code": "8B",
      "type": "74165",
      "score": 0.723,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74165 written in the box",
      "found": {
        "x": 477,
        "y": 120,
        "width": 139,
        "height": 613
      }
    },
    {
      "source": 1,
      "x": 1164,
      "y": 183,
      "width": 123,
      "height": 477,
      "kind": "chip",
      "code": "4B",
      "type": "74164",
      "readBy": "a person, 2026-12-24",
      "score": 0.829,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74164 written in the box",
      "found": {
        "x": 1167,
        "y": 132,
        "width": 126,
        "height": 549
      }
    },
    {
      "source": 1,
      "x": 472,
      "y": 826,
      "width": 125,
      "height": 474,
      "kind": "chip",
      "code": "11B",
      "type": "74165",
      "score": 0.868,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74165 written in the box",
      "found": {
        "x": 478,
        "y": 770,
        "width": 119,
        "height": 552
      }
    },
    {
      "source": 1,
      "x": 1855,
      "y": 1867,
      "width": 93,
      "height": 330,
      "kind": "chip",
      "code": "8D",
      "type": "7442",
      "readBy": "a person, 2026-12-24",
      "score": 0.762,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7442 written in the box",
      "found": {
        "x": 1854,
        "y": 1845,
        "width": 105,
        "height": 355
      }
    },
    {
      "source": 1,
      "x": 467,
      "y": 1473,
      "width": 63,
      "height": 355,
      "kind": "chip",
      "code": "13C",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.896,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8098 written at its foot",
      "found": {
        "x": 463,
        "y": 1443,
        "width": 78,
        "height": 399
      }
    },
    {
      "source": 1,
      "x": 974,
      "y": 1476,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "code": "13D",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.528,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 965,
        "y": 1462,
        "width": 82,
        "height": 328
      }
    },
    {
      "source": 1,
      "x": 1621,
      "y": 1865,
      "width": 91,
      "height": 358,
      "kind": "chip",
      "code": "6D",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.54,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74161 written in the box",
      "found": {
        "x": 1619,
        "y": 1889,
        "width": 87,
        "height": 283
      }
    },
    {
      "source": 1,
      "x": 970,
      "y": 1917,
      "width": 63,
      "height": 255,
      "kind": "chip",
      "code": "11D",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.736,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the four-driver part of bus driver 11D; the outline is split by a line and 8098 is written at the foot of the lower part",
      "found": {
        "x": 971,
        "y": 1906,
        "width": 62,
        "height": 272
      }
    },
    {
      "source": 1,
      "x": 464,
      "y": 1913,
      "width": 63,
      "height": 245,
      "kind": "chip",
      "code": "11C",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.759,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the four-driver part of bus driver 11C; the outline is split by a line and 8098 is written at the foot of the lower part",
      "found": {
        "x": 468,
        "y": 1900,
        "width": 60,
        "height": 267
      }
    },
    {
      "source": 1,
      "x": 1840,
      "y": 784,
      "width": 91,
      "height": 196,
      "kind": "gate",
      "gate": "other",
      "code": "4D",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one-shot half 4D found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 966,
      "y": 2075,
      "width": 66,
      "height": 101,
      "kind": "gate",
      "gate": "buffer",
      "code": "11D",
      "type": "8098",
      "readBy": "carried from chip box 8 at 11D, settled by a person",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 11D across its dividing line, found as a gate; both parts have their own chip box"
    },
    {
      "source": 1,
      "x": 467,
      "y": 1705,
      "width": 61,
      "height": 66,
      "kind": "gate",
      "gate": "buffer",
      "code": "13C",
      "type": "8098",
      "readBy": "carried from chip box 5 at 13C, settled by a person",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 13C found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 2833,
      "y": 1198,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list (2 pk 7410: 8C, 6C)",
      "found": {
        "x": 2829,
        "y": 1191,
        "width": 50,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2240,
      "y": 1663,
      "width": 90,
      "height": 92,
      "kind": "gate",
      "gate": "not",
      "code": "15D",
      "readBy": "a person, 2026-12-24",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty",
      "found": {
        "x": 2287,
        "y": 1675,
        "width": 54,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1160,
      "y": 817,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "5E",
      "readBy": "a person, 2026-12-24",
      "score": 0.378,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1154,
        "y": 785,
        "width": 41,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 471,
      "y": 2153,
      "width": 54,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "score": 0.404,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of the two-driver part of bus driver 11C found as a gate; the part has its own chip box"
    },
    {
      "source": 1,
      "x": 952,
      "y": 831,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "5E",
      "readBy": "a person, 2026-12-24",
      "score": 0.451,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 944,
        "y": 807,
        "width": 44,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 975,
      "y": 2154,
      "width": 54,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of the two-driver part of bus driver 11D found as a gate; the part has its own chip box"
    },
    {
      "source": 1,
      "x": 1597,
      "y": 1395,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "readBy": "a person, 2026-12-24",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1595,
        "y": 1399,
        "width": 45,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2245,
      "y": 1252,
      "width": 89,
      "height": 90,
      "kind": "gate",
      "gate": "not",
      "code": "17C",
      "readBy": "a person, 2026-12-24",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty",
      "found": {
        "x": 2300,
        "y": 1285,
        "width": 42,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 484,
      "y": 2203,
      "width": 44,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "score": 0.503,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of the two-driver part of bus driver 11C found as a gate; the part has its own chip box"
    },
    {
      "source": 1,
      "x": 1601,
      "y": 1043,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "readBy": "a person, 2026-12-24",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1600,
        "y": 1050,
        "width": 43,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1831,
      "y": 1500,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "6A",
      "type": "7403",
      "readBy": "a person, 2026-12-24",
      "score": 0.484,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate (box with a double line); type from the parts list (1 pk 7403)",
      "found": {
        "x": 1830,
        "y": 1495,
        "width": 37,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2238,
      "y": 1674,
      "width": 35,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "code": "5B",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the inner box with the code 15D of a line driver found as a gate; the whole driver half has its own box"
    },
    {
      "source": 1,
      "x": 1412,
      "y": 2248,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0.408,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1410,
        "y": 2255,
        "width": 39,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2242,
      "y": 1456,
      "width": 90,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "code": "15D",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty",
      "found": {
        "x": 2241,
        "y": 1469,
        "width": 35,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1600,
      "y": 1159,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty; the code is read as 4C at close-up",
      "found": {
        "x": 1601,
        "y": 1170,
        "width": 42,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1157,
      "y": 1273,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.62,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1157,
        "y": 1273,
        "width": 35,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1740,
      "y": 1777,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1741,
        "y": 1778,
        "width": 35,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1549,
      "y": 363,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.638,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1550,
        "y": 367,
        "width": 40,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 832,
      "y": 1005,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.52,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 832,
        "y": 1006,
        "width": 37,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2959,
      "y": 431,
      "width": 92,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "code": "15B",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty",
      "found": {
        "x": 2957,
        "y": 461,
        "width": 42,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1048,
      "y": 181,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1049,
        "y": 181,
        "width": 36,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1294,
      "y": 2233,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1298,
        "y": 2235,
        "width": 34,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1399,
      "y": 539,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1401,
        "y": 541,
        "width": 35,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 829,
      "y": 917,
      "width": 37,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 834,
        "y": 920,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1425,
      "y": 879,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.606,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1428,
        "y": 882,
        "width": 36,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1547,
      "y": 599,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1549,
        "y": 602,
        "width": 35,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1840,
      "y": 587,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.57,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1842,
        "y": 590,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1716,
      "y": 1395,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.672,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1717,
        "y": 1398,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1502,
      "y": 2160,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.514,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1503,
        "y": 2165,
        "width": 38,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 3014,
      "y": 436,
      "width": 42,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "score": 0.347,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of the triangle of line driver 15B found as a gate; the whole driver half has its own box"
    },
    {
      "source": 1,
      "x": 928,
      "y": 180,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 928,
        "y": 186,
        "width": 35,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 858,
      "y": 1015,
      "width": 41,
      "height": 46,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin number 8 and the output wire beside inverter 6B, not a symbol; the gate has its own box"
    },
    {
      "source": 1,
      "x": 1158,
      "y": 1037,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.694,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1160,
        "y": 1044,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1402,
      "y": 302,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1405,
        "y": 308,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2254,
      "y": 219,
      "width": 92,
      "height": 93,
      "kind": "gate",
      "gate": "not",
      "code": "17D",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty",
      "found": {
        "x": 2312,
        "y": 225,
        "width": 37,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1597,
      "y": 1568,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.564,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1598,
        "y": 1575,
        "width": 38,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 3044,
      "y": 649,
      "width": 35,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin numbers 12 and 13 beside line driver 13B, not a symbol"
    },
    {
      "source": 1,
      "x": 2325,
      "y": 1673,
      "width": 34,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin numbers 9 and 8 beside line driver 15D, not a symbol"
    },
    {
      "source": 1,
      "x": 1545,
      "y": 717,
      "width": 33,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.619,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1547,
        "y": 721,
        "width": 32,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1157,
      "y": 1156,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.655,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1161,
        "y": 1162,
        "width": 33,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1600,
      "y": 1277,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "readBy": "a person, 2026-12-24",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1601,
        "y": 1285,
        "width": 32,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2960,
      "y": 223,
      "width": 93,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "code": "15B",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty",
      "found": {
        "x": 2960,
        "y": 233,
        "width": 36,
        "height": 42
      }
    },
    {
      "source": 1,
      "x": 2324,
      "y": 2089,
      "width": 28,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin numbers 9 and 8 beside line driver 15C, not a symbol"
    },
    {
      "source": 1,
      "x": 1842,
      "y": 323,
      "width": 91,
      "height": 181,
      "kind": "chip",
      "code": "4D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual one-shot; no type in the box; type from the parts list (1 pk 74123)"
    },
    {
      "source": 1,
      "x": 1838,
      "y": 779,
      "width": 92,
      "height": 183,
      "kind": "chip",
      "code": "4D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual one-shot; no type in the box; type from the parts list (1 pk 74123)"
    },
    {
      "source": 1,
      "x": 462,
      "y": 2159,
      "width": 64,
      "height": 109,
      "kind": "chip",
      "code": "11C",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "the two-driver part of bus driver 11C (pins 12 to 11 and 14 to 13), 8098 written at its foot"
    },
    {
      "source": 1,
      "x": 968,
      "y": 2168,
      "width": 64,
      "height": 107,
      "kind": "chip",
      "code": "11D",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "the two-driver part of bus driver 11D (pins 12 to 11 and 14 to 13), 8098 written at its foot"
    },
    {
      "source": 1,
      "x": 1600,
      "y": 896,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "code": "8C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (2 pk 7410: 8C, 6C)"
    },
    {
      "source": 1,
      "x": 2833,
      "y": 1051,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "code": "8C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (2 pk 7410: 8C, 6C)"
    },
    {
      "source": 1,
      "x": 2830,
      "y": 1344,
      "width": 35,
      "height": 95,
      "kind": "gate",
      "code": "8C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (2 pk 7410: 8C, 6C)"
    },
    {
      "source": 1,
      "x": 2829,
      "y": 1491,
      "width": 33,
      "height": 94,
      "kind": "gate",
      "code": "6C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (2 pk 7410: 8C, 6C)"
    },
    {
      "source": 1,
      "x": 2252,
      "y": 426,
      "width": 91,
      "height": 92,
      "kind": "gate",
      "code": "17D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    },
    {
      "source": 1,
      "x": 2251,
      "y": 633,
      "width": 90,
      "height": 92,
      "kind": "gate",
      "code": "17B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    },
    {
      "source": 1,
      "x": 2248,
      "y": 840,
      "width": 91,
      "height": 91,
      "kind": "gate",
      "code": "17B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    },
    {
      "source": 1,
      "x": 2247,
      "y": 1046,
      "width": 90,
      "height": 92,
      "kind": "gate",
      "code": "17C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    },
    {
      "source": 1,
      "x": 2237,
      "y": 1869,
      "width": 92,
      "height": 93,
      "kind": "gate",
      "code": "15C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    },
    {
      "source": 1,
      "x": 2235,
      "y": 2075,
      "width": 91,
      "height": 93,
      "kind": "gate",
      "code": "15C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    },
    {
      "source": 1,
      "x": 2956,
      "y": 637,
      "width": 92,
      "height": 93,
      "kind": "gate",
      "code": "13B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    },
    {
      "source": 1,
      "x": 2954,
      "y": 845,
      "width": 92,
      "height": 91,
      "kind": "gate",
      "code": "13B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    }
  ]
}
