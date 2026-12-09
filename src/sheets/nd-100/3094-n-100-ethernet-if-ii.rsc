{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-12-09T09:57:10Z"
  },
  "sheet": {
    "id": "3094",
    "title": "N-100 ETHERNET IF II",
    "machine": "ND-100",
    "bus": "nd-100",
    "company": "Norsk Data A.S.",
    "source": {
      "document": "ND-324534-G1-EN Ethernet II Schematic Circuit Diagrams.pdf (5 sheets; the PDF is kept outside this repository, its pages are stored as sources); facts from the ND manuals, SINTRAN and the emulators named in the io section"
    },
    "note": "Card file: facts, and the 5 sheets of the ND schematic as sources (not read yet)."
  },
  "parts": [],
  "gates": [],
  "nets": [],
  "board": {
    "number": "3094",
    "partNumber": "324534",
    "title": "N-100 Ethernet If II",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "Ethernet interface version II, 10Mb LANCE. Using 18 pieces of DRAM chips for local memory (8 bits words + 1 parity bit), 262144 x 1 bit x 18 pieces (total 576 KB).",
    "printVersion": "G",
    "ecoVersion": "M",
    "printVersions": [
      {
        "print": "B",
        "eco": "M"
      },
      {
        "print": "C",
        "eco": "M"
      },
      {
        "print": "E",
        "eco": "M"
      },
      {
        "print": "G",
        "eco": "M"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 367,
        "heightMm": 280
      },
      "layers": 4
    },
    "releaseDate": "27. Mar. 1989",
    "leds": [
      {
        "id": "EXT-POWER",
        "color": "yellow",
        "text": "EXT-POWER (yellow) - tranceiver power on"
      },
      {
        "id": "MCYC",
        "color": "yellow",
        "text": "MCYC (yellow) - active memory cycle"
      },
      {
        "id": "HALT",
        "color": "red",
        "text": "HALT (red) - MC68000 halt"
      },
      {
        "id": "RESET",
        "color": "red",
        "text": "RESET (red) - MC68000 reset"
      },
      {
        "id": "PARITY-ERROR",
        "color": "red",
        "text": "PARITY-ERROR (red) - parity error"
      }
    ],
    "switches": [
      {
        "id": "TH1",
        "text": "TH1 - Device number"
      },
      {
        "id": "TH2",
        "text": "TH2 - Bank, (L) lower limit memory address switch"
      },
      {
        "id": "TH3",
        "text": "TH3 - Bank, (M) lower limit memory address switch"
      }
    ],
    "connectors": [
      {
        "id": "J13",
        "text": "J13 - Console/Trace terminal"
      },
      {
        "id": "A",
        "text": "(A) Ethernet drop cable"
      },
      {
        "id": "B",
        "text": "(B) Not used"
      },
      {
        "id": "C",
        "text": "(C) Standard ND-100 system bus"
      }
    ],
    "chipset": [
      {
        "name": "08900A"
      },
      {
        "name": "08901A"
      },
      {
        "name": "45200A"
      },
      {
        "name": "45300B"
      },
      {
        "name": "45400C"
      },
      {
        "name": "45500C"
      },
      {
        "name": "45501A"
      },
      {
        "name": "45502A"
      },
      {
        "name": "AM7990",
        "description": "LANCE",
        "url": "http://sintran.com/library/libother/extern/AM7990.pdf"
      },
      {
        "name": "AAA2800",
        "description": "DRAM x 18 pieces",
        "url": "http://sintran.com/library/libother/extern/AAA2800.pdf"
      },
      {
        "name": "HM51258",
        "description": "DRAM x 18 pieces",
        "url": "http://sintran.com/library/libother/extern/HM51258.pdf"
      },
      {
        "name": "MC68000",
        "description": "Microprocessor",
        "url": "http://sintran.com/library/libother/extern/MC68000UM.pdf"
      },
      {
        "name": "MC68901",
        "description": "MFP",
        "url": "http://sintran.com/library/libother/extern/MC68901.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "3094-n-100-ethernet-if-ii-files/sources/3094-p-01.png",
      "title": "3094 sheet 1 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2024); stored here at the owner's request (2026-12-09).",
      "original": {
        "file": "ND-324534-G1-EN Ethernet II Schematic Circuit Diagrams.pdf",
        "pdfPage": 1,
        "dpi": 300
      }
    },
    {
      "file": "3094-n-100-ethernet-if-ii-files/sources/3094-p-02.png",
      "title": "3094 sheet 2 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2024); stored here at the owner's request (2026-12-09).",
      "original": {
        "file": "ND-324534-G1-EN Ethernet II Schematic Circuit Diagrams.pdf",
        "pdfPage": 2,
        "dpi": 300
      }
    },
    {
      "file": "3094-n-100-ethernet-if-ii-files/sources/3094-p-03.png",
      "title": "3094 sheet 3 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2024); stored here at the owner's request (2026-12-09).",
      "original": {
        "file": "ND-324534-G1-EN Ethernet II Schematic Circuit Diagrams.pdf",
        "pdfPage": 3,
        "dpi": 300
      }
    },
    {
      "file": "3094-n-100-ethernet-if-ii-files/sources/3094-p-04.png",
      "title": "3094 sheet 4 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2024); stored here at the owner's request (2026-12-09).",
      "original": {
        "file": "ND-324534-G1-EN Ethernet II Schematic Circuit Diagrams.pdf",
        "pdfPage": 4,
        "dpi": 300
      }
    },
    {
      "file": "3094-n-100-ethernet-if-ii-files/sources/3094-p-05.png",
      "title": "3094 sheet 5 of 5",
      "note": "Scan by Jonny Oddene for Sintran Data (2024); stored here at the owner's request (2026-12-09).",
      "original": {
        "file": "ND-324534-G1-EN Ethernet II Schematic Circuit Diagrams.pdf",
        "pdfPage": 5,
        "dpi": 300
      }
    }
  ],
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324534-B1.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324534-B2.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324534-C1.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324534-C2.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324534-E1.jpg",
        "side": "component",
        "version": "E",
        "caption": "Component side, PCB version E"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324534-E2.jpg",
        "side": "solder",
        "version": "E",
        "caption": "Solder side, PCB version E"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324534-G1.jpg",
        "side": "component",
        "version": "G",
        "caption": "Component side, PCB version G"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324534-G2.jpg",
        "side": "solder",
        "version": "G",
        "caption": "Solder side, PCB version G"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      },
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the research on the ND-100 cards emulated in RetroCore and nd100x; no drawing of ours and no original schematic in the repository. The catalogue has 2 boards with card number 3094 (part numbers 324534, 350134); the board section is the first."
  },
  "io": {
    "summary": "Card 3094 - N-100 Ethernet If II  (ND-100 side only)",
    "role": "device",
    "addresses": [
      {
        "range": "140360-140363",
        "ident": "140034",
        "levels": "12",
        "source": "ND-12.055.1 Table 3 (section 3.2, page 56); S4 10004 140360, S4 63661 8ETR1; 140034; TPE on a real ND-110 (RC NDBusEthernetII.cs:4881: 140360B, ident 140034B, log dev 2240B, bank 30B)",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "140364-140367",
        "ident": "140035",
        "levels": "12",
        "source": "Table 3; S4 10019, S4 63662",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "140370-140373",
        "ident": "140036",
        "levels": "12",
        "source": "Table 3; S4 10034",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "140374-140377",
        "ident": "140037",
        "levels": "12",
        "source": "Table 3",
        "confidence": "proven",
        "status": "PROVEN (no SINTRAN datafield in this listing)",
        "note": "Addressing"
      }
    ],
    "registers": [
      {
        "offset": "0",
        "iox": "140360",
        "access": "read",
        "name": "status register",
        "source": "RC: ReadDataRegister falls through to status (RC :1621-1631, Shared :347-348); NX: :368-370; SINTRAN: RP-P2-PIOC.NPL:190, 309, 341 T:=HDEV; *IOXT; SHA ZIN SHR 10 (bank number); manual: ND-12.055.1 page 45: \"plus 0 or 2\"",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "ND-100 registers (IOXT, extended IOX with the address in T)"
      },
      {
        "offset": "1",
        "iox": "140361",
        "access": "write",
        "name": "control register",
        "source": "RC: WriteDataBuffer falls through to control (RC :1724-1728, Shared :384-385); NX: :409-411; SINTRAN: not used (SINTRAN uses +3); manual: page 44: \"plus 1 or 3\"",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "ND-100 registers (IOXT, extended IOX with the address in T)"
      },
      {
        "offset": "2",
        "iox": "140362",
        "access": "read",
        "name": "status register",
        "source": "RC: RC :1631; NX: :370; manual: page 45",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "ND-100 registers (IOXT, extended IOX with the address in T)"
      },
      {
        "offset": "3",
        "iox": "140363",
        "access": "write",
        "name": "control register",
        "source": "RC: RC :1728; NX: :411; SINTRAN: RP-P2-PIOC.NPL:323, 346-347, 412, 450; MP-P2-PIOC-DRIV.NPL:241, 476, 561, 579 T:=HDEV+3; *IOXT; manual: page 44",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "ND-100 registers (IOXT, extended IOX with the address in T)"
      }
    ],
    "facts": [
      {
        "text": "Research summary row: 3094 Ethernet II; IOX at the default setting 140360-140363 (thumbwheel 0); ident 140034 (thumbwheel 0); level 12; DMA shared memory; RetroCore NDBusEthernetII + NDBusEthernetIIHle; nd100x ethernet",
        "source": "the detailed tables below",
        "confidence": "unknown"
      },
      {
        "text": "Identity: card number: 3094; ND part number: 324534; pcb.json title: N-100 Ethernet If II; ndSystem: 100; photos: 6/8; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324534.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Identity: card number: 3094; ND part number: 350134; pcb.json title: N-100 F16 Ethernet If II; ndSystem: 100; photos: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-350134.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Identity: card number: (backwiring); ND part number: 325535; pcb.json title: ND-100 backwiring, Ethernet 5000M; ndSystem: other; photos: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-other/nd-325535.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Identity: RC names the card \"Ethernet II 3094\" and cites drawing ND-324534-G1 (NDBusEthernetII.cs:29-33); a copy is",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Identity: at NDInsight\\Installation\\Communication\\Ethernet\\Schema\\ND-324534-G1-EN.pdf. What differs on the F16",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Identity: Older Ethernet (Ethernet I): 3037 N-100 Ethernet Controller (322667, photos 2/4) + 3102 N-100 Ethernet",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Identity: Master (324002, photos 2/4). Described by ND-12.029 \"Ethernet Interface Hardware Description\" (ND-40.004.7",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Identity: lines 2097-2099, 4875) - NOT on disk. Emulated by neither emulator.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: RetroCore, 68000 firmware card: RC\\NDBusEthernetII.cs (ctor 497-594, IOX read 1614-1713, write",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: 1714-~1945, IDENT 2111-2135, Register enum 2377). Wired ND100Machine.cs:435-451 (ETH n, n = 0-3).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: RetroCore, native model (no 68000): RC\\EthernetII\\NDBusEthernetIIShared.cs (Register enum 42-48, ctor",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: 72-103, read 338-375, write 377-472, IDENT 474-482) + RC\\EthernetII\\NDBusEthernetIIHle.cs:860. Wired",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: ND100Machine.cs:453-470 (ETHHLE n).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: nd100x: NX ethernet/device_ethernet.c (read 359-394, write 398-488, ident 491-506, create 784-846),",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: device_ethernet.h:40-50. Built only with ND100X_WITH_ETHERNET (NX devicemanager.c:35).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: Level 12 to the ND-100: ND-12.055.1 section 2.4.6 (page 43) - PROVEN; SINTRAN ident table ITE12 (S4 63653-63664).",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Addressing: Memory bank: thumbwheels 7J (high) and 9J; bank number is a multiple of 4, 512 KB window",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: (ND-12.055.1 Table 2, page 55; status bits 8-9 always 0, page 45) - PROVEN. DMA: no ND-100 DMA; the",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Addressing: ND-100 reads and writes the card DRAM as a memory bank (section 2.4.1, page 31) - PROVEN.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Addressing: All three emulator classes use 12J 0-3 -> the table above (RC :497-539, Shared :72-103, NX :786-823) - match.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: Bank: RC 68K card = strap value or 16 + 4 x 12J (RC :570-578); RC native = 16 + 4 x 12J, no strap",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: (Shared :103); NX = strap or 16 + 4 x 12J (NX :844-846). The default is an emulator choice (RC :545-549",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: says so); a real ND-110 ran with bank 30 octal (TPE listing above).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: CONFLICT: NDInsight Installation\\Communication\\Ethernet\\Schema\\Analysis\\EthII-hardware-highlevel.md",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: lines 30, 41, 52, 114 say the ident codes are 2240-2243 octal. The manual (Table 3) and the real TPE",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: listing give ident 140034; 2240 is the SINTRAN logical device number in that listing.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): Control register bits (ND-12.055.1 page 44, PROVEN): 0 enable SCIP interrupt (card -> ND-100 level 12);",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): 2 ND interrupt (ND-100 -> card); 3 start OPCOM (ND-100 -> card level 6); 4 reset; 5 halt; 6 power low;",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): 8 disable check bit (parity write off); 1, 7, 9-15 not used. Master clear sets reset and halt.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): SINTRAN: 60 = reset + halt (RP-P2-PIOC.NPL:323, 346), 0 = start (:347), 11 = bits 0 + 3 (:412),",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): BONE BNDC = bit 2 (BNDC = 2, K03 1571), BONE BENA = bit 0 (BENA = 0, K03 1570), PWCR BIT 5 = halt",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): (MP-P2-PIOC-DRIV.NPL:532) - MATCHES-SINTRAN too. All three emulator classes decode the same bits",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): (RC :1766-1779, Shared :400-413, NX :412-424).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): Status register bits (page 45, PROVEN): 15-8 bank number (8-9 always 0); 6 memory is 512 KB (always 0);",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): 5 halt; 4 reset active; 2 interrupt set for ND-100 on level 12; 0 interrupt enabled onto ND-100 bus.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): All three emulators return the same bits (RC :1634-1657, Shared :349-365, NX :371-387).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): Emulator-only behaviour (from schematic-reading notes \"M2\", \"M3\", \"M7\", \"A9\", not from the manual):",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): bit 2 written = one doorbell pulse per write; bit 3 re-triggers OPCOM on every write with bit 3 = 1;",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): a pending card interrupt (RFT latch) survives control writes and is cleared only by IDENT / reset; IDENT",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): clears both the latch and the enable (bit 0). RC :2113-2120 records an internal CONFLICT: a schematic",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): review (A1) says IDENT should clear only the latch, but doing that broke TPE tests, so it was reverted.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): 68000-side registers (name only, not part of the ND-100 interface): MFP at EF00C0, ETHSTAT EF00B8,",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): LANRESET EF00B0, XCVPW EF00A8, LANCE EF00A0 (RDP) / EF00A2 (RAP), SCIP EF0080 (a write interrupts the",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): ND-100 on level 12), EAREN EF0060, MERRSTAT EF0040, MODCR EF0020, PROFF EF0010; RAM image F80000-FFFFFF is",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100 registers (IOXT, extended IOX with the address in T): the area the ND-100 sees (ND-12.055.1 section 2.4.3, pages 36-40; hex addresses).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      }
    ],
    "conflicts": [
      {
        "what": "io-devices.json: Ethernet II registers +0, +1, +2",
        "sides": [
          {
            "text": "+0 and +2 read the status register, +1 and +3 write the control register",
            "source": "our register table; ND-12.055.1 Ethernet II Controller, pages 44-45 (NDInsight Reference-Manuals/Devices)",
            "confidence": "proven"
          },
          {
            "text": "+0 data low, +1 data high, +2 address register (68000 local memory window), all read/write",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      },
      {
        "what": "io-devices.json: Ethernet II control bits 1-3",
        "sides": [
          {
            "text": "bit 1 not used, bit 2 ND interrupt, bit 3 start OPCOM (also 4 reset, 5 halt, 6 power low, 8 disable check bit)",
            "source": "ND-12.055.1 Ethernet II Controller, pages 44-45 (NDInsight Reference-Manuals/Devices) (control register table)",
            "confidence": "proven"
          },
          {
            "text": "bit 1 Reset 68000 CPU, bit 2 Bank select, bit 3 Ready",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      }
    ],
    "documents": [
      "ND-12.055.1 EN Ethernet II Controller (Reference-Manuals\\Devices\\): sections 2.4.3, 2.4.6, 3.2 (Tables 2 and 3). On disk.",
      "ND-60.197.01 EN Ethernet Basic Software Programmer Guide (Reference-Manuals\\). On disk, not needed for registers.",
      "ND-830005.3 chapter 14 PIOC-ETHER (test program, no register detail).",
      "Drawing ND-324534-G1 (NDInsight\\Installation\\Communication\\Ethernet\\Schema\\ND-324534-G1-EN.pdf), analysis notes in ...\\Schema\\Analysis\\ (AI-written).",
      "SINTRAN drives the Ethernet II with the PIOC driver: datafields ETRN1-3 (S4 10002-10034, PITIM;0;-2;140360;PDRIV;PDRIV).",
      "nd100-definitions specs/io-devices.json (owner's device list, read only, no source given for any fact): compared 2026-11-30, see docs/IO-DEVICES-COMPARE.md."
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 2546,
      "y": 1251,
      "width": 81,
      "height": 406,
      "kind": "chip",
      "score": 0.65,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2247,
      "y": 1863,
      "width": 79,
      "height": 350,
      "kind": "chip",
      "score": 0.437,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2539,
      "y": 1741,
      "width": 92,
      "height": 218,
      "kind": "chip",
      "score": 0.3,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2608,
      "y": 340,
      "width": 67,
      "height": 292,
      "kind": "chip",
      "score": 0.46,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1239,
      "y": 831,
      "width": 77,
      "height": 254,
      "kind": "chip",
      "score": 0.437,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1625,
      "y": 449,
      "width": 75,
      "height": 241,
      "kind": "chip",
      "score": 0.506,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 297,
      "y": 768,
      "width": 73,
      "height": 235,
      "kind": "chip",
      "score": 0.529,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 286,
      "y": 1123,
      "width": 58,
      "height": 270,
      "kind": "chip",
      "code": "2F",
      "score": 0.764,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1261,
      "y": 1830,
      "width": 65,
      "height": 240,
      "kind": "chip",
      "code": "8G",
      "type": "7486",
      "score": 0.463,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3215,
      "y": 431,
      "width": 63,
      "height": 223,
      "kind": "chip",
      "type": "7411",
      "score": 0.371,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 288,
      "y": 1587,
      "width": 52,
      "height": 206,
      "kind": "chip",
      "score": 0.816,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 525,
      "y": 2005,
      "width": 58,
      "height": 178,
      "kind": "chip",
      "score": 0.453,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 516,
      "y": 2289,
      "width": 68,
      "height": 67,
      "kind": "gate",
      "gate": "buffer",
      "code": "15B",
      "score": 0.537,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1999,
      "y": 2025,
      "width": 45,
      "height": 90,
      "kind": "gate",
      "gate": "nand",
      "code": "8H",
      "score": 0.72,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2053,
      "y": 1244,
      "width": 58,
      "height": 69,
      "kind": "gate",
      "gate": "and",
      "code": "12A",
      "score": 0.316,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2183,
      "y": 1762,
      "width": 61,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "score": 0.45,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 672,
      "y": 573,
      "width": 58,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "6E",
      "score": 0.439,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1176,
      "y": 324,
      "width": 59,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "score": 0.386,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2065,
      "y": 1075,
      "width": 58,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "27E",
      "score": 0.406,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2064,
      "y": 1160,
      "width": 59,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "27E",
      "score": 0.386,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2601,
      "y": 231,
      "width": 49,
      "height": 71,
      "kind": "gate",
      "gate": "and",
      "score": 0.393,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1917,
      "y": 1089,
      "width": 58,
      "height": 59,
      "kind": "gate",
      "gate": "or",
      "code": "17E",
      "score": 0.444,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 313,
      "y": 2290,
      "width": 60,
      "height": 57,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.579,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1419,
      "y": 2197,
      "width": 45,
      "height": 73,
      "kind": "gate",
      "gate": "and",
      "score": 0.503,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1586,
      "y": 2057,
      "width": 55,
      "height": 58,
      "kind": "gate",
      "gate": "or",
      "code": "2B",
      "score": 0.42,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1593,
      "y": 1938,
      "width": 50,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "27F",
      "score": 0.346,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1295,
      "y": 266,
      "width": 55,
      "height": 56,
      "kind": "gate",
      "gate": "or",
      "score": 0.474,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 279,
      "y": 451,
      "width": 38,
      "height": 77,
      "kind": "gate",
      "gate": "nor",
      "code": "9C",
      "score": 0.311,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2008,
      "y": 1778,
      "width": 52,
      "height": 55,
      "kind": "gate",
      "gate": "and",
      "score": 0.468,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1550,
      "y": 2260,
      "width": 40,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "score": 0.335,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 875,
      "y": 448,
      "width": 32,
      "height": 83,
      "kind": "gate",
      "gate": "nor",
      "code": "25E",
      "score": 0.377,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1558,
      "y": 1603,
      "width": 48,
      "height": 54,
      "kind": "gate",
      "gate": "or",
      "score": 0.369,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 908,
      "y": 1398,
      "width": 52,
      "height": 49,
      "kind": "gate",
      "gate": "or",
      "score": 0.3,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1315,
      "y": 453,
      "width": 38,
      "height": 65,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.429,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 652,
      "y": 519,
      "width": 44,
      "height": 55,
      "kind": "gate",
      "gate": "or",
      "score": 0.328,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1855,
      "y": 1555,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "15F",
      "score": 0.686,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2091,
      "y": 710,
      "width": 38,
      "height": 57,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "score": 0.665,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 224,
      "y": 1822,
      "width": 37,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "score": 0.442,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1174,
      "y": 2142,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "7D",
      "score": 0.637,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2091,
      "y": 622,
      "width": 37,
      "height": 56,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "score": 0.728,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 224,
      "y": 1410,
      "width": 37,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "score": 0.486,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 284,
      "y": 590,
      "width": 36,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "10C",
      "score": 0.65,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1173,
      "y": 1882,
      "width": 36,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "score": 0.666,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 876,
      "y": 209,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "gate": "nor",
      "code": "16B",
      "score": 0.699,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 552,
      "y": 987,
      "width": 36,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "13B",
      "score": 0.626,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 551,
      "y": 504,
      "width": 37,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.563,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1558,
      "y": 281,
      "width": 33,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "12F",
      "score": 0.522,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1944,
      "y": 931,
      "width": 36,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "15F",
      "score": 0.644,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 550,
      "y": 416,
      "width": 38,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.631,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1173,
      "y": 1970,
      "width": 34,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "score": 0.696,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 402,
      "y": 297,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "score": 0.634,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 699,
      "y": 308,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "score": 0.679,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1887,
      "y": 1880,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "2C",
      "score": 0.664,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1678,
      "y": 283,
      "width": 34,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "13G",
      "score": 0.54,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1410,
      "y": 2041,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "4E",
      "score": 0.572,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1233,
      "y": 562,
      "width": 33,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "score": 0.664,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1173,
      "y": 1737,
      "width": 35,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "score": 0.661,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 167,
      "y": 2238,
      "width": 37,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "score": 0.641,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 877,
      "y": 315,
      "width": 32,
      "height": 53,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "score": 0.66,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3166,
      "y": 1674,
      "width": 30,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "score": 0.579,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2005,
      "y": 1898,
      "width": 34,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "code": "8H",
      "score": 0.693,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1441,
      "y": 285,
      "width": 31,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "score": 0.738,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2538,
      "y": 749,
      "width": 34,
      "height": 42,
      "kind": "gate",
      "gate": "buffer",
      "code": "7F",
      "score": 0.353,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3256,
      "y": 1532,
      "width": 28,
      "height": 44,
      "kind": "gate",
      "gate": "nand",
      "score": 0.517,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1354,
      "y": 166,
      "width": 78,
      "height": 483,
      "kind": "chip",
      "code": "7D",
      "score": 0.888,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1356,
      "y": 560,
      "width": 71,
      "height": 394,
      "kind": "chip",
      "code": "7C",
      "score": 0.88,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3064,
      "y": 1214,
      "width": 79,
      "height": 355,
      "kind": "chip",
      "code": "4A",
      "score": 0.453,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 823,
      "y": 1792,
      "width": 115,
      "height": 222,
      "kind": "chip",
      "code": "9D",
      "score": 0.583,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1356,
      "y": 1074,
      "width": 72,
      "height": 322,
      "kind": "chip",
      "code": "9B",
      "score": 0.896,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 831,
      "y": 2052,
      "width": 91,
      "height": 254,
      "kind": "chip",
      "code": "6D",
      "score": 0.423,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1717,
      "y": 575,
      "width": 65,
      "height": 316,
      "kind": "chip",
      "score": 0.68,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 651,
      "y": 1048,
      "width": 64,
      "height": 320,
      "kind": "chip",
      "code": "8A",
      "score": 0.856,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 653,
      "y": 1388,
      "width": 60,
      "height": 339,
      "kind": "chip",
      "score": 0.834,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1712,
      "y": 259,
      "width": 68,
      "height": 287,
      "kind": "chip",
      "code": "7A",
      "score": 0.86,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1006,
      "y": 1076,
      "width": 62,
      "height": 309,
      "kind": "chip",
      "code": "8B",
      "score": 0.828,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2425,
      "y": 375,
      "width": 66,
      "height": 285,
      "kind": "chip",
      "code": "3B",
      "score": 0.921,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1840,
      "y": 1091,
      "width": 61,
      "height": 279,
      "kind": "chip",
      "code": "8D",
      "score": 0.74,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2315,
      "y": 1428,
      "width": 56,
      "height": 294,
      "kind": "chip",
      "score": 0.94,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1003,
      "y": 300,
      "width": 61,
      "height": 251,
      "kind": "chip",
      "score": 0.46,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1006,
      "y": 1452,
      "width": 65,
      "height": 220,
      "kind": "chip",
      "code": "6B",
      "score": 0.496,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1363,
      "y": 1474,
      "width": 64,
      "height": 203,
      "kind": "chip",
      "code": "5B",
      "score": 0.845,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1842,
      "y": 1458,
      "width": 57,
      "height": 208,
      "kind": "chip",
      "code": "6C",
      "score": 0.478,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1005,
      "y": 661,
      "width": 65,
      "height": 175,
      "kind": "chip",
      "code": "1C",
      "score": 0.394,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2309,
      "y": 1203,
      "width": 61,
      "height": 154,
      "kind": "chip",
      "score": 0.514,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3048,
      "y": 485,
      "width": 56,
      "height": 127,
      "kind": "chip",
      "score": 0.495,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2312,
      "y": 1248,
      "width": 72,
      "height": 131,
      "kind": "gate",
      "gate": "not",
      "score": 0.315,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 739,
      "y": 877,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "1E",
      "score": 0.481,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2312,
      "y": 1052,
      "width": 55,
      "height": 70,
      "kind": "gate",
      "gate": "and",
      "code": "11B",
      "score": 0.377,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 736,
      "y": 529,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "10E",
      "score": 0.447,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2962,
      "y": 670,
      "width": 58,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "16A",
      "score": 0.486,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3116,
      "y": 665,
      "width": 45,
      "height": 65,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "2B",
      "score": 0.402,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2811,
      "y": 652,
      "width": 33,
      "height": 72,
      "kind": "gate",
      "gate": "nand",
      "code": "7E",
      "score": 0.919,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2719,
      "y": 854,
      "width": 40,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "11E",
      "score": 0.401,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3225,
      "y": 1627,
      "width": 40,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "1E",
      "score": 0.555,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1718,
      "y": 2175,
      "width": 38,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.638,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 344,
      "y": 1687,
      "width": 79,
      "height": 283,
      "kind": "chip",
      "score": 0.511,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 712,
      "y": 2029,
      "width": 82,
      "height": 242,
      "kind": "chip",
      "code": "6E",
      "score": 0.441,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 494,
      "y": 1098,
      "width": 57,
      "height": 275,
      "kind": "chip",
      "code": "15F",
      "score": 0.306,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2323,
      "y": 1873,
      "width": 60,
      "height": 222,
      "kind": "chip",
      "code": "9A",
      "score": 0.604,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2472,
      "y": 1552,
      "width": 49,
      "height": 138,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "2A",
      "score": 0.585,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1153,
      "y": 209,
      "width": 91,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "17B",
      "score": 0.304,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2531,
      "y": 1221,
      "width": 50,
      "height": 99,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "3E",
      "score": 0.645,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2654,
      "y": 1241,
      "width": 60,
      "height": 80,
      "kind": "gate",
      "gate": "and",
      "score": 0.395,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 397,
      "y": 1427,
      "width": 77,
      "height": 58,
      "kind": "gate",
      "gate": "and",
      "score": 0.311,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1162,
      "y": 2293,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "14E",
      "score": 0.478,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3068,
      "y": 1351,
      "width": 60,
      "height": 70,
      "kind": "gate",
      "gate": "or",
      "code": "2A",
      "score": 0.507,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 224,
      "y": 1091,
      "width": 61,
      "height": 68,
      "kind": "gate",
      "gate": "or",
      "code": "5A",
      "score": 0.486,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1736,
      "y": 1341,
      "width": 56,
      "height": 75,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "score": 0.516,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3154,
      "y": 508,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "6E",
      "score": 0.479,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2478,
      "y": 1763,
      "width": 61,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "2A",
      "score": 0.504,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2441,
      "y": 564,
      "width": 64,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "27F",
      "score": 0.534,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2834,
      "y": 1588,
      "width": 59,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "6E",
      "score": 0.491,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2911,
      "y": 731,
      "width": 50,
      "height": 79,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "score": 0.61,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 721,
      "y": 2295,
      "width": 61,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "6E",
      "score": 0.556,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1939,
      "y": 1750,
      "width": 63,
      "height": 59,
      "kind": "gate",
      "gate": "or",
      "score": 0.493,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1724,
      "y": 1619,
      "width": 45,
      "height": 78,
      "kind": "gate",
      "gate": "not",
      "code": "7F",
      "score": 0.371,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2532,
      "y": 243,
      "width": 56,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "2A",
      "score": 0.587,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2332,
      "y": 435,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "2D",
      "score": 0.303,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2532,
      "y": 419,
      "width": 54,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "2A",
      "score": 0.391,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2939,
      "y": 1570,
      "width": 51,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "score": 0.654,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2800,
      "y": 1233,
      "width": 34,
      "height": 96,
      "kind": "gate",
      "gate": "nand",
      "score": 0.33,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3150,
      "y": 934,
      "width": 45,
      "height": 70,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "score": 0.629,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1159,
      "y": 2203,
      "width": 43,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "14E",
      "score": 0.537,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1742,
      "y": 1524,
      "width": 44,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "score": 0.472,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 248,
      "y": 871,
      "width": 34,
      "height": 85,
      "kind": "gate",
      "gate": "nor",
      "code": "13B",
      "score": 0.455,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2774,
      "y": 1260,
      "width": 49,
      "height": 51,
      "kind": "gate",
      "gate": "or",
      "score": 0.44,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2502,
      "y": 2213,
      "width": 35,
      "height": 71,
      "kind": "gate",
      "gate": "nor",
      "score": 0.635,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 460,
      "y": 819,
      "width": 31,
      "height": 78,
      "kind": "gate",
      "gate": "nor",
      "code": "13B",
      "score": 0.568,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 514,
      "y": 222,
      "width": 36,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "19B",
      "score": 0.907,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2854,
      "y": 492,
      "width": 39,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "score": 0.602,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 453,
      "y": 2201,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "13E",
      "score": 0.762,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 605,
      "y": 1613,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "13E",
      "score": 0.733,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1581,
      "y": 1793,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "2F",
      "score": 0.66,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 576,
      "y": 829,
      "width": 39,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "score": 0.623,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 396,
      "y": 1266,
      "width": 39,
      "height": 58,
      "kind": "gate",
      "gate": "nor",
      "score": 0.484,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1045,
      "y": 2104,
      "width": 39,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.546,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2593,
      "y": 1601,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "4E",
      "score": 0.9,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 539,
      "y": 2279,
      "width": 39,
      "height": 57,
      "kind": "gate",
      "gate": "nor",
      "score": 0.532,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1050,
      "y": 2194,
      "width": 37,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "3B",
      "score": 0.609,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1199,
      "y": 328,
      "width": 38,
      "height": 57,
      "kind": "gate",
      "gate": "and",
      "score": 0.469,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2322,
      "y": 620,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.691,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3060,
      "y": 1148,
      "width": 40,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "score": 0.402,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 784,
      "y": 811,
      "width": 36,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "19B",
      "score": 0.765,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1046,
      "y": 1880,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "35B",
      "score": 0.649,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2589,
      "y": 2225,
      "width": 42,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.513,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2295,
      "y": 1224,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "gate": "and",
      "code": "1C",
      "score": 0.502,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2946,
      "y": 557,
      "width": 38,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "score": 0.634,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2709,
      "y": 351,
      "width": 34,
      "height": 57,
      "kind": "gate",
      "gate": "and",
      "code": "22D",
      "score": 0.416,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2443,
      "y": 439,
      "width": 40,
      "height": 47,
      "kind": "gate",
      "gate": "not",
      "code": "27F",
      "score": 0.665,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3064,
      "y": 1010,
      "width": 40,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "score": 0.635,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 905,
      "y": 804,
      "width": 35,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "17B",
      "score": 0.317,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3217,
      "y": 1432,
      "width": 32,
      "height": 52,
      "kind": "gate",
      "gate": "nand",
      "score": 0.627,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2830,
      "y": 731,
      "width": 31,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "score": 0.485,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1274,
      "y": 1712,
      "width": 106,
      "height": 443,
      "kind": "chip",
      "type": "7413",
      "score": 0.443,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 564,
      "y": 1731,
      "width": 101,
      "height": 424,
      "kind": "chip",
      "type": "7413",
      "score": 0.336,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 259,
      "y": 506,
      "width": 94,
      "height": 436,
      "kind": "chip",
      "score": 0.346,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1556,
      "y": 555,
      "width": 95,
      "height": 339,
      "kind": "chip",
      "score": 0.368,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 854,
      "y": 546,
      "width": 90,
      "height": 357,
      "kind": "chip",
      "score": 0.534,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2118,
      "y": 1254,
      "width": 73,
      "height": 248,
      "kind": "chip",
      "code": "25E",
      "type": "7425",
      "score": 0.462,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2117,
      "y": 1653,
      "width": 73,
      "height": 203,
      "kind": "chip",
      "code": "26E",
      "score": 0.498,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3072,
      "y": 1317,
      "width": 62,
      "height": 214,
      "kind": "chip",
      "code": "22A",
      "score": 0.368,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2605,
      "y": 1333,
      "width": 49,
      "height": 134,
      "kind": "chip",
      "code": "23D",
      "score": 0.306,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2891,
      "y": 828,
      "width": 65,
      "height": 69,
      "kind": "gate",
      "gate": "or",
      "code": "1F",
      "score": 0.584,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2773,
      "y": 714,
      "width": 62,
      "height": 59,
      "kind": "gate",
      "gate": "or",
      "score": 0.622,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2892,
      "y": 976,
      "width": 62,
      "height": 59,
      "kind": "gate",
      "gate": "or",
      "code": "1F",
      "score": 0.535,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2479,
      "y": 695,
      "width": 59,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "6E",
      "score": 0.507,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2481,
      "y": 608,
      "width": 56,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "6E",
      "score": 0.525,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2623,
      "y": 645,
      "width": 46,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "score": 0.411,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 917,
      "y": 622,
      "width": 130,
      "height": 447,
      "kind": "chip",
      "score": 0.304,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1483,
      "y": 1122,
      "width": 110,
      "height": 321,
      "kind": "chip",
      "code": "29B",
      "score": 0.332,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2726,
      "y": 992,
      "width": 79,
      "height": 403,
      "kind": "chip",
      "score": 0.396,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 465,
      "y": 570,
      "width": 59,
      "height": 257,
      "kind": "chip",
      "code": "2D",
      "score": 0.649,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 464,
      "y": 353,
      "width": 61,
      "height": 243,
      "kind": "chip",
      "code": "26E",
      "score": 0.552,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 465,
      "y": 1381,
      "width": 59,
      "height": 227,
      "kind": "chip",
      "code": "24B",
      "score": 0.371,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 468,
      "y": 964,
      "width": 58,
      "height": 230,
      "kind": "chip",
      "code": "29F",
      "score": 0.598,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 781,
      "y": 1194,
      "width": 68,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "3D",
      "score": 0.387,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2192,
      "y": 1771,
      "width": 59,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "12E",
      "score": 0.325,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 265,
      "y": 1714,
      "width": 49,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "score": 0.5,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2260,
      "y": 2373,
      "width": 52,
      "height": 58,
      "kind": "gate",
      "gate": "nor",
      "score": 0.322,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 296,
      "y": 1612,
      "width": 42,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "score": 0.598,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3156,
      "y": 253,
      "width": 37,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "score": 0.593,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 912,
      "y": 1425,
      "width": 36,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "score": 0.686,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 797,
      "y": 555,
      "width": 49,
      "height": 39,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.322,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 797,
      "y": 644,
      "width": 49,
      "height": 36,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.301,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2808,
      "y": 284,
      "width": 30,
      "height": 53,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "score": 0.459,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2723,
      "y": 403,
      "width": 29,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "code": "19A",
      "score": 0.578,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 798,
      "y": 410,
      "width": 46,
      "height": 34,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.38,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 799,
      "y": 585,
      "width": 44,
      "height": 35,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.361,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 800,
      "y": 734,
      "width": 43,
      "height": 31,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.343,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 801,
      "y": 382,
      "width": 40,
      "height": 32,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.373,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 801,
      "y": 471,
      "width": 41,
      "height": 30,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.316,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 803,
      "y": 619,
      "width": 36,
      "height": 30,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.328,
      "finder": "det-L3, 2026-12-09",
      "state": "not-checked"
    }
  ]
}
