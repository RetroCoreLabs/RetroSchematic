{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2026-11-30T00:56:18Z"
  },
  "sheet": {
    "id": "3015",
    "title": "N-100 HDLC W/AUTOLOAD",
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
    "number": "3015",
    "partNumber": "322615",
    "title": "N-100 HDLC w/Autoload",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "HDLC with auto load function. Using 16 pieces of SRAM chips, 256 x 1 bit x 16 pieces (total 512 bytes).",
    "printVersion": "S",
    "ecoVersion": "V",
    "printVersions": [
      {
        "print": "C",
        "eco": "V"
      },
      {
        "print": "G",
        "eco": "V"
      },
      {
        "print": "K",
        "eco": "V"
      },
      {
        "print": "S",
        "eco": "V"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 367,
        "heightMm": 280
      },
      "layers": 4
    },
    "switches": [
      {
        "id": "TH1",
        "text": "TH1 - Device number"
      },
      {
        "id": "TH2",
        "text": "TH2 - Autoload device number"
      },
      {
        "id": "TH3",
        "text": "TH3 - Baudrate"
      },
      {
        "text": "Clock enable switches"
      },
      {
        "text": "Load enable switches"
      },
      {
        "text": "Autoload and protocol switches"
      }
    ],
    "connectors": [
      {
        "id": "A",
        "text": "(A) Autoload"
      },
      {
        "id": "B",
        "text": "(B) Communications channel"
      },
      {
        "id": "C",
        "text": "(C) Standard ND-100 system bus"
      }
    ],
    "chipset": [
      {
        "name": "00000B"
      },
      {
        "name": "00001B"
      },
      {
        "name": "00100C"
      },
      {
        "name": "00101C"
      },
      {
        "name": "00102C"
      },
      {
        "name": "00103C"
      },
      {
        "name": "00110C"
      },
      {
        "name": "00111C"
      },
      {
        "name": "00112C"
      },
      {
        "name": "00113C"
      },
      {
        "name": "01900B"
      },
      {
        "name": "02000A"
      },
      {
        "name": "4702",
        "description": "Programmable Bit Rate Generator",
        "url": "http://sintran.com/library/libother/extern/4702.pdf"
      },
      {
        "name": "AM2901",
        "description": "4 bits microprocessor slice x 4 pieces",
        "url": "http://sintran.com/library/libother/extern/AM2901.pdf"
      },
      {
        "name": "COM5025",
        "description": "MPCC",
        "url": "http://sintran.com/library/libother/extern/COM5025.pdf"
      },
      {
        "name": "SCN2652",
        "description": "MPCC",
        "url": "http://sintran.com/library/libother/extern/SCN2652.pdf"
      },
      {
        "name": "SN74201",
        "description": "SRAM - 16 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74201.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322615-C1.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322615-C2.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322615-G1.jpg",
        "side": "component",
        "version": "G",
        "caption": "Component side, PCB version G",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322615-G2.jpg",
        "side": "solder",
        "version": "G",
        "caption": "Solder side, PCB version G",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322615-K1.jpg",
        "side": "component",
        "version": "K",
        "caption": "Component side, PCB version K"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322615-K2.jpg",
        "side": "solder",
        "version": "K",
        "caption": "Solder side, PCB version K"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322615-S1.jpg",
        "side": "component",
        "version": "S",
        "caption": "Component side, PCB version S"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322615-S2.jpg",
        "side": "solder",
        "version": "S",
        "caption": "Solder side, PCB version S"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322615.html",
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
    "summary": "Card 3015 - N-100 HDLC w/Autoload  (and Card 3023 - N-100 Megalink Interface, same register set)",
    "role": "device",
    "addresses": [
      {
        "range": "1640-1657",
        "setting": "3015 HDLC thumbwheel 3 pos 0 / 3023 TH3 0",
        "ident": "150",
        "levels": "12 out, 13 in",
        "dma": "yes",
        "source": "FD 11013 (3015, OCR prints ident \"140\"), FD 11224 (3023: 150), FD 10400 (150); S4 9678 IOX 1640; S4 63624 ITB12+147/HDOF1, S4 63701 ITB13+147/HDIF1; PH-P2-CONFG-TAB.NPL:57 11HDX 1360,1,150",
        "confidence": "proven",
        "status": "PROVEN (the \"140\" on FD 11013 is an OCR error - FD 10400, FD 11224 and SINTRAN all say 150)",
        "note": "Addressing"
      },
      {
        "range": "1660-1677",
        "setting": "pos 1",
        "ident": "151",
        "levels": "12/13",
        "dma": "yes",
        "source": "FD 11014, FD 11225, S4 9725",
        "confidence": "proven",
        "status": "PROVEN (FD 10401 prints \"1660-1667\", OCR error)",
        "note": "Addressing"
      },
      {
        "range": "1700-1717",
        "setting": "pos 2",
        "ident": "152",
        "levels": "12/13",
        "dma": "yes",
        "source": "FD 11015, S4 9772",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "1720-1737",
        "setting": "pos 3",
        "ident": "153",
        "levels": "12/13",
        "dma": "yes",
        "source": "FD 11016, S4 9819",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "1740-1757",
        "setting": "pos 4",
        "ident": "154",
        "levels": "12/13",
        "dma": "yes",
        "source": "FD 11017, S4 9866",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "1760-1777",
        "setting": "pos 5",
        "ident": "155",
        "levels": "12/13",
        "dma": "yes",
        "source": "FD 11018, FD 11229, S4 9913",
        "confidence": "proven",
        "status": "PROVEN - NOT emulated (both emulators stop at 1740)",
        "note": "Addressing"
      },
      {
        "range": "560, 620, 700, 720, 1500, 1520",
        "setting": "3015 pos 6-11 = HASP 1-6",
        "ident": "156-163",
        "levels": "(12/13 for HASP 1, FD 10292)",
        "source": "FD 11019-11024",
        "confidence": "proven",
        "status": "PROVEN - NOT emulated (RC throws, NX refuses)",
        "note": "Addressing"
      },
      {
        "range": "1604-1607 ... 1634-1637 (pos 0 = 1600 not allowed)",
        "setting": "autoload thumbwheel 2, pos 1-7",
        "ident": "no ident",
        "source": "FD D.10 (lines 10995-11007), FD D.14.2",
        "confidence": "proven",
        "status": "PROVEN - NOT emulated",
        "note": "Addressing"
      },
      {
        "range": "0=307.2K, 3=1.2K, 6=9.6K, 7=38.4K, 8=153.6K, 9=76.8K, 11=19.2K, 13=4.8K, 14=2.4K",
        "setting": "baud thumbwheel 1",
        "source": "FD D.10.1 (10971-10985), FD D.14.1; RC HDLC\\Enums.cs:35 TH1Wheel",
        "confidence": "proven",
        "status": "PROVEN, RC matches",
        "note": "Addressing"
      },
      {
        "range": "-",
        "setting": "switches 13A (line type X.21 / computer link / V.35 / V.24), 17G, 26G",
        "source": "FD D.10.2",
        "confidence": "proven",
        "status": "PROVEN, not emulated",
        "note": "Addressing"
      }
    ],
    "registers": [
      {
        "offset": "0",
        "iox": "1640",
        "access": "read",
        "name": "RRDR",
        "meaning": "received character (COM5025 receive data buffer)",
        "source": "RC: NDBusHDLC.cs:479; NX: device_hdlc.c:302; SINTRAN use: X21:740, 777, 968",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (name)",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "1",
        "iox": "1641",
        "access": "write",
        "name": "WPCR",
        "meaning": "parameter control register (COM5025 mode byte)",
        "source": "RC: :586; NX: :404; SINTRAN use: X21:787 (147 \"8 BITS CHAR, STRIP SYNC\"), :812/828 (107 \"BCP MODUS\")",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "2",
        "iox": "1642",
        "access": "read",
        "name": "RRS",
        "meaning": "receiver status (COM5025)",
        "source": "RC: :482; NX: :306; SINTRAN use: X21:736, 971 (as XRRSR)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "3",
        "iox": "1643",
        "access": "write",
        "name": "WSAR",
        "meaning": "sync / station address character",
        "source": "RC: :608; NX: :410; SINTRAN use: X21:789, 813 (252), 830 (377 \"SPECIFY SYNC CHAR\")",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "4",
        "iox": "1644",
        "access": "write",
        "name": "WCHL",
        "meaning": "character length",
        "source": "RC: :485 - handled in the READ path; writes 0 (8 bits) to the chip and ignores the CPU's A value; NX: :310 - same; SINTRAN use: X21:814, 831 write 0 \"CHARACTER LENGTH = 8 BITS\"",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (name); CONFLICT in emulators: the written value is not used. Harmless for SINTRAN (it only writes 0); X21 comment at X21:35 shows 347 was once planned",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "5",
        "iox": "1645",
        "access": "write",
        "name": "WTDR",
        "meaning": "character to send",
        "source": "RC: :611; NX: :416; SINTRAN use: X21:195",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "6",
        "iox": "1646",
        "access": "read",
        "name": "RTSR",
        "meaning": "transmitter status (COM5025)",
        "source": "RC: :497; NX: :315; SINTRAN use: not used by HDRV/X21",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY (name only from SINTRAN)",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "7",
        "iox": "1647",
        "access": "write",
        "name": "WTCR",
        "meaning": "transmitter control (COM5025: TSOM/TEOM etc.)",
        "source": "RC: :615; NX: :422; SINTRAN use: HDRV:439 writes 2 \"SEND EOM\"; X21:227 (1), 1102 (5)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "10",
        "iox": "1650",
        "access": "read",
        "name": "RRTS",
        "meaning": "receiver transfer status (low byte data module, high byte DMA module)",
        "source": "RC: :501-521; NX: :319-337; SINTRAN use: HDRV:340 (HIINT), X21:569, 970",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "11",
        "iox": "1651",
        "access": "write",
        "name": "WRTC",
        "meaning": "receiver transfer control",
        "source": "RC: :619-671; NX: :429-470; SINTRAN use: HDRV:307, 316, 441-442, 493, 551; X21 many",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "12",
        "iox": "1652",
        "access": "read",
        "name": "RTTS",
        "meaning": "transmitter transfer status",
        "source": "RC: :523-543; NX: :339-357; SINTRAN use: HDRV:216 (HOINT), X21:199, 230",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "13",
        "iox": "1653",
        "access": "write",
        "name": "WTTC",
        "meaning": "transmitter transfer control",
        "source": "RC: :673-698; NX: :472-498; SINTRAN use: HDRV:189, 221, 246, 537; X21:228, 769, 1106",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "14",
        "iox": "1654",
        "access": "read",
        "name": "RDMA",
        "meaning": "DMA address, low 16 bits (reads back last WDMA)",
        "source": "RC: :545; NX: :359; SINTRAN use: not used",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY (name from SINTRAN)",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "15",
        "iox": "1655",
        "access": "write",
        "name": "WDMA",
        "meaning": "DMA address, low 16 bits (list pointer / load-dump area)",
        "source": "RC: :700; NX: :500; SINTRAN use: HDRV:185, 309, 508",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "16",
        "iox": "1656",
        "access": "read",
        "name": "RDCR",
        "meaning": "DMA command register; 0 = ready for a new command",
        "source": "RC: :550 (returns command<<8; commands finish at once so it reads 0); NX: :363 same; SINTRAN use: HDRV:187-188, 311-312, 510-511 loop until it reads 0, timeout X=-20/-10",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Register table (offset from the base; default base 1640)"
      },
      {
        "offset": "17",
        "iox": "1657",
        "access": "write",
        "name": "WDCR",
        "meaning": "DMA command (bits 10-8) + high address bits (low bits), starts the command",
        "source": "RC: :707-763; NX: :505-606; SINTRAN use: HDRV:186 (2000\\/D), 310 (1001), 443 (140), 509 (401)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Register table (offset from the base; default base 1640)"
      }
    ],
    "bits": [
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "0",
        "name": "RXDA data available",
        "meaning": "character ready in RRDR; level 13 if WRTC bit 0",
        "access": "read",
        "source": "sources: RC Enums.cs:200; NX .h:124",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY (ND-12.018 quoted in RC). CONFLICT with notes: RC Enums.cs:193-198 and NDInsight Register-Reference.md:88 / Interrupt-Reference.md say SINTRAN HIINT drops the packet \"IF A NBIT 0\"; HIINT (HDRV:340-405, S6 HIINT) has NO test of RRTS bit 0 - it tests XBLDN in the list key (HDRV:372)"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "1",
        "name": "RXSA status available",
        "meaning": "level 13 if WRTC bit 1",
        "access": "read",
        "source": "sources: RC :207; NX :125",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "2",
        "name": "RXA receiver active",
        "meaning": "inside a frame",
        "access": "read",
        "source": "sources: RC :212",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "3",
        "name": "SFR sync/flag received",
        "meaning": "since last read",
        "access": "read",
        "source": "sources: RC :219",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "4",
        "name": "DMA module request",
        "meaning": "always reads 0 (cleared at start of the read)",
        "access": "read",
        "source": "sources: RC :236, NDBusHDLC.cs:508; NX :320",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "5",
        "name": "SD signal detector (109)",
        "meaning": "change gives level 13 if WRTC bit 7",
        "access": "read",
        "source": "sources: RC :254",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "6",
        "name": "DSR / I (107)",
        "meaning": "same",
        "access": "read",
        "source": "sources: RC :272",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "7",
        "name": "RI ring indicator (125)",
        "meaning": "same",
        "access": "read",
        "source": "sources: RC :281",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "8",
        "name": "BE block end (DMA)",
        "access": "read",
        "source": "sources: RC :303",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "9",
        "name": "FE frame end (DMA)",
        "access": "read",
        "source": "sources: RC :322",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "10",
        "name": "LE list end (DMA)",
        "access": "read",
        "source": "sources: RC :332",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "11",
        "name": "EMTY list empty",
        "meaning": "no free receive buffer; SINTRAN stops the device",
        "access": "read",
        "source": "sources: S6 14615 EMTY = 4000; HDRV:352-353",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "12",
        "meaning": "unused",
        "access": "read",
        "source": "sources: RC :356",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "13",
        "name": "X21D",
        "meaning": "X.21 data error",
        "access": "read",
        "source": "sources: S6 14679 HX21D = 15 (bit number), S6 14677 HX21M = 60000 (mask bits 13-14); HDRV:343",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "14",
        "name": "X21S",
        "meaning": "X.21 clear indication (connection broken by DCE)",
        "access": "read",
        "source": "sources: S6 14678 HX21S = 16 (bit number 14); HDRV:347 IF A BIT HX21S",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN. CONFLICT with NDInsight Register-Reference.md:66 which reads HX21S = 0x000E as a mask \"bits 1-3 receiver state (not X.21!)\" - wrong, it is a bit number"
      },
      {
        "register": "RRTS (IOX+10, read) bits",
        "bit": "15",
        "name": "OVERR receiver overrun",
        "access": "read",
        "source": "sources: S6 14614 OVERR = 100000",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (symbol only; not used in HDRV)"
      },
      {
        "register": "WRTC (IOX+11, write) bits",
        "bit": "0",
        "name": "data available IE",
        "meaning": "level 13",
        "access": "write",
        "source": "sources: RC Enums.cs:425",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "WRTC (IOX+11, write) bits",
        "bit": "1",
        "name": "status available IE",
        "meaning": "level 13",
        "access": "write",
        "source": "sources: RC :435",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "WRTC (IOX+11, write) bits",
        "bit": "2",
        "name": "RXE enable receiver",
        "access": "write",
        "source": "sources: RC :445; X21:771 005 C = OFF, X21:1128 304 TAKE CARE OF MODEM STATUS",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (value fits)"
      },
      {
        "register": "WRTC (IOX+11, write) bits",
        "bit": "3",
        "name": "enable receiver DMA",
        "access": "write",
        "source": "sources: RC :455; SINTRAN 1734 includes it",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (value fits)"
      },
      {
        "register": "WRTC (IOX+11, write) bits",
        "bit": "4",
        "name": "DMA module IE",
        "meaning": "level 13",
        "access": "write",
        "source": "sources: RC :467; in 1734",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (value fits)"
      },
      {
        "register": "WRTC (IOX+11, write) bits",
        "bit": "5",
        "name": "device clear / select maintenance (loopback)",
        "access": "write",
        "source": "sources: RC :483; HDRV:442 140 KEEP DTR/C HIGH, HDSIN:491 (140 = maintenance mode), X21:825 40 SET MAINTENANCE MODUS, X21:1084",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "WRTC (IOX+11, write) bits",
        "bit": "6",
        "name": "DTR / C (108)",
        "access": "write",
        "source": "sources: RC :493; X21:1083 100 ... KEEP C ON, X21:864 7 C = OFF",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "WRTC (IOX+11, write) bits",
        "bit": "7",
        "name": "modem status change IE",
        "meaning": "level 13",
        "access": "write",
        "source": "sources: RC :504; X21:925 300 MUST SEE DCE CLEAR REQUEST",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "WRTC (IOX+11, write) bits",
        "bit": "8",
        "name": "block end IE",
        "meaning": "with bit 4",
        "access": "write",
        "source": "sources: RC :514; in 1734",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (value fits)"
      },
      {
        "register": "WRTC (IOX+11, write) bits",
        "bit": "9",
        "name": "frame end IE",
        "meaning": "with bit 4",
        "access": "write",
        "source": "sources: RC :522; in 1734",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (value fits)"
      },
      {
        "register": "WRTC (IOX+11, write) bits",
        "bit": "10",
        "name": "list end IE",
        "access": "write",
        "source": "sources: RC :530",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "WRTC (IOX+11, write) bits",
        "bit": "15",
        "name": "\"always 1 after DUMP\"",
        "access": "write",
        "source": "sources: RC :538",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RTTS (IOX+12, read) bits",
        "bit": "0",
        "name": "TXBE transmit buffer empty",
        "meaning": "level 12 if WTTC bit 0",
        "access": "read",
        "source": "sources: RC Enums.cs:564",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RTTS (IOX+12, read) bits",
        "bit": "1",
        "name": "TXU transmitter underrun",
        "meaning": "error",
        "access": "read",
        "source": "sources: S6 14613 TXUND = 2; HDRV:234 IF A/\\\"SILFO+TXUND\" = 0 = success",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "RTTS (IOX+12, read) bits",
        "bit": "2",
        "name": "TXA transmitter active",
        "access": "read",
        "source": "sources: RC :587",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RTTS (IOX+12, read) bits",
        "bit": "4",
        "name": "DMA module request",
        "meaning": "always reads 0",
        "access": "read",
        "source": "sources: RC :604",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RTTS (IOX+12, read) bits",
        "bit": "6",
        "name": "RFS ready for sending (106)",
        "meaning": "change gives level 12 if WTTC bit 7",
        "access": "read",
        "source": "sources: RC :618",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RTTS (IOX+12, read) bits",
        "bit": "8",
        "name": "BE block end",
        "access": "read",
        "source": "sources: RC :636",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RTTS (IOX+12, read) bits",
        "bit": "9",
        "name": "FE frame end",
        "access": "read",
        "source": "sources: RC :653",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RTTS (IOX+12, read) bits",
        "bit": "10",
        "name": "LE list end",
        "access": "read",
        "source": "sources: RC :671",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RTTS (IOX+12, read) bits",
        "bit": "11",
        "name": "TRFIN transmission finished",
        "access": "read",
        "source": "sources: RC :691",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "RTTS (IOX+12, read) bits",
        "bit": "15",
        "name": "SILFO illegal key / format in transmit list",
        "meaning": "error stop",
        "access": "read",
        "source": "sources: S6 14612 SILFO = 100000; HDRV:234",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "WTTC (IOX+13, write) bits",
        "bit": "0",
        "name": "TXBE IE (level 12)",
        "access": "write",
        "source": "sources: RC Enums.cs:739",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "WTTC (IOX+13, write) bits",
        "bit": "1",
        "name": "underrun IE",
        "access": "write",
        "source": "sources: RC :749",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "WTTC (IOX+13, write) bits",
        "bit": "2",
        "name": "TXE transmitter enable",
        "access": "write",
        "source": "sources: RC :760; X21:1106 134 ENABLE DMA & XMIT, RQTS ON",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "WTTC (IOX+13, write) bits",
        "bit": "3",
        "name": "enable transmitter DMA",
        "access": "write",
        "source": "sources: RC :769; X21:1106",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "WTTC (IOX+13, write) bits",
        "bit": "4",
        "name": "DMA module IE",
        "access": "write",
        "source": "sources: RC :780; X21:1106",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "WTTC (IOX+13, write) bits",
        "bit": "5",
        "name": "half duplex",
        "access": "write",
        "source": "sources: RC :793; HDRV:489-490 CMODI = 40 when HALF",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "WTTC (IOX+13, write) bits",
        "bit": "6",
        "name": "RQTS request to send (105)",
        "access": "write",
        "source": "sources: RC :808; X21:1106 \"RQTS ON\"",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN"
      },
      {
        "register": "WTTC (IOX+13, write) bits",
        "bit": "7",
        "name": "modem status change IE",
        "access": "write",
        "source": "sources: RC :818",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "WTTC (IOX+13, write) bits",
        "bit": "8",
        "name": "block end IE",
        "access": "write",
        "source": "sources: RC :828",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "WTTC (IOX+13, write) bits",
        "bit": "9",
        "name": "frame end IE",
        "access": "write",
        "source": "sources: RC :836; SINTRAN 1134 includes it",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (value fits)"
      },
      {
        "register": "WTTC (IOX+13, write) bits",
        "bit": "10",
        "name": "list end IE",
        "access": "write",
        "source": "sources: RC :844",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "WTTC (IOX+13, write) bits",
        "bit": "15",
        "name": "\"always 1 after DUMP\"",
        "access": "write",
        "source": "sources: RC :851",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "WCHL (IOX+4, write) bits",
        "bit": "0-2",
        "name": "receiver character length",
        "access": "write",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      },
      {
        "register": "WCHL (IOX+4, write) bits",
        "bit": "3-4",
        "name": "not used",
        "access": "write",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      },
      {
        "register": "WCHL (IOX+4, write) bits",
        "bit": "5-7",
        "name": "transmitter character length",
        "meaning": "usually 8 bits each",
        "access": "write",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      },
      {
        "register": "WDCR (IOX+17, write) bits",
        "bit": "0-3",
        "name": "bank bits for 18-bit DMA addressing",
        "access": "write",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      },
      {
        "register": "WDCR (IOX+17, write) bits",
        "bit": "8-10",
        "name": "DMA command",
        "meaning": "0 clear, 1 init, 2 receive start, 3 receive continue, 4 transmit start, 5 dump data, 6 dump registers, 7 load registers",
        "access": "write",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      }
    ],
    "facts": [
      {
        "text": "Research summary row: 3015 HDLC, 3023 Megalink; IOX at the default setting 1640-1657 (pos 0), 1660-1677 (pos 1), up to 1740; HDLC 6 at 1760 is in neither emulator; ident 150, 151, ...; level 12 out / 13 in; DMA yes; RetroCore NDBusHDLC; nd100x hdlc",
        "source": "the detailed tables below",
        "confidence": "unknown"
      },
      {
        "text": "Identity: card number: 3015; ND part number: 322615; pcb.json title: N-100 HDLC w/Autoload; ndSystem: 100; photos present/total: 4/8; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322615.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Identity: card number: 3023; ND part number: 322623; pcb.json title: N-100 Megalink Interface; ndSystem: 100; photos present/total: 4/6; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322623.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Identity: card number: (backwiring); ND part number: xxxxxx; pcb.json title: ND-100 backwiring, HDLC; ndSystem: other; photos present/total: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-other/nd-1bw007.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Identity: card number: (backwiring); ND part number: xxxxxx; pcb.json title: ND-100 backwiring, Megalink; ndSystem: other; photos present/total: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-other/nd-1bw004.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Identity: NORD-10 relatives in pcb.json (not ND-100): 1141 HDLC Data (322075), 1181 HDLC Data (322433),",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Identity: 1151 HDLC DMA Control (322085), 1932 HDLC DMA shadow (322225). Source: scratchpad\\cards100\\pcb-all.tsv.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: RetroCore: class NDBusHDLC, RC\\NDBusHDLC.cs:167 (ctor 230-261, IOX read 471-569, IOX write 577-768).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: Helpers: RC\\HDLC\\Enums.cs (register and bit enums), RC\\HDLC\\Registers.cs, RC\\HDLC\\DMAEngine.cs",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: (commands 201-252), RC\\HDLC\\DMAControlBlocks.cs (buffer descriptor read 361-379), RC\\HDLC\\DCB.cs.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: Wired: Emulated.Machines\\ND\\ND100\\ND100Machine.cs:472-513 (device add HDLC n, always DMA on). Not in",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: the default device list (ND100Memory.cs, checked).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: nd100x: NX hdlc/device_hdlc.c (address table 169-173, read 289-385, write 387-610, ident 613-644,",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: create 684-760), NX hdlc/device_hdlc.h (register enum 38-53, bit layouts 120-257). Added by",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: One class covers both 3015 and 3023 in both emulators; neither models the autoload / remote-load part",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: (IOX 1600-1637) - searched both trees for \"autoload\", \"1604\": only floppy/SCSI hits.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: Interrupt levels: FD 2201-2203 says HDLC input on level 13, HDLC output on level 12 - PROVEN.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Addressing: Emulator parameter vs real wheel: RC and NX take a parameter 1-5 that means wheel POSITION 0-4",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: (RC NDBusHDLC.cs:234-261, NX device_hdlc.c:169-173, 687). The manual numbers the wheel from 0.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: NX devicemanager.c:183-196 looks up the modem only for parameter 1-4, so an HDLC at 1740 has no",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: modem lookup there although hdlc_create_device accepts 5 (EMULATOR-ONLY defect, not fixed - read-only).",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      },
      {
        "text": "Addressing: SINTRAN logical devices: 1360/1361 (HDLC 1 in/out) ... 1372/1373 (HDLC 6), RC NDBusHDLC.cs:101-126,",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: PH-P2-CONFG-TAB.NPL:57-89 - MATCHES-SINTRAN.",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Register table (offset from the base; default base 1640): Names are the SINTRAN symbols (S6 14622-14637, @ICR = each name is one more than the last; the",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Register table (offset from the base; default base 1640): X.21 driver's copies XRRDR..XWDCR = 0..17 are in K03 1449-1464). The ND HDLC manual ND-12.018 is NOT on",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Register table (offset from the base; default base 1640): disk (searched ND (outside the repository), NDInsight, filenames \"12.018\", \"hdlc\"); RetroCore's comments quote it, so text",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Register table (offset from the base; default base 1640): marked \"(ND-12.018 quoted in RC)\" could not be checked against the manual itself.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "RRTS (IOX+10, read) bits: Clear-on-read: RC clears bits 8-12 after the read and keeps 13, 14, 15 (Enums.cs:403, NDBusHDLC.cs:519).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "RRTS (IOX+10, read) bits: NX clears bits 8-14 (device_hdlc.c:327-334) - CONFLICT between the two emulators for bits 13 and 14.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "RRTS (IOX+10, read) bits: No ND source on disk decides it.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WRTC (IOX+11, write) bits: SINTRAN values: 1734 \\/ MAINT /\\ HXDOK = run receiver with DMA (HDRV:315); 100 = DTR only (HDRV:441,",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WRTC (IOX+11, write) bits: 491, 550); 140 = DTR + maintenance (HDRV:442, 491); 0 = device clear (X21:824).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WRTC (IOX+11, write) bits: CONFLICT (maintenance exit): X21:1090 comments A:=100 ... DEVICE CLEAR, OUT OF MAINT.MOD and X21:827",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WRTC (IOX+11, write) bits: A:=0 ... OUT OF MAINT.MOD, i.e. SINTRAN expects writing bit 5 = 0 to leave maintenance mode. Both",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WRTC (IOX+11, write) bits: emulators leave maintenance only when the whole word is 0 (RC NDBusHDLC.cs:621-625, NX device_hdlc.c:436-439),",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WRTC (IOX+11, write) bits: and RC never sets the COM5025 MSEL pin false again (only SetInputPinValue(MSEL, true) at :659 found).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WRTC (IOX+11, write) bits: Not traced further whether a chip reset clears it.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "RTTS (IOX+12, read) bits: Bits 8-14 cleared after the read, bit 15 kept: RC Enums.cs:715, NX device_hdlc.c:350-356 - the two agree.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WTTC (IOX+13, write) bits: SINTRAN values: 1134 + CMODI = start transmitter (HDRV:189); CMODI (0 or 40) = turn off RQTS (HDRV:221,",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WTTC (IOX+13, write) bits: 246); 0 = transmitter reset (HDRV:537). X.21: 100 \"T = 1\", 140 \"T = 0\" (X21:769, 863).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: Word layout: bits 10-8 = command, low bits = high address bits (bank). Both emulators: command =",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: (value >> 8) & 7, bank = value & 17 (4 bits) (RC NDBusHDLC.cs:722-724, NX device_hdlc.c:506-508).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: cmd: 0; name: device clear (DMA module); SINTRAN: SMCLEAR writes 140 to WDCR (HDRV:443), X21:1085 \"CLEAR DMA ALSO\"; sources: RC DMAEngine.cs:270; status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: cmd: 1; name: initialize (reads 7-word parameter block, writes 102164 back); SINTRAN: 401 = cmd 1, bank 1 (HDRV:509); checks CHECK = INTCH (HDRV:515-518, S6 14611 INTCH = 102164); sources: RC DMAEngine.cs:296-375; status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: cmd: 2; name: receiver start; SINTRAN: 1001 = cmd 2, bank 1 (HDRV:310); sources: RC :395; status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: cmd: 3; name: receiver continue; SINTRAN: not used; sources: RC :423; status: EMULATOR-ONLY",
        "source": "the row itself names its sources",
        "confidence": "emulator-only"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: cmd: 4; name: transmitter start; SINTRAN: 2000 \\/ D (HDRV:186); sources: RC :450; status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: cmd: 5; name: dump data module; SINTRAN: not used; sources: RC :503; status: EMULATOR-ONLY",
        "source": "the row itself names its sources",
        "confidence": "emulator-only"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: cmd: 6; name: dump registers; SINTRAN: not used; sources: RC :546; status: EMULATOR-ONLY; RC writes 0..15 as \"bit slice\" contents (:571-575), a made-up value",
        "source": "the row itself names its sources",
        "confidence": "emulator-only"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: cmd: 7; name: load registers; SINTRAN: not used; sources: RC :601; status: EMULATOR-ONLY",
        "source": "the row itself names its sources",
        "confidence": "emulator-only"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: Initialize parameter block (7 words, from RC DMAEngine.cs:300-308, ND-12.018 quoted): parameter",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: control, sync/address, character length, displacement 1, displacement 2, max receive block length,",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: checksum (interface writes 102164). The checksum value is MATCHES-SINTRAN; the other six words",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: EMULATOR-ONLY. RC writes the checksum only if the word was 0 (:369-372), and stores displacement 2",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: into DMA register 7 where max block length is meant (:350, :673) - RC defects, read-only here.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: CONFLICT / open (bank bits): ND-12.018 as quoted in RC Enums.cs:1024-1026 says \"the two most significant",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: bits of the address\" go with the command; both emulators take 4 bits. Both emulators also use a rule",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: \"bank 0 = reuse the last bank latched for this channel\" (RC NDBusHDLC.cs:724-758, NX device_hdlc.c:507-551),",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: added to fix a crash. SINTRAN shows: receiver start and initialize pass bank 1 for lists in the DPIT",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: area (HDRV:310, 509), while XSSDATA passes D = 0 for a transmit list in the same area (HDRV:180, 186).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "WDCR (IOX+17) commands and RDCR: What the real card does with bank 0 cannot be settled without ND-12.018. EMULATOR-ONLY.",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: From the SINTRAN list description S6 14666-14674 (DISP 0):",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: word: 0; SINTRAN: LKEY; meaning: list key: bits 10-8 = key, low byte = status/control byte; RC: DCB.KeyValue, DMAControlBlocks.cs:373; status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: word: 1; SINTRAN: LBYTC; meaning: byte count; RC: :377; status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: word: 2; SINTRAN: LMEM1; meaning: most significant memory address (bank); RC: :378 (RC uses low 8 bits, DCB.cs:63); status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: word: 3; SINTRAN: LMEM2; meaning: least significant memory address; RC: :379; status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: word: (4); SINTRAN: LEOL; meaning: = next entry; status: MATCHES-SINTRAN",
        "source": "the row itself names its sources",
        "confidence": "inferred"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: LKEY values (S6 14683-14687): FSERM = 2003 \"full transmitter block\" (key 100 + low bits 3); FEOL = 0",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: \"end of list\"; ERB = 1000 \"empty receiver block\" (key 010); NLP = 3000 \"new list pointer\" (key 110);",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: XBLDN = 10 = BIT NUMBER 8 \"block done\" (key 010 -> 011 full, 100 -> 101 sent). A good received frame",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: is (LKEY /\\ LMASK) = 3 with LMASK = 60377 (HDRV:391, S6 14676), i.e. low byte 3 and bits 13-14 clear",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: (SINTRAN ORs RRTS bits 13-14 into LKEY, HDRV:346). All MATCHES-SINTRAN.",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: RC KeyFlags (Enums.cs:1078-1112) and NX (device_hdlc.h:245-255) use the same key codes - match.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: CONFLICT: RC Enums.cs:1071 and NX device_hdlc.h:242 define XBLDN = 1<<3 (mask 10 read as a mask); the",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: real bit is 8. Neither emulator uses that constant; both set bit 8 (RC DMAControlBlocks.cs:295",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: BLOCK_DONE_BIT). NDInsight DMA-Reference.md:41-46 gives FSERM = 0x1003 and \"bit 10 = legal key\":",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: Meaning of the low byte bits (RSOM, REOM, ... for receive; TSOM/TEOM for transmit): EMULATOR-ONLY",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: (RC Enums.cs:1049-1054, DMA-Reference.md:30-35 - AI note).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: Not the same thing: SINTRAN's user \"DCB\" (Driver Control Block, Communication Guide ND-60.134.2 section",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: 5.3) = XCFUNC, CRET, ADSTA, then XHBYT / XHBUF / XMLIS for XMSG (S6 14696-14702). RC's class DCB is",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "DMA buffer descriptor (hardware list entry) - 4 words, entries every 4 words: the hardware buffer descriptor above.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Differences: (RRTS bit 0 test, HX21S, FSERM); Register-Reference.md:364-367 also claims RDCR bit 15 = DMA active -",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Differences: no source; SINTRAN only waits for RDCR = 0.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      }
    ],
    "conflicts": [
      {
        "what": "register 4 WCHL",
        "sides": [
          {
            "text": "MATCHES-SINTRAN (name); CONFLICT in emulators: the written value is not used. Harmless for SINTRAN (it only writes 0); X21 comment at X21:35 shows 347 was once planned; RC: :485 - handled in the READ path; writes 0 (8 bits) to the chip and ignores the CPU's A value; NX: :310 - same; SINTRAN use: X21:814, 831 write 0 \"CHARACTER LENGTH = 8 BITS\"",
            "source": "RC: :485 - handled in the READ path; writes 0 (8 bits) to the chip and ignores the CPU's A value; NX: :310 - same; SINTRAN use: X21:814, 831 write 0 \"CHARACTER LENGTH = 8 BITS\"",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 0 of RRTS (IOX+10, read) bits (RXDA data available)",
        "sides": [
          {
            "text": "EMULATOR-ONLY (ND-12.018 quoted in RC). CONFLICT with notes: RC Enums.cs:193-198 and NDInsight Register-Reference.md:88 / Interrupt-Reference.md say SINTRAN HIINT drops the packet \"IF A NBIT 0\"; HIINT (HDRV:340-405, S6 HIINT) has NO test of RRTS bit 0 - it tests XBLDN in the list key (HDRV:372); sources: RC Enums.cs:200; NX .h:124",
            "source": "sources: RC Enums.cs:200; NX .h:124",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 14 of RRTS (IOX+10, read) bits (X21S)",
        "sides": [
          {
            "text": "MATCHES-SINTRAN. CONFLICT with NDInsight Register-Reference.md:66 which reads HX21S = 0x000E as a mask \"bits 1-3 receiver state (not X.21!)\" - wrong, it is a bit number; sources: S6 14678 HX21S = 16 (bit number 14); HDRV:347 IF A BIT HX21S",
            "source": "sources: S6 14678 HX21S = 16 (bit number 14); HDRV:347 IF A BIT HX21S",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences: HDLC 6 (1760, ident 155) and HASP 1-6 positions are in the manual and SINTRAN bu",
        "sides": [
          {
            "text": "HDLC 6 (1760, ident 155) and HASP 1-6 positions are in the manual and SINTRAN but in neither emulator.",
            "source": "Differences",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences: RRTS bits 13-14 cleared on read in nd100x, kept in RetroCore.",
        "sides": [
          {
            "text": "RRTS bits 13-14 cleared on read in nd100x, kept in RetroCore.",
            "source": "Differences",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences: nd100x modem lookup covers HDLC 1-4 only.",
        "sides": [
          {
            "text": "nd100x modem lookup covers HDLC 1-4 only.",
            "source": "Differences",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences: Otherwise the RC and NX register maps and bit layouts are the same (NX is a port",
        "sides": [
          {
            "text": "Otherwise the RC and NX register maps and bit layouts are the same (NX is a port of RC).",
            "source": "Differences",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences: NDInsight HDLC notes (SINTRAN\\Devices\\HDLC\\reference\\*.md) contain the three err",
        "sides": [
          {
            "text": "NDInsight HDLC notes (SINTRAN\\Devices\\HDLC\\reference\\*.md) contain the three errors listed above",
            "source": "Differences",
            "confidence": "unknown"
          }
        ]
      }
    ],
    "documents": [
      "ND-06.015.02 ND-100 Functional Description: D.10 (3015 switches, FD 10965-11040), D.14 (3023, FD 11159-11230), device table (FD 10292, 10393-10405), level use (FD 2201-2203). On disk.",
      "ND-12.018 \"HDLC - High Level Data Link Control Interface\" (ND-40.004.7 catalogue lines 754, 2059-2062, 4906): NOT on disk.",
      "ND-60.134.2 SINTRAN III Communication Guide, chapter 5 (MON 201 HDLC, DCB) and chapter 6 (X.21). On disk.",
      "ND-830005.3 Test Program Description, chapter 8 HDLC test program. On disk.",
      "SINTRAN: MP-P2-HDLC-DRIV.NPL, MP-P2-X21-DRIV.NPL, PH-P2-CONFG-TAB.NPL:55-95, symbol block S6 14600-14720.",
      "nd100-definitions specs/io-devices.json (owner's device list, read only, no source given for any fact): compared 2026-11-30, see docs/IO-DEVICES-COMPARE.md."
    ],
    "note": "Some research sections cover several cards; their rows are copied into each card's file. Read the row's own note to see which card it is for."
  }
}
