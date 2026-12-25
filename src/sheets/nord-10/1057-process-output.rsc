{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 19,
    "modified": "2026-12-25T20:01:11Z"
  },
  "sheet": {
    "id": "2A57",
    "title": "PROCESS-OUTPUT",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 71
    },
    "note": "Card file: original page(s) and facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [
    {
      "ref": "5A",
      "type": "74174",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "8160",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "74174",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "8098",
      "confidence": "inferred",
      "note": "Placed from the checked boxes on the original pages.",
      "page": "1"
    }
  ],
  "gates": [],
  "nets": [],
  "board": {
    "number": "1057",
    "partNumber": "322056",
    "title": "Process Output",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "16 bits process output. A lot of the MCA255 optocouplers are missing on the PCB version III. The pull up resistor packages have also been replaced. Not connected to any interrupt level. Upto three interface cards can be installed PROCESS OUTPUT",
    "printVersion": "III",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "I",
        "eco": "1"
      },
      {
        "print": "III",
        "eco": "0"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 148
      },
      "layers": 2
    },
    "switches": [
      {
        "text": "First device number (position C3), binary value (missing entries are illegal) InterfaceDEVNOSW8SW7SW6SW5SW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "MCA255",
        "description": "optocouplers x 17 pieces.",
        "url": "http://sintran.com/library/libother/extern/MCA230_to_MCA255.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1057-process-output-files/sources/2A57-p71.png",
      "title": "2A57 PROCESS-OUTPUT (book page 71)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 71,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "1057-process-output-files/photos/322056-component-side-I.jpg",
      "side": "component",
      "version": "I",
      "caption": "Component side, PCB version I",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read",
        "quote": "picture nd-322056-1.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2367,
          "y": 811,
          "width": 117,
          "height": 192,
          "code": "18?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "optocoupler, print worn - Claude, 2026-12-23"
        },
        {
          "x": 1598,
          "y": 822,
          "width": 103,
          "height": 189,
          "code": "12?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1985,
          "y": 822,
          "width": 108,
          "height": 189,
          "code": "15?",
          "print": "MCA255",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "optocoupler, print worn - Claude, 2026-12-23"
        },
        {
          "x": 700,
          "y": 990,
          "width": 100,
          "height": 331,
          "code": "5?",
          "print": "SN7406N 7349",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 962,
          "y": 995,
          "width": 97,
          "height": 326,
          "code": "7?",
          "print": "SN7406N 7410",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2370,
          "y": 1160,
          "width": 120,
          "height": 195,
          "code": "18?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 435,
          "y": 1000,
          "width": 110,
          "height": 325,
          "code": "3?",
          "print": "SN7406N 7410",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box was the lower half only - Claude, 2026-12-23"
        },
        {
          "x": 1595,
          "y": 1165,
          "width": 110,
          "height": 190,
          "code": "12?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1983,
          "y": 1165,
          "width": 108,
          "height": 189,
          "code": "15?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1988,
          "y": 1500,
          "width": 105,
          "height": 186,
          "code": "15?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 2370,
          "y": 1510,
          "width": 120,
          "height": 195,
          "code": "18?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1598,
          "y": 1511,
          "width": 111,
          "height": 186,
          "code": "12?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 697,
          "y": 1634,
          "width": 119,
          "height": 284,
          "code": "5?",
          "state": "rejected",
          "comment": "row of glass diodes, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 959,
          "y": 1784,
          "width": 108,
          "height": 125,
          "code": "7?",
          "state": "rejected",
          "comment": "row of glass diodes, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 2375,
          "y": 1855,
          "width": 115,
          "height": 190,
          "code": "18?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1975,
          "y": 1855,
          "width": 110,
          "height": 200,
          "code": "15?",
          "print": "MCA230 7345",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1213,
          "y": 1843,
          "width": 105,
          "height": 192,
          "code": "9?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1606,
          "y": 1851,
          "width": 105,
          "height": 195,
          "code": "12?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 695,
          "y": 2080,
          "width": 110,
          "height": 375,
          "code": "5?",
          "print": "DM8098N 414",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 440,
          "y": 2097,
          "width": 103,
          "height": 334,
          "code": "3?",
          "print": "SN74123N 7345",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2375,
          "y": 2195,
          "width": 115,
          "height": 195,
          "code": "18?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1598,
          "y": 2192,
          "width": 114,
          "height": 186,
          "code": "12?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1991,
          "y": 2192,
          "width": 114,
          "height": 195,
          "code": "15?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1216,
          "y": 2194,
          "width": 105,
          "height": 189,
          "code": "9?",
          "print": "MCA255 7418",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 420,
          "y": 460,
          "width": 115,
          "height": 330,
          "print": "SN74174N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 690,
          "y": 460,
          "width": 110,
          "height": 330,
          "print": "SN74174N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 945,
          "y": 460,
          "width": 110,
          "height": 330,
          "print": "SN74174N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1205,
          "y": 435,
          "width": 105,
          "height": 370,
          "print": "DM8160N 312",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1210,
          "y": 995,
          "width": 105,
          "height": 365,
          "print": "DM8160N 312",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1057-process-output-files/photos/322056-solder-side-I.jpg",
      "side": "solder",
      "version": "I",
      "caption": "Solder side, PCB version I",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read",
        "quote": "picture nd-322056-2.jpg on the board's page"
      }
    },
    {
      "file": "1057-process-output-files/photos/322056-component-side-III.jpg",
      "side": "component",
      "version": "III",
      "caption": "Component side, PCB version III",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read",
        "quote": "picture nd-322056-3.jpg on the board's page"
      },
      "chips": [
        {
          "x": 665,
          "y": 430,
          "width": 110,
          "height": 325,
          "code": "6?",
          "print": "F 74174PC 7748 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1175,
          "y": 410,
          "width": 110,
          "height": 375,
          "code": "9?",
          "print": "DM8160N 7901",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1175,
          "y": 965,
          "width": 110,
          "height": 365,
          "code": "10?",
          "print": "DM8160N 7901",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 405,
          "y": 430,
          "width": 115,
          "height": 325,
          "code": "4?",
          "print": "F 74174PC 7748 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2334,
          "y": 590,
          "width": 131,
          "height": 192,
          "code": "18?",
          "state": "rejected",
          "comment": "bare board above an optocoupler, the chip is box 6 - Claude, 2026-12-23"
        },
        {
          "x": 2280,
          "y": 805,
          "width": 185,
          "height": 145,
          "code": "18?",
          "print": "MCA255 M7725H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 2219,
          "y": 1035,
          "width": 216,
          "height": 96,
          "code": "18?",
          "state": "rejected",
          "comment": "transistor and bare board, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 2167,
          "y": 1164,
          "width": 151,
          "height": 153,
          "code": "17?",
          "state": "rejected",
          "comment": "half-chip box, the same optocoupler as box 9 - Claude, 2026-12-23"
        },
        {
          "x": 2280,
          "y": 1145,
          "width": 190,
          "height": 145,
          "code": "18?",
          "print": "MCA255 M7724H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1900,
          "y": 805,
          "width": 175,
          "height": 145,
          "code": "15?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1530,
          "y": 805,
          "width": 160,
          "height": 145,
          "code": "12?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 410,
          "y": 965,
          "width": 110,
          "height": 320,
          "code": "3?",
          "print": "F 7406PC 7822 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 670,
          "y": 965,
          "width": 105,
          "height": 320,
          "code": "6?",
          "print": "F 7406PC INDONESIA",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "date code hidden - Claude, 2026-12-23"
        },
        {
          "x": 1900,
          "y": 1145,
          "width": 175,
          "height": 145,
          "code": "15?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1518,
          "y": 1142,
          "width": 184,
          "height": 140,
          "code": "12?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "optocoupler, print worn - Claude, 2026-12-23"
        },
        {
          "x": 2280,
          "y": 1500,
          "width": 190,
          "height": 145,
          "code": "18?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1900,
          "y": 1500,
          "width": 180,
          "height": 145,
          "code": "15?",
          "print": "MCA255 M7725H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 549,
          "y": 1494,
          "width": 112,
          "height": 216,
          "code": "4?",
          "state": "rejected",
          "comment": "bare board between a switch block and a resistor pack - Claude, 2026-12-23"
        },
        {
          "x": 777,
          "y": 1529,
          "width": 140,
          "height": 104,
          "code": "6?",
          "state": "rejected",
          "comment": "edge of a resistor pack, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 1520,
          "y": 1500,
          "width": 175,
          "height": 145,
          "code": "12?",
          "print": "MCA255 M7724H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1178,
          "y": 1488,
          "width": 98,
          "height": 252,
          "code": "9?",
          "state": "rejected",
          "comment": "bare board, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 1900,
          "y": 1840,
          "width": 180,
          "height": 150,
          "code": "15?",
          "print": "MCA255 M7725H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 2280,
          "y": 1840,
          "width": 190,
          "height": 150,
          "code": "18?",
          "print": "MCA255",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler, date code unclear - Claude, 2026-12-23"
        },
        {
          "x": 1524,
          "y": 1837,
          "width": 178,
          "height": 153,
          "code": "12?",
          "print": "MCA255 M7724H",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1140,
          "y": 1820,
          "width": 160,
          "height": 170,
          "code": "9?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler, print worn - Claude, 2026-12-23"
        },
        {
          "x": 655,
          "y": 2050,
          "width": 125,
          "height": 335,
          "code": "5?",
          "print": "SN74368AN F 7840",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 395,
          "y": 2050,
          "width": 125,
          "height": 335,
          "code": "3?",
          "print": "SN74123N UK 7823",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2280,
          "y": 2175,
          "width": 190,
          "height": 155,
          "code": "18?",
          "print": "MCA255",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler, date code unclear - Claude, 2026-12-23"
        },
        {
          "x": 1140,
          "y": 2170,
          "width": 160,
          "height": 170,
          "code": "9?",
          "print": "MCA255 M7725H",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler, print worn - Claude, 2026-12-23"
        },
        {
          "x": 1900,
          "y": 2175,
          "width": 180,
          "height": 155,
          "code": "15?",
          "print": "MCA255 M7724H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1521,
          "y": 2178,
          "width": 178,
          "height": 156,
          "code": "12?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 920,
          "y": 430,
          "width": 110,
          "height": 325,
          "print": "F 74174PC 7748 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 920,
          "y": 965,
          "width": 110,
          "height": 320,
          "print": "F 7406PC 7822 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1057-process-output-files/photos/322056-solder-side-III.jpg",
      "side": "solder",
      "version": "III",
      "caption": "Solder side, PCB version III",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read",
        "quote": "picture nd-322056-4.jpg on the board's page"
      }
    },
    {
      "file": "1057-process-output-files/photos/322056-component-side-III-defect.jpg",
      "side": "component",
      "version": "III",
      "variant": "defect",
      "caption": "Component side, PCB version III, defect",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read",
        "quote": "picture nd-322056-5.jpg on the board's page"
      },
      "chips": [
        {
          "x": 103,
          "y": 663,
          "width": 148,
          "height": 436,
          "code": "1?",
          "state": "rejected",
          "comment": "capacitor and board edge, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 97,
          "y": 1130,
          "width": 243,
          "height": 431,
          "code": "1?",
          "state": "rejected",
          "comment": "board edge and pins, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 97,
          "y": 1970,
          "width": 243,
          "height": 268,
          "code": "1?",
          "state": "rejected",
          "comment": "resistor pack and board edge, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 467,
          "y": 288,
          "width": 442,
          "height": 1287,
          "code": "5?",
          "state": "rejected",
          "comment": "one box over several chips - Claude, 2026-12-23"
        },
        {
          "x": 909,
          "y": 288,
          "width": 218,
          "height": 1111,
          "code": "7?",
          "state": "rejected",
          "comment": "one box over several chips - Claude, 2026-12-23"
        },
        {
          "x": 909,
          "y": 1399,
          "width": 218,
          "height": 179,
          "code": "7?",
          "state": "rejected",
          "comment": "bare board and pins, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 1128,
          "y": 473,
          "width": 1500,
          "height": 1377,
          "code": "14?",
          "state": "rejected",
          "comment": "one box over half the board - Claude, 2026-12-23"
        },
        {
          "x": 341,
          "y": 1922,
          "width": 221,
          "height": 201,
          "code": "3?",
          "state": "rejected",
          "comment": "switch block, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 1130,
          "y": 1894,
          "width": 151,
          "height": 229,
          "code": "9?",
          "state": "rejected",
          "comment": "empty socket, no chip in it - Claude, 2026-12-23"
        },
        {
          "x": 1530,
          "y": 1905,
          "width": 175,
          "height": 145,
          "code": "12?",
          "print": "MCA255 M7725H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 2295,
          "y": 1905,
          "width": 190,
          "height": 145,
          "code": "17?",
          "print": "MCA255 M7724H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box covered an empty socket too - Claude, 2026-12-23"
        },
        {
          "x": 385,
          "y": 2135,
          "width": 115,
          "height": 330,
          "code": "3?",
          "print": "SN74123N F 7836",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 645,
          "y": 2125,
          "width": 130,
          "height": 330,
          "code": "5?",
          "print": "SN74368AN G7836",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "date code faint - Claude, 2026-12-23"
        },
        {
          "x": 1530,
          "y": 2250,
          "width": 175,
          "height": 160,
          "code": "12?",
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 1910,
          "y": 2250,
          "width": 185,
          "height": 160,
          "code": "16?",
          "print": "MCA255 M7725H",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box spanned two optocouplers - Claude, 2026-12-23"
        },
        {
          "x": 395,
          "y": 475,
          "width": 110,
          "height": 330,
          "print": "SN74174N F7818",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 655,
          "y": 475,
          "width": 110,
          "height": 330,
          "print": "SN74174N F7818",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 915,
          "y": 480,
          "width": 110,
          "height": 325,
          "print": "SN74174N F7818",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1175,
          "y": 460,
          "width": 110,
          "height": 380,
          "print": "DM8160N 837",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, print faint - Claude, 2026-12-23"
        },
        {
          "x": 395,
          "y": 1020,
          "width": 110,
          "height": 325,
          "print": "no print visible",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, blank top - Claude, 2026-12-23"
        },
        {
          "x": 660,
          "y": 1020,
          "width": 110,
          "height": 330,
          "print": "no print visible",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, blank top - Claude, 2026-12-23"
        },
        {
          "x": 920,
          "y": 1025,
          "width": 105,
          "height": 325,
          "print": "F 7406PC 7322 INDONESIA",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, print faint - Claude, 2026-12-23"
        },
        {
          "x": 1175,
          "y": 1025,
          "width": 110,
          "height": 370,
          "print": "DM8160N 837",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1140,
          "y": 2265,
          "width": 170,
          "height": 140,
          "print": "MCA255 M7726H",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 2295,
          "y": 1565,
          "width": 190,
          "height": 140,
          "print": "MCA255 M7724H",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, optocoupler - Claude, 2026-12-23"
        },
        {
          "x": 2300,
          "y": 2250,
          "width": 190,
          "height": 160,
          "print": "MCA255 M7724H",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, optocoupler - Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1057-process-output-files/photos/322056-solder-side-III-defect.jpg",
      "side": "solder",
      "version": "III",
      "variant": "defect",
      "caption": "Solder side, PCB version III, defect",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
        "confidence": "read",
        "quote": "picture nd-322056-6.jpg on the board's page"
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "PROCESS-OUTPUT",
      "source": 1,
      "sheetNumber": "2A57"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1042,
      "y": 783,
      "width": 91,
      "height": 342,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.948
    },
    {
      "source": 1,
      "x": 500,
      "y": 927,
      "width": 93,
      "height": 524,
      "kind": "chip",
      "ref": "9A",
      "by": "tool",
      "score": 0.431
    },
    {
      "source": 1,
      "x": 1043,
      "y": 304,
      "width": 84,
      "height": 349,
      "kind": "chip",
      "ref": "3A",
      "by": "tool",
      "score": 0.926
    },
    {
      "source": 1,
      "x": 510,
      "y": 1667,
      "width": 49,
      "height": 353,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0.774
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 71,
        "sheetNumber": "2A57",
        "revision": "1057/III",
        "title": "PROCESS-OUTPUT",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-1.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-2.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-3.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-4.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-5.jpg",
        "side": "component",
        "version": "III",
        "variant": "defect",
        "caption": "Component side, PCB version III, defect"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056-6.jpg",
        "side": "solder",
        "version": "III",
        "variant": "defect",
        "caption": "Solder side, PCB version III, defect"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322056.html",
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
        "text": "No interrupt: 1057 PROCESS-OUTPUT: the IDENT chain (pin 7 -> 6) and GRANT chain (pin 9 -> 8) are wired straight through, so the card takes no part in interrupts (proven from the drawing, p71; catalogue agrees).",
        "source": "NORD-10 drawings book or ND-06.012.01, as the text says",
        "confidence": "proven"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 1042,
      "y": 783,
      "width": 91,
      "height": 342,
      "kind": "chip",
      "code": "5A",
      "type": "74174",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.948,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1042,
        "y": 715,
        "width": 88,
        "height": 494
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 500,
      "y": 927,
      "width": 93,
      "height": 524,
      "kind": "chip",
      "code": "9A",
      "type": "8160",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 500,
        "y": 1033,
        "width": 91,
        "height": 458
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 501,
      "y": 292,
      "width": 91,
      "height": 445,
      "kind": "chip",
      "code": "9B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1048,
      "y": 1256,
      "width": 82,
      "height": 339,
      "kind": "chip",
      "code": "7A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.939,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1039,
        "y": 1224,
        "width": 94,
        "height": 404
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1043,
      "y": 304,
      "width": 84,
      "height": 349,
      "kind": "chip",
      "code": "3A",
      "type": "74174",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.926,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1043,
        "y": 269,
        "width": 85,
        "height": 443
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 510,
      "y": 1667,
      "width": 49,
      "height": 353,
      "kind": "chip",
      "code": "5D",
      "type": "8098",
      "readBy": "a person, 2026-12-10",
      "score": 0.774,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 499,
        "y": 1697,
        "width": 69,
        "height": 283
      }
    },
    {
      "source": 1,
      "x": 500,
      "y": 1721,
      "width": 67,
      "height": 57,
      "kind": "gate",
      "gate": "buffer",
      "code": "5D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.522,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1302,
      "y": 1532,
      "width": 57,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.467,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1302,
        "y": 1532,
        "width": 57,
        "height": 61
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1210,
      "y": 1352,
      "width": 50,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.406,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1212,
      "y": 888,
      "width": 51,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1207,
      "y": 527,
      "width": 55,
      "height": 74,
      "kind": "gate",
      "gate": "and",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.432,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1207,
        "y": 527,
        "width": 55,
        "height": 62
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1212,
      "y": 762,
      "width": 52,
      "height": 73,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1212,
        "y": 762,
        "width": 53,
        "height": 63
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1210,
      "y": 1000,
      "width": 49,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.39,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1303,
      "y": 1299,
      "width": 54,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.409,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1303,
        "y": 1299,
        "width": 53,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1298,
      "y": 351,
      "width": 57,
      "height": 72,
      "kind": "gate",
      "gate": "and",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.421,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1298,
        "y": 351,
        "width": 57,
        "height": 54
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1302,
      "y": 1416,
      "width": 57,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.429,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1302,
        "y": 1416,
        "width": 57,
        "height": 52
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1303,
      "y": 590,
      "width": 51,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.482,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1303,
        "y": 590,
        "width": 53,
        "height": 54
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1305,
      "y": 946,
      "width": 49,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.43,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1305,
        "y": 946,
        "width": 50,
        "height": 55
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1218,
      "y": 297,
      "width": 49,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.461,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1218,
        "y": 297,
        "width": 47,
        "height": 58
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1212,
      "y": 416,
      "width": 50,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1212,
        "y": 416,
        "width": 45,
        "height": 59
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1303,
      "y": 1066,
      "width": 52,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1303,
        "y": 1066,
        "width": 47,
        "height": 55
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1304,
      "y": 476,
      "width": 49,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.463,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1304,
        "y": 476,
        "width": 45,
        "height": 52
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1215,
      "y": 1242,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.68,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1217,
        "y": 1249,
        "width": 42,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1304,
      "y": 828,
      "width": 50,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.422,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1306,
        "y": 838,
        "width": 40,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    }
  ]
}
