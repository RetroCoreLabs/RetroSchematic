{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2027-01-01T21:21:27Z"
  },
  "sheet": {
    "id": "3204",
    "title": "N-100 SCSI/FLOPPY CTRL I",
    "machine": "ND-100",
    "bus": "nd-100",
    "company": "Norsk Data A.S.",
    "source": {
      "document": "no original schematic in the repository; facts from the ND manuals, SINTRAN and the emulators named in the io section"
    },
    "note": "Card file: facts only, no drawing of ours yet (docs/CARD-LIBRARY.md)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "3204",
    "partNumber": "350004",
    "title": "N-100 SCSI/Floppy Ctrl I",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "SCSI (DL or SE) and floppy interface. Using 1 piece of SRAM chip, 8192 x 8 bits x 1 piece (total 8 KB).",
    "printVersion": "B",
    "ecoVersion": "J",
    "printVersions": [
      {
        "print": "A",
        "eco": "J"
      },
      {
        "print": "B",
        "eco": "J"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 367,
        "heightMm": 280
      },
      "layers": 8
    },
    "releaseDate": "05. Nov. 1990",
    "leds": [
      {
        "id": "Z80 DMA",
        "color": "yellow",
        "text": "Z80 DMA (yellow) -"
      },
      {
        "id": "BUSY",
        "color": "yellow",
        "text": "BUSY (yellow) -"
      },
      {
        "id": "REQ",
        "color": "yellow",
        "text": "REQ (yellow) -"
      },
      {
        "text": "Floppy error code display"
      }
    ],
    "straps": [
      {
        "text": "1887A2"
      }
    ],
    "switches": [
      {
        "id": "TH2",
        "text": "TH2 - SCSI ident"
      },
      {
        "id": "TH1",
        "text": "TH1 - SCSI device no."
      },
      {
        "id": "TH3",
        "text": "TH3 - Floppy device no."
      }
    ],
    "connectors": [
      {
        "id": "A",
        "text": "(A) Floppy bus"
      },
      {
        "id": "B",
        "text": "(B) SCSI bus"
      },
      {
        "id": "C",
        "text": "(C) Standard ND-100 system bus"
      }
    ],
    "chipset": [
      {
        "name": "00900B"
      },
      {
        "name": "05800B"
      },
      {
        "name": "34500B"
      },
      {
        "name": "35700A"
      },
      {
        "name": "42200A"
      },
      {
        "name": "42201A"
      },
      {
        "name": "42500A"
      },
      {
        "name": "45800A"
      },
      {
        "name": "45900E"
      },
      {
        "name": "78100A"
      },
      {
        "name": "78200A"
      },
      {
        "name": "78300B"
      },
      {
        "name": "78400B"
      },
      {
        "name": "AM9517",
        "description": "DMA controller",
        "url": "http://sintran.com/library/libother/extern/AM9517.pdf"
      },
      {
        "name": "FD1797",
        "description": "Floppy Disc controller",
        "url": "http://sintran.com/library/libother/extern/FD1797.pdf"
      },
      {
        "name": "NCR5386",
        "description": "SCSI protocol controller",
        "url": "http://sintran.com/library/libother/extern/NCR5386.pdf"
      },
      {
        "name": "TMM2063",
        "description": "SRAM",
        "url": "http://sintran.com/library/libother/extern/TMM2063.pdf"
      },
      {
        "name": "Z80 CPU",
        "description": "CPU",
        "url": "http://sintran.com/library/libother/extern/Z80CPU-2016.pdf"
      },
      {
        "name": "Z80 CTC",
        "description": "CTC x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/Z80CTC.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "straps": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-350004-A1.jpg",
        "side": "component",
        "version": "A",
        "caption": "Component side, PCB version A",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-350004-A2.jpg",
        "side": "solder",
        "version": "A",
        "caption": "Solder side, PCB version A",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-350004-B1.jpg",
        "catalogueFile": "350004/350004-Component Side - PCB Version B.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-350004-B2.jpg",
        "catalogueFile": "350004/350004-Solder Side - PCB Version B.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      },
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the research on the ND-100 cards emulated in RetroCore and nd100x; no drawing of ours and no original schematic in the repository."
  },
  "io": {
    "summary": "Card 3201 / 3204 / 3205 / 3206 / 3207 - N-100 SCSI/Floppy Controller",
    "role": "device",
    "addresses": [
      {
        "range": "144300-144377",
        "setting": "0, 4, 10, 14 (hex 0,4,8,C)",
        "ident": "140440 (service manual: 140040)",
        "levels": "11",
        "dma": "yes (card is bus master)",
        "source": "service manual l.5808-5819 (address, logical device 2202); RetroCore header l.66-76; nd100x create l.1008-1100; SINTRAN ITE11 \"8SCS1; 140440;SCSI1 % SCSI HOST ADAPTER 1 (s3vs-4.symb l.76818); SINTRAN USIOX/144300;144677 % SCSI DEVICE NUMBERS (PH-P2-RESTART.NPL l.1196, s3vs-4 l.19217); HDEV 144300 (s3vs-4 l.3765)",
        "confidence": "proven",
        "status": "address PROVEN; ident CONFLICT"
      },
      {
        "range": "144400-144477",
        "setting": "1, 5, 11, 15 (hex 1,5,9,D)",
        "ident": "140441 (manual: 140041)",
        "levels": "11",
        "dma": "yes",
        "source": "same; ITE11 8SCS2; 140441 (l.76819); HDEV 144400 (l.5286)",
        "confidence": "unknown",
        "status": "same"
      },
      {
        "range": "144500-144577",
        "setting": "2, 6, 12, 16 (hex 2,6,A,E)",
        "ident": "140442 (manual: 140042)",
        "levels": "11",
        "dma": "yes",
        "source": "same; ITE11 8SCS3; 140442 (l.76820)",
        "confidence": "unknown",
        "status": "same"
      },
      {
        "range": "144600-144677",
        "setting": "3, 7, 13, 17 (hex 3,7,B,F)",
        "ident": "140443 (manual: 140043)",
        "levels": "11",
        "dma": "yes",
        "source": "service manual; emulators. SINTRAN ITE11 has only three SCSI entries",
        "confidence": "proven",
        "status": "address PROVEN; ident EMULATOR-ONLY"
      },
      {
        "range": "144400-144477",
        "ident": "140441",
        "levels": "11",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json (SCSI2); our entry for this range is unknown"
      }
    ],
    "registers": [
      {
        "offset": "0",
        "iox": "144300",
        "access": "read",
        "name": "RLMAR",
        "meaning": "memory address low; in test mode the read forces the last byte to memory",
        "source": "RetroCore: l.422; nd100x .h: l.76; SINTRAN IP-P2-SCSI-DRIV.NPL: l.25 \"BITS 14-0\"; l.679 \"FORCE LAST BYTE TO MEMORY\"; l.685",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (bit split CONFLICT)"
      },
      {
        "offset": "1",
        "iox": "144301",
        "access": "write",
        "name": "WLMAR",
        "meaning": "memory address low",
        "source": "RetroCore: l.427; nd100x .h: l.77; SINTRAN IP-P2-SCSI-DRIV.NPL: l.26 \"BITS 14-0\"; l.731, 748, 801",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "2",
        "iox": "144302",
        "access": "read",
        "name": "REDAT",
        "meaning": "data (IOX mode)",
        "source": "RetroCore: l.433; nd100x .h: l.78; SINTRAN IP-P2-SCSI-DRIV.NPL: l.27",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "3",
        "iox": "144303",
        "access": "write",
        "name": "WRDAT",
        "meaning": "data",
        "source": "RetroCore: l.439; nd100x .h: l.79; SINTRAN IP-P2-SCSI-DRIV.NPL: l.28",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "4",
        "iox": "144304",
        "access": "read",
        "name": "RSTAU",
        "meaning": "status",
        "source": "RetroCore: l.444; nd100x .h: l.80; SINTRAN IP-P2-SCSI-DRIV.NPL: l.29; l.598",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "5",
        "iox": "144305",
        "access": "write",
        "name": "WCONT",
        "meaning": "control",
        "source": "RetroCore: l.449; nd100x .h: l.81; SINTRAN IP-P2-SCSI-DRIV.NPL: l.33; l.134, 187, 379, 395, 597, 602, 614, 631, 678, 680, 712, 746, 798",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "6",
        "iox": "144306",
        "access": "read",
        "name": "RHMAR",
        "meaning": "memory address high",
        "source": "RetroCore: l.454; nd100x .h: l.82; SINTRAN IP-P2-SCSI-DRIV.NPL: l.35 \"BITS 23-15\"; l.687",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (bit split CONFLICT)"
      },
      {
        "offset": "7",
        "iox": "144307",
        "access": "write",
        "name": "WHMAR",
        "meaning": "memory address high (RetroCore masks to 8 bits)",
        "source": "RetroCore: l.459; nd100x .h: l.83; SINTRAN IP-P2-SCSI-DRIV.NPL: l.36; l.730, 747, 800",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "10",
        "iox": "144310",
        "access": "read",
        "name": "RXWC_HI",
        "meaning": "external word count bits 16-23, \"3204 only\"; never driven (always 0)",
        "source": "RetroCore: l.467, read l.1200; nd100x .h: l.84, read l.596; SINTRAN IP-P2-SCSI-DRIV.NPL: not used",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "offset": "12",
        "iox": "144312",
        "access": "read",
        "name": "RXWC",
        "meaning": "external word count bits 0-15, \"3204 only\"; never driven",
        "source": "RetroCore: l.478, read l.1206; nd100x .h: l.85, read l.599; SINTRAN IP-P2-SCSI-DRIV.NPL: not used",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "offset": "40",
        "iox": "144340",
        "access": "read",
        "name": "RNDAT",
        "meaning": "NCR data (reg 0)",
        "source": "RetroCore: l.488; nd100x .h: l.87; SINTRAN IP-P2-SCSI-DRIV.NPL: l.37; l.628, 881",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "41",
        "iox": "144341",
        "access": "write",
        "name": "WNDAT",
        "meaning": "NCR data",
        "source": "RetroCore: l.493; nd100x .h: l.88; SINTRAN IP-P2-SCSI-DRIV.NPL: l.38; l.613, 726, 808",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "42",
        "iox": "144342",
        "access": "read",
        "name": "RNCOM",
        "meaning": "NCR command (reg 1)",
        "source": "RetroCore: l.503; nd100x .h: l.89; SINTRAN IP-P2-SCSI-DRIV.NPL: l.39",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "43",
        "iox": "144343",
        "access": "write",
        "name": "WNCOM",
        "meaning": "NCR command",
        "source": "RetroCore: l.508; nd100x .h: l.90; SINTRAN IP-P2-SCSI-DRIV.NPL: l.40; see commands below",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "44",
        "iox": "144344",
        "access": "read",
        "name": "RNCNT",
        "meaning": "NCR control (reg 2)",
        "source": "RetroCore: l.522; nd100x .h: l.91; SINTRAN IP-P2-SCSI-DRIV.NPL: l.41",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "45",
        "iox": "144345",
        "access": "write",
        "name": "WNCNT",
        "meaning": "NCR control; SINTRAN writes 16 \"SET NCR CONTROLL\" (l.629)",
        "source": "RetroCore: l.527; nd100x .h: l.92; SINTRAN IP-P2-SCSI-DRIV.NPL: l.42",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "46",
        "iox": "144346",
        "access": "read",
        "name": "RDESI",
        "meaning": "destination ID (reg 3)",
        "source": "RetroCore: l.532; nd100x .h: l.93; SINTRAN IP-P2-SCSI-DRIV.NPL: l.43",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "47",
        "iox": "144347",
        "access": "write",
        "name": "WDESI",
        "meaning": "destination ID",
        "source": "RetroCore: l.537; nd100x .h: l.94; SINTRAN IP-P2-SCSI-DRIV.NPL: l.44; l.382",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "50",
        "iox": "144350",
        "access": "read",
        "name": "RAUXS",
        "meaning": "auxiliary status (reg 4); SINTRAN tests bit 7 data register full (DARGF=07, l.627, 880)",
        "source": "RetroCore: l.542; nd100x .h: l.95; SINTRAN IP-P2-SCSI-DRIV.NPL: l.45-46; l.135, 877",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "51",
        "iox": "144351",
        "access": "write",
        "name": "WAUXS",
        "meaning": "auxiliary status write",
        "source": "RetroCore: l.547; nd100x .h: l.96; SINTRAN IP-P2-SCSI-DRIV.NPL: l.47 (defined, no write seen)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (symbol only)"
      },
      {
        "offset": "52",
        "iox": "144352",
        "access": "read",
        "name": "ROIDN",
        "meaning": "own ID (reg 5)",
        "source": "RetroCore: l.552; nd100x .h: l.97; SINTRAN IP-P2-SCSI-DRIV.NPL: l.48",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "53",
        "iox": "144353",
        "access": "write",
        "name": "WOIDN",
        "meaning": "own ID write",
        "source": "RetroCore: l.567; nd100x .h: l.98; SINTRAN IP-P2-SCSI-DRIV.NPL: not defined",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "offset": "54",
        "iox": "144354",
        "access": "read",
        "name": "RITRG",
        "meaning": "interrupt register (reg 6); read clears the NCR interrupt",
        "source": "RetroCore: l.572, read l.1242-1250; nd100x .h: l.99, read l.603-608; SINTRAN IP-P2-SCSI-DRIV.NPL: l.49",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (clear-on-read is NCR datasheet behaviour; not checked against the datasheet here)"
      },
      {
        "offset": "56",
        "iox": "144356",
        "access": "read",
        "name": "RSOUI",
        "meaning": "source ID (reg 7)",
        "source": "RetroCore: l.580; nd100x .h: l.100; SINTRAN IP-P2-SCSI-DRIV.NPL: l.61; l.316",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "60",
        "iox": "144360",
        "access": "unknown",
        "name": "(NCR reg 8, data II)",
        "meaning": "not mapped in either emulator, not used by SINTRAN",
        "confidence": "unknown",
        "status": "not found"
      },
      {
        "offset": "62",
        "iox": "144362",
        "access": "read",
        "name": "RDIST",
        "meaning": "diagnostic status (reg 9); bit 7 self-test complete (SLFCO=07)",
        "source": "RetroCore: l.589; nd100x .h: l.101; SINTRAN IP-P2-SCSI-DRIV.NPL: l.62-63; l.605",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "70",
        "iox": "144370",
        "access": "read",
        "name": "RTCM",
        "meaning": "transfer counter most (reg 12)",
        "source": "RetroCore: l.594; nd100x .h: l.102; SINTRAN IP-P2-SCSI-DRIV.NPL: l.64; l.668",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "71",
        "iox": "144371",
        "access": "write",
        "name": "WTCM",
        "meaning": "transfer counter most",
        "source": "RetroCore: l.599; nd100x .h: l.103; SINTRAN IP-P2-SCSI-DRIV.NPL: l.65; l.383, 733, 749, 802, 857",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "72",
        "iox": "144372",
        "access": "read",
        "name": "RTC2",
        "meaning": "transfer counter middle (reg 13)",
        "source": "RetroCore: l.604; nd100x .h: l.104; SINTRAN IP-P2-SCSI-DRIV.NPL: l.66; l.666",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "73",
        "iox": "144373",
        "access": "write",
        "name": "WTC2",
        "meaning": "transfer counter middle",
        "source": "RetroCore: l.609; nd100x .h: l.105; SINTRAN IP-P2-SCSI-DRIV.NPL: l.67; l.384, 734, 750, 803, 858",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "74",
        "iox": "144374",
        "access": "read",
        "name": "RTCL",
        "meaning": "transfer counter least (reg 14)",
        "source": "RetroCore: l.614; nd100x .h: l.106; SINTRAN IP-P2-SCSI-DRIV.NPL: l.68; l.664",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "75",
        "iox": "144375",
        "access": "write",
        "name": "WTCL",
        "meaning": "transfer counter least",
        "source": "RetroCore: l.619; nd100x .h: l.107; SINTRAN IP-P2-SCSI-DRIV.NPL: l.69; l.385, 735, 751, 804, 859",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "offset": "others",
        "access": "unknown",
        "name": "unused",
        "meaning": "RetroCore: connect error, undefined data",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      }
    ],
    "bits": [
      {
        "register": "unknown",
        "bit": "0",
        "name": "interrupt enabled",
        "access": "unknown",
        "source": "RetroCore: yes; nd100x: yes",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "unknown",
        "bit": "2",
        "name": "active / controller busy",
        "access": "unknown",
        "source": "RetroCore: yes; nd100x: yes; SINTRAN symbol (octal bit number): CTBUS=02 (l.30, defined, not used in code)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "3",
        "name": "ready for transfer (RFT)",
        "access": "unknown",
        "source": "RetroCore: yes; nd100x: yes",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "unknown",
        "bit": "4",
        "name": "OR of errors",
        "access": "unknown",
        "source": "RetroCore: never set",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "unknown",
        "bit": "5",
        "name": "reset on SCSI bus",
        "access": "unknown",
        "source": "RetroCore: yes; nd100x: yes",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "unknown",
        "bit": "6",
        "name": "NCR disabled",
        "access": "unknown",
        "source": "RetroCore: yes; nd100x: yes",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "unknown",
        "bit": "7",
        "name": "single-ended",
        "access": "unknown",
        "source": "RetroCore: never set",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "unknown",
        "bit": "8",
        "name": "data request from NCR",
        "access": "unknown",
        "source": "RetroCore: yes; nd100x: yes",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "unknown",
        "bit": "9",
        "name": "interrupt from NCR",
        "access": "unknown",
        "source": "RetroCore: yes; nd100x: yes; SINTRAN symbol (octal bit number): NCRIT=11 octal = bit 9 (l.31, defined, not used)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "10",
        "name": "data acknowledge",
        "access": "unknown",
        "source": "RetroCore: yes; nd100x: yes",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "unknown",
        "bit": "11",
        "name": "BERROR (bus error)",
        "access": "unknown",
        "source": "RetroCore: never set",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "unknown",
        "bit": "12",
        "name": "SCSI BSY",
        "access": "unknown",
        "source": "RetroCore: yes; nd100x: yes",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "unknown",
        "bit": "13",
        "name": "SCSI REQ",
        "access": "unknown",
        "source": "RetroCore: yes; nd100x: yes; SINTRAN symbol (octal bit number): SCREQ=15 octal = bit 13 (l.32, defined, not used)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "14",
        "name": "SCSI ACK",
        "access": "unknown",
        "source": "RetroCore: yes; nd100x: yes",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "unknown",
        "bit": "15",
        "name": "differential receivers selected",
        "access": "unknown",
        "source": "RetroCore: never set",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "unknown",
        "bit": "0",
        "name": "enable interrupt",
        "access": "unknown",
        "source": "Emulators: yes; SINTRAN use: 5 = bits 0+2 \"ACTIVATE+ENABLE INTERRUPT\" (l.187); also commented \"ENABLE INTERRUPT\" (l.395, 614, 631)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "2",
        "name": "activate",
        "access": "unknown",
        "source": "Emulators: yes; SINTRAN use: part of 5 (l.187)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "3",
        "name": "test mode",
        "access": "unknown",
        "source": "Emulators: yes; SINTRAN use: 150 = bits 3+5+6 \"SET TEST MODE\" (l.678)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "4",
        "name": "clear device",
        "access": "unknown",
        "source": "Emulators: zeroes MAR, resets the NCR; SINTRAN use: 20 \"CLEAR CONTROLLER\" (l.597)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "5",
        "name": "ND-100 DMA enable",
        "access": "unknown",
        "source": "Emulators: yes; SINTRAN use: ENDMA=05 (l.34); 40 = data out / command phase (l.706, 746, 798)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "6",
        "name": "write ND-100 memory (direction SCSI -> memory)",
        "access": "unknown",
        "source": "Emulators: yes; SINTRAN use: 140 = data in phase (l.710)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "8-9",
        "name": "must be zero",
        "access": "unknown",
        "source": "Emulators: yes",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "unknown",
        "bit": "10",
        "name": "reset SCSI bus",
        "access": "unknown",
        "source": "Emulators: yes; SINTRAN use: 2000 \"SET RESET ON SCSI BUS\" (l.602), then 0 (l.604)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      }
    ],
    "facts": [
      {
        "text": "Research summary row: 3201, 3204-3207 SCSI/floppy; IOX at the default setting 144300 / 144400 / 144500 / 144600; ident 140440-140443 (the service manual prints 140040: CONFLICT); level 11; DMA yes; RetroCore NDBusDiscControllerSCSI; nd100x scsi",
        "source": "the detailed tables below",
        "confidence": "unknown"
      },
      {
        "text": "Card number: 3201; ND part number(s): 350001; pcb.json title: N-100 SCSI/Floppy Ctrl; ndSystem: 100; Photos present/total: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-350001.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card number: 3204; ND part number(s): 350004; pcb.json title: N-100 SCSI/Floppy Ctrl I; ndSystem: 100; Photos present/total: 2/4; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-350004.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card number: 3205; ND part number(s): 350005; pcb.json title: N-100 SCSI/Floppy Ctrl II; ndSystem: 100; Photos present/total: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-350005.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card number: 3206; ND part number(s): 350006; pcb.json title: N-100 SCSI/Floppy Ctrl III; ndSystem: 100; Photos present/total: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-350006.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card number: 3207; ND part number(s): 350007; pcb.json title: N-100 SCSI/Floppy Ctrl IV; ndSystem: 100; Photos present/total: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-350007.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Edition: 3201; Fact: the TDC 3640 streamer \"must be connected to the 3201 SCSI/Floppy Adapter (part no 350001)\"; Source: service manual ND-NDSH02-03 l.8232; Status: PROVEN",
        "source": "the row itself names its sources",
        "confidence": "proven"
      },
      {
        "text": "Edition: 3204/3205; Fact: the magtape \"must be connected to the 3204 or 3205 SCSI/Floppy Adapter\"; Source: same, l.8355; Status: PROVEN",
        "source": "the row itself names its sources",
        "confidence": "proven"
      },
      {
        "text": "Edition: 3204; Fact: \"Implemented Floppy/SCSI card 3204\" (FLOPPY-STREA test program); Source: ND-210523G l.861; Status: PROVEN (does not say what changed)",
        "source": "the row itself names its sources",
        "confidence": "proven"
      },
      {
        "text": "Edition: 3204; Fact: adds external word count registers +10/+12; Source: RetroCore l.460-478, nd100x .h l.84-85, AI notes nd-scsi-3201.md l.726-727; Status: EMULATOR-ONLY",
        "source": "the row itself names its sources",
        "confidence": "emulator-only"
      },
      {
        "text": "Edition: 3201 vs 3204; Fact: 3201 single-ended, 3204 single-ended and differential; Source: RetroCore header l.21-140; Status: EMULATOR-ONLY",
        "source": "the row itself names its sources",
        "confidence": "emulator-only"
      },
      {
        "text": "Edition: 3207; Fact: \"SCSI (DL or SE) and floppy interface\"; single-ended/differential switch part 18A SING_DIFF_SW on sheet 18 of the 3207 drawing; Source: pcb.json board list; ND-350007-A1 drawing as read in 3207-reading.md l.29, l.203-205; Status: the switch sheet is from an ND drawing (PROVEN that the card can switch); \"DL\" meaning open",
        "source": "the row itself names its sources",
        "confidence": "proven"
      },
      {
        "text": "Edition: all; Fact: every edition holds the SCSI adapter and a floppy controller; Source: SCSI-STORAGE-UNDER-SINTRAN.md (AI note, citing the LD 1200 install note l.124) and pcb.json titles; Status: PROVEN by the pcb.json titles (\"SCSI/Floppy\")",
        "source": "the row itself names its sources",
        "confidence": "proven"
      },
      {
        "text": "RetroCore: class NDBusDiscControllerSCSI, Emulated.H (kept outside the repository)W\\ND\\CPU\\NDBUS\\NDBusDiscControllerSCSI.cs;",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "nd100x: src/devices/scsi/device_scsi.c (step l.329-382, status l.478-526, read l.528-630, write",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Floppy side of these cards: neither emulator models it. Its addresses are 1560/1570, ident 21/22",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Value: 0; SINTRAN comment: \"DISCONNECT TO NCR\" (l.596); NCR meaning: 0 = chip reset; disconnect is 1; Status: CONFLICT (SINTRAN comment vs NCR list in RetroCore; NCR datasheet not read here)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Value: 3; SINTRAN comment: set ATN (l.437, 916); NCR meaning: set ATN; Status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "Value: 4; SINTRAN comment: message accepted (l.309, 833, 849); NCR meaning: message accepted; Status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "Value: 13; SINTRAN comment: diagnostic (l.612), then 376 to data register (l.613); NCR meaning: 0x0B diagnostic; Status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "Value: 24; SINTRAN comment: transfer info (l.860); NCR meaning: 0x14 transfer info; Status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "Value: 124; SINTRAN comment: \"Transfer info, single byte\" (l.719, 759, 807, 820, 840); NCR meaning: single byte (bit 6) + transfer info; Status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "Value: 224; SINTRAN comment: \"DMA MODE + TRANSFER INFO\" (l.736, 752, 805); NCR meaning: DMA mode (bit 7) + transfer info; Status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "Value: select; SINTRAN comment: WDESI, then timeout into WTCM/WTC2/WTCL, then select command (l.379-387); NCR meaning: 8/9 select with/without ATN; Status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "Command register: bit 6 single byte, bit 7 DMA mode.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Control register: bit 0 select enable, bit 1 reselect enable, bit 2 parity enable.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Aux status: bit 1 TC zero, 2 paused, 3 I/O, 4 C/D, 5 MSG, 6 parity error, 7 data register full (SINTRAN DARGF=07).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Interrupt register: bit 0 function complete, 1 bus service, 2 disconnected, 3 selected, 4 reselected,",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Source ID: bit 7 ID valid. Diagnostic status: bits 0-2 self-test status, bit 7 complete (SINTRAN SLFCO=07).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "SINTRAN also defines interrupt-reason codes ILCOM=16, RECON=14, CONEC=13, DISCO=12, BUSSI=11,",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Test-mode DMA: RetroCore does the DMA cycle on the WCONT write (l.1374-1392), and RLMAR in test",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "RFT on WCONT write: RetroCore now sets RFT (l.1372). nd100x l.655 comment says RetroCore does",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Decoded range: RetroCore 63 offsets, nd100x 64.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "MAR split: SINTRAN comments say low = bits 14-0, high = bits 23-15; both emulators split at",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Ident: service manual 140040-140043 vs SINTRAN and emulators 140440-140442(3).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WOIDN (+53): in both emulators, not in SINTRAN.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "RXWC (+10/+12): both emulators return a never-driven value; the RetroCore #region comment",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Boot: nd100x plants the 45900E ROM driver at 6000 and JMP I *+1 / 6035 at 0 (device_scsi.c",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Service manual ND-NDSH02-03-EN: l.5808-5819 (addresses, idents, logical devices), l.8232 (3201 + TDC",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-210523G test program notes l.861 (3204).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-899159 l.203 (adapter addresses), ND-860228 Monitor Calls l.23963, l.28031 (logical devices 2202-2205).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-350007-A1-EN \"Schematic Circuit Diagrams\" for 3207, 24 sheets (scan outside NDInsight; reading",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "NDInsight SINTRAN\\Devices\\SCSI\\nd-scsi-3201.md, SCSI-controller.md, SCSI-STORAGE-UNDER-SINTRAN.md:",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-12.048 \"SCSI Reference Guide\": cited by RetroCore, not found.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      }
    ],
    "conflicts": [
      {
        "what": "address 144300-144377",
        "sides": [
          {
            "text": "address PROVEN; ident CONFLICT; service manual l.5808-5819 (address, logical device 2202); RetroCore header l.66-76; nd100x create l.1008-1100; SINTRAN ITE11 \"8SCS1; 140440;SCSI1 % SCSI HOST ADAPTER 1 (s3vs-4.symb l.76818); SINTRAN USIOX/144300;144677 % SCSI DEVICE NUMBERS (PH-P2-RESTART.NPL l.1196, s3vs-4 l.19217); HDEV 144300 (s3vs-4 l.3765)",
            "source": "service manual l.5808-5819 (address, logical device 2202); RetroCore header l.66-76; nd100x create l.1008-1100; SINTRAN ITE11 \"8SCS1; 140440;SCSI1 % SCSI HOST ADAPTER 1 (s3vs-4.symb l.76818); SINTRAN USIOX/144300;144677 % SCSI DEVICE NUMBERS (PH-P2-RESTART.NPL l.1196, s3vs-4 l.19217); HDEV 144300 (s3vs-4 l.3765)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "register 0 RLMAR",
        "sides": [
          {
            "text": "MATCHES-SINTRAN (bit split CONFLICT); RetroCore: l.422; nd100x .h: l.76; SINTRAN IP-P2-SCSI-DRIV.NPL: l.25 \"BITS 14-0\"; l.679 \"FORCE LAST BYTE TO MEMORY\"; l.685",
            "source": "RetroCore: l.422; nd100x .h: l.76; SINTRAN IP-P2-SCSI-DRIV.NPL: l.25 \"BITS 14-0\"; l.679 \"FORCE LAST BYTE TO MEMORY\"; l.685",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "register 6 RHMAR",
        "sides": [
          {
            "text": "MATCHES-SINTRAN (bit split CONFLICT); RetroCore: l.454; nd100x .h: l.82; SINTRAN IP-P2-SCSI-DRIV.NPL: l.35 \"BITS 23-15\"; l.687",
            "source": "RetroCore: l.454; nd100x .h: l.82; SINTRAN IP-P2-SCSI-DRIV.NPL: l.35 \"BITS 23-15\"; l.687",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "io-devices.json: SCSI status RSTAU (+4) bits 2, 4, 5",
        "sides": [
          {
            "text": "bit 2 active / controller busy, bit 4 OR of errors, bit 5 reset on SCSI bus",
            "source": "our status bits (SINTRAN IP-P2-SCSI-DRIV.NPL, RetroCore, nd100x)",
            "confidence": "inferred"
          },
          {
            "text": "bit 2 interrupt set for ND-100, bit 4 reset active, bit 5 halt",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          },
          {
            "text": "These names are word for word the Ethernet II status register (bit 0 interrupt enabled, 2 interrupt set for ND-100 on level 12, 4 reset active, 5 halt)",
            "source": "ND-12.055.1 Ethernet II Controller, pages 44-45 (NDInsight Reference-Manuals/Devices) page 45",
            "confidence": "proven"
          }
        ]
      },
      {
        "what": "io-devices.json: SCSI control WCONT (+5) bits 1-8",
        "sides": [
          {
            "text": "bit 0 enable interrupt, 2 activate, 3 test mode, 4 clear device, 5 ND-100 DMA enable, 6 write ND-100 memory, 8-9 must be zero, 10 reset SCSI bus",
            "source": "our control bits (SINTRAN IP-P2-SCSI-DRIV.NPL)",
            "confidence": "inferred"
          },
          {
            "text": "bit 1 active, 2 test mode, 4 reset on SCSI bus, 5 data request from NCR5386, 6 interrupt from NCR5386, 7 DMA enable, 8 write ND memory",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      }
    ],
    "documents": [
      "nd100-definitions specs/io-devices.json (owner's device list, read only, no source given for any fact): compared 2026-11-30, see docs/IO-DEVICES-COMPARE.md."
    ],
    "note": "Some research sections cover several cards; their rows are copied into each card's file. Read the row's own note to see which card it is for."
  }
}
