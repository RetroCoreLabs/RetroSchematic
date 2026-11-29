{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T21:09:09Z"
  },
  "sheet": {
    "id": "2A07",
    "title": "DECODING",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 10
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1007",
    "partNumber": "322006",
    "title": "Decoding",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Instruction decoding.",
    "printVersion": "V",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "III",
        "eco": "8"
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
    "chipset": [
      {
        "name": "DM74154",
        "description": "4-Line to 16-Line Demultiplexer",
        "url": "http://sintran.com/library/libother/extern/DM74154.pdf"
      },
      {
        "name": "SN74154",
        "description": "4-Line to 16-Line Demultiplexer",
        "url": "http://sintran.com/library/libother/extern/SN74154.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1007-decoding-files/sources/2A07-p10.png",
      "title": "2A07 DECODING (book page 10)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 10,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 10,
        "sheetNumber": "2A07",
        "revision": "1007/V",
        "title": "DECODING",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-1.jpg",
        "side": "component",
        "version": "III",
        "variant": "old",
        "caption": "Component side, PCB version III, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-2.jpg",
        "side": "solder",
        "version": "III",
        "variant": "old",
        "caption": "Solder side, PCB version III, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-3.jpg",
        "side": "component",
        "version": "V",
        "variant": "old",
        "caption": "Component side, PCB version V, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-4.jpg",
        "side": "solder",
        "version": "V",
        "variant": "old",
        "caption": "Solder side, PCB version V, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-5.jpg",
        "side": "component",
        "version": "V",
        "variant": "new",
        "caption": "Component side, PCB version V, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-6.jpg",
        "side": "solder",
        "version": "V",
        "variant": "new",
        "caption": "Solder side, PCB version V, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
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
      "x": 2479,
      "y": 1203,
      "width": 103,
      "height": 607,
      "kind": "chip",
      "code": "11E",
      "type": "74154",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 469,
      "y": 1539,
      "width": 90,
      "height": 646,
      "kind": "chip",
      "code": "14B",
      "type": "74175",
      "score": 0.961,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 467,
      "y": 649,
      "width": 93,
      "height": 530,
      "kind": "chip",
      "code": "8B",
      "type": "74175",
      "score": 0.968,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2033,
      "y": 179,
      "width": 97,
      "height": 470,
      "kind": "chip",
      "code": "16B",
      "type": "74157",
      "score": 0.901,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 472,
      "y": 1122,
      "width": 84,
      "height": 527,
      "kind": "chip",
      "code": "12B",
      "type": "74175",
      "score": 0.963,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1502,
      "y": 185,
      "width": 96,
      "height": 458,
      "kind": "chip",
      "code": "4B",
      "type": "74157",
      "score": 0.882,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 475,
      "y": 261,
      "width": 84,
      "height": 363,
      "kind": "chip",
      "code": "12C",
      "score": 0.702,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1280,
      "y": 1785,
      "width": 107,
      "height": 282,
      "kind": "chip",
      "code": "16C",
      "type": "74151",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1598,
      "y": 1902,
      "width": 89,
      "height": 232,
      "kind": "chip",
      "code": "14C",
      "type": "7474",
      "score": 0.412,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1860,
      "y": 1916,
      "width": 84,
      "height": 195,
      "kind": "chip",
      "code": "14C",
      "type": "7474",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
