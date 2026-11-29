{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2026-11-29T19:19:12Z"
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
      "file": "2A46-asynchronous-modem-buffer-1046-files/sources/2A46-p58.png",
      "title": "2A46 ASYNCHRONOUS MODEM BUFFER (book page 58)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 58,
        "dpi": 300
      }
    },
    {
      "file": "2A46-asynchronous-modem-buffer-1046-files/sources/2A46-p59.png",
      "title": "2A46 ASYNCHRONOUS MODEM BUFFER (book page 59)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 59,
        "dpi": 300
      }
    },
    {
      "file": "2A46-asynchronous-modem-buffer-1046-files/sources/2A46-p60.png",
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
  }
}
