{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 7,
    "modified": "2026-12-23T17:14:44Z"
  },
  "sheet": {
    "id": "3018",
    "title": "N-100 SMD CONTROL",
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
    "number": "3018",
    "partNumber": "322618",
    "title": "N-100 SMD Control",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "The SMD disc controller is split over two cards, control and data. The controller is handling all control and setup functions.",
    "printVersion": "P",
    "ecoVersion": "R",
    "printVersions": [
      {
        "print": "C",
        "eco": "R"
      },
      {
        "print": "J",
        "eco": "R"
      },
      {
        "print": "P",
        "eco": "R"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 367,
        "heightMm": 280
      },
      "layers": 4
    },
    "leds": [
      {
        "id": "WG",
        "color": "yellow",
        "text": "WG (yellow) - Write gate"
      },
      {
        "id": "RG",
        "color": "yellow",
        "text": "RG (yellow) - Read gate"
      },
      {
        "id": "WF",
        "color": "yellow",
        "text": "WF (yellow) - Write format"
      },
      {
        "id": "RP",
        "color": "yellow",
        "text": "RP (yellow) - Read parity"
      },
      {
        "id": "COMP",
        "color": "yellow",
        "text": "COMP (yellow) - Compare"
      },
      {
        "id": "ECC",
        "color": "yellow",
        "text": "ECC (yellow) - Error correction"
      }
    ],
    "connectors": [
      {
        "id": "A",
        "text": "(A) Control lines"
      },
      {
        "id": "B",
        "text": "(B) Data lines"
      },
      {
        "id": "C",
        "text": "(C) Standard ND-100 system bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "3018-n-100-smd-control-files/sources/5A54-binder-p80.png",
      "title": "Sheet 5A54 SMD control - unit drivers and receivers (B-cables), print C"
    },
    {
      "file": "3018-n-100-smd-control-files/sources/5A55-binder-p81.png",
      "title": "Sheet 5A55 SMD control - unit control"
    },
    {
      "file": "3018-n-100-smd-control-files/sources/5A56-binder-p82.png",
      "title": "Sheet 5A56 SMD control - timing"
    },
    {
      "file": "3018-n-100-smd-control-files/sources/5A57-binder-p83.png",
      "title": "Sheet 5A57 SMD control - ECC polynomials"
    },
    {
      "file": "3018-n-100-smd-control-files/sources/5A58-binder-p84.png",
      "title": "Sheet 5A58 SMD control - N-100 bus"
    }
  ],
  "photos": [
    {
      "file": "3018-n-100-smd-control-files/photos/322618-component-side-J.jpg",
      "side": "component",
      "version": "J",
      "caption": "Component side, PCB version J",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read",
        "quote": "picture nd-322618-J1.jpg on the board's page"
      }
    },
    {
      "file": "3018-n-100-smd-control-files/photos/322618-solder-side-J.jpg",
      "side": "solder",
      "version": "J",
      "caption": "Solder side, PCB version J",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read",
        "quote": "picture nd-322618-J2.jpg on the board's page"
      }
    },
    {
      "file": "3018-n-100-smd-control-files/photos/322618-component-side-P.jpg",
      "side": "component",
      "version": "P",
      "caption": "Component side, PCB version P",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read",
        "quote": "picture nd-322618-P1.jpg on the board's page"
      }
    },
    {
      "file": "3018-n-100-smd-control-files/photos/322618-solder-side-P.jpg",
      "side": "solder",
      "version": "P",
      "caption": "Solder side, PCB version P",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "confidence": "read",
        "quote": "picture nd-322618-P2.jpg on the board's page"
      }
    }
  ],
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322618-C1.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322618-C2.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322618-J1.jpg",
        "side": "component",
        "version": "J",
        "caption": "Component side, PCB version J"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322618-J2.jpg",
        "side": "solder",
        "version": "J",
        "caption": "Solder side, PCB version J"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322618-P1.jpg",
        "side": "component",
        "version": "P",
        "caption": "Component side, PCB version P"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322618-P2.jpg",
        "side": "solder",
        "version": "P",
        "caption": "Solder side, PCB version P"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322618.html",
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
    "summary": "SMD / ECC disk controllers (one emulator class, three card families)",
    "role": "device",
    "addresses": [
      {
        "range": "1540-1547",
        "setting": "Disk System I",
        "ident": "17",
        "levels": "11",
        "dma": "yes (1092 buffered DMA)",
        "source": "ND-11.013.01A App. N.1, sec 7 (\"wired to interrupt level 11\"), sec 9.10, App. D",
        "confidence": "proven",
        "status": "PROVEN (address, level); ident 17 MATCHES-SINTRAN (BDISTABLE s3vs-4.symb:17232)",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "range": "1550-1557 (\"add 10 octal\")",
        "setting": "Disk System II",
        "ident": "20",
        "levels": "11",
        "dma": "yes",
        "source": "ND-11.013.01A App. N.1, App. D",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "range": "540-547 / 550-557",
        "setting": "emulator #3 / #4",
        "ident": "2 / 6",
        "levels": "11",
        "source": "see SMD addressing table below",
        "confidence": "inferred",
        "status": "ident MATCHES-SINTRAN, address EMULATOR-ONLY",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "range": "1540-1547 \"Big Disk System 1\"",
        "setting": "8",
        "ident": "17",
        "levels": "11",
        "dma": "yes",
        "source": "ND-06.015.02 D.11.2; level from SINTRAN ITB11+16/BIGDI (s3vs-4.symb:76801)",
        "confidence": "proven",
        "status": "PROVEN (address, ident); level MATCHES-SINTRAN",
        "note": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\")"
      },
      {
        "range": "1550-1557 \"Big Disk System 2\"",
        "setting": "9",
        "ident": "20",
        "levels": "11",
        "dma": "yes",
        "source": "ND-06.015.02 D.11.2",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\")"
      },
      {
        "range": "\"unused\"",
        "setting": "0-7, 10-15",
        "source": "ND-06.015.02 D.11.2",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\")"
      },
      {
        "range": "1540-1547",
        "setting": "0",
        "ident": "17 / 17",
        "levels": "11",
        "dma": "yes",
        "source": "SMD.cs:914-921; device_smd.c:2467-2470, 2494; ND-11.020.01 sec 2 (\"Standard device no. 1540,1550; ident 17,20; level 11\") and sec 6.4.1; SINTRAN HDEV 1540 (s3vs-4.symb:3141-3152), BDISTABLE ident 17 (s3vs-4.symb:17232)",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01"
      },
      {
        "range": "1550-1557",
        "setting": "1",
        "ident": "20 / 20",
        "levels": "11",
        "dma": "yes",
        "source": "SMD.cs:923-930; device_smd.c:2472-2475; ND-11.020.01 sec 6.4.1 (prints \"1550-1547\" - OCR); SINTRAN HDEV 1550 (s3vs-4.symb:3184-3195)",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01"
      },
      {
        "range": "540-547",
        "setting": "2",
        "ident": "2 / 23",
        "levels": "11",
        "dma": "yes",
        "source": "SMD.cs:932-939; device_smd.c:2477-2480; SINTRAN BDISTABLE \"BIGD3, 565, 2\" (s3vs-4.symb:17233)",
        "confidence": "inferred",
        "status": "ident 2: MATCHES-SINTRAN (RetroCore); nd100x 023: CONFLICT with SINTRAN and RetroCore (the nd100x comment even says \"Octal 02\"). Address 540: EMULATOR-ONLY (SINTRAN's BIGD3 hardware device number not found in s3vs-4.symb - only BIGDI and BIGD2 have an MBSMD line); no thumbwheel setting for it on 3044/3019",
        "note": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01"
      },
      {
        "range": "550-557",
        "setting": "3",
        "ident": "6 / 6",
        "levels": "11",
        "dma": "yes",
        "source": "SMD.cs:940-947; device_smd.c:2482-2485; SINTRAN \"BIGD4, 566, 6\" (s3vs-4.symb:17233)",
        "confidence": "inferred",
        "status": "ident 6 MATCHES-SINTRAN; address EMULATOR-ONLY",
        "note": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01"
      }
    ],
    "registers": [
      {
        "offset": "0",
        "iox": "1540",
        "access": "read",
        "source": "CWR15=0: Read core address; CWR15=1: Read core address; Manual note: one 16-bit register; bits 16-17 on 1155",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "1",
        "iox": "1541",
        "access": "write",
        "source": "CWR15=0: Load core address; CWR15=1: Load core address; Manual note: NOT \"count memory address\" as on 3043/3044",
        "confidence": "proven",
        "status": "PROVEN; emulators do the 15 MHz \"count\" function for this type too (CONFLICT)",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "2",
        "iox": "1542",
        "access": "read",
        "source": "CWR15=0: Read seek condition; CWR15=1: Read ECC count",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "3",
        "iox": "1543",
        "access": "write",
        "source": "CWR15=0: Load block address I; CWR15=1: Load block address II",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "4",
        "iox": "1544",
        "access": "read",
        "source": "CWR15=0: Read status; CWR15=1: Read ECC pattern",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "5",
        "iox": "1545",
        "access": "write",
        "source": "CWR15=0: Load control word; CWR15=1: Load control word",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "6",
        "iox": "1546",
        "access": "read",
        "source": "CWR15=0: Read block address I; CWR15=1: Read block address II; Manual note: \"implemented for maintenance purposes only. By first loading a control word with bit 3 (Test Mode) this instruction will return the previously loaded block address\"",
        "confidence": "proven",
        "status": "PROVEN; emulators return it in any mode (difference)",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "7",
        "iox": "1547",
        "access": "write",
        "source": "CWR15=0: Load word count; CWR15=1: Load ECC control; Manual note: \"Each transfer is limited to one track (18 sectors)\"",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A"
      },
      {
        "offset": "0",
        "iox": "1540",
        "access": "read",
        "meaning": "3043/3044: two reads, bits 0-15 then 16-23 (upper byte undefined); ECC: one 16-bit read",
        "source": "CWR15: 0; Register: Read memory address; RetroCore: SMD.cs:1059-1078; nd100x: device_smd.c:537-549; SINTRAN: RCA read twice in BRSR6, second masked 0377 as bank (s3vs-4.symb:26716-26737); Manual: ND-11.020.01 2.1; ND-11.013.01A N.1",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "0",
        "iox": "1540",
        "access": "read",
        "meaning": "24 bits, two reads, same flip-flop",
        "source": "CWR15: 1; Register: Read word count; RetroCore: SMD.cs:1029-1057; nd100x: device_smd.c:512-529; SINTRAN: not used; Manual: ND-11.020.01 2.1",
        "confidence": "proven",
        "status": "PROVEN (15 MHz); ECC manual has \"read core address\" here instead - emulators give word count for ECC type too (CONFLICT, ECC only)",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "1",
        "iox": "1541",
        "access": "write",
        "meaning": "15 MHz: two writes, first = bits 16-23, second = bits 0-15",
        "source": "CWR15: 0; Register: Load memory address; RetroCore: SMD.cs:1300-1346; nd100x: device_smd.c:766-797; SINTRAN: LCA written CMAD1 (bank) then CMAD2 (BLCA1/BLCA3, s3vs-4.symb:26431-26434); Manual: ND-11.020.01 2.2",
        "confidence": "proven",
        "status": "PROVEN + MATCHES-SINTRAN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "1",
        "iox": "1541",
        "access": "write",
        "meaning": "maintenance: after control word 102010 each write adds 1 to address, subtracts 1 from word count",
        "source": "CWR15: 1; Register: Count memory address and word count; RetroCore: SMD.cs:1282-1299 (only if test mode AND marginal bit); nd100x: device_smd.c:752-765 (same); SINTRAN: not used; Manual: ND-11.020.01 2.2",
        "confidence": "proven",
        "status": "PROVEN (15 MHz only; ECC manual: still \"load core address\")",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "2",
        "iox": "1542",
        "access": "read",
        "meaning": "see bit table",
        "source": "CWR15: 0; Register: Read seek condition; RetroCore: SMD.cs:1086-1145; nd100x: device_smd.c:557-632; SINTRAN: BRSC5/BRSC6/BRSC1, WSEEK (IP-P2-DISK-START.NPL:469); Manual: ND-11.020.01 2.3; ND-11.013.01A N.4",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "2",
        "iox": "1542",
        "access": "read",
        "meaning": "bit displacement + 2 to last error bit",
        "source": "CWR15: 1; Register: Read ECC count; RetroCore: SMD.cs:1081-1085 (eccCount, never computed: M8 does nothing); nd100x: device_smd.c:553-556; SINTRAN: BRSC3/BRSC4: count must be 2..8249; 8249 (20071 octal) = not correctable; > 8203 = data already OK (s3vs-4.symb:26236-26238, 26272-26281); Manual: ND-11.020.01 2.3",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "3",
        "iox": "1543",
        "access": "write",
        "meaning": "bits 0-7 sector, 8-15 surface",
        "source": "CWR15: 0; Register: Load block address I; RetroCore: SMD.cs:1348-1374; nd100x: device_smd.c:799-815; SINTRAN: BLBA1 (s3vs-4.symb:26419); Manual: ND-11.020.01 2.4",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "3",
        "iox": "1543",
        "access": "write",
        "meaning": "cylinder bits 0-15",
        "source": "CWR15: 1; Register: Load block address II; RetroCore: same; nd100x: same; SINTRAN: BLBA3; for functions 043/044 (read/write format table) SINTRAN sets bit 15 of the cylinder word (s3vs-4.symb:26422-26430); Manual: ND-11.020.01 2.4",
        "confidence": "proven",
        "status": "PROVEN; bit 15 use: MATCHES-SINTRAN only, no manual meaning found, emulators take the cylinder as all 16 bits",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "4",
        "iox": "1544",
        "access": "read",
        "meaning": "see bit table; resets the memory-address / word-count flip-flop",
        "source": "CWR15: 0; Register: Read status; RetroCore: SMD.cs:1194-1222 (ReadStatusRegister SMD.cs:670-696); nd100x: device_smd.c:682-707; SINTRAN: BRSR1/2/3/8 (s3vs-4.symb:26039-26051, 26414); \"CLEAR UPPER/LOWER CORE ADDR. FLIP-FLOP\" (s3vs-4.symb:26417); Manual: ND-11.020.01 2.5, 2.1; ND-11.013.01A N.5",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "4",
        "iox": "1544",
        "access": "read",
        "meaning": "bits 0-10 pattern, 11-15 fixed signature",
        "source": "CWR15: 1; Register: Read ECC pattern; RetroCore: SMD.cs:1148-1193; nd100x: device_smd.c:636-681; SINTRAN: BRSR4 (11-bit pattern, s3vs-4.symb:26257-26266); BRSR5 interface test (s3vs-4.symb:26486-26494); Manual: ND-11.020.01 2.5; ND-11.013.01A N.7",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "5",
        "iox": "1545",
        "access": "write",
        "meaning": "see bit table; bit 15 selects the bank for all other offsets",
        "source": "CWR15: any; Register: Load control word; RetroCore: SMD.cs:1375-1587; nd100x: device_smd.c:817-982; SINTRAN: BLCO1, BLCOF, BLCOG, BLCOH, BLCO8; BSEEK, WSEEK; Manual: ND-11.020.01 2.6; ND-11.013.01A N.3",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "6",
        "iox": "1546",
        "access": "read",
        "meaning": "last transferred sector address",
        "source": "CWR15: 0; Register: Read block address I; RetroCore: SMD.cs:1228-1244; nd100x: device_smd.c:710-719; SINTRAN: not used; Manual: ND-11.020.01 2.7",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "6",
        "iox": "1546",
        "access": "read",
        "meaning": "cylinder",
        "source": "CWR15: 1; Register: Read block address II; RetroCore: same; nd100x: same; SINTRAN: not used; Manual: ND-11.020.01 2.7",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "7",
        "iox": "1547",
        "access": "write",
        "meaning": "15 MHz: 24 bits, two writes (upper 8 first)",
        "source": "CWR15: 0; Register: Load word count; RetroCore: SMD.cs:1676-1716; nd100x: device_smd.c:1066-1088; SINTRAN: LWC written SVLWK (upper) then SVLWC (BLWC2/BLWC1, s3vs-4.symb:26435-26438); Manual: ND-11.020.01 2.8",
        "confidence": "proven",
        "status": "PROVEN + MATCHES-SINTRAN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      },
      {
        "offset": "7",
        "iox": "1547",
        "access": "write",
        "meaning": "one write; see bit table",
        "source": "CWR15: 1; Register: Load ECC control; RetroCore: SMD.cs:1599-1675; nd100x: device_smd.c:1021-1064; SINTRAN: RESEC writes 1 + layout word 5 (\"FORMAT (0 OR 020)\") with CWR15=1 (s3vs-4.symb:26706-26713); Manual: ND-11.020.01 2.8",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit)"
      }
    ],
    "bits": [
      {
        "register": "Control word",
        "bit": "2",
        "access": "write",
        "source": "ECC manual: activate (row missing in the N.3.1 table - OCR - but N.3.4 says \"given together with bit 2 (activate device)\"); Emulator ECC type: activate",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Control word",
        "bit": "5, 6",
        "access": "write",
        "source": "ECC manual: address bits 16, 17; Emulator ECC type: address bits 16-17 (SMD.cs:1435-1438; device_smd.c:885-888)",
        "confidence": "proven",
        "status": "PROVEN, both emulators match"
      },
      {
        "register": "Control word",
        "bit": "7-9",
        "access": "write",
        "source": "ECC manual: unit select, \"unit number (0-7) has to be set up in bits 7-9\" (N.3.2); \"maximum 4 units\"; Emulator ECC type: 3 bits, units 4-7 select no drive",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Control word",
        "bit": "10",
        "access": "write",
        "source": "ECC manual: marginal recovery (N.3.3; the N.3.1 table prints \"11-14 Marginal recovery\" - OCR); Emulator ECC type: bit 10",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Control word",
        "bit": "11-14",
        "access": "write",
        "source": "ECC manual: M0-M8 (no M9 on this controller); Emulator ECC type: M0-M9 decoded",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Seek condition",
        "bit": "0-7",
        "access": "write",
        "source": "ECC manual: seek complete units 0-7; Emulator ECC type: RetroCore returns bits 0-3 only (SMD.cs:1127); nd100x 8 bits (device_smd.h:212)",
        "confidence": "proven",
        "status": "PROVEN; RetroCore differs"
      },
      {
        "register": "Seek condition",
        "bit": "8-10",
        "access": "write",
        "source": "ECC manual: unit select; Emulator ECC type: 3 bits both",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Seek condition",
        "bit": "12",
        "access": "write",
        "source": "ECC manual: \"Not defined\"; Emulator ECC type: 0 for this type",
        "confidence": "proven",
        "status": "PROVEN (15 MHz manual: \"always 0 on the NORD-10 controller\")"
      },
      {
        "register": "Status",
        "bit": "5",
        "access": "write",
        "source": "ECC manual: \"Illegal load, i.e. load while status bit 2 is true or load of block address while the unit is not on cylinder\"; Emulator ECC type: RetroCore: active only; nd100x: active, or not on cylinder for memory address, block address and word count (device_smd.c:2115-2129)",
        "confidence": "proven",
        "status": "PROVEN; RetroCore misses the not-on-cylinder half, nd100x applies it to more registers than the manual names"
      },
      {
        "register": "Status",
        "bit": "12",
        "access": "write",
        "source": "ECC manual: abnormal completion: loss of ready, address mismatch when not formatting, fault, illegal load while busy, timeout (sec 7.2.3); Emulator ECC type: RetroCore never sets it (SMD.cs:500 \"Not implemented\"); nd100x sets it on every error (device_smd.c:2284)",
        "confidence": "proven",
        "status": "PROVEN; both emulators differ from the manual's list"
      },
      {
        "register": "Status",
        "bit": "15",
        "access": "write",
        "source": "ECC manual: \"Register multiplex bit (from CWR bit 15)\"; Emulator ECC type: CWR15 (SMD.cs:693; device_smd.c:844-845)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "ECC pattern",
        "bit": "11-14",
        "access": "write",
        "source": "ECC manual: \"Set to logical one\"; Emulator ECC type: 11-14 = 1 (SMD.cs:1175-1183; device_smd.c:658-667)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "ECC pattern",
        "bit": "15",
        "access": "write",
        "source": "ECC manual: CWR bit 15; Emulator ECC type: 1",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "ECC control",
        "bit": "0-2",
        "access": "write",
        "source": "ECC manual: reset ECC, force parity error, long; no format bits; Emulator ECC type: bits 0-6 accepted",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "0",
        "name": "Enable interrupt on device not active",
        "meaning": "interrupt at end of operation",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.6; ND-11.013.01A N.3.1; SMD.cs:1412-1418; device_smd.c:877-882; SINTRAN \"AAA 5 % ACTIVATE & ENABLE INTERRUPT\" (s3vs-4.symb:26632)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "1",
        "name": "Enable interrupt on errors",
        "access": "write",
        "source": "Sources: same; SMD.cs:1420-1423; device_smd.c:879",
        "confidence": "proven",
        "status": "PROVEN (SINTRAN never sets it)"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "2",
        "name": "Activate device operation",
        "meaning": "starts the op in bits 11-14",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.6; SMD.cs:1425-1428, 1552-1574; device_smd.c:869, 933-966; SINTRAN 020004 = M4 + bit 2 (IP-P2-DISK-START.NPL:446)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "3",
        "name": "Test mode",
        "meaning": "data from internal generator",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.6, 4.4; SMD.cs:1430; SINTRAN BSET ONE 30 commented out (s3vs-4.symb:26043)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "4",
        "name": "Device clear",
        "meaning": "clears active and error bits; resets flip-flop and ECC",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.6, 2.8; ND-11.013.01A N.3.1 and 7.2.2 (\"programmed master clear\"); SMD.cs:1462-1504; device_smd.c:893-923",
        "confidence": "proven",
        "status": "PROVEN; both emulators also zero core address, block address and word count (not stated in either manual - EMULATOR-ONLY)"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "5-6",
        "name": "Address bits 16-17 (ECC); \"Not used\" (15 MHz)",
        "access": "write",
        "source": "Sources: ND-11.013.01A N.3.1 vs ND-11.020.01 2.6; SMD.cs:1435-1438; device_smd.c:885-888; SINTRAN always puts CMAD1 bits 0-1 here (s3vs-4.symb:26605-26608)",
        "confidence": "proven",
        "status": "PROVEN per card"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "7-9",
        "name": "Unit select",
        "meaning": "ECC: bits 7-9 (0-7, max 4 units); 15 MHz: bits 7-8 (0-3), bit 9 \"Not used\"",
        "access": "write",
        "source": "Sources: ND-11.013.01A 2.1.1, N.3.2; ND-11.020.01 2.6; SMD.cs:1440 (3 bits); device_smd.c:890, 2243-2264 (3 bits, units 4-7 select no drive); SINTRAN mask 0700 shifted left 1 = bits 7-9 (s3vs-4.symb:26026-26028, 26609-26611)",
        "confidence": "unknown",
        "status": "CONFLICT between the two manuals on bit 9; emulators and SINTRAN use 3 bits"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "10",
        "name": "Marginal recovery cycle",
        "meaning": "9-step servo offset / strobe cycle on M0, M2, M3",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.6; SMD.cs:1456 (stored, no effect); SINTRAN BSET ONE 120 (s3vs-4.symb:26332)",
        "confidence": "proven",
        "status": "PROVEN; emulators store it only"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "11-14",
        "name": "Device operation M0-M9",
        "meaning": "M0 read, M1 write, M2 read parity, M3 compare, M4 initiate seek, M5 write format, M6 seek complete search, M7 return to zero, M8 run ECC, M9 select/release (15 MHz only)",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.6; SMD.cs:1457, 1873-2183; device_smd.c:1422-1946; SINTRAN 030005 = M6 + int + active (IP-P2-DISK-START.NPL:466), 40005 = M8 (s3vs-4.symb:26244)",
        "confidence": "proven",
        "status": "PROVEN. RetroCore M8 does nothing and never ends the operation (SMD.cs:2181-2182), M9 not in the switch; nd100x ends both at once (device_smd.c:1920-1942)"
      },
      {
        "register": "Bit table - Control word (offset 5, write)",
        "bit": "15",
        "name": "Register multiplex bit",
        "meaning": "selects bank",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.6; SMD.cs:1506; device_smd.c:844-845; SINTRAN BSET ONE 170 / BONE 17",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "0",
        "name": "Controller not active, interrupt enabled",
        "meaning": "copy of control word bit 0; cleared at IDENT",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SMD.cs:474, 999-1007; device_smd.c:1115-1134",
        "confidence": "proven",
        "status": "PROVEN (clear at IDENT: EMULATOR-ONLY)"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "1",
        "name": "Error interrupt enabled",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SMD.cs:475",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "2",
        "name": "Controller active",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SINTRAN BSKP ZRO 20 \"CONTROLLER ACTIV?\" (s3vs-4.symb:26041), \"NOT ACTIVE AFTER ACTIVATE\" (s3vs-4.symb:26443-26444, 26764)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "3",
        "name": "Controller finished with a device operation",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; WSEEK \"IF A NBIT 3 GO L1 % NOT FINISHED\" (IP-P2-DISK-START.NPL:461)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "4",
        "name": "Inclusive OR of errors (bits 5-13)",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; ND-11.013.01A N.5 and 7.1 (\"5, 6, 7, 8, 9, 10, 11, 12 and 13\"); WSEEK \"IF A BIT 4 GO CTRLR % ERROR\" (IP-P2-DISK-START.NPL:460)",
        "confidence": "proven",
        "status": "PROVEN. CONFLICT with both emulators: RetroCore ORs 5-11 only (ErrorMask SMD.cs:507); nd100x ORs 5,6,7,8,9,10 plus seek-condition bit 11 and leaves out 11-13 (device_smd.c:688-693). OCR doubt: ND-11.020.01 also prints \"Bit 13: Inclusive OR of bits 5, 6, 7, 8 and 13\" under the table"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "5",
        "name": "Illegal load",
        "meaning": "15 MHz: load of any register while bit 2 true; ECC: also load of block address while not on cylinder",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; ND-11.013.01A N.5; SMD.cs:1302-1310, 1349-1355, 1402-1407, 1593-1597; device_smd.c:2115-2129",
        "confidence": "proven",
        "status": "PROVEN; emulators differ (see group A)"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "6",
        "name": "Timeout",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SMD.cs:2575-2577 (M6 with no seek, 500 ms)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "7",
        "name": "Hardware error",
        "meaning": "disk fault, missing read clocks, missing servo clocks, ECC parity error",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SMD.cs:1557, 1651, 1758",
        "confidence": "proven",
        "status": "PROVEN (setting it for a GO to a unit with no pack: EMULATOR-ONLY, from DISC-TEMA)"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "8",
        "name": "Address mismatch",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SMD.cs:1795, 1855",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "9",
        "name": "Data error",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SINTRAN \"BSKP ONE 110 DA % SKIP IF DATA ERROR\" (s3vs-4.symb:26217)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "10",
        "name": "Compare error",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "11",
        "name": "DMA channel error",
        "meaning": "FIFO over/underrun or ND-100 bus error",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SINTRAN \"BSKP ONE 0130 ... NOT DMA-ERROR\" (s3vs-4.symb:26111-26112); RetroCore SMD.cs:499, 2119; nd100x never sets it (notUsed11, device_smd.h:120)",
        "confidence": "proven",
        "status": "PROVEN; nd100x differs"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "12",
        "name": "Abnormal completion",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; ND-11.013.01A 7.2.3",
        "confidence": "proven",
        "status": "PROVEN; RetroCore never sets; nd100x on every error (device_smd.c:2284)"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "13",
        "name": "Disk unit not ready",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SMD.cs:684-690; device_smd.c:695-706",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "14",
        "name": "On cylinder",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; SINTRAN \"BSKP ONE 160 DA % ON CYLINDER?\" (s3vs-4.symb:26052), BRSR8 wait loop (s3vs-4.symb:26414-26418)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Status register (offset 4, read, CWR15 = 0)",
        "bit": "15",
        "name": "Read-back of control word bit 15",
        "meaning": "15 MHz: \"Always 0\" (because CWR15=1 shows the ECC pattern instead); ECC: register multiplex bit",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.5; ND-11.013.01A N.5; WSEEK \"IF A BIT 17 THEN % MUST RESET CWR\" (IP-P2-DISK-START.NPL:458)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - ECC pattern register (offset 4, read, CWR15 = 1)",
        "bit": "0-10",
        "access": "read",
        "source": "3043/3044: error pattern, right-justified; NORD-10 ECC: same; 3018/3019 (SINTRAN only): same; RetroCore / nd100x: always 0 (no M8) SMD.cs:1171; device_smd.c:654",
        "confidence": "proven",
        "status": "PROVEN; emulators never fill it"
      },
      {
        "register": "Bit table - ECC pattern register (offset 4, read, CWR15 = 1)",
        "bit": "11-13",
        "access": "read",
        "source": "3043/3044: always 1; NORD-10 ECC: 1; 3018/3019 (SINTRAN only): 1; RetroCore / nd100x: 1",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - ECC pattern register (offset 4, read, CWR15 = 1)",
        "bit": "14",
        "access": "read",
        "source": "3043/3044: always 0; NORD-10 ECC: 1; 3018/3019 (SINTRAN only): 1 (SINTRAN \"10 KHZ INTERFACE\" = 174000); RetroCore / nd100x: 1 for ECC/BIG, 0 for 10 and 15 MHz",
        "confidence": "proven",
        "status": "PROVEN for 3043/3044 and ECC; CONFLICT for the 10 MHz type"
      },
      {
        "register": "Bit table - ECC pattern register (offset 4, read, CWR15 = 1)",
        "bit": "15",
        "access": "read",
        "source": "3043/3044: 1 (CWR15); NORD-10 ECC: CWR15; 3018/3019 (SINTRAN only): 1; RetroCore / nd100x: 1",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Seek condition (offset 2, read, CWR15 = 0)",
        "bit": "0-3 (15 MHz) / 0-7 (ECC)",
        "meaning": "seek complete per unit, set only after an initiate seek for that unit, lasts until a transfer",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.3; ND-11.013.01A N.4; WSEEK tests bits 0-3 (IP-P2-DISK-START.NPL:472-479); SMD.cs:1127 (bits 0-3); device_smd.c:2019 (8-bit field)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Seek condition (offset 2, read, CWR15 = 0)",
        "bit": "8-9 (15 MHz) / 8-10 (ECC)",
        "meaning": "unit selected by last control word",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.3; ND-11.013.01A N.4; SMD.cs:1129 and device_smd.c:612 (3 bits)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Seek condition (offset 2, read, CWR15 = 0)",
        "bit": "11",
        "meaning": "seek error, cleared only by M7 (or master clear)",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.3",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - Seek condition (offset 2, read, CWR15 = 0)",
        "bit": "12",
        "meaning": "15 MHz: always 1; NORD-10: 0 / \"not defined\"",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.3; ND-11.013.01A N.4; SINTRAN BRSC1 \"BSKP ONE 0140 ... N10 INTERFACE, OR OK\" (s3vs-4.symb:26732-26734); SMD.cs:1132-1136; device_smd.c:597-625",
        "confidence": "proven",
        "status": "PROVEN + MATCHES-SINTRAN"
      },
      {
        "register": "Bit table - Seek condition (offset 2, read, CWR15 = 0)",
        "bit": "13",
        "meaning": "ECC correctable (after M8)",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.3; SINTRAN \"BSKP ZRO 150 DT ... CORRECTABLE\" (s3vs-4.symb:26230-26231)",
        "confidence": "proven",
        "status": "PROVEN; never set by emulators"
      },
      {
        "register": "Bit table - Seek condition (offset 2, read, CWR15 = 0)",
        "bit": "14",
        "meaning": "ECC parity error (also sets status bit 7)",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.3",
        "confidence": "proven",
        "status": "PROVEN; never set by emulators (force-parity sets status 7 only, SMD.cs:1645-1652)"
      },
      {
        "register": "Bit table - Seek condition (offset 2, read, CWR15 = 0)",
        "bit": "15",
        "meaning": "error was in the address field",
        "access": "read",
        "source": "Sources: ND-11.020.01 2.3; SINTRAN \"BSKP ZRO 170 DA % SKIP IF NOT ADDRESS FIELD\" (s3vs-4.symb:26224)",
        "confidence": "proven",
        "status": "PROVEN; never set"
      },
      {
        "register": "Bit table - ECC control (offset 7, write, CWR15 = 1)",
        "bit": "0",
        "name": "Reset ECC",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.8; ND-11.013.01A N.8; SINTRAN RESEC \"SAA 1\" (s3vs-4.symb:26710); SMD.cs:1641",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - ECC control (offset 7, write, CWR15 = 1)",
        "bit": "1",
        "name": "Force parity error (maintenance)",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.8; SMD.cs:1645-1652 sets status 7",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - ECC control (offset 7, write, CWR15 = 1)",
        "bit": "2",
        "name": "Long (64 extra bits per sector)",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.8; SMD.cs:1655-1666, 1862",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Bit table - ECC control (offset 7, write, CWR15 = 1)",
        "bit": "3-4",
        "name": "Format A, B: 00 old 1 KB first address checked; 10 old 1 KB all checked; 01 new 1 KB all checked; 11 new 0.5 KB",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.8; SINTRAN layout word 5 \"FORMAT (0 OR 020)\" (s3vs-4.symb:25929) i.e. bit 4",
        "confidence": "proven",
        "status": "PROVEN (15 MHz only); emulators store, do not act on them"
      },
      {
        "register": "Bit table - ECC control (offset 7, write, CWR15 = 1)",
        "bit": "5",
        "name": "Format C (address and data during format)",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.8",
        "confidence": "proven",
        "status": "PROVEN; not emulated"
      },
      {
        "register": "Bit table - ECC control (offset 7, write, CWR15 = 1)",
        "bit": "6",
        "name": "Format D (read maker's defect list)",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.8",
        "confidence": "proven",
        "status": "PROVEN; not emulated"
      },
      {
        "register": "Bit table - ECC control (offset 7, write, CWR15 = 1)",
        "bit": "7-15",
        "name": "not used",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.8",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "I",
        "bit": "0-7",
        "meaning": "sector (10 MHz drives 0-21 octal)",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.4; SINTRAN sector mask 037 (s3vs-4.symb:26159)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "I",
        "bit": "8-15",
        "meaning": "surface",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.4; SINTRAN head mask 17400 (s3vs-4.symb:26165)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "II",
        "bit": "0-15",
        "meaning": "cylinder",
        "access": "write",
        "source": "Sources: ND-11.020.01 2.4",
        "confidence": "proven",
        "status": "PROVEN"
      }
    ],
    "facts": [
      {
        "text": "Research summary row: 3018 + 3019 SMD (10 MHz, \"ECC disk controller\"); IOX at the default setting 1540 / 1550; ident 17 / 20; level 11; DMA yes; RetroCore NDBusDiscControllerSMD SMD_10MHZ; nd100x smd",
        "source": "the detailed tables below",
        "confidence": "unknown"
      },
      {
        "text": "How the emulator's controller types map to cards: RetroCore has ONE class, NDBusDiscControllerSMD, with a ControllerType (Emulated.H (kept outside the repository)W\\ND\\CPU\\NDBUS\\NDBusDiscControllerSMD.cs:39-62). nd100x has the same four types in ControllerType (\\\\wsl.localhost\\Ubuntu\\home\\ronny\\repos\\nd100x\\src\\devices\\smd\\device_smd.h:40-45).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "How the emulator's controller types map to cards: Emulator type: BIG_DISC_CONTR; What the type changes (both emulators): Same as ECC below (no flip-flop, ECC pattern bit 14 = 1, seek-condition bit 12 = 0). RetroCore comment \"AT THE MOMENT UN-IMPLEMENTED\" (SMD.cs:41-44, 757). Not reachable from any ND-100 device string. nd100x only via env ND100X_SMD_TYPE=bigdisc (device_smd.c:2396-2399).; Card(s) it should be, and why: NORD-10 \"33/66 MB\" (non-ECC) big disc controller. SINTRAN TYPEC bit 0 \"1: ECC INTERFACE 0: 33/66MB INTERFACE\" (s3vs-4.symb:25864). No card number tied; candidates in pcb.json are NORD-10 1036-1039 \"Disc Transceiver/Control/Sequence/Timing\" (322035-322038) but nothing found that links them.; Status: not verified",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "How the emulator's controller types map to cards: Emulator type: ECC_DISC_CONTR; What the type changes (both emulators): No memory-address/word-count flip-flop: one 16-bit write/read; address bits 16-17 come from control-word bits 5-6 (SMD.cs:762-766, 1435-1438; device_smd.c:2410-2417, 885-888). ECC pattern read gives bit 14 = 1 (SMD.cs:1178-1183; device_smd.c:663-667). Seek condition bit 12 = 0 (SMD.cs:1132-1136; device_smd.c:597-605). RetroCore device string \"ECC\" (ND100Machine.cs:579-582) and CreateController(\"smd\") (ND100Machine.cs:381-382). nd100x only via ND100X_SMD_TYPE=ecc.; Card(s) it should be, and why: NORD-10 ECC disk controller ND 558, manual ND-11.013.01A, a 9-12 slot card set (see Card group A below). This behaviour matches that manual (one core-address register, bits 16/17 in control word, ECC pattern bits 11-14 all 1, seek bit 12 \"not defined\"), and SINTRAN reads seek-condition bit 12 = 0 as \"N10 INTERFACE\" (s3vs-4.symb:26732-26734).; Status: PROVEN (ND-11.013.01A App. N) + MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "proven"
      },
      {
        "text": "How the emulator's controller types map to cards: Emulator type: SMD_10MHZ_CONTR; What the type changes (both emulators): Exactly the same register behaviour as SMD_15MHZ_CONTR: flip-flops on (SMD.cs:768-773), ECC pattern bit 14 = 0, seek bit 12 = 1. RetroCore device strings \"SMD\", \"SMD-10\" AND \"HAWK\" (ND100Machine.cs:567-570, 584-588). nd100x via ND100X_SMD_TYPE=smd10.; Card(s) it should be, and why: Should be the old ND-100 10 MHz controller, cards 3018 SMD Control + 3019 SMD Data (ND-06.015.02 sec D.11 calls 3018/3019 \"the ECC disk controller\"; D.27 says 3043/3044 \"replaces the older disk controller (3018 and 3019)\"). CONFLICT: SINTRAN tells the two ND-100 interfaces apart by the ECC pattern register: bits 11-15 = 134000 means \"15KHZ INTERFACE\", = 174000 (bit 14 also 1) means \"10 KHZ INTERFACE\" (s3vs-4.symb:26486-26494, routine BRSR5). The 15 MHz manual says ECC pattern bit 14 is \"Always 0. To distinguish from the old ND-100 SMD controller\" (ND-11.020.01 sec 2.5). So the old 3018/3019 card answers bit 14 = 1, and SINTRAN also limits it to a 16-bit word count (\"OLD INTERFACE (10 KHZ) ... THE WORD COUNT REGISTER HAS ONLY 16 BITS\", s3vs-4.symb:25527-25532). The emulator's 10 MHz type answers bit 14 = 0 and has a 24-bit word count, so SINTRAN takes it for a 3043/3044.; Status: CONFLICT (emulator vs SINTRAN + ND-11.020.01)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "How the emulator's controller types map to cards: Emulator type: SMD_15MHZ_CONTR; What the type changes (both emulators): Flip-flops on: memory address and word count each loaded/read as a pair through ONE shared flip-flop (SMD.cs:589-615; device_smd.h:250-266). ECC pattern bit 14 = 0, seek bit 12 = 1. RetroCore device string \"SMD-15\" (ND100Machine.cs:590-593). nd100x DEFAULT type (device_smd.c:2387).; Card(s) it should be, and why: 15 MHz SMD Disk Controller ND-632, cards 3043 SMD Control + 3044 SMD Data (ND-11.020.01 Preface and sec 2). Matches that manual on the points SINTRAN checks (ECC pattern bit 14 = 0, seek bit 12 = 1, 24-bit counts).; Status: PROVEN (ND-11.020.01) + MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "proven"
      },
      {
        "text": "How the emulator's controller types map to cards: One thing RetroCore never does: it has no type for the 3018/3019 as SINTRAN sees it (16-bit word count, ECC pattern bit 14 = 1, seek bit 12 = 1). Whether 3018/3019 reads the memory address in two halves is inferred only: SINTRAN reads the core address twice and compares the second read (masked 0377) with the bank number whenever seek-condition bit 12 = 1, i.e. on every ND-100 interface (s3vs-4.symb:26716-26737, routine BRSR6). Not found in any ND manual for 3018/3019 (searched NDInsight for 3018/3019: only ND-06.015.02 D.11, ND500-HW.md, the ND-500 course, release notes).",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: Identity (the controller is a set of NORD-10 cards; numbers from ND-11.013.01A section 9 \"LOGIC BOARDS - SHORT DESCRIPTION\", positions as printed there):",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1013; ND part number: 322012; pcb.json title: Device Registers; ndSystem: 10; photos present/total: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322012.html; role (ND-11.013.01A sec 9): 9.1 Device registers (pos 32): status bits 4-15, block address, op decode",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1134; ND part number: 322069; pcb.json title: ECC Control; ndSystem: 10; photos present/total: 8/8; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322069.html; role (ND-11.013.01A sec 9): 9.2 (pos 31): cylinder register, IOX decode, ECC control bits 14-15, ECC pattern bits 11-14",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1092; ND part number: 322173; pcb.json title: Buffered DMA Register; ndSystem: 10; photos present/total: 6/6; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322173.html; role (ND-11.013.01A sec 9): 9.3 (pos 30): 64-word FIFO, word counter, status bit 11",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1133; ND part number: 322068; pcb.json title: ECC Polynomials; ndSystem: 10; photos present/total: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322068.html; role (ND-11.013.01A sec 9): 9.4 (pos 29)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1135; ND part number: 322070; pcb.json title: SMD Timing; ndSystem: 10; photos present/total: 6/6; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322070.html; role (ND-11.013.01A sec 9): 9.5 (pos 28)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1077; ND part number: 322158; pcb.json title: SMD Control; ndSystem: 10; photos present/total: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322158.html; role (ND-11.013.01A sec 9): 9.6 (pos 27)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1078; ND part number: 322159; pcb.json title: SMD Receiver; ndSystem: 10; photos present/total: 6/6; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322159.html; role (ND-11.013.01A sec 9): 9.7 (pos 26), status bit 12 gate 18D (sec 7.2.3)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1154; ND part number: 322088; pcb.json title: SMD Transmitter; ndSystem: 10; photos present/total: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322088.html; role (ND-11.013.01A sec 9): 9.8 (pos 25), replaces 1079",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1156; ND part number: 322090; pcb.json title: SMD Unit Control; ndSystem: 10; photos present/total: 6/6; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322090.html; role (ND-11.013.01A sec 9): 9.9 (pos 24), one per unit, unit-define switch 9D (sec 2.1)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1155; ND part number: 322089; pcb.json title: Bus Control; ndSystem: 10; photos present/total: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322089.html; role (ND-11.013.01A sec 9): 9.10: device select switches, ident switches, address bits 16-17; replaces 1022",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1022; ND part number: 322021; pcb.json title: Bus Control; ndSystem: 10; photos present/total: 6/6; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322021.html; role (ND-11.013.01A sec 9): older bus control (sec 9.10 note 1)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1079; ND part number: 322160; pcb.json title: SMD Transmitter; ndSystem: 10; photos present/total: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322160.html; role (ND-11.013.01A sec 9): older transmitter (sec 9.8 note 1)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: card number: 1076; ND part number: 322157; pcb.json title: SMD Timing; ndSystem: 10; photos present/total: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322157.html; role (ND-11.013.01A sec 9): named in App. B layout only (see OCR note)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: OCR note: Appendix B \"Controller PCB Layout\" (ND-11.013.01A p. B-1) prints 1076/1077/1135/1193/1192/1134 in positions 27-32 with labels that do not match section 9 (it puts 1134 under \"DEVICE REGISTERS\" and shows \"1193/1192\"). Section 9 is consistent with pcb.json, so section 9 is used; the App. B table is treated as an OCR error (not verified against the scan).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: Emulator code: RetroCore NDBusDiscControllerSMD(ControllerType.ECC_DISC_CONTR, n) (SMD.cs:909), wired via \"ECC\" (ND100Machine.cs:579-582). nd100x smd_create_device with env ND100X_SMD_TYPE=ecc (device_smd.c:2357, 2392-2395). NOTE: this is a NORD-10 card set, emulated on an ND-100 machine.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: Register table (Appendix N.1 of ND-11.013.01A, default IOX 1540). Where the register behaves differently from the 15 MHz card the difference is stated; full emulator citations are in the shared register table further down.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: Bits that differ on the ECC controller (all ND-11.013.01A App. N unless said):",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: Interrupts (ND-11.013.01A sec 7): error interrupt when status bit 4 is on and control word bit 1 set; end-of-operation interrupt when the BUSY latch resets and control word bit 0 set. BUSY resets on normal end (word count zero; on cylinder after M4; one track formatted; on cylinder track 0 after RTZ; M6 found a seek), forced clear (master clear, control word bit 4) or abnormal end (status bit 12). Note \"M4 ends when on cylinder is reached\" here, while ND-11.020.01 says M4 ends \"as soon as this function is accepted by the disk\" - CONFLICT between the two manuals; both emulators end M4 at once (SMD.cs:2070-2096; device_smd.c:1718-1779).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group A - NORD-10 ECC Disk Controller (ND 558), manual ND-11.013.01A: Documents: ND-11.013.01 Rev A \"Error Correction Control (ECC) Disk Controller\" (Oct 1978) - App. N programming spec (pp. 149-155), sec 7 interrupts (pp. 47-50), sec 9 boards (pp. 57-65), App. D 1155 switches (p. 87), App. L SINTRAN driver flow chart.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\"): card number: 3018; ND part number: 322618; pcb.json title: N-100 SMD Control; ndSystem: 100; photos: 4/6; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322618.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\"): card number: 3019; ND part number: 322619; pcb.json title: N-100 SMD Data; ndSystem: 100; photos: 4/10; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322619.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\"): Emulator code: intended as RetroCore ControllerType.SMD_10MHZ_CONTR (comment SMD.cs:14-16, 788) and nd100x CONTR_SMD_10MHZ; but see the CONFLICT above - the emulated register behaviour is the 3043/3044's, not what SINTRAN expects of this card.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\"): Addressing (ND-06.015.02 ND-100 Functional Description, D.11.2 \"SMD Data (3019)\", Device Number Thumbwheel on 3019):",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\"): Indicators: 3018 LEDs ECC, COMP, PAR, FORM, RG, WG; 3019 LEDs START (active), CYL (on cylinder), ERR (inclusive OR of errors) (ND-06.015.02 D.11.1, D.11.2).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\"): Register map: no programming manual for 3018/3019 found (searched NDInsight Reference-Manuals for 3018/3019/322618/322619). What is known only from SINTRAN (all MATCHES-SINTRAN, s3vs-4.symb section 43.5 BDISK): same eight IOX offsets as below; word count 16 bits; ECC pattern bits 11-15 all 1; seek-condition bit 12 = 1 (ND-100 interface); second core-address read returns the bank. SINTRAN M/N release notes require \"SMD Control (print 3018) ECO level R\" and \"SMD Data (print 3019) ECO level BE\" (ND-860230-7A sec at line 382; ND-860230-8 line 350).",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Card group B - 3018 SMD Control + 3019 SMD Data (ND-100 10 MHz \"ECC disk controller\"): Documents: ND-06.015.02 ND-100 Functional Description App. D.11 (p. 323-324). Also listed as \"Large disc controller (ND 550)\" cards 3018/3019 in Installation\\Machines\\ND500-HW.md:193 and the ND-500 course (500\\NEC-01:4807-4808).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: card number: 3043; ND part number: 322673; pcb.json title: N-100 15MHz SMD Control; ndSystem: 100; photos: 6/10; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322673.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: card number: 3043; ND part number: 322673; pcb.json title: N-100 15MHz SMD Control (NEC CCIS); ndSystem: 100; photos: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322673NCCI.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: card number: 3043; ND part number: 324116; pcb.json title: N-100 15MHz SMD Control, Single Drive; ndSystem: 100; photos: 2/8; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324116.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: card number: 3044; ND part number: 322674; pcb.json title: N-100 15MHz SMD Data; ndSystem: 100; photos: 10/10; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322674.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: card number: 3044; ND part number: 322674; pcb.json title: N-100 15MHz SMD Data (NEC CCIS); ndSystem: 100; photos: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322674NCCI.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: OCR note: ND-11.020.01 App. C sheet 5 title block (line 4650 of the .md) prints \"P/NO 322671\" for \"15 MHZ SMD DATA UNIT CONTROL, project 3044\". 322671 is the 3041 ST-506 card in pcb.json; every other 3044 sheet says 322674. Taken as an OCR or drawing error, not verified against the scan.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: Emulator code: RetroCore NDBusDiscControllerSMD(ControllerType.SMD_15MHZ_CONTR, n) (SMD.cs:909), device string \"SMD-15\" (ND100Machine.cs:590-593), registered as controller id smd{n} (ND100Machine.cs:291-297). nd100x smd_create_device(thumbwheel) (device_smd.c:2357), default type smd15 (device_smd.c:2387), added at thumbwheel 0 by default (devicemanager.c:133-134, created at devicemanager.c:486-487).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: Addressing table (applies to the emulated class for every type):",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Card group C - 3043 15MHz SMD Control + 3044 15MHz SMD Data (ND-632), manual ND-11.020.01: Units: \"up to four drives\"; manual 3043 DIP switch 7E per unit for flat B-cables (ND-11.020.01 sec 2, sec 6.3.2).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit): SINTRAN offsets symbol block: RCA=0, LCA=1, RSC=2, LBA=3, RSR=4, LCO=5, LWC=7, INIOX=165540 (s3vs-4.symb:25535-25542, BDISK driver section 43.5, \"SUPER DISK (AND ECC CARTRIDGE DISKS) TRANSFER ROUTINE\"); and RSC=2, LBA=3, RSR=4, LCO=5 in IP-P2-DISK-START.NPL:417-420 (BSEEK/WSEEK). Nothing at offset 6 is used by SINTRAN.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Register table (default IOX 1540; same offsets on all types; CWR15 = control word bit 15, the register multiplex bit): Write-only reads / read-only writes: an IOX read of offsets 1, 3, 5, 7 or a write to 0, 2, 4, 6 does nothing in both emulators (switch default, SMD.cs:1245-1246, 1279-1719; device_smd.c:722-724, 1090-1092). Not described in either manual.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Bit table - Status register (offset 4, read, CWR15 = 0): SINTRAN error masks on this status word: 037760 = bits 4-13 \"errors in the previous transfer\" (s3vs-4.symb:26060-26061); 036740 = bits 5-8 and 10-13, \"all errors (others)\" than data error (s3vs-4.symb:26219); 176757 clears bits 4 and 9 after a correction (s3vs-4.symb:26302). MATCHES-SINTRAN.",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      }
    ],
    "conflicts": [
      {
        "what": "register 1 ",
        "sides": [
          {
            "text": "PROVEN; emulators do the 15 MHz \"count\" function for this type too (CONFLICT); CWR15=0: Load core address; CWR15=1: Load core address; Manual note: NOT \"count memory address\" as on 3043/3044",
            "source": "CWR15=0: Load core address; CWR15=1: Load core address; Manual note: NOT \"count memory address\" as on 3043/3044",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "address 540-547",
        "sides": [
          {
            "text": "ident 2: MATCHES-SINTRAN (RetroCore); nd100x 023: CONFLICT with SINTRAN and RetroCore (the nd100x comment even says \"Octal 02\"). Address 540: EMULATOR-ONLY (SINTRAN's BIGD3 hardware device number not found in s3vs-4.symb - only BIGDI and BIGD2 have an MBSMD line); no thumbwheel setting for it on 3044/3019; SMD.cs:932-939; device_smd.c:2477-2480; SINTRAN BDISTABLE \"BIGD3, 565, 2\" (s3vs-4.symb:17233)",
            "source": "SMD.cs:932-939; device_smd.c:2477-2480; SINTRAN BDISTABLE \"BIGD3, 565, 2\" (s3vs-4.symb:17233)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "register 0 ",
        "sides": [
          {
            "text": "PROVEN (15 MHz); ECC manual has \"read core address\" here instead - emulators give word count for ECC type too (CONFLICT, ECC only); CWR15: 1; Register: Read word count; RetroCore: SMD.cs:1029-1057; nd100x: device_smd.c:512-529; SINTRAN: not used; Manual: ND-11.020.01 2.1",
            "source": "CWR15: 1; Register: Read word count; RetroCore: SMD.cs:1029-1057; nd100x: device_smd.c:512-529; SINTRAN: not used; Manual: ND-11.020.01 2.1",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 7-9 of Bit table - Control word (offset 5, write) (Unit select)",
        "sides": [
          {
            "text": "CONFLICT between the two manuals on bit 9; emulators and SINTRAN use 3 bits; Sources: ND-11.013.01A 2.1.1, N.3.2; ND-11.020.01 2.6; SMD.cs:1440 (3 bits); device_smd.c:890, 2243-2264 (3 bits, units 4-7 select no drive); SINTRAN mask 0700 shifted left 1 = bits 7-9 (s3vs-4.symb:26026-26028, 26609-26611)",
            "source": "Sources: ND-11.013.01A 2.1.1, N.3.2; ND-11.020.01 2.6; SMD.cs:1440 (3 bits); device_smd.c:890, 2243-2264 (3 bits, units 4-7 select no drive); SINTRAN mask 0700 shifted left 1 = bits 7-9 (s3vs-4.symb:26026-26028, 26609-26611)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 4 of Bit table - Status register (offset 4, read, CWR15 = 0) (Inclusive OR of errors (bits 5-13))",
        "sides": [
          {
            "text": "PROVEN. CONFLICT with both emulators: RetroCore ORs 5-11 only (ErrorMask SMD.cs:507); nd100x ORs 5,6,7,8,9,10 plus seek-condition bit 11 and leaves out 11-13 (device_smd.c:688-693). OCR doubt: ND-11.020.01 also prints \"Bit 13: Inclusive OR of bits 5, 6, 7, 8 and 13\" under the table; Sources: ND-11.020.01 2.5; ND-11.013.01A N.5 and 7.1 (\"5, 6, 7, 8, 9, 10, 11, 12 and 13\"); WSEEK \"IF A BIT 4 GO CTRLR % ERROR\" (IP-P2-DISK-START.NPL:460)",
            "source": "Sources: ND-11.020.01 2.5; ND-11.013.01A N.5 and 7.1 (\"5, 6, 7, 8, 9, 10, 11, 12 and 13\"); WSEEK \"IF A BIT 4 GO CTRLR % ERROR\" (IP-P2-DISK-START.NPL:460)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 14 of Bit table - ECC pattern register (offset 4, read, CWR15 = 1)",
        "sides": [
          {
            "text": "PROVEN for 3043/3044 and ECC; CONFLICT for the 10 MHz type; 3043/3044: always 0; NORD-10 ECC: 1; 3018/3019 (SINTRAN only): 1 (SINTRAN \"10 KHZ INTERFACE\" = 174000); RetroCore / nd100x: 1 for ECC/BIG, 0 for 10 and 15 MHz",
            "source": "3043/3044: always 0; NORD-10 ECC: 1; 3018/3019 (SINTRAN only): 1 (SINTRAN \"10 KHZ INTERFACE\" = 174000); RetroCore / nd100x: 1 for ECC/BIG, 0 for 10 and 15 MHz",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): 10 MHz type behaves as the 15 MHz card in both emulators; SINTRAN would detect i",
        "sides": [
          {
            "text": "10 MHz type behaves as the 15 MHz card in both emulators; SINTRAN would detect it as the 15 kHz interface (ECC pattern bit 14 = 0). The real 3018/3019, per SINTRAN and ND-11.020.01, gives bit 14 = 1 and has a 16-bit word count. CONFLICT.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Ident for setting 2 (IOX 540): RetroCore 2, nd100x 023, SINTRAN BDISTABLE 2. nd1",
        "sides": [
          {
            "text": "Ident for setting 2 (IOX 540): RetroCore 2, nd100x 023, SINTRAN BDISTABLE 2. nd100x CONFLICT.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): IOX 540/550 for settings 2/3: no ND manual or SINTRAN source found; both manuals",
        "sides": [
          {
            "text": "IOX 540/550 for settings 2/3: no ND manual or SINTRAN source found; both manuals' thumbwheel tables say only 8 and 9 are used. EMULATOR-ONLY.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "emulator-only"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Status bit 4: manuals say OR of bits 5-13. RetroCore ORs 5-11, nd100x ORs 5-10 p",
        "sides": [
          {
            "text": "Status bit 4: manuals say OR of bits 5-13. RetroCore ORs 5-11, nd100x ORs 5-10 plus seek error. Both differ.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Status bit 12: RetroCore never, nd100x on every error, manual names five causes.",
        "sides": [
          {
            "text": "Status bit 12: RetroCore never, nd100x on every error, manual names five causes.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Status bit 11: RetroCore sets it on a failed Write Format DMA read; nd100x never",
        "sides": [
          {
            "text": "Status bit 11: RetroCore sets it on a failed Write Format DMA read; nd100x never.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Illegal load (bit 5): RetroCore only while active; nd100x also while not on cyli",
        "sides": [
          {
            "text": "Illegal load (bit 5): RetroCore only while active; nd100x also while not on cylinder (memory address, block address, word count); ECC manual: not on cylinder applies to block address only.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Seek condition bits 0-7: RetroCore returns only 0-3 (fine for 15 MHz, short for ",
        "sides": [
          {
            "text": "Seek condition bits 0-7: RetroCore returns only 0-3 (fine for 15 MHz, short for ECC's 0-7).",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): M8 run ECC: RetroCore never ends the operation (stays active); nd100x ends it at",
        "sides": [
          {
            "text": "M8 run ECC: RetroCore never ends the operation (stays active); nd100x ends it at once. Neither fills the ECC count/pattern, so SINTRAN's correction path (count 2..8249) can never succeed. (Real mechanism not modelled - stated, not fixed.)",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): M9 select/release: RetroCore ignores; nd100x ends at once and deselects.",
        "sides": [
          {
            "text": "M9 select/release: RetroCore ignores; nd100x ends at once and deselects.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Device clear zeroes address, block and word count registers in both emulators; n",
        "sides": [
          {
            "text": "Device clear zeroes address, block and word count registers in both emulators; not in the manuals.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): ECC type: offset 1 with CWR15=1 should still be \"load core address\", offset 0 wi",
        "sides": [
          {
            "text": "ECC type: offset 1 with CWR15=1 should still be \"load core address\", offset 0 with CWR15=1 \"read core address\"; both emulators use the 15 MHz meanings for every type.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Device string \"HAWK\" in RetroCore creates an SMD 10 MHz controller, not the Hawk",
        "sides": [
          {
            "text": "Device string \"HAWK\" in RetroCore creates an SMD 10 MHz controller, not the Hawk class (ND100Machine.cs:567-570).",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family): Block address II bit 15 is set by SINTRAN for format-table functions 043/044; no",
        "sides": [
          {
            "text": "Block address II bit 15 is set by SINTRAN for format-table functions 043/044; no manual meaning found; emulators treat it as part of the cylinder.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manuals (SMD family)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "io-devices.json: SMD status (offset 4, CWR15 = 0) bit 9",
        "sides": [
          {
            "text": "bit 9 = data error",
            "source": "our status bit table (offset 4, CWR15 = 0), from ND-11.013.01A / ND-11.020.01",
            "confidence": "proven"
          },
          {
            "text": "bit 9 = (reserved)",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      },
      {
        "what": "io-devices.json: SMD status (offset 4, CWR15 = 0) bits 11-12",
        "sides": [
          {
            "text": "bit 11 = DMA channel error, bit 12 = abnormal completion",
            "source": "our status bit table (offset 4, CWR15 = 0), from ND-11.013.01A / ND-11.020.01",
            "confidence": "proven"
          },
          {
            "text": "bits 11-12 = (reserved)",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      },
      {
        "what": "io-devices.json: ident of SMD3 at 540-547",
        "sides": [
          {
            "text": "540-547 is Drum 1, ident 2, level 11",
            "source": "ND-06.016.01 Appendix A (line 5277); ND-06.015.02 ND-100 Functional Description Appendix device table",
            "confidence": "proven"
          },
          {
            "text": "SMD3 at 540-547, ident 23, level 11",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      }
    ],
    "documents": [
      "ND-11.020.01 \"SMD Disk Controller\" (15 MHz, ND-632, cards 3043/3044): ch. 2 programming spec (pp. 7-19), 3 functional description, 6.3/6.4 switches (pp. 71-74), App. A-D logic diagrams of 3043 and 3044 (pp. 79-115+). ND-11.020.01 SMD Disk Controller.md (kept outside the repository)",
      "ND-11.013.01 Rev A \"Error Correction Control (ECC) Disk Controller\" (NORD-10 ND 558): App. N programming spec, sec 7 interrupts, sec 9 boards, App. D switches, App. L SINTRAN driver. ND-11.013.01A EN ECC Disk Controller.md (kept outside the repository)",
      "ND-06.015.02 ND-100 Functional Description App. D.11 (3018/3019) and D.27 (3043/3044 switches and LEDs).",
      "SINTRAN III listing s3vs-4.symb section 43.5 BDISK (driver, lines 25330-26800), DP-P2-DISK-GEN datafields (lines 3128-3200), BDISTABLE (line 17229-17234), ITB11 level-11 ident table (line 76801-76804); IP-P2-DISK-START.NPL BSEEK/WSEEK (lines 412-470).",
      "AI-written claim: SMD-CONTROLLER-PROGRAMMING-GUIDE.md (kept outside the repository) - its thumbwheel table (lines 65-70, ident 023 for 540) is copied from nd100x and disagrees with SINTRAN's BDISTABLE (ident 2). EMULATOR-ONLY.",
      "nd100-definitions specs/io-devices.json (owner's device list, read only, no source given for any fact): compared 2026-11-30, see docs/IO-DEVICES-COMPARE.md."
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 2930,
      "y": 300,
      "width": 85,
      "height": 170,
      "kind": "chip",
      "code": "19A",
      "score": 0.461,
      "finder": "det-L3, 2026-12-23",
      "state": "fixed",
      "comment": "VP5 converter (-5 V A); not in chip catalogue - Claude, 2026-12-23",
      "found": {
        "x": 2929,
        "y": 254,
        "width": 82,
        "height": 272
      }
    },
    {
      "source": 1,
      "x": 2930,
      "y": 582,
      "width": 85,
      "height": 170,
      "kind": "chip",
      "code": "21B",
      "score": 0.494,
      "finder": "det-L3, 2026-12-23",
      "state": "fixed",
      "comment": "VP5 converter (-5 V B); not in chip catalogue - Claude, 2026-12-23",
      "found": {
        "x": 2933,
        "y": 553,
        "width": 83,
        "height": 257
      }
    },
    {
      "source": 1,
      "x": 2926,
      "y": 932,
      "width": 64,
      "height": 180,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "24F",
      "type": "74S64",
      "readBy": "a person, 2026-12-23",
      "score": 0.646,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1501,
      "y": 1799,
      "width": 88,
      "height": 78,
      "kind": "gate",
      "gate": "or",
      "code": "22A",
      "type": "75107",
      "readBy": "a person, 2026-12-23",
      "score": 0.442,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 644,
      "y": 1210,
      "width": 81,
      "height": 81,
      "kind": "gate",
      "gate": "or",
      "code": "27B",
      "type": "75108",
      "readBy": "a person, 2026-12-23",
      "score": 0.642,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 646,
      "y": 816,
      "width": 77,
      "height": 84,
      "kind": "gate",
      "gate": "or",
      "code": "28B",
      "type": "75108",
      "readBy": "a person, 2026-12-23",
      "score": 0.444,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 642,
      "y": 1014,
      "width": 80,
      "height": 80,
      "kind": "gate",
      "gate": "other",
      "code": "28B",
      "type": "75108",
      "readBy": "a person, 2026-12-23",
      "score": 0.58,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 646,
      "y": 1803,
      "width": 77,
      "height": 78,
      "kind": "gate",
      "gate": "other",
      "code": "24B",
      "type": "75107",
      "readBy": "a person, 2026-12-23",
      "score": 0.485,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 686,
      "y": 1398,
      "width": 55,
      "height": 104,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.324,
      "finder": "det-L3, 2026-12-23",
      "state": "rejected",
      "comment": "second box on the 27B receiver, duplicate of box 13 - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 1500,
      "y": 1014,
      "width": 76,
      "height": 73,
      "kind": "gate",
      "gate": "other",
      "code": "26C",
      "type": "75108",
      "readBy": "a person, 2026-12-23",
      "score": 0.491,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1505,
      "y": 1211,
      "width": 71,
      "height": 76,
      "kind": "gate",
      "gate": "or",
      "code": "27C",
      "type": "75108",
      "readBy": "a person, 2026-12-23",
      "score": 0.43,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1506,
      "y": 1606,
      "width": 77,
      "height": 70,
      "kind": "gate",
      "gate": "or",
      "code": "22A",
      "type": "75107",
      "readBy": "a person, 2026-12-23",
      "score": 0.384,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 646,
      "y": 1413,
      "width": 79,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "27B",
      "type": "75108",
      "readBy": "a person, 2026-12-23",
      "score": 0.535,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2333,
      "y": 1014,
      "width": 73,
      "height": 71,
      "kind": "gate",
      "gate": "or",
      "code": "19B",
      "type": "75108",
      "readBy": "a person, 2026-12-23",
      "score": 0.462,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1501,
      "y": 1412,
      "width": 79,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "27C",
      "type": "75108",
      "readBy": "a person, 2026-12-23",
      "score": 0.658,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1501,
      "y": 820,
      "width": 73,
      "height": 68,
      "kind": "gate",
      "gate": "or",
      "code": "26C",
      "type": "75108",
      "readBy": "a person, 2026-12-23",
      "score": 0.471,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2342,
      "y": 2001,
      "width": 70,
      "height": 68,
      "kind": "gate",
      "gate": "or",
      "code": "16B",
      "type": "75107",
      "readBy": "a person, 2026-12-23",
      "score": 0.438,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2337,
      "y": 1412,
      "width": 79,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "18B",
      "type": "75108",
      "readBy": "a person, 2026-12-23",
      "score": 0.583,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2339,
      "y": 1804,
      "width": 68,
      "height": 69,
      "kind": "gate",
      "gate": "or",
      "code": "16B",
      "type": "75107",
      "readBy": "a person, 2026-12-23",
      "score": 0.479,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 647,
      "y": 1613,
      "width": 71,
      "height": 66,
      "kind": "gate",
      "gate": "other",
      "code": "24B",
      "type": "75107",
      "readBy": "a person, 2026-12-23",
      "score": 0.522,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2350,
      "y": 1621,
      "width": 71,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "type": "75107",
      "readBy": "a person, 2026-12-23",
      "score": 0.323,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2329,
      "y": 818,
      "width": 73,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "19B",
      "type": "75108",
      "readBy": "a person, 2026-12-23",
      "score": 0.537,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2334,
      "y": 1215,
      "width": 72,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "18B",
      "type": "75108",
      "readBy": "a person, 2026-12-23",
      "score": 0.558,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 655,
      "y": 2008,
      "width": 68,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "23B",
      "type": "75107",
      "readBy": "a person, 2026-12-23",
      "score": 0.525,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1508,
      "y": 2008,
      "width": 66,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "23A",
      "type": "75107",
      "readBy": "a person, 2026-12-23",
      "score": 0.549,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 714,
      "y": 2004,
      "width": 41,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "score": 0.451,
      "finder": "det-L3, 2026-12-23",
      "state": "rejected",
      "comment": "chip-number half of the 23B receiver symbol, duplicate of box 24 - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 714,
      "y": 1804,
      "width": 41,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "15D",
      "score": 0.458,
      "finder": "det-L3, 2026-12-23",
      "state": "rejected",
      "comment": "chip-number half of the 24B receiver symbol, duplicate of box 8 - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 713,
      "y": 1611,
      "width": 41,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "code": "15D",
      "score": 0.321,
      "finder": "det-L3, 2026-12-23",
      "state": "rejected",
      "comment": "chip-number half of the 24B receiver symbol, duplicate of box 20 - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 2484,
      "y": 2080,
      "width": 42,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "7D",
      "score": 0.46,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2485,
      "y": 1877,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "5F",
      "readBy": "a person, 2026-12-23",
      "score": 0.412,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 802,
      "y": 2078,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "7D",
      "score": 0.461,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 3126,
      "y": 981,
      "width": 37,
      "height": 51,
      "kind": "gate",
      "gate": "nor",
      "code": "22F",
      "score": 0.536,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1656,
      "y": 2080,
      "width": 36,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "7D",
      "score": 0.55,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1655,
      "y": 1885,
      "width": 37,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "5F",
      "score": 0.592,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 802,
      "y": 1883,
      "width": 33,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "5F",
      "score": 0.573,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1574,
      "y": 2015,
      "width": 33,
      "height": 40,
      "kind": "gate",
      "gate": "not",
      "score": 0.513,
      "finder": "det-L3, 2026-12-23",
      "state": "rejected",
      "comment": "chip-number half of the 23A receiver symbol, duplicate of box 25 - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 1573,
      "y": 1619,
      "width": 33,
      "height": 39,
      "kind": "gate",
      "gate": "not",
      "score": 0.313,
      "finder": "det-L3, 2026-12-23",
      "state": "rejected",
      "comment": "chip-number half of the 22A receiver symbol, duplicate of box 12 - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 2405,
      "y": 1815,
      "width": 28,
      "height": 39,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "score": 0.387,
      "finder": "det-L3, 2026-12-23",
      "state": "rejected",
      "comment": "chip-number half of the 16B receiver symbol, duplicate of box 19 - Claude, 2026-12-23"
    },
    {
      "source": 2,
      "x": 2083,
      "y": 319,
      "width": 126,
      "height": 294,
      "kind": "chip",
      "code": "4E",
      "type": "74193",
      "readBy": "a person, 2026-12-23",
      "score": 0.431,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 537,
      "y": 345,
      "width": 113,
      "height": 260,
      "kind": "chip",
      "code": "2E",
      "type": "74193",
      "readBy": "a person, 2026-12-23",
      "score": 0.47,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1314,
      "y": 1315,
      "width": 82,
      "height": 351,
      "kind": "chip",
      "code": "3D",
      "type": "25LS2521",
      "readBy": "a person, 2026-12-23",
      "score": 0.628,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 539,
      "y": 1313,
      "width": 79,
      "height": 361,
      "kind": "chip",
      "code": "2D",
      "type": "25LS2521",
      "readBy": "a person, 2026-12-23",
      "score": 0.726,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2091,
      "y": 1317,
      "width": 79,
      "height": 353,
      "kind": "chip",
      "code": "4D",
      "type": "25LS2521",
      "readBy": "a person, 2026-12-23",
      "score": 0.661,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1317,
      "y": 359,
      "width": 106,
      "height": 232,
      "kind": "chip",
      "code": "3E",
      "type": "74193",
      "readBy": "a person, 2026-12-23",
      "score": 0.446,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 544,
      "y": 1873,
      "width": 76,
      "height": 273,
      "kind": "chip",
      "code": "2C",
      "type": "74LS273",
      "readBy": "a person, 2026-12-23",
      "score": 0.707,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2090,
      "y": 1882,
      "width": 95,
      "height": 218,
      "kind": "chip",
      "code": "4C",
      "type": "74LS273",
      "readBy": "a person, 2026-12-23",
      "score": 0.304,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2255,
      "y": 1626,
      "width": 94,
      "height": 208,
      "kind": "chip",
      "code": "5D",
      "type": "7474",
      "readBy": "a person, 2026-12-23",
      "score": 0.416,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2456,
      "y": 259,
      "width": 76,
      "height": 255,
      "kind": "chip",
      "code": "20H",
      "readBy": "a person, 2026-12-23",
      "score": 0.403,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted",
      "comment": "DC10-35T delay line (read data delay); not in chip catalogue - Claude, 2026-12-23"
    },
    {
      "source": 2,
      "x": 706,
      "y": 1623,
      "width": 87,
      "height": 214,
      "kind": "chip",
      "code": "6D",
      "type": "7474",
      "readBy": "a person, 2026-12-23",
      "score": 0.497,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1481,
      "y": 1622,
      "width": 81,
      "height": 216,
      "kind": "chip",
      "code": "5D",
      "type": "7474",
      "readBy": "a person, 2026-12-23",
      "score": 0.432,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1318,
      "y": 1936,
      "width": 79,
      "height": 220,
      "kind": "chip",
      "code": "3C",
      "type": "74LS273",
      "readBy": "a person, 2026-12-23",
      "score": 0.328,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2391,
      "y": 1145,
      "width": 87,
      "height": 194,
      "kind": "gate",
      "gate": "other",
      "code": "12B",
      "type": "74S74",
      "readBy": "a person, 2026-12-23",
      "score": 0.332,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2950,
      "y": 998,
      "width": 63,
      "height": 209,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "9E",
      "readBy": "a person, 2026-12-23",
      "score": 0.534,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted",
      "comment": "74LS54 AND-OR-invert; not in chip catalogue - Claude, 2026-12-23"
    },
    {
      "source": 2,
      "x": 2752,
      "y": 1527,
      "width": 52,
      "height": 79,
      "kind": "gate",
      "gate": "and",
      "code": "9D",
      "score": 0.314,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1229,
      "y": 2167,
      "width": 59,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "5C",
      "readBy": "a person, 2026-12-23",
      "score": 0.474,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2404,
      "y": 1720,
      "width": 44,
      "height": 84,
      "kind": "gate",
      "gate": "nor",
      "code": "5E",
      "score": 0.347,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 460,
      "y": 1836,
      "width": 53,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "7C",
      "score": 0.499,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 405,
      "y": 1075,
      "width": 49,
      "height": 69,
      "kind": "gate",
      "gate": "and",
      "code": "1F",
      "readBy": "a person, 2026-12-23",
      "score": 0.454,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 3177,
      "y": 1065,
      "width": 57,
      "height": 59,
      "kind": "gate",
      "gate": "or",
      "code": "10D",
      "readBy": "a person, 2026-12-23",
      "score": 0.553,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1955,
      "y": 1078,
      "width": 53,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "1F",
      "type": "7474",
      "readBy": "a person, 2026-12-23",
      "score": 0.332,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2952,
      "y": 1546,
      "width": 59,
      "height": 56,
      "kind": "gate",
      "gate": "or",
      "code": "10D",
      "readBy": "a person, 2026-12-23",
      "score": 0.48,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 468,
      "y": 2151,
      "width": 44,
      "height": 69,
      "kind": "gate",
      "gate": "and",
      "code": "5C",
      "score": 0.372,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1919,
      "y": 1762,
      "width": 45,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "score": 0.354,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2014,
      "y": 1835,
      "width": 48,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "code": "7C",
      "type": "25LS2521",
      "readBy": "a person, 2026-12-23",
      "score": 0.526,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 3157,
      "y": 1547,
      "width": 41,
      "height": 69,
      "kind": "gate",
      "gate": "and",
      "code": "11D",
      "score": 0.394,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2233,
      "y": 945,
      "width": 49,
      "height": 57,
      "kind": "gate",
      "gate": "nor",
      "code": "7E",
      "score": 0.351,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1239,
      "y": 1835,
      "width": 45,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "7C",
      "type": "25LS2521",
      "readBy": "a person, 2026-12-23",
      "score": 0.442,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1175,
      "y": 1091,
      "width": 56,
      "height": 47,
      "kind": "gate",
      "gate": "and",
      "code": "1F",
      "readBy": "a person, 2026-12-23",
      "score": 0.413,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 863,
      "y": 1737,
      "width": 38,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "5E",
      "score": 0.408,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2017,
      "y": 2156,
      "width": 42,
      "height": 59,
      "kind": "gate",
      "gate": "and",
      "code": "5C",
      "type": "25LS2521",
      "readBy": "a person, 2026-12-23",
      "score": 0.421,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1646,
      "y": 2271,
      "width": 32,
      "height": 71,
      "kind": "gate",
      "gate": "nand",
      "code": "8D",
      "readBy": "a person, 2026-12-23",
      "score": 0.524,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2423,
      "y": 2266,
      "width": 31,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "code": "8D",
      "readBy": "a person, 2026-12-23",
      "score": 0.475,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 870,
      "y": 2269,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "8D",
      "readBy": "a person, 2026-12-23",
      "score": 0.482,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2838,
      "y": 1202,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "readBy": "a person, 2026-12-23",
      "score": 0.536,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2417,
      "y": 1825,
      "width": 42,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "code": "6E",
      "readBy": "a person, 2026-12-23",
      "score": 0.318,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 867,
      "y": 1830,
      "width": 41,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "code": "6E",
      "readBy": "a person, 2026-12-23",
      "score": 0.33,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2146,
      "y": 1770,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "7D",
      "score": 0.57,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1646,
      "y": 1738,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "5E",
      "score": 0.37,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 595,
      "y": 1760,
      "width": 36,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "7D",
      "score": 0.542,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1479,
      "y": 952,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "7E",
      "score": 0.561,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1174,
      "y": 630,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "nor",
      "code": "7F",
      "score": 0.566,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1369,
      "y": 1772,
      "width": 35,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "7D",
      "score": 0.543,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 705,
      "y": 957,
      "width": 32,
      "height": 57,
      "kind": "gate",
      "gate": "nor",
      "code": "7E",
      "score": 0.545,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 2257,
      "y": 2263,
      "width": 33,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "code": "8F",
      "score": 0.339,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 707,
      "y": 2259,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "8F",
      "readBy": "a person, 2026-12-23",
      "score": 0.57,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1952,
      "y": 630,
      "width": 28,
      "height": 57,
      "kind": "gate",
      "gate": "nor",
      "code": "7E",
      "score": 0.62,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 404,
      "y": 633,
      "width": 27,
      "height": 59,
      "kind": "gate",
      "gate": "nor",
      "code": "7F",
      "readBy": "a person, 2026-12-23",
      "score": 0.67,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 1481,
      "y": 2264,
      "width": 31,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "code": "8F",
      "score": 0.423,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 3,
      "x": 2358,
      "y": 244,
      "width": 80,
      "height": 332,
      "kind": "chip",
      "code": "25C",
      "score": 0.673,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 425,
      "y": 1522,
      "width": 82,
      "height": 295,
      "kind": "chip",
      "code": "28D",
      "type": "74461",
      "score": 0.57,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1132,
      "y": 1471,
      "width": 91,
      "height": 254,
      "kind": "chip",
      "code": "26E",
      "score": 0.676,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3111,
      "y": 1085,
      "width": 86,
      "height": 266,
      "kind": "chip",
      "code": "13E",
      "score": 0.469,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1669,
      "y": 1691,
      "width": 83,
      "height": 262,
      "kind": "chip",
      "code": "19D",
      "score": 0.387,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2916,
      "y": 1673,
      "width": 84,
      "height": 243,
      "kind": "chip",
      "code": "18C",
      "type": "8123",
      "score": 0.369,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2029,
      "y": 2122,
      "width": 84,
      "height": 240,
      "kind": "chip",
      "code": "19D",
      "score": 0.567,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1449,
      "y": 997,
      "width": 82,
      "height": 243,
      "kind": "chip",
      "code": "22E",
      "type": "74S260",
      "score": 0.516,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3114,
      "y": 1379,
      "width": 81,
      "height": 246,
      "kind": "chip",
      "code": "13E",
      "score": 0.534,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1943,
      "y": 284,
      "width": 79,
      "height": 252,
      "kind": "chip",
      "code": "2C",
      "type": "7411",
      "score": 0.567,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1146,
      "y": 1034,
      "width": 82,
      "height": 233,
      "kind": "chip",
      "code": "2E",
      "score": 0.303,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2004,
      "y": 964,
      "width": 78,
      "height": 244,
      "kind": "chip",
      "code": "25E",
      "score": 0.61,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 429,
      "y": 1145,
      "width": 73,
      "height": 259,
      "kind": "chip",
      "code": "28E",
      "score": 0.564,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 644,
      "y": 1877,
      "width": 58,
      "height": 321,
      "kind": "chip",
      "code": "26D",
      "type": "7438",
      "score": 0.621,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3081,
      "y": 298,
      "width": 83,
      "height": 224,
      "kind": "chip",
      "code": "22C",
      "score": 0.396,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 431,
      "y": 758,
      "width": 70,
      "height": 265,
      "kind": "chip",
      "code": "28F",
      "score": 0.756,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2390,
      "y": 1029,
      "width": 80,
      "height": 226,
      "kind": "chip",
      "code": "21H",
      "score": 0.521,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1670,
      "y": 1005,
      "width": 80,
      "height": 225,
      "kind": "chip",
      "code": "22E",
      "score": 0.528,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1670,
      "y": 1961,
      "width": 79,
      "height": 227,
      "kind": "chip",
      "code": "21H",
      "type": "7413",
      "score": 0.566,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 430,
      "y": 344,
      "width": 73,
      "height": 245,
      "kind": "chip",
      "code": "28G",
      "score": 0.753,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1560,
      "y": 1431,
      "width": 83,
      "height": 215,
      "kind": "chip",
      "code": "21C",
      "type": "74S74",
      "score": 0.645,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 431,
      "y": 1958,
      "width": 70,
      "height": 232,
      "kind": "chip",
      "code": "27D",
      "score": 0.54,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2916,
      "y": 594,
      "width": 82,
      "height": 192,
      "kind": "chip",
      "code": "24C",
      "type": "7411",
      "score": 0.44,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2916,
      "y": 319,
      "width": 83,
      "height": 183,
      "kind": "chip",
      "code": "22C",
      "score": 0.554,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1560,
      "y": 280,
      "width": 77,
      "height": 195,
      "kind": "chip",
      "code": "21C",
      "score": 0.492,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1595,
      "y": 682,
      "width": 78,
      "height": 185,
      "kind": "chip",
      "code": "21E",
      "score": 0.503,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1948,
      "y": 659,
      "width": 77,
      "height": 174,
      "kind": "chip",
      "code": "23C",
      "score": 0.473,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3084,
      "y": 603,
      "width": 76,
      "height": 175,
      "kind": "chip",
      "code": "24C",
      "type": "7413",
      "score": 0.391,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1865,
      "y": 1979,
      "width": 87,
      "height": 190,
      "kind": "gate",
      "gate": "other",
      "code": "7B",
      "score": 0.38,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1143,
      "y": 1070,
      "width": 86,
      "height": 184,
      "kind": "gate",
      "gate": "other",
      "code": "2E",
      "type": "74193",
      "readBy": "carried from chip box 40 at 2E, settled by a person",
      "score": 0.382,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2938,
      "y": 1046,
      "width": 63,
      "height": 208,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "11E",
      "score": 0.327,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2250,
      "y": 1477,
      "width": 57,
      "height": 121,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.626,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1693,
      "y": 2217,
      "width": 58,
      "height": 107,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "11E",
      "score": 0.356,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2853,
      "y": 1369,
      "width": 50,
      "height": 120,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.432,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 863,
      "y": 1445,
      "width": 46,
      "height": 112,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5E",
      "score": 0.642,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 863,
      "y": 1591,
      "width": 46,
      "height": 110,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5E",
      "score": 0.351,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2075,
      "y": 1856,
      "width": 52,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "74LS273",
      "readBy": "carried from chip box 45 at 2C, settled by a person",
      "score": 0.609,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 863,
      "y": 1313,
      "width": 46,
      "height": 96,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5E",
      "score": 0.691,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2356,
      "y": 2020,
      "width": 45,
      "height": 92,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "11G",
      "score": 0.374,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2411,
      "y": 1403,
      "width": 46,
      "height": 77,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5E",
      "score": 0.417,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2707,
      "y": 1884,
      "width": 47,
      "height": 75,
      "kind": "gate",
      "gate": "nand",
      "code": "4D",
      "type": "25LS2521",
      "readBy": "carried from chip box 43 at 4D, settled by a person",
      "score": 0.325,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1589,
      "y": 1893,
      "width": 58,
      "height": 59,
      "kind": "gate",
      "gate": "or",
      "code": "7D",
      "score": 0.618,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3113,
      "y": 1781,
      "width": 58,
      "height": 58,
      "kind": "gate",
      "gate": "or",
      "code": "19C",
      "score": 0.459,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2719,
      "y": 1112,
      "width": 55,
      "height": 59,
      "kind": "gate",
      "gate": "and",
      "code": "8D",
      "score": 0.326,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2630,
      "y": 1652,
      "width": 55,
      "height": 59,
      "kind": "gate",
      "gate": "or",
      "code": "24C",
      "score": 0.386,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2527,
      "y": 1496,
      "width": 54,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "7A",
      "score": 0.492,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 319,
      "y": 2205,
      "width": 55,
      "height": 58,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "score": 0.468,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2160,
      "y": 376,
      "width": 45,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "22A",
      "score": 0.585,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2725,
      "y": 1195,
      "width": 47,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "22A",
      "score": 0.446,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2627,
      "y": 1871,
      "width": 47,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "5D",
      "type": "7474",
      "readBy": "carried from chip box 47 at 5D, settled by a person",
      "score": 0.309,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1869,
      "y": 1905,
      "width": 50,
      "height": 57,
      "kind": "gate",
      "gate": "and",
      "code": "2D",
      "type": "25LS2521",
      "readBy": "carried from chip box 42 at 2D, settled by a person",
      "score": 0.652,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2760,
      "y": 508,
      "width": 52,
      "height": 54,
      "kind": "gate",
      "gate": "or",
      "code": "22C",
      "score": 0.514,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1912,
      "y": 1271,
      "width": 52,
      "height": 54,
      "kind": "gate",
      "gate": "and",
      "code": "1D",
      "score": 0.503,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 892,
      "y": 1316,
      "width": 35,
      "height": 76,
      "kind": "gate",
      "gate": "nor",
      "code": "5E",
      "score": 0.377,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3083,
      "y": 947,
      "width": 30,
      "height": 85,
      "kind": "gate",
      "gate": "nor",
      "code": "12E",
      "score": 0.347,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1920,
      "y": 1838,
      "width": 51,
      "height": 50,
      "kind": "gate",
      "gate": "or",
      "code": "2A",
      "score": 0.54,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1450,
      "y": 675,
      "width": 47,
      "height": 54,
      "kind": "gate",
      "gate": "other",
      "code": "22E",
      "score": 0.751,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2549,
      "y": 288,
      "width": 42,
      "height": 60,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "23D",
      "score": 0.323,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3221,
      "y": 1716,
      "width": 35,
      "height": 70,
      "kind": "gate",
      "gate": "nand",
      "code": "18E",
      "score": 0.423,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2356,
      "y": 1810,
      "width": 43,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "17E",
      "score": 0.459,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2027,
      "y": 1640,
      "width": 29,
      "height": 82,
      "kind": "gate",
      "gate": "nor",
      "code": "26H",
      "score": 0.337,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2415,
      "y": 733,
      "width": 46,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "code": "22A",
      "score": 0.471,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1654,
      "y": 1290,
      "width": 40,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "score": 0.317,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2549,
      "y": 1815,
      "width": 40,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "type": "25LS2521",
      "readBy": "carried from chip box 42 at 2D, settled by a person",
      "score": 0.423,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 975,
      "y": 430,
      "width": 38,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "score": 0.374,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1060,
      "y": 705,
      "width": 37,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "28H",
      "score": 0.467,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2744,
      "y": 1282,
      "width": 37,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "22A",
      "score": 0.484,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 894,
      "y": 1868,
      "width": 40,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "34D",
      "score": 0.554,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2522,
      "y": 435,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "21D",
      "score": 0.528,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 670,
      "y": 763,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.61,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 669,
      "y": 706,
      "width": 35,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.434,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 980,
      "y": 821,
      "width": 35,
      "height": 58,
      "kind": "gate",
      "gate": "nor",
      "code": "2E",
      "type": "74193",
      "readBy": "carried from chip box 40 at 2E, settled by a person",
      "score": 0.627,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1060,
      "y": 622,
      "width": 36,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "28H",
      "score": 0.517,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2493,
      "y": 2050,
      "width": 41,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "26C",
      "score": 0.41,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1170,
      "y": 2121,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "25A",
      "score": 0.56,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3222,
      "y": 309,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "24D",
      "score": 0.525,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2672,
      "y": 729,
      "width": 35,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "11D",
      "score": 0.559,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 867,
      "y": 1215,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "score": 0.628,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 674,
      "y": 1668,
      "width": 33,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "17E",
      "score": 0.583,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 975,
      "y": 321,
      "width": 38,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "score": 0.544,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1418,
      "y": 2258,
      "width": 34,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "24D",
      "score": 0.453,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2441,
      "y": 875,
      "width": 35,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "17E",
      "score": 0.53,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 758,
      "y": 2189,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "24D",
      "score": 0.566,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1418,
      "y": 1994,
      "width": 39,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.53,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2522,
      "y": 1669,
      "width": 38,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "24C",
      "score": 0.621,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1089,
      "y": 1019,
      "width": 35,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "28H",
      "score": 0.563,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 963,
      "y": 1613,
      "width": 37,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "score": 0.584,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 895,
      "y": 2009,
      "width": 37,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "24D",
      "score": 0.585,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2662,
      "y": 366,
      "width": 33,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "21D",
      "score": 0.507,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 895,
      "y": 2150,
      "width": 38,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "score": 0.552,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 669,
      "y": 656,
      "width": 40,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "code": "26G",
      "score": 0.467,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 670,
      "y": 290,
      "width": 39,
      "height": 47,
      "kind": "gate",
      "gate": "not",
      "code": "26C",
      "score": 0.641,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1666,
      "y": 879,
      "width": 39,
      "height": 47,
      "kind": "gate",
      "gate": "not",
      "code": "21D",
      "score": 0.557,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1171,
      "y": 2283,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "25A",
      "score": 0.541,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1552,
      "y": 1813,
      "width": 42,
      "height": 43,
      "kind": "gate",
      "gate": "not",
      "code": "18D",
      "score": 0.58,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1254,
      "y": 1899,
      "width": 38,
      "height": 47,
      "kind": "gate",
      "gate": "not",
      "code": "21D",
      "score": 0.468,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1061,
      "y": 497,
      "width": 35,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "7E",
      "score": 0.519,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2661,
      "y": 260,
      "width": 34,
      "height": 52,
      "kind": "gate",
      "gate": "nand",
      "code": "21D",
      "score": 0.591,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1385,
      "y": 1729,
      "width": 41,
      "height": 43,
      "kind": "gate",
      "gate": "not",
      "code": "7E",
      "score": 0.645,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1173,
      "y": 2206,
      "width": 32,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "code": "25A",
      "score": 0.582,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 670,
      "y": 403,
      "width": 38,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "code": "26C",
      "score": 0.572,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 975,
      "y": 1415,
      "width": 38,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "code": "23H",
      "score": 0.631,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2522,
      "y": 579,
      "width": 32,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "21D",
      "score": 0.5,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1473,
      "y": 1778,
      "width": 29,
      "height": 59,
      "kind": "gate",
      "gate": "nor",
      "code": "12F",
      "score": 0.563,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 670,
      "y": 488,
      "width": 38,
      "height": 45,
      "kind": "gate",
      "gate": "not",
      "code": "26E",
      "score": 0.671,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2330,
      "y": 992,
      "width": 38,
      "height": 45,
      "kind": "gate",
      "gate": "not",
      "code": "22H",
      "score": 0.567,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1173,
      "y": 1952,
      "width": 32,
      "height": 53,
      "kind": "gate",
      "gate": "nor",
      "code": "7A",
      "score": 0.72,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1032,
      "y": 1715,
      "width": 36,
      "height": 47,
      "kind": "gate",
      "gate": "nand",
      "code": "7F",
      "score": 0.573,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2248,
      "y": 593,
      "width": 29,
      "height": 57,
      "kind": "gate",
      "gate": "nor",
      "score": 0.586,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1174,
      "y": 2035,
      "width": 30,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "code": "25A",
      "score": 0.492,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2918,
      "y": 961,
      "width": 31,
      "height": 52,
      "kind": "gate",
      "gate": "nor",
      "code": "7C",
      "score": 0.763,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1476,
      "y": 1581,
      "width": 28,
      "height": 57,
      "kind": "gate",
      "gate": "nor",
      "code": "22F",
      "score": 0.724,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1118,
      "y": 372,
      "width": 31,
      "height": 50,
      "kind": "gate",
      "gate": "nor",
      "code": "24E",
      "score": 0.548,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1118,
      "y": 290,
      "width": 31,
      "height": 47,
      "kind": "gate",
      "gate": "nor",
      "code": "24E",
      "score": 0.594,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1427,
      "y": 292,
      "width": 38,
      "height": 37,
      "kind": "gate",
      "gate": "other",
      "code": "29E",
      "score": 0.648,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1420,
      "y": 2078,
      "width": 29,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "code": "3E",
      "type": "74193",
      "readBy": "carried from chip box 44 at 3E, settled by a person",
      "score": 0.52,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 979,
      "y": 571,
      "width": 29,
      "height": 46,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.665,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2671,
      "y": 652,
      "width": 37,
      "height": 36,
      "kind": "gate",
      "gate": "not",
      "code": "11D",
      "score": 0.719,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 980,
      "y": 910,
      "width": 27,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "score": 0.429,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1312,
      "y": 1998,
      "width": 26,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "score": 0.608,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 979,
      "y": 714,
      "width": 29,
      "height": 39,
      "kind": "gate",
      "gate": "nand",
      "code": "2E",
      "type": "74193",
      "readBy": "carried from chip box 40 at 2E, settled by a person",
      "score": 0.34,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1682,
      "y": 283,
      "width": 104,
      "height": 389,
      "kind": "chip",
      "code": "4G",
      "type": "7411",
      "score": 0.403,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1217,
      "y": 282,
      "width": 99,
      "height": 401,
      "kind": "chip",
      "code": "26G",
      "type": "7451",
      "score": 0.511,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2629,
      "y": 276,
      "width": 91,
      "height": 405,
      "kind": "chip",
      "code": "6G",
      "type": "7411",
      "score": 0.494,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2157,
      "y": 291,
      "width": 99,
      "height": 367,
      "kind": "chip",
      "code": "4H",
      "type": "7411",
      "score": 0.497,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 751,
      "y": 306,
      "width": 95,
      "height": 352,
      "kind": "chip",
      "code": "2H",
      "type": "7411",
      "score": 0.394,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2633,
      "y": 737,
      "width": 91,
      "height": 314,
      "kind": "chip",
      "code": "16G",
      "type": "74166",
      "score": 0.441,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1696,
      "y": 754,
      "width": 93,
      "height": 280,
      "kind": "chip",
      "code": "14G",
      "type": "7411",
      "score": 0.521,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1225,
      "y": 1196,
      "width": 90,
      "height": 252,
      "kind": "chip",
      "code": "9C",
      "type": "7496",
      "score": 0.465,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 760,
      "y": 1194,
      "width": 83,
      "height": 255,
      "kind": "chip",
      "code": "10G",
      "type": "7411",
      "score": 0.308,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3068,
      "y": 2149,
      "width": 69,
      "height": 132,
      "kind": "chip",
      "code": "11B",
      "score": 0.303,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2405,
      "y": 1710,
      "width": 76,
      "height": 72,
      "kind": "chip",
      "code": "26E",
      "score": 0.379,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1888,
      "y": 1801,
      "width": 60,
      "height": 81,
      "kind": "gate",
      "gate": "and",
      "score": 0.328,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3107,
      "y": 1764,
      "width": 62,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "21D",
      "score": 0.555,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1316,
      "y": 1183,
      "width": 68,
      "height": 55,
      "kind": "gate",
      "gate": "or",
      "code": "23C",
      "score": 0.315,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2724,
      "y": 921,
      "width": 69,
      "height": 51,
      "kind": "gate",
      "gate": "other",
      "code": "1C",
      "score": 0.311,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3201,
      "y": 750,
      "width": 68,
      "height": 49,
      "kind": "gate",
      "gate": "other",
      "code": "21C",
      "score": 0.354,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1806,
      "y": 1848,
      "width": 72,
      "height": 46,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "17D",
      "score": 0.573,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2255,
      "y": 843,
      "width": 69,
      "height": 46,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.308,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1313,
      "y": 938,
      "width": 69,
      "height": 41,
      "kind": "gate",
      "gate": "other",
      "code": "13C",
      "score": 0.483,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1522,
      "y": 1999,
      "width": 64,
      "height": 44,
      "kind": "gate",
      "gate": "nand",
      "code": "21A",
      "score": 0.318,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 841,
      "y": 773,
      "width": 66,
      "height": 42,
      "kind": "gate",
      "gate": "other",
      "code": "21C",
      "score": 0.326,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1314,
      "y": 768,
      "width": 64,
      "height": 43,
      "kind": "gate",
      "gate": "other",
      "code": "21C",
      "score": 0.321,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2236,
      "y": 2150,
      "width": 58,
      "height": 47,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "score": 0.354,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2661,
      "y": 2107,
      "width": 83,
      "height": 32,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "11D",
      "score": 0.375,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2397,
      "y": 1999,
      "width": 48,
      "height": 54,
      "kind": "gate",
      "gate": "and",
      "code": "31E",
      "score": 0.657,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1316,
      "y": 515,
      "width": 61,
      "height": 40,
      "kind": "gate",
      "gate": "other",
      "code": "31C",
      "score": 0.391,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3147,
      "y": 1450,
      "width": 37,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "11E",
      "score": 0.672,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2505,
      "y": 1686,
      "width": 58,
      "height": 40,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5D",
      "type": "7474",
      "readBy": "carried from chip box 47 at 5D, settled by a person",
      "score": 0.354,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2121,
      "y": 2133,
      "width": 40,
      "height": 58,
      "kind": "gate",
      "gate": "nor",
      "code": "22F",
      "score": 0.701,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2505,
      "y": 1720,
      "width": 37,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "5D",
      "type": "7474",
      "readBy": "carried from chip box 47 at 5D, settled by a person",
      "score": 0.391,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1952,
      "y": 2177,
      "width": 51,
      "height": 42,
      "kind": "gate",
      "gate": "and",
      "code": "15D",
      "score": 0.704,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2425,
      "y": 1816,
      "width": 36,
      "height": 45,
      "kind": "gate",
      "gate": "buffer",
      "code": "26E",
      "score": 0.308,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 638,
      "y": 533,
      "width": 38,
      "height": 42,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "score": 0.554,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1112,
      "y": 1035,
      "width": 34,
      "height": 46,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "score": 0.566,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 644,
      "y": 1459,
      "width": 34,
      "height": 46,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "score": 0.656,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1577,
      "y": 611,
      "width": 40,
      "height": 39,
      "kind": "gate",
      "gate": "nand",
      "code": "16E",
      "score": 0.751,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1846,
      "y": 1958,
      "width": 32,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "score": 0.414,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1110,
      "y": 783,
      "width": 38,
      "height": 38,
      "kind": "gate",
      "gate": "nand",
      "code": "11E",
      "score": 0.56,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 644,
      "y": 1042,
      "width": 35,
      "height": 39,
      "kind": "gate",
      "gate": "nand",
      "code": "11H",
      "score": 0.388,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 644,
      "y": 1292,
      "width": 36,
      "height": 37,
      "kind": "gate",
      "gate": "nand",
      "code": "11F",
      "score": 0.532,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1115,
      "y": 1461,
      "width": 37,
      "height": 35,
      "kind": "gate",
      "gate": "nand",
      "code": "1E",
      "score": 0.526,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 645,
      "y": 1379,
      "width": 33,
      "height": 39,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "score": 0.484,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2053,
      "y": 607,
      "width": 34,
      "height": 37,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "score": 0.753,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1576,
      "y": 444,
      "width": 34,
      "height": 35,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "score": 0.596,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1611,
      "y": 1329,
      "width": 33,
      "height": 36,
      "kind": "gate",
      "gate": "not",
      "code": "6E",
      "score": 0.36,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 642,
      "y": 789,
      "width": 32,
      "height": 36,
      "kind": "gate",
      "gate": "nand",
      "code": "11H",
      "score": 0.701,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1113,
      "y": 872,
      "width": 31,
      "height": 37,
      "kind": "gate",
      "gate": "nand",
      "code": "11E",
      "score": 0.601,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3001,
      "y": 1026,
      "width": 33,
      "height": 34,
      "kind": "gate",
      "gate": "nand",
      "code": "17H",
      "score": 0.697,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1110,
      "y": 448,
      "width": 32,
      "height": 35,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "score": 0.417,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2052,
      "y": 526,
      "width": 35,
      "height": 32,
      "kind": "gate",
      "gate": "nand",
      "code": "4F",
      "score": 0.538,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1578,
      "y": 362,
      "width": 31,
      "height": 32,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "score": 0.707,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2523,
      "y": 861,
      "width": 29,
      "height": 34,
      "kind": "gate",
      "gate": "nand",
      "code": "17H",
      "score": 0.474,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2050,
      "y": 358,
      "width": 28,
      "height": 32,
      "kind": "gate",
      "gate": "nand",
      "code": "4F",
      "score": 0.668,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 639,
      "y": 454,
      "width": 28,
      "height": 32,
      "kind": "gate",
      "gate": "nand",
      "code": "1H",
      "score": 0.721,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2056,
      "y": 1034,
      "width": 27,
      "height": 33,
      "kind": "gate",
      "gate": "nand",
      "code": "14E",
      "score": 0.63,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3003,
      "y": 859,
      "width": 29,
      "height": 30,
      "kind": "gate",
      "gate": "nand",
      "code": "17H",
      "score": 0.477,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3002,
      "y": 944,
      "width": 30,
      "height": 29,
      "kind": "gate",
      "gate": "nand",
      "code": "17H",
      "score": 0.645,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2522,
      "y": 607,
      "width": 29,
      "height": 29,
      "kind": "gate",
      "gate": "nand",
      "code": "35E",
      "score": 0.703,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1115,
      "y": 956,
      "width": 29,
      "height": 29,
      "kind": "gate",
      "gate": "nand",
      "code": "11E",
      "score": 0.58,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3000,
      "y": 520,
      "width": 28,
      "height": 30,
      "kind": "gate",
      "gate": "nand",
      "code": "4F",
      "score": 0.504,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1583,
      "y": 784,
      "width": 30,
      "height": 28,
      "kind": "gate",
      "gate": "nand",
      "code": "11E",
      "score": 0.591,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 645,
      "y": 1210,
      "width": 25,
      "height": 33,
      "kind": "gate",
      "gate": "nand",
      "code": "11F",
      "score": 0.5,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2520,
      "y": 354,
      "width": 26,
      "height": 31,
      "kind": "gate",
      "gate": "nand",
      "code": "16E",
      "score": 0.645,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3000,
      "y": 605,
      "width": 26,
      "height": 27,
      "kind": "gate",
      "gate": "nand",
      "code": "4F",
      "score": 0.588,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2056,
      "y": 784,
      "width": 26,
      "height": 27,
      "kind": "gate",
      "gate": "nand",
      "code": "14E",
      "score": 0.653,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2057,
      "y": 953,
      "width": 25,
      "height": 28,
      "kind": "gate",
      "gate": "nand",
      "code": "14F",
      "score": 0.669,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 408,
      "y": 2229,
      "width": 26,
      "height": 26,
      "kind": "gate",
      "gate": "nand",
      "code": "26E",
      "score": 0.365,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2057,
      "y": 869,
      "width": 24,
      "height": 27,
      "kind": "gate",
      "gate": "nand",
      "code": "14F",
      "score": 0.599,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1118,
      "y": 1381,
      "width": 22,
      "height": 27,
      "kind": "gate",
      "gate": "nand",
      "code": "1E",
      "score": 0.495,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 647,
      "y": 876,
      "width": 20,
      "height": 29,
      "kind": "gate",
      "gate": "nor",
      "code": "11H",
      "score": 0.621,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 642,
      "y": 373,
      "width": 22,
      "height": 26,
      "kind": "gate",
      "gate": "nand",
      "code": "1H",
      "score": 0.529,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 648,
      "y": 963,
      "width": 19,
      "height": 24,
      "kind": "gate",
      "gate": "nand",
      "code": "11H",
      "score": 0.525,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2525,
      "y": 443,
      "width": 16,
      "height": 24,
      "kind": "gate",
      "gate": "nor",
      "code": "16E",
      "score": 0.479,
      "finder": "det-A, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 429,
      "y": 1861,
      "width": 82,
      "height": 418,
      "kind": "chip",
      "code": "19H",
      "score": 0.931,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2933,
      "y": 345,
      "width": 64,
      "height": 426,
      "kind": "chip",
      "code": "5A",
      "type": "7411",
      "score": 0.78,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2829,
      "y": 1019,
      "width": 83,
      "height": 327,
      "kind": "chip",
      "code": "4B",
      "type": "74273",
      "score": 0.733,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1142,
      "y": 1153,
      "width": 80,
      "height": 330,
      "kind": "chip",
      "code": "8C",
      "score": 0.73,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1481,
      "y": 1710,
      "width": 75,
      "height": 335,
      "kind": "chip",
      "code": "9B",
      "score": 0.856,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2749,
      "y": 1592,
      "width": 83,
      "height": 300,
      "kind": "chip",
      "code": "6B",
      "score": 0.609,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1147,
      "y": 1594,
      "width": 79,
      "height": 289,
      "kind": "chip",
      "code": "8B",
      "score": 0.823,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2357,
      "y": 1155,
      "width": 57,
      "height": 285,
      "kind": "chip",
      "code": "7B",
      "score": 0.732,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1608,
      "y": 442,
      "width": 59,
      "height": 256,
      "kind": "chip",
      "code": "4A",
      "score": 0.625,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 449,
      "y": 465,
      "width": 56,
      "height": 251,
      "kind": "chip",
      "code": "9A",
      "score": 0.743,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2436,
      "y": 442,
      "width": 58,
      "height": 241,
      "kind": "chip",
      "code": "7A",
      "score": 0.726,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1219,
      "y": 474,
      "width": 61,
      "height": 190,
      "kind": "chip",
      "code": "8A",
      "score": 0.47,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 835,
      "y": 483,
      "width": 54,
      "height": 214,
      "kind": "chip",
      "code": "3A",
      "score": 0.781,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2051,
      "y": 474,
      "width": 53,
      "height": 208,
      "kind": "chip",
      "code": "6A",
      "score": 0.631,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2360,
      "y": 1761,
      "width": 61,
      "height": 138,
      "kind": "chip",
      "code": "5B",
      "score": 0.306,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1219,
      "y": 559,
      "width": 60,
      "height": 94,
      "kind": "gate",
      "gate": "buffer",
      "code": "8A",
      "score": 0.301,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2436,
      "y": 543,
      "width": 57,
      "height": 93,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.35,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2357,
      "y": 1285,
      "width": 57,
      "height": 80,
      "kind": "gate",
      "gate": "buffer",
      "code": "7B",
      "score": 0.389,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1227,
      "y": 619,
      "width": 53,
      "height": 85,
      "kind": "gate",
      "gate": "buffer",
      "code": "8A",
      "score": 0.33,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2435,
      "y": 495,
      "width": 61,
      "height": 70,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.371,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2060,
      "y": 668,
      "width": 50,
      "height": 75,
      "kind": "gate",
      "gate": "buffer",
      "code": "6A",
      "score": 0.436,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2425,
      "y": 395,
      "width": 66,
      "height": 54,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.374,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2430,
      "y": 674,
      "width": 64,
      "height": 55,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.328,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2055,
      "y": 449,
      "width": 53,
      "height": 65,
      "kind": "gate",
      "gate": "buffer",
      "code": "6A",
      "score": 0.361,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2429,
      "y": 448,
      "width": 58,
      "height": 59,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.341,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2037,
      "y": 401,
      "width": 66,
      "height": 50,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.332,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 626,
      "y": 1280,
      "width": 39,
      "height": 77,
      "kind": "gate",
      "gate": "nand",
      "code": "26E",
      "score": 0.328,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 833,
      "y": 467,
      "width": 57,
      "height": 52,
      "kind": "gate",
      "gate": "buffer",
      "code": "3A",
      "score": 0.39,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3086,
      "y": 1371,
      "width": 48,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "code": "1D",
      "score": 0.416,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1112,
      "y": 1895,
      "width": 43,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.508,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1829,
      "y": 1426,
      "width": 41,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "score": 0.422,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2886,
      "y": 1539,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "19C",
      "score": 0.476,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1749,
      "y": 1865,
      "width": 41,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "25C",
      "score": 0.444,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2968,
      "y": 1388,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.68,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1750,
      "y": 1689,
      "width": 35,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "19C",
      "score": 0.575,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1747,
      "y": 1599,
      "width": 38,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "score": 0.568,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1305,
      "y": 1110,
      "width": 41,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "score": 0.522,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1745,
      "y": 1191,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "score": 0.316,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1280,
      "y": 1547,
      "width": 36,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "score": 0.609,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1311,
      "y": 1358,
      "width": 32,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "score": 0.64,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1752,
      "y": 1361,
      "width": 37,
      "height": 49,
      "kind": "gate",
      "gate": "nor",
      "code": "11B",
      "score": 0.57,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1308,
      "y": 1194,
      "width": 36,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "score": 0.56,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 642,
      "y": 1157,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "score": 0.663,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1308,
      "y": 1278,
      "width": 36,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "score": 0.597,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 451,
      "y": 1312,
      "width": 29,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "score": 0.501,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2969,
      "y": 1476,
      "width": 31,
      "height": 52,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.564,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1751,
      "y": 1949,
      "width": 36,
      "height": 43,
      "kind": "gate",
      "gate": "not",
      "code": "7E",
      "score": 0.571,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 451,
      "y": 1171,
      "width": 28,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "code": "2H",
      "score": 0.572,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 655,
      "y": 418,
      "width": 90,
      "height": 88,
      "kind": "gate",
      "code": "27A",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 27A 75110 driver half (WD unit 0); 75110 not in chip catalogue - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 655,
      "y": 615,
      "width": 90,
      "height": 88,
      "kind": "gate",
      "code": "27A",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 27A 75110 driver half (WRITECL unit 0) - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 1513,
      "y": 418,
      "width": 88,
      "height": 88,
      "kind": "gate",
      "code": "25A",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 25A 75110 driver half (WD unit 1) - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 1513,
      "y": 615,
      "width": 88,
      "height": 88,
      "kind": "gate",
      "code": "25A",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 25A 75110 driver half (WRITECL unit 1) - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 2346,
      "y": 418,
      "width": 85,
      "height": 88,
      "kind": "gate",
      "code": "17A",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 17A 75110 driver half (WD unit 2) - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 2346,
      "y": 612,
      "width": 85,
      "height": 88,
      "kind": "gate",
      "code": "17A",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 17A 75110 driver half (WRITECL unit 2) - Claude, 2026-12-23"
    },
    {
      "source": 2,
      "x": 535,
      "y": 690,
      "width": 85,
      "height": 140,
      "kind": "chip",
      "code": "1D",
      "type": "7474",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 1D 74LS74 half (OSC4 unit 0) - Claude, 2026-12-23"
    },
    {
      "source": 2,
      "x": 535,
      "y": 965,
      "width": 85,
      "height": 170,
      "kind": "chip",
      "code": "1D",
      "type": "7474",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 1D 74LS74 half (RESET0) - Claude, 2026-12-23"
    },
    {
      "source": 2,
      "x": 1313,
      "y": 688,
      "width": 85,
      "height": 167,
      "kind": "chip",
      "code": "1E",
      "type": "7474",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 1E 74LS74 half (1SC4 unit 1) - Claude, 2026-12-23"
    },
    {
      "source": 2,
      "x": 1313,
      "y": 963,
      "width": 85,
      "height": 172,
      "kind": "chip",
      "code": "1E",
      "type": "7474",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 1E 74LS74 half (RESET1) - Claude, 2026-12-23"
    },
    {
      "source": 2,
      "x": 2090,
      "y": 685,
      "width": 85,
      "height": 170,
      "kind": "chip",
      "code": "1C",
      "type": "7474",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 1C 74LS74 half (2SC4 unit 2) - Claude, 2026-12-23"
    },
    {
      "source": 2,
      "x": 2090,
      "y": 963,
      "width": 85,
      "height": 172,
      "kind": "chip",
      "code": "1C",
      "type": "7474",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 1C 74LS74 half (RESET2) - Claude, 2026-12-23"
    },
    {
      "source": 2,
      "x": 373,
      "y": 1765,
      "width": 32,
      "height": 90,
      "kind": "gate",
      "code": "6C",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 6C 3-input gate (TRANSF, START, U0) - Claude, 2026-12-23"
    },
    {
      "source": 2,
      "x": 1145,
      "y": 1765,
      "width": 40,
      "height": 90,
      "kind": "gate",
      "code": "6C",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 6C 3-input gate (TRANSF, START, U1) - Claude, 2026-12-23"
    },
    {
      "source": 2,
      "x": 1645,
      "y": 1820,
      "width": 30,
      "height": 80,
      "kind": "gate",
      "code": "6E",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "finder missed 6E gate (ST1 unit 1) - Claude, 2026-12-23"
    }
  ]
}
