{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 6,
    "modified": "2026-12-25T20:00:56Z"
  },
  "sheet": {
    "id": "1034",
    "title": "PAGING SURROGAT",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 43
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [
    {
      "ref": "5A",
      "type": "8097",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "8097",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "8097",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    }
  ],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1034",
    "title": "PAGING SURROGAT",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1034-paging-surrogat-files/sources/1034-p43.png",
      "title": "(no sheet number; drawing-no. box empty) PAGING SURROGAT (book page 43)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 43,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "PAGING SURROGAT",
      "source": 1,
      "sheetNumber": "1034"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 823,
      "y": 433,
      "width": 181,
      "height": 723,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 827,
      "y": 1386,
      "width": 181,
      "height": 719,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 829,
      "y": 2335,
      "width": 183,
      "height": 723,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 43,
        "sheetNumber": "(no sheet number; drawing-no. box empty)",
        "revision": "1034/III",
        "title": "PAGING SURROGAT",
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
      "x": 1726,
      "y": 2113,
      "width": 95,
      "height": 151,
      "kind": "gate",
      "gate": "nand",
      "code": "15C",
      "score": 0.361,
      "finder": "det-A, 2026-11-29",
      "state": "rejected",
      "comment": "the output wire of gate 14B and the foot of the 1 k resistor found as a gate"
    },
    {
      "source": 1,
      "x": 1952,
      "y": 2181,
      "width": 97,
      "height": 130,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "14B",
      "score": 0.43,
      "finder": "det-A, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, two inputs, 1 k pull-up on the output; no type is written and the drawing has no parts list, so the type is left empty",
      "found": {
        "x": 1933,
        "y": 2169,
        "width": 99,
        "height": 125
      }
    },
    {
      "source": 1,
      "x": 1655,
      "y": 2181,
      "width": 98,
      "height": 130,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "14B",
      "readBy": "a person, 2026-12-24",
      "score": 0.314,
      "finder": "det-A, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, two inputs, 1 k pull-up on the output; no type is written and the drawing has no parts list, so the type is left empty",
      "found": {
        "x": 1638,
        "y": 2184,
        "width": 99,
        "height": 110
      }
    },
    {
      "source": 1,
      "x": 1771,
      "y": 1233,
      "width": 61,
      "height": 128,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "readBy": "a person, 2026-12-24",
      "score": 0.374,
      "finder": "det-A, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND) marked with an S beside it; no type is written and the drawing has no parts list, so the type is left empty",
      "found": {
        "x": 1763,
        "y": 1241,
        "width": 88,
        "height": 109
      }
    },
    {
      "source": 1,
      "x": 1178,
      "y": 1208,
      "width": 63,
      "height": 125,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "readBy": "a person, 2026-12-24",
      "score": 0.641,
      "finder": "det-A, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND) marked with an S beside it; no type is written and the drawing has no parts list, so the type is left empty",
      "found": {
        "x": 1180,
        "y": 1226,
        "width": 69,
        "height": 88
      }
    },
    {
      "source": 1,
      "x": 823,
      "y": 433,
      "width": 181,
      "height": 723,
      "kind": "chip",
      "code": "5A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "written 8097; three on the drawing: 5A, 6B, 8A; the drawing has no parts list"
    },
    {
      "source": 1,
      "x": 827,
      "y": 1386,
      "width": 181,
      "height": 719,
      "kind": "chip",
      "code": "6B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "written 8097; three on the drawing: 5A, 6B, 8A; the drawing has no parts list"
    },
    {
      "source": 1,
      "x": 829,
      "y": 2335,
      "width": 183,
      "height": 723,
      "kind": "chip",
      "code": "8A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "written 8097; three on the drawing: 5A, 6B, 8A; the drawing has no parts list"
    }
  ]
}
