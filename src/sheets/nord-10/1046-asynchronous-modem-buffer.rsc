{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T21:14:24Z"
  },
  "sheet": {
    "id": "2A46",
    "title": "ASYNCHRONOUS MODEM BUFFER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 58
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1046",
    "partNumber": "322045",
    "title": "Asynchronous Modem Buffer",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Asynchronous modem buffer. The card without components are used as a dummy card. It is inserted in the IO crate (in the place where an IO-card is removed), to not break the interrupt lines.",
    "printVersion": "F",
    "ecoVersion": "2",
    "printVersions": [
      {
        "print": "I",
        "eco": "7"
      },
      {
        "print": "III",
        "eco": "3"
      },
      {
        "print": "IV",
        "eco": "_"
      },
      {
        "print": "V",
        "eco": "_"
      },
      {
        "print": "F",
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
    "switches": [
      {
        "text": "Configuration (position B1), binary value (missing entries are illegal) SW4SW3SW2SW1"
      },
      {
        "text": "Configuration (position B13), binary value (missing entries are illegal) SW4SW3SW2SW1"
      },
      {
        "text": "Configuration (position C1), binary value (missing entries are illegal) SW8SW6SW5SW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "AY-5-1013",
        "description": "UART.",
        "url": "http://sintran.com/library/libother/extern/AY-5-1013.pdf"
      },
      {
        "name": "IM6402",
        "description": "UART.",
        "url": "http://sintran.com/library/libother/extern/IM6402.pdf"
      },
      {
        "name": "TMS6011",
        "description": "UART.",
        "url": "http://sintran.com/library/libother/extern/TMS6011.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1046-asynchronous-modem-buffer-files/sources/2A46-p58.png",
      "title": "2A46 ASYNCHRONOUS MODEM BUFFER (book page 58)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 58,
        "dpi": 300
      }
    },
    {
      "file": "1046-asynchronous-modem-buffer-files/sources/2A46-p59.png",
      "title": "2A46 ASYNCHRONOUS MODEM BUFFER (book page 59)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 59,
        "dpi": 300
      }
    },
    {
      "file": "1046-asynchronous-modem-buffer-files/sources/2A46-p60.png",
      "title": "2A46 ASYNCHRONOUS MODEM BUFFER (book page 60)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 60,
        "dpi": 300
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 58,
        "sheetNumber": "2A46",
        "revision": "1046/III",
        "title": "ASYNCHRONOUS MODEM BUFFER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 59,
        "sheetNumber": "2A46",
        "revision": "1046/V",
        "title": "ASYNCHRONOUS MODEM BUFFER",
        "source": 2,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 60,
        "sheetNumber": "2A46",
        "revision": "1046.F",
        "title": "ASYNCHRONOUS MODEM BUFFER",
        "source": 3,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322045-1.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322045-2.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322045-3.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322045-4.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322045-5.jpg",
        "side": "component",
        "version": "III",
        "variant": "dummy card",
        "caption": "Component side, PCB version III, dummy card"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322045-6.jpg",
        "side": "solder",
        "version": "III",
        "variant": "dummy card",
        "caption": "Solder side, PCB version III, dummy card"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322045-7.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322045-8.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322045-9.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322045-10.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322045-11.jpg",
        "side": "component",
        "version": "F",
        "caption": "Component side, PCB version F"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322045-12.jpg",
        "side": "solder",
        "version": "F",
        "caption": "Solder side, PCB version F"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322045.html",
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
        "text": "Cards with stated device number / ident: \"A10=0 CALLED STATION, A10=1 CALLING STATION\". LEV10 pin 27, LEV12 pin 35",
        "source": "book p60 (1046.F)",
        "confidence": "proven",
        "status": "note proven; levels inferred. Appendix B async modem 200-277 (link inferred)"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 483,
      "y": 1158,
      "width": 150,
      "height": 552,
      "kind": "chip",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 984,
      "y": 712,
      "width": 93,
      "height": 477,
      "kind": "chip",
      "code": "7C",
      "type": "7451",
      "score": 0.935,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2738,
      "y": 1459,
      "width": 112,
      "height": 318,
      "kind": "chip",
      "code": "3D",
      "type": "8214",
      "score": 0.61,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 689,
      "y": 1785,
      "width": 82,
      "height": 419,
      "kind": "chip",
      "code": "9D",
      "score": 0.912,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2244,
      "y": 613,
      "width": 92,
      "height": 370,
      "kind": "chip",
      "code": "17D",
      "type": "7497",
      "score": 0.763,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2242,
      "y": 141,
      "width": 90,
      "height": 378,
      "kind": "chip",
      "code": "1A",
      "score": 0.626,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3099,
      "y": 140,
      "width": 71,
      "height": 476,
      "kind": "chip",
      "code": "3B",
      "type": "7411",
      "score": 0.921,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 894,
      "y": 239,
      "width": 87,
      "height": 383,
      "kind": "chip",
      "code": "13D",
      "type": "7442",
      "score": 0.835,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3112,
      "y": 1517,
      "width": 83,
      "height": 394,
      "kind": "chip",
      "code": "13A",
      "type": "74157",
      "score": 0.941,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 625,
      "y": 213,
      "width": 91,
      "height": 354,
      "kind": "chip",
      "code": "11B",
      "score": 0.636,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1005,
      "y": 1376,
      "width": 81,
      "height": 380,
      "kind": "chip",
      "code": "5C",
      "type": "74151",
      "score": 0.77,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2744,
      "y": 630,
      "width": 92,
      "height": 330,
      "kind": "chip",
      "code": "3E",
      "type": "74153",
      "score": 0.683,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2256,
      "y": 1548,
      "width": 76,
      "height": 396,
      "kind": "chip",
      "code": "11A",
      "type": "74174",
      "score": 0.927,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2250,
      "y": 1095,
      "width": 82,
      "height": 358,
      "kind": "chip",
      "code": "5B",
      "type": "7474",
      "score": 0.858,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1621,
      "y": 1625,
      "width": 82,
      "height": 306,
      "kind": "chip",
      "code": "15E",
      "score": 0.455,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3100,
      "y": 1079,
      "width": 75,
      "height": 326,
      "kind": "chip",
      "code": "7A",
      "score": 0.511,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2749,
      "y": 278,
      "width": 82,
      "height": 272,
      "kind": "chip",
      "code": "1E",
      "type": "74153",
      "score": 0.342,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2753,
      "y": 1120,
      "width": 83,
      "height": 252,
      "kind": "chip",
      "code": "1D",
      "type": "74153",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1829,
      "y": 627,
      "width": 83,
      "height": 239,
      "kind": "chip",
      "code": "15C",
      "type": "7474",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1831,
      "y": 1346,
      "width": 87,
      "height": 216,
      "kind": "chip",
      "code": "15C",
      "type": "7474",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1832,
      "y": 1090,
      "width": 84,
      "height": 200,
      "kind": "chip",
      "code": "11E",
      "type": "7474",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1316,
      "y": 281,
      "width": 84,
      "height": 172,
      "kind": "chip",
      "code": "9E",
      "type": "7474",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3101,
      "y": 648,
      "width": 65,
      "height": 172,
      "kind": "chip",
      "code": "3A",
      "score": 0.415,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1011,
      "y": 707,
      "width": 86,
      "height": 496,
      "kind": "chip",
      "code": "7C",
      "score": 0.925,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 705,
      "y": 1792,
      "width": 99,
      "height": 397,
      "kind": "chip",
      "code": "9D",
      "score": 0.87,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2262,
      "y": 623,
      "width": 105,
      "height": 365,
      "kind": "chip",
      "code": "17D",
      "type": "7497",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2269,
      "y": 1085,
      "width": 91,
      "height": 410,
      "kind": "chip",
      "code": "15B",
      "type": "7497",
      "score": 0.869,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 921,
      "y": 226,
      "width": 89,
      "height": 415,
      "kind": "chip",
      "code": "13D",
      "type": "7474",
      "score": 0.803,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2761,
      "y": 1448,
      "width": 98,
      "height": 373,
      "kind": "chip",
      "code": "3D",
      "type": "7433",
      "score": 0.69,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2274,
      "y": 1537,
      "width": 79,
      "height": 449,
      "kind": "chip",
      "code": "11A",
      "type": "74174",
      "score": 0.912,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2768,
      "y": 1039,
      "width": 92,
      "height": 367,
      "kind": "chip",
      "code": "1D",
      "type": "74153",
      "score": 0.793,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 654,
      "y": 246,
      "width": 88,
      "height": 376,
      "kind": "chip",
      "code": "11B",
      "score": 0.544,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2765,
      "y": 638,
      "width": 98,
      "height": 337,
      "kind": "chip",
      "code": "3E",
      "type": "74153",
      "score": 0.722,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1642,
      "y": 1601,
      "width": 87,
      "height": 361,
      "kind": "chip",
      "code": "15E",
      "type": "7474",
      "score": 0.569,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2268,
      "y": 173,
      "width": 91,
      "height": 330,
      "kind": "chip",
      "code": "1A",
      "score": 0.512,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3131,
      "y": 1552,
      "width": 78,
      "height": 356,
      "kind": "chip",
      "code": "13A",
      "score": 0.907,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1309,
      "y": 1631,
      "width": 90,
      "height": 302,
      "kind": "chip",
      "code": "15E",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3124,
      "y": 200,
      "width": 68,
      "height": 381,
      "kind": "chip",
      "code": "3B",
      "score": 0.933,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2773,
      "y": 243,
      "width": 81,
      "height": 295,
      "kind": "chip",
      "code": "1E",
      "type": "7453",
      "score": 0.62,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1765,
      "y": 111,
      "width": 91,
      "height": 246,
      "kind": "chip",
      "code": "1E",
      "type": "7474",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3123,
      "y": 1110,
      "width": 70,
      "height": 305,
      "kind": "chip",
      "code": "7A",
      "score": 0.65,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1853,
      "y": 1357,
      "width": 90,
      "height": 219,
      "kind": "chip",
      "code": "15C",
      "type": "7474",
      "score": 0.385,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1855,
      "y": 1093,
      "width": 85,
      "height": 217,
      "kind": "chip",
      "code": "11E",
      "type": "7474",
      "score": 0.342,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1856,
      "y": 651,
      "width": 85,
      "height": 205,
      "kind": "chip",
      "code": "15C",
      "type": "7474",
      "score": 0.409,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1038,
      "y": 1451,
      "width": 62,
      "height": 271,
      "kind": "chip",
      "code": "5C",
      "score": 0.864,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3119,
      "y": 639,
      "width": 77,
      "height": 184,
      "kind": "chip",
      "code": "3A",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1023,
      "y": 639,
      "width": 97,
      "height": 613,
      "kind": "chip",
      "code": "7C",
      "score": 0.9,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1856,
      "y": 1012,
      "width": 94,
      "height": 600,
      "kind": "chip",
      "code": "15C",
      "type": "7410",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3122,
      "y": 1471,
      "width": 87,
      "height": 475,
      "kind": "chip",
      "code": "13A",
      "score": 0.883,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2277,
      "y": 1043,
      "width": 87,
      "height": 473,
      "kind": "chip",
      "code": "5B",
      "type": "7413",
      "score": 0.887,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1373,
      "y": 280,
      "width": 87,
      "height": 422,
      "kind": "chip",
      "code": "9E",
      "type": "7474",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2278,
      "y": 1534,
      "width": 84,
      "height": 421,
      "kind": "chip",
      "code": "1A",
      "score": 0.848,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 723,
      "y": 1795,
      "width": 98,
      "height": 359,
      "kind": "chip",
      "code": "9D",
      "score": 0.879,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3117,
      "y": 1048,
      "width": 86,
      "height": 406,
      "kind": "chip",
      "code": "7A",
      "type": "7411",
      "score": 0.62,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2761,
      "y": 1455,
      "width": 105,
      "height": 333,
      "kind": "chip",
      "code": "3D",
      "type": "7414",
      "score": 0.741,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2276,
      "y": 152,
      "width": 89,
      "height": 363,
      "kind": "chip",
      "code": "1A",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 671,
      "y": 221,
      "width": 94,
      "height": 332,
      "kind": "chip",
      "code": "1B",
      "type": "74118",
      "score": 0.541,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1047,
      "y": 1365,
      "width": 77,
      "height": 392,
      "kind": "chip",
      "code": "5C",
      "score": 0.84,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3120,
      "y": 172,
      "width": 70,
      "height": 431,
      "kind": "chip",
      "code": "3B",
      "score": 0.886,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 940,
      "y": 252,
      "width": 88,
      "height": 343,
      "kind": "chip",
      "code": "3D",
      "score": 0.818,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2772,
      "y": 648,
      "width": 89,
      "height": 313,
      "kind": "chip",
      "code": "3E",
      "type": "7474",
      "score": 0.826,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2280,
      "y": 642,
      "width": 80,
      "height": 326,
      "kind": "chip",
      "code": "7D",
      "type": "7497",
      "score": 0.849,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2770,
      "y": 1097,
      "width": 93,
      "height": 280,
      "kind": "chip",
      "code": "1D",
      "score": 0.671,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2773,
      "y": 246,
      "width": 89,
      "height": 290,
      "kind": "chip",
      "code": "1E",
      "type": "7453",
      "score": 0.6,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1650,
      "y": 1635,
      "width": 90,
      "height": 283,
      "kind": "chip",
      "code": "15E",
      "type": "7411",
      "score": 0.342,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3125,
      "y": 669,
      "width": 59,
      "height": 142,
      "kind": "chip",
      "code": "3A",
      "score": 0.511,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
