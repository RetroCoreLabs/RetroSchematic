{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2026-12-24T00:33:34Z"
  },
  "sheet": {
    "id": "2A16",
    "title": "DRUM CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 20
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1016",
    "title": "DRUM CONTROL",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1016-drum-control-files/sources/2A16-p20.png",
      "title": "2A16 DRUM CONTROL (book page 20)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 20,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 20,
        "sheetNumber": "2A16",
        "revision": "1016/III",
        "title": "DRUM CONTROL",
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
      "x": 1108,
      "y": 263,
      "width": 117,
      "height": 352,
      "kind": "chip",
      "code": "5A",
      "type": "7485",
      "score": 0.822,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1106,
        "y": 192,
        "width": 121,
        "height": 515
      }
    },
    {
      "source": 1,
      "x": 488,
      "y": 259,
      "width": 119,
      "height": 351,
      "kind": "chip",
      "code": "9A",
      "type": "7485",
      "readBy": "a person, 2026-12-24",
      "score": 0.889,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 495,
        "y": 183,
        "width": 110,
        "height": 519
      }
    },
    {
      "source": 1,
      "x": 2953,
      "y": 980,
      "width": 90,
      "height": 355,
      "kind": "chip",
      "code": "13A",
      "type": "8095",
      "score": 0.905,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8095",
      "found": {
        "x": 2957,
        "y": 914,
        "width": 83,
        "height": 481
      }
    },
    {
      "source": 1,
      "x": 2957,
      "y": 451,
      "width": 91,
      "height": 354,
      "kind": "chip",
      "code": "11A",
      "type": "8095",
      "readBy": "a person, 2026-12-24",
      "score": 0.94,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8095",
      "found": {
        "x": 2959,
        "y": 405,
        "width": 86,
        "height": 451
      }
    },
    {
      "source": 1,
      "x": 567,
      "y": 1800,
      "width": 118,
      "height": 268,
      "kind": "chip",
      "code": "17A",
      "type": "74151",
      "score": 0.723,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74151; the parts list (15 pk) names no 74151",
      "found": {
        "x": 569,
        "y": 1786,
        "width": 114,
        "height": 304
      }
    },
    {
      "source": 1,
      "x": 482,
      "y": 933,
      "width": 91,
      "height": 177,
      "kind": "chip",
      "code": "3C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot 74123 (written 123)",
      "found": {
        "x": 482,
        "y": 918,
        "width": 97,
        "height": 257
      }
    },
    {
      "source": 1,
      "x": 1043,
      "y": 937,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "code": "5C",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 74107",
      "found": {
        "x": 1038,
        "y": 904,
        "width": 94,
        "height": 236
      }
    },
    {
      "source": 1,
      "x": 1867,
      "y": 797,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "code": "3C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.441,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot 74123 (written 123)",
      "found": {
        "x": 1865,
        "y": 766,
        "width": 84,
        "height": 241
      }
    },
    {
      "source": 1,
      "x": 2050,
      "y": 270,
      "width": 87,
      "height": 177,
      "kind": "chip",
      "code": "9C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot 74123 (written 123)",
      "found": {
        "x": 2050,
        "y": 263,
        "width": 87,
        "height": 199
      }
    },
    {
      "source": 1,
      "x": 1872,
      "y": 270,
      "width": 59,
      "height": 235,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "7C",
      "readBy": "a person, 2026-12-24",
      "score": 0.369,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR gate; the parts list names 1 pk 7452 for it; 7452 has no catalogue file, type left empty",
      "found": {
        "x": 1887,
        "y": 322,
        "width": 53,
        "height": 112
      }
    },
    {
      "source": 1,
      "x": 3010,
      "y": 1515,
      "width": 31,
      "height": 238,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.688,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8-input NAND: 7430 (1 pk in the parts list: 7B)",
      "found": {
        "x": 3004,
        "y": 1577,
        "width": 43,
        "height": 116
      }
    },
    {
      "source": 1,
      "x": 2070,
      "y": 1329,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.395,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input NAND: 7410 (1 pk in the parts list: 11B)",
      "found": {
        "x": 2063,
        "y": 1337,
        "width": 44,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 2073,
      "y": 807,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "3B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 3B)",
      "found": {
        "x": 2054,
        "y": 800,
        "width": 48,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2213,
      "y": 1645,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 2188,
        "y": 1626,
        "width": 45,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 660,
      "y": 949,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "gate": "nor",
      "code": "3B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 3B)",
      "found": {
        "x": 645,
        "y": 942,
        "width": 43,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1070,
      "y": 1911,
      "width": 30,
      "height": 89,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input NAND: 7410 (1 pk in the parts list: 11B)",
      "found": {
        "x": 1060,
        "y": 1908,
        "width": 45,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 952,
      "y": 1803,
      "width": 30,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "3B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 3B)",
      "found": {
        "x": 932,
        "y": 1800,
        "width": 44,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2255,
      "y": 388,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 2254,
        "y": 386,
        "width": 34,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1365,
      "y": 1325,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.553,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 1364,
        "y": 1325,
        "width": 36,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1365,
      "y": 1445,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.527,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 1364,
        "y": 1445,
        "width": 36,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2190,
      "y": 915,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 2191,
        "y": 914,
        "width": 33,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2068,
      "y": 1627,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input NAND: 7410 (1 pk in the parts list: 11B)",
      "found": {
        "x": 2056,
        "y": 1625,
        "width": 37,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 308,
      "y": 757,
      "width": 31,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.534,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 308,
        "y": 757,
        "width": 36,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1481,
      "y": 1448,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 1481,
        "y": 1447,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1048,
      "y": 673,
      "width": 57,
      "height": 58,
      "kind": "gate",
      "gate": "other",
      "code": "9B",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.738,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign, 2 inputs: 7486 exclusive-OR (1 pk in the parts list: 9B)",
      "found": {
        "x": 1052,
        "y": 676,
        "width": 45,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 3127,
      "y": 1605,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.553,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 3126,
        "y": 1605,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 1228,
      "width": 31,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.63,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 483,
        "y": 1227,
        "width": 32,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1367,
      "y": 1207,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.523,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 1366,
        "y": 1206,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1312,
      "y": 500,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.512,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 1312,
        "y": 502,
        "width": 35,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2215,
      "y": 1452,
      "width": 32,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 2215,
        "y": 1455,
        "width": 36,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 425,
      "y": 669,
      "width": 60,
      "height": 58,
      "kind": "gate",
      "gate": "other",
      "code": "9B",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.817,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign, 2 inputs: 7486 exclusive-OR (1 pk in the parts list: 9B)",
      "found": {
        "x": 434,
        "y": 672,
        "width": 41,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 2215,
      "y": 1349,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.605,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 2216,
        "y": 1351,
        "width": 34,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2018,
      "y": 533,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 2019,
        "y": 534,
        "width": 32,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1367,
      "y": 965,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 1367,
        "y": 970,
        "width": 36,
        "height": 49
      }
    }
  ]
}
