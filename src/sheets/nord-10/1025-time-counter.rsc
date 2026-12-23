{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 8,
    "modified": "2026-12-23T12:51:40Z"
  },
  "sheet": {
    "id": "2A25",
    "title": "TIME COUNTER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 32
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1025",
    "partNumber": "322024",
    "title": "Time Counter",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Time counter",
    "printVersion": "V",
    "ecoVersion": "1",
    "printVersions": [
      {
        "print": "III",
        "eco": "12"
      },
      {
        "print": "IV",
        "eco": "_"
      },
      {
        "print": "V",
        "eco": "1"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1025-time-counter-files/sources/2A25-p32.png",
      "title": "2A25 TIME COUNTER (book page 32)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 32,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "1025-time-counter-files/photos/322024-component-side-III.jpg",
      "side": "component",
      "version": "III",
      "caption": "Component side, PCB version III",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read",
        "quote": "picture nd-322024-1.jpg on the board's page"
      },
      "chips": [
        {
          "x": 109,
          "y": 1561,
          "width": 958,
          "height": 966,
          "code": "4?",
          "state": "rejected",
          "comment": "one huge box over resistors, transistors and several chips - Claude, 2026-12-23"
        },
        {
          "x": 1068,
          "y": 194,
          "width": 135,
          "height": 118,
          "code": "8?",
          "state": "rejected",
          "comment": "bare board and a wire link near the edge connector - Claude, 2026-12-23"
        },
        {
          "x": 1100,
          "y": 550,
          "width": 100,
          "height": 330,
          "code": "8?",
          "print": "SN74S10N 7407",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1620,
          "y": 2060,
          "width": 100,
          "height": 320,
          "code": "12?",
          "print": "SN7432N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1589,
          "y": 2325,
          "width": 264,
          "height": 115,
          "code": "12?",
          "state": "rejected",
          "comment": "half-chip box, the same chip as box 4 - Claude, 2026-12-23"
        },
        {
          "x": 1870,
          "y": 550,
          "width": 110,
          "height": 330,
          "code": "14?",
          "print": "SN7438N 7502",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1880,
          "y": 2060,
          "width": 100,
          "height": 320,
          "code": "14?",
          "print": "SN7410N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2130,
          "y": 550,
          "width": 105,
          "height": 330,
          "code": "16?",
          "print": "SN74S10N 7407",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2130,
          "y": 1065,
          "width": 105,
          "height": 325,
          "code": "16?",
          "print": "SN7404N 7348",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2140,
          "y": 1625,
          "width": 100,
          "height": 325,
          "code": "16?",
          "print": "SN74S64N 7327",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2140,
          "y": 2060,
          "width": 100,
          "height": 330,
          "code": "16?",
          "print": "SN7422N 7307",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2400,
          "y": 550,
          "width": 100,
          "height": 330,
          "code": "19?",
          "print": "SN74H51N 7423",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2400,
          "y": 1065,
          "width": 100,
          "height": 325,
          "code": "19?",
          "print": "SN74S00N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2400,
          "y": 1625,
          "width": 105,
          "height": 325,
          "code": "19?",
          "print": "SN74S64N 7339",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box covered two chips; kept the upper one - Claude, 2026-12-23"
        },
        {
          "x": 1355,
          "y": 552,
          "width": 101,
          "height": 321,
          "code": "10?",
          "print": "SN74S00N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1615,
          "y": 550,
          "width": 100,
          "height": 330,
          "code": "12?",
          "print": "SN7402N 7423",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 837,
          "y": 1062,
          "width": 98,
          "height": 321,
          "code": "6?",
          "print": "SN74S11N 7406",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1102,
          "y": 1964,
          "width": 101,
          "height": 363,
          "code": "8?",
          "print": "SN74132N",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 132,
          "y": 2221,
          "width": 155,
          "height": 264,
          "code": "1?",
          "state": "rejected",
          "comment": "capacitors and a resistor pack - Claude, 2026-12-23"
        },
        {
          "x": 300,
          "y": 550,
          "width": 110,
          "height": 370,
          "print": "SN74S175N 7413",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 565,
          "y": 550,
          "width": 105,
          "height": 330,
          "print": "SN74S04N 7339",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 835,
          "y": 550,
          "width": 105,
          "height": 330,
          "print": "SN74S64N 7327",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 300,
          "y": 1065,
          "width": 110,
          "height": 325,
          "print": "SN7473N 7436",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 570,
          "y": 1065,
          "width": 110,
          "height": 325,
          "print": "SN74S11N 7406",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1100,
          "y": 1065,
          "width": 100,
          "height": 325,
          "print": "SN74S64N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1360,
          "y": 1065,
          "width": 100,
          "height": 325,
          "print": "SN74S00N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1620,
          "y": 1065,
          "width": 100,
          "height": 325,
          "print": "SN74S11N 7406",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1875,
          "y": 1065,
          "width": 110,
          "height": 325,
          "print": "SN74H51N 7423",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 575,
          "y": 1630,
          "width": 105,
          "height": 320,
          "print": "SN74S64N 7327",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 835,
          "y": 1635,
          "width": 105,
          "height": 315,
          "print": "SN7410N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1100,
          "y": 1630,
          "width": 100,
          "height": 320,
          "print": "SN7400N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1360,
          "y": 1630,
          "width": 100,
          "height": 320,
          "print": "SN7400N 7423",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 570,
          "y": 2045,
          "width": 115,
          "height": 330,
          "print": "SN74123N 7421",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 840,
          "y": 2060,
          "width": 100,
          "height": 320,
          "print": "SN7404N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1360,
          "y": 2055,
          "width": 105,
          "height": 325,
          "print": "SN7420N 7416",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2400,
          "y": 2060,
          "width": 100,
          "height": 330,
          "print": "SN7400N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1025-time-counter-files/photos/322024-solder-side-III.jpg",
      "side": "solder",
      "version": "III",
      "caption": "Solder side, PCB version III",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read",
        "quote": "picture nd-322024-2.jpg on the board's page"
      }
    },
    {
      "file": "1025-time-counter-files/photos/322024-component-side-IV.jpg",
      "side": "component",
      "version": "IV",
      "caption": "Component side, PCB version IV",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read",
        "quote": "picture nd-322024-3.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2062,
          "y": 1051,
          "width": 123,
          "height": 339,
          "code": "16?",
          "state": "not-checked"
        },
        {
          "x": 2333,
          "y": 575,
          "width": 161,
          "height": 323,
          "code": "18?",
          "state": "not-checked"
        },
        {
          "x": 547,
          "y": 544,
          "width": 106,
          "height": 298,
          "code": "4?",
          "state": "not-checked"
        },
        {
          "x": 293,
          "y": 544,
          "width": 101,
          "height": 358,
          "code": "2?",
          "state": "not-checked"
        },
        {
          "x": 279,
          "y": 903,
          "width": 177,
          "height": 481,
          "code": "2?",
          "state": "not-checked"
        },
        {
          "x": 805,
          "y": 550,
          "width": 169,
          "height": 336,
          "code": "6?",
          "state": "not-checked"
        },
        {
          "x": 818,
          "y": 887,
          "width": 131,
          "height": 120,
          "code": "6?",
          "state": "not-checked"
        },
        {
          "x": 1065,
          "y": 550,
          "width": 101,
          "height": 331,
          "code": "8?",
          "state": "not-checked"
        },
        {
          "x": 1314,
          "y": 553,
          "width": 147,
          "height": 331,
          "code": "10?",
          "state": "not-checked"
        },
        {
          "x": 1574,
          "y": 555,
          "width": 106,
          "height": 328,
          "code": "12?",
          "state": "not-checked"
        },
        {
          "x": 1782,
          "y": 555,
          "width": 191,
          "height": 331,
          "code": "14?",
          "state": "not-checked"
        },
        {
          "x": 780,
          "y": 1054,
          "width": 183,
          "height": 342,
          "code": "6?",
          "state": "not-checked"
        },
        {
          "x": 525,
          "y": 1062,
          "width": 191,
          "height": 336,
          "code": "4?",
          "state": "not-checked"
        },
        {
          "x": 1319,
          "y": 1067,
          "width": 101,
          "height": 323,
          "code": "10?",
          "state": "not-checked"
        },
        {
          "x": 1577,
          "y": 1067,
          "width": 98,
          "height": 323,
          "code": "12?",
          "state": "not-checked"
        },
        {
          "x": 1826,
          "y": 1070,
          "width": 139,
          "height": 323,
          "code": "14?",
          "state": "not-checked"
        },
        {
          "x": 2070,
          "y": 1497,
          "width": 462,
          "height": 416,
          "code": "17?",
          "state": "not-checked"
        },
        {
          "x": 2062,
          "y": 1993,
          "width": 553,
          "height": 355,
          "code": "18?",
          "state": "not-checked"
        },
        {
          "x": 558,
          "y": 1582,
          "width": 98,
          "height": 334,
          "code": "4?",
          "state": "not-checked"
        },
        {
          "x": 520,
          "y": 1985,
          "width": 139,
          "height": 353,
          "code": "4?",
          "state": "not-checked"
        },
        {
          "x": 783,
          "y": 1585,
          "width": 183,
          "height": 323,
          "code": "6?",
          "state": "not-checked"
        },
        {
          "x": 1062,
          "y": 1585,
          "width": 109,
          "height": 323,
          "code": "8?",
          "state": "not-checked"
        },
        {
          "x": 805,
          "y": 2018,
          "width": 243,
          "height": 334,
          "code": "7?",
          "state": "not-checked"
        },
        {
          "x": 1048,
          "y": 2018,
          "width": 125,
          "height": 334,
          "code": "8?",
          "state": "not-checked"
        },
        {
          "x": 1322,
          "y": 1585,
          "width": 139,
          "height": 317,
          "code": "10?",
          "state": "not-checked"
        },
        {
          "x": 1328,
          "y": 2023,
          "width": 120,
          "height": 323,
          "code": "10?",
          "state": "not-checked"
        },
        {
          "x": 1779,
          "y": 2020,
          "width": 186,
          "height": 328,
          "code": "14?",
          "state": "not-checked"
        },
        {
          "x": 1522,
          "y": 2023,
          "width": 205,
          "height": 323,
          "code": "12?",
          "state": "not-checked"
        }
      ]
    },
    {
      "file": "1025-time-counter-files/photos/322024-solder-side-IV.jpg",
      "side": "solder",
      "version": "IV",
      "caption": "Solder side, PCB version IV",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read",
        "quote": "picture nd-322024-4.jpg on the board's page"
      }
    },
    {
      "file": "1025-time-counter-files/photos/322024-component-side-V.jpg",
      "side": "component",
      "version": "V",
      "caption": "Component side, PCB version V",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read",
        "quote": "picture nd-322024-5.jpg on the board's page"
      },
      "chips": [
        {
          "x": 552,
          "y": 209,
          "width": 521,
          "height": 103,
          "code": "5?",
          "state": "not-checked"
        },
        {
          "x": 1073,
          "y": 209,
          "width": 256,
          "height": 103,
          "code": "8?",
          "state": "not-checked"
        },
        {
          "x": 1717,
          "y": 198,
          "width": 145,
          "height": 136,
          "code": "13?",
          "state": "not-checked"
        },
        {
          "x": 1862,
          "y": 198,
          "width": 172,
          "height": 136,
          "code": "14?",
          "state": "not-checked"
        },
        {
          "x": 2125,
          "y": 435,
          "width": 108,
          "height": 454,
          "code": "16?",
          "state": "not-checked"
        },
        {
          "x": 2125,
          "y": 1045,
          "width": 108,
          "height": 354,
          "code": "16?",
          "state": "not-checked"
        },
        {
          "x": 2353,
          "y": 552,
          "width": 139,
          "height": 343,
          "code": "18?",
          "state": "not-checked"
        },
        {
          "x": 2353,
          "y": 1065,
          "width": 139,
          "height": 334,
          "code": "18?",
          "state": "not-checked"
        },
        {
          "x": 303,
          "y": 543,
          "width": 387,
          "height": 340,
          "code": "3?",
          "state": "not-checked"
        },
        {
          "x": 315,
          "y": 884,
          "width": 161,
          "height": 412,
          "code": "2?",
          "state": "not-checked"
        },
        {
          "x": 574,
          "y": 1062,
          "width": 145,
          "height": 337,
          "code": "4?",
          "state": "not-checked"
        },
        {
          "x": 833,
          "y": 1068,
          "width": 108,
          "height": 331,
          "code": "6?",
          "state": "not-checked"
        },
        {
          "x": 262,
          "y": 1932,
          "width": 164,
          "height": 158,
          "code": "2?",
          "state": "not-checked"
        },
        {
          "x": 426,
          "y": 2242,
          "width": 147,
          "height": 231,
          "code": "3?",
          "state": "not-checked"
        },
        {
          "x": 574,
          "y": 1717,
          "width": 153,
          "height": 181,
          "code": "4?",
          "state": "not-checked"
        },
        {
          "x": 574,
          "y": 1899,
          "width": 153,
          "height": 446,
          "code": "4?",
          "state": "not-checked"
        },
        {
          "x": 574,
          "y": 2345,
          "width": 153,
          "height": 94,
          "code": "4?",
          "state": "not-checked"
        },
        {
          "x": 1040,
          "y": 546,
          "width": 167,
          "height": 298,
          "code": "8?",
          "state": "not-checked"
        },
        {
          "x": 1355,
          "y": 552,
          "width": 131,
          "height": 331,
          "code": "10?",
          "state": "not-checked"
        },
        {
          "x": 1611,
          "y": 552,
          "width": 108,
          "height": 334,
          "code": "12?",
          "state": "not-checked"
        },
        {
          "x": 1862,
          "y": 554,
          "width": 142,
          "height": 334,
          "code": "14?",
          "state": "not-checked"
        },
        {
          "x": 1868,
          "y": 1068,
          "width": 156,
          "height": 326,
          "code": "14?",
          "state": "not-checked"
        },
        {
          "x": 1358,
          "y": 1068,
          "width": 111,
          "height": 329,
          "code": "10?",
          "state": "not-checked"
        },
        {
          "x": 1617,
          "y": 1068,
          "width": 103,
          "height": 323,
          "code": "12?",
          "state": "not-checked"
        },
        {
          "x": 1098,
          "y": 1070,
          "width": 105,
          "height": 329,
          "code": "8?",
          "state": "not-checked"
        },
        {
          "x": 153,
          "y": 1611,
          "width": 262,
          "height": 119,
          "code": "1?",
          "state": "not-checked"
        },
        {
          "x": 1854,
          "y": 2008,
          "width": 273,
          "height": 393,
          "code": "15?",
          "state": "not-checked"
        },
        {
          "x": 2127,
          "y": 1584,
          "width": 373,
          "height": 331,
          "code": "17?",
          "state": "not-checked"
        },
        {
          "x": 2127,
          "y": 1915,
          "width": 373,
          "height": 432,
          "code": "17?",
          "state": "not-checked"
        },
        {
          "x": 2378,
          "y": 2348,
          "width": 122,
          "height": 164,
          "code": "18?",
          "state": "not-checked"
        },
        {
          "x": 842,
          "y": 1556,
          "width": 142,
          "height": 359,
          "code": "6?",
          "state": "not-checked"
        },
        {
          "x": 1104,
          "y": 1581,
          "width": 105,
          "height": 334,
          "code": "8?",
          "state": "not-checked"
        },
        {
          "x": 828,
          "y": 2021,
          "width": 379,
          "height": 334,
          "code": "7?",
          "state": "not-checked"
        },
        {
          "x": 1352,
          "y": 1581,
          "width": 114,
          "height": 329,
          "code": "10?",
          "state": "not-checked"
        },
        {
          "x": 1360,
          "y": 2024,
          "width": 231,
          "height": 320,
          "code": "11?",
          "state": "not-checked"
        },
        {
          "x": 145,
          "y": 2270,
          "width": 153,
          "height": 175,
          "code": "1?",
          "state": "not-checked"
        }
      ]
    },
    {
      "file": "1025-time-counter-files/photos/322024-solder-side-V.jpg",
      "side": "solder",
      "version": "V",
      "caption": "Solder side, PCB version V",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read",
        "quote": "picture nd-322024-6.jpg on the board's page"
      }
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 32,
        "sheetNumber": "2A25",
        "revision": "1025/V",
        "title": "TIME COUNTER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322024-1.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322024-2.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322024-3.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322024-4.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322024-5.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322024-6.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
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
      "x": 770,
      "y": 621,
      "width": 89,
      "height": 386,
      "kind": "chip",
      "code": "2A",
      "type": "7451",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.637,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3095,
      "y": 885,
      "width": 117,
      "height": 146,
      "kind": "chip",
      "code": "15A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2016,
      "y": 321,
      "width": 92,
      "height": 194,
      "kind": "gate",
      "gate": "other",
      "code": "4D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2826,
      "y": 1138,
      "width": 86,
      "height": 177,
      "kind": "gate",
      "gate": "other",
      "code": "8D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.54,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2280,
      "y": 311,
      "width": 68,
      "height": 180,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "14B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2047,
      "y": 960,
      "width": 61,
      "height": 188,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.805,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 408,
      "y": 1185,
      "width": 60,
      "height": 186,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.918,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 408,
      "y": 800,
      "width": 61,
      "height": 180,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.94,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3235,
      "y": 962,
      "width": 53,
      "height": 136,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.391,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1603,
      "y": 2297,
      "width": 69,
      "height": 98,
      "kind": "gate",
      "gate": "and",
      "code": "12B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2401,
      "y": 652,
      "width": 51,
      "height": 124,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.397,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1924,
      "y": 2282,
      "width": 83,
      "height": 71,
      "kind": "gate",
      "gate": "and",
      "code": "12B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1169,
      "y": 2097,
      "width": 49,
      "height": 97,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1456,
      "y": 1062,
      "width": 51,
      "height": 87,
      "kind": "gate",
      "gate": "and",
      "code": "6B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1457,
      "y": 1194,
      "width": 50,
      "height": 88,
      "kind": "gate",
      "gate": "and",
      "code": "6E",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 767,
      "y": 1057,
      "width": 44,
      "height": 99,
      "kind": "gate",
      "gate": "nand",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1854,
      "y": 1998,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "12D",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1453,
      "y": 630,
      "width": 58,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1468,
      "y": 1368,
      "width": 60,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "code": "17A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 413,
      "y": 2035,
      "width": 58,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "12D",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.449,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2177,
      "y": 2285,
      "width": 43,
      "height": 81,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "4B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.372,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2177,
      "y": 2068,
      "width": 41,
      "height": 83,
      "kind": "gate",
      "gate": "nand",
      "code": "14D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.753,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2030,
      "y": 2067,
      "width": 40,
      "height": 85,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2132,
      "y": 651,
      "width": 35,
      "height": 94,
      "kind": "gate",
      "gate": "nor",
      "code": "16D",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.605,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 976,
      "y": 333,
      "width": 44,
      "height": 74,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7410",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 924,
      "y": 1687,
      "width": 52,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 937,
      "y": 2024,
      "width": 59,
      "height": 53,
      "kind": "gate",
      "gate": "or",
      "code": "2D",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1449,
      "y": 1613,
      "width": 35,
      "height": 76,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.858,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2018,
      "y": 1452,
      "width": 39,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.746,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 977,
      "y": 204,
      "width": 42,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.774,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3095,
      "y": 515,
      "width": 37,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1464,
      "y": 914,
      "width": 38,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "6B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2194,
      "y": 1470,
      "width": 39,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.832,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 559,
      "y": 1565,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.611,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3097,
      "y": 371,
      "width": 33,
      "height": 71,
      "kind": "gate",
      "gate": "nor",
      "code": "12A",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.855,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1444,
      "y": 287,
      "width": 52,
      "height": 45,
      "kind": "gate",
      "gate": "or",
      "code": "12D",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 802,
      "y": 1804,
      "width": 33,
      "height": 70,
      "kind": "gate",
      "gate": "nand",
      "score": 0.734,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2226,
      "y": 1837,
      "width": 31,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "code": "1E",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.712,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 410,
      "y": 2212,
      "width": 31,
      "height": 70,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.539,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1013,
      "y": 750,
      "width": 43,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "13A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.506,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1334,
      "y": 2213,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 498,
      "y": 2234,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.648,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3032,
      "y": 1152,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "12A",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.833,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3236,
      "y": 857,
      "width": 36,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1006,
      "y": 1317,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2016,
      "y": 1605,
      "width": 35,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.752,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1098,
      "y": 1311,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.703,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3098,
      "y": 256,
      "width": 38,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.681,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1009,
      "y": 1167,
      "width": 35,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "6D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 865,
      "y": 312,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "12A",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.706,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2582,
      "y": 698,
      "width": 38,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.665,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 411,
      "y": 586,
      "width": 29,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 918,
      "y": 1078,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "type": "7410",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.453,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2371,
      "y": 1938,
      "width": 37,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.726,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1010,
      "y": 667,
      "width": 39,
      "height": 47,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.722,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 949,
      "y": 812,
      "width": 35,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.637,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 984,
      "y": 480,
      "width": 34,
      "height": 53,
      "kind": "gate",
      "gate": "nor",
      "code": "12A",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.667,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 949,
      "y": 604,
      "width": 34,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.706,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 710,
      "y": 1478,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "score": 0.531,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2090,
      "y": 1972,
      "width": 33,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.7,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1078,
      "y": 2327,
      "width": 33,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "code": "4D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 563,
      "y": 569,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.74,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2735,
      "y": 1317,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.505,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1450,
      "y": 1506,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.847,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3096,
      "y": 702,
      "width": 35,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 408,
      "y": 1557,
      "width": 35,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.772,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2192,
      "y": 1593,
      "width": 35,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.773,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 834,
      "y": 496,
      "width": 38,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.655,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 409,
      "y": 451,
      "width": 31,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.736,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2554,
      "y": 1340,
      "width": 38,
      "height": 45,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.635,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2345,
      "y": 1457,
      "width": 33,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.803,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1185,
      "y": 1099,
      "width": 34,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.538,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1481,
      "y": 2062,
      "width": 28,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 950,
      "y": 890,
      "width": 32,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.687,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2254,
      "y": 546,
      "width": 32,
      "height": 49,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.762,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2345,
      "y": 1602,
      "width": 28,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.751,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 968,
      "y": 716,
      "width": 34,
      "height": 44,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1660,
      "y": 200,
      "width": 26,
      "height": 44,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.797,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3434,
      "y": 504,
      "width": 32,
      "height": 28,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
