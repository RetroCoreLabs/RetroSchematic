{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2026-11-30T00:56:21Z"
  },
  "sheet": {
    "id": "3094",
    "title": "N-100 ETHERNET IF II",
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
  }
}
