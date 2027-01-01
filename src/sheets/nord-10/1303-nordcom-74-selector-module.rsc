{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 6,
    "modified": "2027-01-01T21:25:03Z"
  },
  "sheet": {
    "id": "3B0?",
    "title": "NORDCOM-74 SELECTOR MODULE",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 247
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1303",
    "partNumber": "322228",
    "title": "Nordcom-74 - Selector Module",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Selector module. Nordcom-74 card. The PCB I was originally made for NPN transistors only, with ECB pin layout like TIS46. It is one position where a PNP transitor BC213L (or 2N3702) is used instead, which then needs its EC pins crossed. This is fixed in version II of the PCB (A), where the PCB layout is changed for that specific position. Unfortunately when producing more cards using the PCB version II (B), new transistors are used. The selected transistors 2N3904 and 2N3906 both have EBC pin layout, and now all the transistors must crossed their BC pins. Shit.",
    "printVersion": "II",
    "ecoVersion": "2",
    "printVersions": [
      {
        "print": "I",
        "eco": "_"
      },
      {
        "print": "II",
        "eco": "2"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322228.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322228.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322228.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322228.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322228.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322228.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322228.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322228.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322228.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322228.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322228.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322228.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1303-nordcom-74-selector-module-files/sources/1303-p247.png",
      "title": "3B0? (last digit illegible) NORDCOM-74 SELECTOR MODULE (book page 247)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 247,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 247,
        "sheetNumber": "3B0? (last digit illegible)",
        "revision": "1303",
        "title": "NORDCOM-74 SELECTOR MODULE",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322228-1.jpg",
        "catalogueFile": "322228/322228-Component Side - PCB Version I.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322228-2.jpg",
        "catalogueFile": "322228/322228-Solder Side - PCB Version I.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322228-3.jpg",
        "catalogueFile": "322228/322228-Component Side - PCB Version II (A).jpg",
        "side": "component",
        "version": "II",
        "variant": "(A)",
        "caption": "Component side, PCB version II (A)"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322228-4.jpg",
        "catalogueFile": "322228/322228-Solder Side - PCB Version II (A).jpg",
        "side": "solder",
        "version": "II",
        "variant": "(A)",
        "caption": "Solder side, PCB version II (A)"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322228-5.jpg",
        "catalogueFile": "322228/322228-Component Side - PCB Version II (B).jpg",
        "side": "component",
        "version": "II",
        "variant": "(B)",
        "caption": "Component side, PCB version II (B)"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322228-6.jpg",
        "catalogueFile": "322228/322228-Solder Side - PCB Version II (B).jpg",
        "side": "solder",
        "version": "II",
        "variant": "(B)",
        "caption": "Solder side, PCB version II (B)"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322228.html",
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
      "x": 2745,
      "y": 2359,
      "width": 114,
      "height": 32,
      "kind": "chip",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3185,
      "y": 2362,
      "width": 108,
      "height": 29,
      "kind": "chip",
      "score": 0.457,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1461,
      "y": 2213,
      "width": 25,
      "height": 22,
      "kind": "gate",
      "gate": "not",
      "score": 0.355,
      "finder": "det-L3, 2026-11-30",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1761,
      "y": 2359,
      "width": 21,
      "height": 24,
      "kind": "gate",
      "gate": "not",
      "score": 0.348,
      "finder": "det-L3, 2026-11-30",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 701,
      "y": 2193,
      "width": 22,
      "height": 23,
      "kind": "gate",
      "gate": "not",
      "score": 0.414,
      "finder": "det-L3, 2026-11-30",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 691,
      "y": 655,
      "width": 24,
      "height": 19,
      "kind": "gate",
      "gate": "not",
      "score": 0.392,
      "finder": "det-L3, 2026-11-30",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 481,
      "y": 1207,
      "width": 18,
      "height": 23,
      "kind": "gate",
      "gate": "not",
      "score": 0.311,
      "finder": "det-L3, 2026-11-30",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 736,
      "y": 2196,
      "width": 24,
      "height": 17,
      "kind": "gate",
      "gate": "nand",
      "score": 0.363,
      "finder": "det-L3, 2026-11-30",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2086,
      "y": 1766,
      "width": 21,
      "height": 19,
      "kind": "gate",
      "gate": "not",
      "score": 0.372,
      "finder": "det-L3, 2026-11-30",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1464,
      "y": 1916,
      "width": 16,
      "height": 21,
      "kind": "gate",
      "gate": "not",
      "score": 0.403,
      "finder": "det-L3, 2026-11-30",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1018,
      "y": 1586,
      "width": 16,
      "height": 16,
      "kind": "gate",
      "gate": "not",
      "score": 0.373,
      "finder": "det-L3, 2026-11-30",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1804,
      "y": 1616,
      "width": 16,
      "height": 15,
      "kind": "gate",
      "gate": "not",
      "score": 0.338,
      "finder": "det-L3, 2026-11-30",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3032,
      "y": 437,
      "width": 13,
      "height": 18,
      "kind": "gate",
      "gate": "nor",
      "score": 0.368,
      "finder": "det-L3, 2026-11-30",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3086,
      "y": 1064,
      "width": 15,
      "height": 15,
      "kind": "gate",
      "gate": "nand",
      "score": 0.311,
      "finder": "det-L3, 2026-11-30",
      "state": "not-checked"
    }
  ]
}
