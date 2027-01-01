{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 6,
    "modified": "2027-01-01T21:21:23Z"
  },
  "sheet": {
    "id": "3112",
    "title": "N-100 8\" + 5.25\" FLOPPY & STREAMER CTRL",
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
    "number": "3112",
    "partNumber": "324012",
    "title": "N-100 8\" + 5.25\" Floppy & Streamer Ctrl",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "Floppy disc (both 8\" and 5¼\") and Streamer tape controller. Up to 3 floppy disc drives can be connected, unit 0, 1 and 2. One Streamer drive can be connected, unit 0. The streamer drive did not have it's own driver/data field in Sintran III, only accessible from the Backup-System. Connected to hardware interrupt level 11. Using 2 piece of SRAM chips, 2048 x 8 bits x 2 piece (total 4 KB).",
    "printVersion": "C",
    "ecoVersion": "J",
    "printVersions": [
      {
        "print": "B",
        "eco": "J"
      },
      {
        "print": "C",
        "eco": "J"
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
        "id": "LD1",
        "color": "yellow",
        "text": "LD1 (yellow) -"
      },
      {
        "text": "Floppy drive error status"
      }
    ],
    "switches": [
      {
        "id": "TH1 (J8)",
        "text": "TH1 (J8) - Device number (missing entries are illegal): No.Device nameDevice no.Ident.Log. dev. no."
      }
    ],
    "connectors": [
      {
        "id": "A",
        "text": "(A) Floppy drive(s)"
      },
      {
        "id": "B",
        "text": "(B) Streamer drive"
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
        "name": "34300G"
      },
      {
        "name": "34400A"
      },
      {
        "name": "34500B"
      },
      {
        "name": "34600A"
      },
      {
        "name": "35700A"
      },
      {
        "name": "AD558",
        "description": "DAC",
        "url": "http://sintran.com/library/libother/extern/AD558.pdf"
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
        "name": "HM6116",
        "description": "SRAM x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/HM6116.pdf"
      },
      {
        "name": "HP5082-7433",
        "description": "3 digits, 7 segments display",
        "url": "http://sintran.com/library/libother/extern/HP5082-7433.pdf"
      },
      {
        "name": "SN74LS461",
        "description": "8-bit counter x 3 pieces",
        "url": "http://sintran.com/library/libother/extern/SM74461.pdf"
      },
      {
        "name": "MK3880 CPU",
        "description": "CPU",
        "url": "http://sintran.com/library/libother/extern/MK3880.pdf"
      },
      {
        "name": "Z80 CPU",
        "description": "CPU",
        "url": "http://sintran.com/library/libother/extern/Z80CPU-2016.pdf"
      },
      {
        "name": "MK3882",
        "description": "CTC x 2 pieces"
      },
      {
        "name": "Z80 CTC",
        "description": "CTC x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/Z80CTC.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "3112-n-100-8-5-25-floppy-streamer-ctrl-files/sources/page1-nd-11.021.1-p122.png",
      "title": "page 1 - ND-11.021.1 p122"
    },
    {
      "file": "3112-n-100-8-5-25-floppy-streamer-ctrl-files/sources/page2-nd-11.021.1-p123.png",
      "title": "page 2 - ND-11.021.1 p123"
    },
    {
      "file": "3112-n-100-8-5-25-floppy-streamer-ctrl-files/sources/page3-nd-11.021.1-p124.png",
      "title": "page 3 - ND-11.021.1 p124"
    },
    {
      "file": "3112-n-100-8-5-25-floppy-streamer-ctrl-files/sources/page4-nd-11.021.1-p125.png",
      "title": "page 4 - ND-11.021.1 p125"
    },
    {
      "file": "3112-n-100-8-5-25-floppy-streamer-ctrl-files/sources/page5-nd-11.021.1-p126.png",
      "title": "page 5 - ND-11.021.1 p126"
    },
    {
      "file": "3112-n-100-8-5-25-floppy-streamer-ctrl-files/sources/page6-nd-11.021.1-p127.png",
      "title": "page 6 - ND-11.021.1 p127"
    }
  ],
  "photos": [
    {
      "file": "3112-n-100-8-5-25-floppy-streamer-ctrl-files/photos/324012-component-side-B.jpg",
      "side": "component",
      "version": "B",
      "caption": "Component side, PCB version B",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read",
        "quote": "picture nd-324012-B1.jpg on the board's page"
      }
    },
    {
      "file": "3112-n-100-8-5-25-floppy-streamer-ctrl-files/photos/324012-solder-side-B.jpg",
      "side": "solder",
      "version": "B",
      "caption": "Solder side, PCB version B",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read",
        "quote": "picture nd-324012-B2.jpg on the board's page"
      }
    },
    {
      "file": "3112-n-100-8-5-25-floppy-streamer-ctrl-files/photos/324012-component-side-C.jpg",
      "side": "component",
      "version": "C",
      "caption": "Component side, PCB version C",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read",
        "quote": "picture nd-324012-C1.jpg on the board's page"
      }
    },
    {
      "file": "3112-n-100-8-5-25-floppy-streamer-ctrl-files/photos/324012-solder-side-C.jpg",
      "side": "solder",
      "version": "C",
      "caption": "Solder side, PCB version C",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "confidence": "read",
        "quote": "picture nd-324012-C2.jpg on the board's page"
      }
    }
  ],
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324012-B1.jpg",
        "catalogueFile": "324012/324012-Component Side - PCB Version B.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324012-B2.jpg",
        "catalogueFile": "324012/324012-Solder Side - PCB Version B.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324012-C1.jpg",
        "catalogueFile": "324012/324012-Component Side - PCB Version C.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324012-C2.jpg",
        "catalogueFile": "324012/324012-Solder Side - PCB Version C.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324012.html",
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
    "summary": "Card 3027 - N-100 Floppy Disc Controller (DMA, predecessor of 3106/3112); Card 3106 / 3112 - N-100 Floppy & Streamer Controller (DMA)",
    "role": "device",
    "addresses": [
      {
        "range": "1560-1567",
        "setting": "0",
        "ident": "21",
        "levels": "not given in D.17",
        "dma": "yes (\"FOR DMA\")",
        "source": "ND-06.015.02 D.17 page 337 (l.11421-11435)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "range": "1570-1577",
        "setting": "1",
        "ident": "22",
        "levels": "not given",
        "dma": "yes",
        "source": "same",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "range": "1560-1567",
        "setting": "0",
        "ident": "21",
        "levels": "11",
        "dma": "yes",
        "source": "ND-11.021.1 §3.2; ND-06.015.02 D.31 page 373-375 (l.12457-12549); service manual ND-NDSH02-03 l.5808-5819; RetroCore l.452-476; nd100x l.1681-1743; SINTRAN ITB11+20/FDID1 (s3vs-4 l.76805)",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "range": "1570-1577",
        "setting": "1",
        "ident": "22",
        "levels": "11",
        "dma": "yes",
        "source": "same; ITB11+21/FDID2 (l.76807)",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "range": "-",
        "setting": "2-15 not used",
        "source": "ND-11.021.1 §3.2; D.31",
        "confidence": "proven",
        "status": "PROVEN"
      }
    ],
    "registers": [
      {
        "offset": "0",
        "iox": "1560",
        "access": "read",
        "name": "Read Data",
        "meaning": "returns status word 1 after a command ends (RetroCore ReadEnd l.2036-2053)",
        "source": "RetroCore: read l.528-558; nd100x: read l.170-209; SINTRAN (BFDIS, s3vs-4.symb l.72809-73232; FDRI2 PH-P2-MEMTOF.NPL l.416-470): RDATA=0 is commented out in BFDIS; FDRI2 FLERR: IOX 1560 reads status word 1 (l.459); Manual (ND-11.021.1 §3.1 p.26, l.533-551): \"Read Data\"",
        "confidence": "proven",
        "status": "PROVEN for the name; \"returns status word 1\" MATCHES-SINTRAN"
      },
      {
        "offset": "1",
        "iox": "1561",
        "access": "unknown",
        "name": "not used",
        "meaning": "no IOX error",
        "source": "RetroCore: enum; nd100x: .h; Manual (ND-11.021.1 §3.1 p.26, l.533-551): \"not used; unused IOXs give no IOX error\"",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "offset": "2",
        "iox": "1562",
        "access": "read",
        "name": "Read Status (hardware status word)",
        "meaning": "see bit table",
        "source": "RetroCore: l.565-577; nd100x: l.133-151; SINTRAN (BFDIS, s3vs-4.symb l.72809-73232; FDRI2 PH-P2-MEMTOF.NPL l.416-470): RSTA=2; FDRI2 IOX 1562; MEMTOF tests bit 15; Manual (ND-11.021.1 §3.1 p.26, l.533-551): yes",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "offset": "3",
        "iox": "1563",
        "access": "write",
        "name": "Load Control Word",
        "meaning": "see bit table",
        "source": "RetroCore: write l.592-688; nd100x: write l.211-314; SINTRAN (BFDIS, s3vs-4.symb l.72809-73232; FDRI2 PH-P2-MEMTOF.NPL l.416-470): LCON=3; FDRI2 LDA (1400; IOX 1563 \"EXECUTE COMMAND/STEP RATE\"; Manual (ND-11.021.1 §3.1 p.26, l.533-551): yes",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "offset": "4",
        "iox": "1564",
        "access": "read",
        "name": "Read Status",
        "meaning": "same as +2 (so the CPU microprogram can do both Binary Format Load and Mass Storage Load)",
        "source": "RetroCore: same as +2; nd100x: same as +2; SINTRAN (BFDIS, s3vs-4.symb l.72809-73232; FDRI2 PH-P2-MEMTOF.NPL l.416-470): not used; Manual (ND-11.021.1 §3.1 p.26, l.533-551): yes",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "offset": "5",
        "iox": "1565",
        "access": "write",
        "name": "Load Pointer High",
        "meaning": "command block address bits 16-23",
        "source": "RetroCore: +5 pointerHI; nd100x: yes; SINTRAN (BFDIS, s3vs-4.symb l.72809-73232; FDRI2 PH-P2-MEMTOF.NPL l.416-470): LHPOI=5 = DPITBANK; FDRI2 SAA 0; IOX 1565; Manual (ND-11.021.1 §3.1 p.26, l.533-551): yes",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "offset": "6",
        "iox": "1566",
        "access": "unknown",
        "name": "not used",
        "source": "RetroCore: enum; nd100x: .h; Manual (ND-11.021.1 §3.1 p.26, l.533-551): yes",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "offset": "7",
        "iox": "1567",
        "access": "write",
        "name": "Load Pointer Low / Load Data",
        "meaning": "command block address bits 0-15; also test data",
        "source": "RetroCore: +7 pointerLO; nd100x: yes; SINTRAN (BFDIS, s3vs-4.symb l.72809-73232; FDRI2 PH-P2-MEMTOF.NPL l.416-470): LLPOI=7, LDATA=7; FDRI2 IOX 1567; Manual (ND-11.021.1 §3.1 p.26, l.533-551): yes",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      }
    ],
    "bits": [
      {
        "register": "unknown",
        "bit": "1",
        "meaning": "Enable interrupt on RFT",
        "access": "unknown",
        "source": "Sources: manual; BFDIS BONE 1",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "2",
        "meaning": "Activate autoload (state I: load floppy monitor)",
        "access": "unknown",
        "source": "Sources: manual Table 1",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "3",
        "meaning": "Test mode (state II), test number in bits 9-15",
        "access": "unknown",
        "source": "Sources: manual; BFDIS test word T SHZ 11, BONE 10, BONE 3, BONE 1 (~l.73138-73140)",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "4",
        "meaning": "Device clear",
        "access": "unknown",
        "source": "Sources: manual; BFDIS clear A:=22 (bits 1+4) (~l.73167)",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "5",
        "meaning": "Enable streamer (state IV = bits 5+8)",
        "access": "unknown",
        "source": "Sources: manual; BFDIS BSTA 50 sets bit 5 for the streamer",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "8",
        "meaning": "Fetch command and execute (state III, floppy, bit 5 clear)",
        "access": "unknown",
        "source": "Sources: manual; BFDIS BONE 10; FDRI2 (1400",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "9",
        "meaning": "step rate (state III) / test number bit (state II)",
        "access": "unknown",
        "source": "Sources: manual; BFDIS BONE 11 step rate",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "10",
        "meaning": "\"in use\" (door lock in BFDIS)",
        "access": "unknown",
        "source": "Sources: manual; BFDIS BONE 12",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "11",
        "meaning": "disable write precompensation",
        "access": "unknown",
        "source": "Sources: manual; BFDIS BONE 13",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "12",
        "meaning": "96 TPI (dual track density in BFDIS)",
        "access": "unknown",
        "source": "Sources: manual; BFDIS BONE 14",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "13",
        "meaning": "hardware compare",
        "access": "unknown",
        "source": "Sources: manual; BFDIS BONE 15",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "9-15",
        "meaning": "test number (state II)",
        "access": "unknown",
        "source": "Sources: manual; RetroCore (v>>9)&0x7F; nd100x testData bits 9-13 (.h l.376-391)",
        "confidence": "proven",
        "status": "PROVEN; nd100x field is 5 bits, RetroCore 7 bits (disagree)"
      },
      {
        "register": "unknown",
        "bit": "1",
        "access": "unknown",
        "source": "Manual: RFT interrupt enabled; SINTRAN (BFDIS header l.72990-72994 and code): \"0-6 equal to status 1\"; RetroCore (l.565-577): yes; nd100x (l.133-151): yes",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "2",
        "access": "unknown",
        "source": "Manual: Device active; SINTRAN (BFDIS header l.72990-72994 and code): CONRE/busy test; FDRI2 BSKP ZRO 20; RetroCore (l.565-577): yes; nd100x (l.133-151): yes",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "3",
        "access": "unknown",
        "source": "Manual: RFT; SINTRAN (BFDIS header l.72990-72994 and code): FDRI2 BSKP ONE 30; RetroCore (l.565-577): yes; nd100x (l.133-151): yes",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "4",
        "access": "unknown",
        "source": "Manual: OR of errors; SINTRAN (BFDIS header l.72990-72994 and code): FDRI2 BSKP ZRO 40; RetroCore (l.565-577): set if error code not 0; nd100x (l.133-151): error code is 0, so bit 4 depends on flags",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "5",
        "access": "unknown",
        "source": "Manual: not used; SINTRAN (BFDIS header l.72990-72994 and code): \"equal to status 1\" (status 1 bit 5 = deleted record); RetroCore (l.565-577): copies status 1 flags (deleted record); nd100x (l.133-151): same",
        "confidence": "unknown",
        "status": "CONFLICT (manual \"not used\" vs SINTRAN header \"equal to status 1\")"
      },
      {
        "register": "unknown",
        "bit": "6",
        "access": "unknown",
        "source": "Manual: streamer active; SINTRAN (BFDIS header l.72990-72994 and code): code: \"IF A BIT 6 AND not streamer -> error 45030\" (~l.73067), i.e. treated as streamer busy; header says \"equal to status 1\" (retry on controller); RetroCore (l.565-577): copies status 1 bit 6 (retry); nd100x (l.133-151): same",
        "confidence": "unknown",
        "status": "CONFLICT (header vs code vs manual); SINTRAN code agrees with manual"
      },
      {
        "register": "unknown",
        "bit": "7",
        "access": "unknown",
        "source": "Manual: hard error (DMA); SINTRAN (BFDIS header l.72990-72994 and code): \"7 SERIOUS ERROR\"; RetroCore (l.565-577): yes; nd100x (l.133-151): yes",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "8-13",
        "access": "unknown",
        "source": "Manual: reserved; SINTRAN (BFDIS header l.72990-72994 and code): \"8-14 ALWAYS 0\"; RetroCore (l.565-577): 0; nd100x (l.133-151): 0",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "14",
        "access": "unknown",
        "source": "Manual: streamer interface present; SINTRAN (BFDIS header l.72990-72994 and code): \"8-14 ALWAYS 0\"; RetroCore (l.565-577): set; nd100x (l.133-151): set",
        "confidence": "unknown",
        "status": "CONFLICT (manual vs SINTRAN header); emulators follow the manual"
      },
      {
        "register": "unknown",
        "bit": "15",
        "access": "unknown",
        "source": "Manual: dual density controller; SINTRAN (BFDIS header l.72990-72994 and code): \"15 ALWAYS 1 (= NEW CONTROLLER)\"; MEMTOF tests sign of 1562; RetroCore (l.565-577): set; nd100x (l.133-151): set",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "unknown",
        "bit": "1",
        "meaning": "RFT / interrupt enabled",
        "access": "unknown",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "2",
        "meaning": "device active",
        "access": "unknown",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "3",
        "meaning": "RFT",
        "access": "unknown",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "4",
        "meaning": "OR of errors",
        "access": "unknown",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "5",
        "meaning": "deleted record",
        "access": "unknown",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "6",
        "meaning": "retry on controller",
        "access": "unknown",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "7",
        "meaning": "hard error",
        "access": "unknown",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "8",
        "meaning": "not used",
        "access": "unknown",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "9-14",
        "meaning": "error code (§3.9 l.1012-1086)",
        "access": "unknown",
        "confidence": "proven",
        "status": "PROVEN; D.31 says \"error codes are found in bits 9-15 in status word 1\" (CONFLICT 9-14 vs 9-15; bit 15 is \"not used\" in §3.4)"
      },
      {
        "register": "unknown",
        "bit": "15",
        "meaning": "not used",
        "access": "unknown",
        "confidence": "proven",
        "status": "PROVEN; RetroCore keeps it clear (l.584-590); nd100x status1 bitfield calls bit 15 dualDensity (.h l.355-371) - nd100x and RetroCore disagree in naming, value unknown without running"
      },
      {
        "register": "function",
        "bit": "0-5",
        "access": "unknown",
        "source": "Manual 3106 (l.871-942): function; Manual 3112 (l.944-1010): function; Emulators: function",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unit",
        "bit": "6-7",
        "access": "unknown",
        "source": "Manual 3106 (l.871-942): unit; Manual 3112 (l.944-1010): unit; Emulators: unit",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "0 = 512, 1 = 256, 2 = 128, 3 = 1024",
        "bit": "8-9",
        "access": "unknown",
        "source": "Manual 3106 (l.871-942): bytes/sector: 00 = 512, 01 = 256, 10 = 128, 11 = 1024; Manual 3112 (l.944-1010): format bits 8-13; Emulators: case 2 was 123 in both, fixed to 128 on 2026-11-30 (RetroCore f4ea59bd3, nd100x 64ed590)",
        "confidence": "proven",
        "status": "PROVEN 128; both emulators fixed to 128 (were 123)"
      },
      {
        "register": "DS",
        "bit": "10",
        "access": "unknown",
        "source": "Manual 3106 (l.871-942): double sided; Manual 3112 (l.944-1010): in format field; Emulators: DS (nd100x l.1174)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "DD",
        "bit": "11",
        "access": "unknown",
        "source": "Manual 3106 (l.871-942): double density; Manual 3112 (l.944-1010): in format field; Emulators: DD",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "streamer",
        "bit": "12",
        "access": "unknown",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN only"
      },
      {
        "register": "copy destination 14-15",
        "bit": "12-13 / 14-15",
        "access": "unknown",
        "source": "Manual 3106 (l.871-942): copy destination (manual 12-13); Emulators: bit 14",
        "confidence": "unknown",
        "status": "CONFLICT (manual 12-13, SINTRAN 14-15, emulators bit 14)"
      }
    ],
    "facts": [
      {
        "text": "Research summary row: 3106 / 3112 DMA floppy and streamer; IOX at the default setting 1560 / 1570; ident 21 / 22; level 11; DMA yes; RetroCore NDBusFloppyDMA \"FX\"; nd100x floppy_dma",
        "source": "the detailed tables below",
        "confidence": "unknown"
      },
      {
        "text": "Card number: 3027; ND part number(s): 322627; pcb.json title: N-100 Floppy Disc Controller; ndSystem: 100; Photos present/total: 2/6; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322627.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card number: 3106; ND part number(s): 324006; pcb.json title: N-100 Floppy & Streamer Controller; ndSystem: 100; Photos present/total: 2/4; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Card number: 3112; ND part number(s): 324012; pcb.json title: N-100 8\" + 5.25\" Floppy & Streamer Ctrl; ndSystem: 100; Photos present/total: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324012.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "RetroCore: class NDBusFloppyDMA, Emulated.H (kept outside the repository)W\\ND\\CPU\\NDBUS\\NDBusFloppyDMA.cs;",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "nd100x: src/devices/floppy/device_floppy_dma.c (reset l.94-121, hardware status l.133-151,",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Streamer: SS copy / error code (l.676-695).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "3106 (l.699-718): 0-1 bytes/sector, 2 double sided, 3 double density, 4 format read valid, 8-9 selected unit.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "3112 (l.724-744): 0-1 B/S, 2 DS, 3 DD, 4 5.25\" drive, 5 non-standard, 6 96 tpi, 8-9 unit, 12-14 sectors/track.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "SINTRAN BFDIS (l.72981-72988): bit 6 \"TRUE IBM\", bits 8-9 last unit. Bit 6 meaning differs from the",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulators: Status2 = unit << 8 only (RetroCore ExecuteFloppyGo). EMULATOR-ONLY simplification.",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      },
      {
        "text": "Bytes/sector code 2 was 123 in both emulators; manual and SINTRAN say 128. Fixed to 128 in both on 2026-11-30 (RetroCore f4ea59bd3, nd100x 64ed590).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Hardware status bit 14 set by both emulators (manual: streamer interface); SINTRAN header says 0.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Hardware status bits 5/6 copied from status 1 in both emulators; manual says not used / streamer",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Test number width: RetroCore 7 bits, nd100x 5 bits.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Copy destination bit position (manual 12-13, SINTRAN 14-15, emulators 14).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Read-status function code: emulators 36 octal (0x1E), BFDIS symbol RSSTA = 20.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Reset: RetroCore rsr1 = 0, dataOut = 0008 (l.477-509). nd100x device clear sets drive = -1 on a",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Several functions finish without doing anything in RetroCore: FindEOF, WriteEOF, FormatFloppy,",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "nd100x adds this card by default; RetroCore only on request.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-11.021.1 \"Floppy and Streamer Controller 3106/3112\" (Aug 84; ND-40.004.7 catalogue): §3.1-3.9, pages 26 onwards. PDF:",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-06.015.02 D.31 page 373-375 (thumbwheel and error-code display).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Service manual ND-NDSH02-03-EN l.5808-5819 (address table, updated 890817).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "NDInsight FloppyDMA notes are AI-written: not used as a source here.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      }
    ],
    "conflicts": [
      {
        "what": "bit 5 of unknown",
        "sides": [
          {
            "text": "CONFLICT (manual \"not used\" vs SINTRAN header \"equal to status 1\"); Manual: not used; SINTRAN (BFDIS header l.72990-72994 and code): \"equal to status 1\" (status 1 bit 5 = deleted record); RetroCore (l.565-577): copies status 1 flags (deleted record); nd100x (l.133-151): same",
            "source": "Manual: not used; SINTRAN (BFDIS header l.72990-72994 and code): \"equal to status 1\" (status 1 bit 5 = deleted record); RetroCore (l.565-577): copies status 1 flags (deleted record); nd100x (l.133-151): same",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 6 of unknown",
        "sides": [
          {
            "text": "CONFLICT (header vs code vs manual); SINTRAN code agrees with manual; Manual: streamer active; SINTRAN (BFDIS header l.72990-72994 and code): code: \"IF A BIT 6 AND not streamer -> error 45030\" (~l.73067), i.e. treated as streamer busy; header says \"equal to status 1\" (retry on controller); RetroCore (l.565-577): copies status 1 bit 6 (retry); nd100x (l.133-151): same",
            "source": "Manual: streamer active; SINTRAN (BFDIS header l.72990-72994 and code): code: \"IF A BIT 6 AND not streamer -> error 45030\" (~l.73067), i.e. treated as streamer busy; header says \"equal to status 1\" (retry on controller); RetroCore (l.565-577): copies status 1 bit 6 (retry); nd100x (l.133-151): same",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 14 of unknown",
        "sides": [
          {
            "text": "CONFLICT (manual vs SINTRAN header); emulators follow the manual; Manual: streamer interface present; SINTRAN (BFDIS header l.72990-72994 and code): \"8-14 ALWAYS 0\"; RetroCore (l.565-577): set; nd100x (l.133-151): set",
            "source": "Manual: streamer interface present; SINTRAN (BFDIS header l.72990-72994 and code): \"8-14 ALWAYS 0\"; RetroCore (l.565-577): set; nd100x (l.133-151): set",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 9-14 of unknown",
        "sides": [
          {
            "text": "PROVEN; D.31 says \"error codes are found in bits 9-15 in status word 1\" (CONFLICT 9-14 vs 9-15; bit 15 is \"not used\" in §3.4); ",
            "source": "",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 12-13 / 14-15 of copy destination 14-15",
        "sides": [
          {
            "text": "CONFLICT (manual 12-13, SINTRAN 14-15, emulators bit 14); Manual 3106 (l.871-942): copy destination (manual 12-13); Emulators: bit 14",
            "source": "Manual 3106 (l.871-942): copy destination (manual 12-13); Emulators: bit 14",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "difference: Error code for autoload error: manual §3.9 \"53 Error during Autoload\", D.31 says",
        "sides": [
          {
            "text": "Error code for autoload error: manual §3.9 \"53 Error during Autoload\", D.31 says 052. CONFLICT.",
            "source": "research notes",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "io-devices.json: floppy IOX +4",
        "sides": [
          {
            "text": "+4 reads the same status as +2 (so the microprogram can do both kinds of load)",
            "source": "our register table: ND-11.021.1 3.1 and SINTRAN BFDIS",
            "confidence": "proven"
          },
          {
            "text": "+4 = Read Status Register 2: bits 0-1 bytes per sector, 2 double sided, 3 double density",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      },
      {
        "what": "io-devices.json: floppy status 1 error code bits",
        "sides": [
          {
            "text": "error code in bits 9-14, bit 8 not used",
            "source": "our status word 1 bits (ND-11.021.1 3.9)",
            "confidence": "proven"
          },
          {
            "text": "bits 8-14 = error code from controller",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      },
      {
        "what": "io-devices.json: floppy control word bits 9-15",
        "sides": [
          {
            "text": "bit 9 step rate / test bit, 10 in use, 11 disable write precompensation, 12 96 TPI, 13 hardware compare; test number in bits 9-15",
            "source": "our control word bits (ND-11.021.1)",
            "confidence": "proven"
          },
          {
            "text": "bits 9-13 = test data, bits 14-15 unused",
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
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 1115,
      "y": 1777,
      "width": 117,
      "height": 306,
      "kind": "chip",
      "code": "7C",
      "score": 0.568,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2971,
      "y": 1157,
      "width": 111,
      "height": 313,
      "kind": "chip",
      "code": "5D",
      "type": "74151",
      "score": 0.356,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2268,
      "y": 389,
      "width": 83,
      "height": 361,
      "kind": "chip",
      "code": "12A",
      "score": 0.921,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1118,
      "y": 2202,
      "width": 111,
      "height": 265,
      "kind": "chip",
      "code": "4B",
      "score": 0.576,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1122,
      "y": 1398,
      "width": 104,
      "height": 249,
      "kind": "chip",
      "code": "7B",
      "score": 0.639,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 677,
      "y": 683,
      "width": 66,
      "height": 391,
      "kind": "chip",
      "code": "2A",
      "score": 0.867,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3129,
      "y": 1705,
      "width": 66,
      "height": 345,
      "kind": "chip",
      "code": "2D",
      "score": 0.72,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 404,
      "y": 1648,
      "width": 77,
      "height": 284,
      "kind": "chip",
      "score": 0.444,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2982,
      "y": 424,
      "width": 96,
      "height": 220,
      "kind": "chip",
      "code": "2A",
      "score": 0.453,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2984,
      "y": 779,
      "width": 91,
      "height": 230,
      "kind": "chip",
      "score": 0.564,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 676,
      "y": 437,
      "width": 69,
      "height": 300,
      "kind": "chip",
      "code": "9A",
      "score": 0.74,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1474,
      "y": 2172,
      "width": 64,
      "height": 291,
      "kind": "chip",
      "code": "5C",
      "score": 0.775,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2692,
      "y": 1275,
      "width": 76,
      "height": 239,
      "kind": "chip",
      "code": "9C",
      "score": 0.305,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1108,
      "y": 448,
      "width": 61,
      "height": 286,
      "kind": "chip",
      "code": "8B",
      "score": 0.922,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1842,
      "y": 457,
      "width": 70,
      "height": 243,
      "kind": "chip",
      "code": "9B",
      "type": "7411",
      "score": 0.791,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 679,
      "y": 1953,
      "width": 62,
      "height": 266,
      "kind": "chip",
      "code": "3A",
      "score": 0.926,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1418,
      "y": 450,
      "width": 57,
      "height": 281,
      "kind": "chip",
      "code": "11A",
      "type": "7427",
      "score": 0.874,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3317,
      "y": 387,
      "width": 58,
      "height": 270,
      "kind": "chip",
      "score": 0.863,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1478,
      "y": 1389,
      "width": 57,
      "height": 267,
      "kind": "chip",
      "code": "6B",
      "score": 0.89,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 404,
      "y": 1981,
      "width": 82,
      "height": 185,
      "kind": "chip",
      "score": 0.338,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2185,
      "y": 1525,
      "width": 59,
      "height": 251,
      "kind": "chip",
      "code": "1D",
      "score": 0.755,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2695,
      "y": 1875,
      "width": 69,
      "height": 214,
      "kind": "chip",
      "code": "2C",
      "score": 0.567,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1109,
      "y": 872,
      "width": 59,
      "height": 244,
      "kind": "chip",
      "code": "3B",
      "score": 0.912,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1416,
      "y": 877,
      "width": 67,
      "height": 212,
      "kind": "chip",
      "code": "1B",
      "score": 0.731,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2275,
      "y": 878,
      "width": 61,
      "height": 224,
      "kind": "chip",
      "code": "4C",
      "score": 0.776,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1476,
      "y": 1845,
      "width": 60,
      "height": 226,
      "kind": "chip",
      "code": "6C",
      "score": 0.697,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 682,
      "y": 1693,
      "width": 56,
      "height": 242,
      "kind": "chip",
      "code": "1A",
      "score": 0.86,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 686,
      "y": 1406,
      "width": 55,
      "height": 239,
      "kind": "chip",
      "code": "8A",
      "score": 0.811,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3318,
      "y": 822,
      "width": 57,
      "height": 208,
      "kind": "chip",
      "code": "1C",
      "score": 0.675,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2186,
      "y": 1691,
      "width": 64,
      "height": 102,
      "kind": "gate",
      "gate": "buffer",
      "code": "1D",
      "score": 0.361,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2181,
      "y": 1631,
      "width": 64,
      "height": 100,
      "kind": "gate",
      "gate": "buffer",
      "code": "1D",
      "score": 0.418,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3305,
      "y": 1462,
      "width": 74,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "4E",
      "score": 0.373,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1866,
      "y": 2178,
      "width": 48,
      "height": 89,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "score": 0.531,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1757,
      "y": 1536,
      "width": 57,
      "height": 69,
      "kind": "gate",
      "gate": "or",
      "code": "9D",
      "score": 0.426,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1869,
      "y": 2089,
      "width": 42,
      "height": 82,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "score": 0.689,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1883,
      "y": 1451,
      "width": 45,
      "height": 76,
      "kind": "gate",
      "gate": "nand",
      "code": "4D",
      "score": 0.339,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2180,
      "y": 1529,
      "width": 60,
      "height": 57,
      "kind": "gate",
      "gate": "buffer",
      "code": "1D",
      "score": 0.465,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3371,
      "y": 2013,
      "width": 45,
      "height": 72,
      "kind": "gate",
      "gate": "nand",
      "code": "8H",
      "score": 0.539,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2175,
      "y": 1468,
      "width": 62,
      "height": 52,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.443,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3318,
      "y": 1117,
      "width": 56,
      "height": 57,
      "kind": "gate",
      "gate": "and",
      "code": "4C",
      "score": 0.514,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2424,
      "y": 1596,
      "width": 42,
      "height": 76,
      "kind": "gate",
      "gate": "nand",
      "code": "11D",
      "score": 0.37,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2982,
      "y": 1821,
      "width": 55,
      "height": 57,
      "kind": "gate",
      "gate": "and",
      "code": "7D",
      "score": 0.495,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 338,
      "y": 2194,
      "width": 41,
      "height": 71,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "1C",
      "score": 0.323,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1883,
      "y": 1902,
      "width": 39,
      "height": 72,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "score": 0.318,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3316,
      "y": 1231,
      "width": 45,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "10F",
      "score": 0.406,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1884,
      "y": 1994,
      "width": 35,
      "height": 79,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "score": 0.31,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 336,
      "y": 1698,
      "width": 43,
      "height": 64,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "1C",
      "score": 0.335,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2304,
      "y": 2389,
      "width": 37,
      "height": 74,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "score": 0.349,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3374,
      "y": 1921,
      "width": 37,
      "height": 73,
      "kind": "gate",
      "gate": "nor",
      "code": "1D",
      "score": 0.412,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1871,
      "y": 2396,
      "width": 37,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "3D",
      "score": 0.406,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3248,
      "y": 1282,
      "width": 53,
      "height": 46,
      "kind": "gate",
      "gate": "or",
      "code": "11D",
      "score": 0.401,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2331,
      "y": 2396,
      "width": 39,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "score": 0.491,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1871,
      "y": 1370,
      "width": 40,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "4D",
      "score": 0.702,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3373,
      "y": 1737,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.568,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2117,
      "y": 2306,
      "width": 40,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "10F",
      "score": 0.628,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3342,
      "y": 1839,
      "width": 47,
      "height": 46,
      "kind": "gate",
      "gate": "or",
      "code": "1D",
      "score": 0.336,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1993,
      "y": 2538,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "score": 0.572,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2516,
      "y": 2398,
      "width": 37,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "score": 0.48,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2305,
      "y": 1401,
      "width": 35,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "score": 0.595,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3346,
      "y": 1336,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "10F",
      "score": 0.61,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2427,
      "y": 1404,
      "width": 37,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "score": 0.593,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2116,
      "y": 2524,
      "width": 35,
      "height": 53,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "score": 0.494,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1404,
      "y": 211,
      "width": 77,
      "height": 342,
      "kind": "chip",
      "code": "5D",
      "score": 0.63,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1141,
      "y": 1599,
      "width": 65,
      "height": 311,
      "kind": "chip",
      "code": "2B",
      "score": 0.789,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 587,
      "y": 2071,
      "width": 93,
      "height": 206,
      "kind": "chip",
      "code": "7E",
      "score": 0.301,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1535,
      "y": 1256,
      "width": 80,
      "height": 212,
      "kind": "chip",
      "code": "7F",
      "score": 0.539,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1547,
      "y": 826,
      "width": 62,
      "height": 265,
      "kind": "chip",
      "code": "6F",
      "score": 0.688,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1146,
      "y": 1255,
      "width": 58,
      "height": 278,
      "kind": "chip",
      "code": "9F",
      "type": "7411",
      "score": 0.881,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 606,
      "y": 114,
      "width": 63,
      "height": 200,
      "kind": "chip",
      "code": "2B",
      "type": "7432",
      "score": 0.559,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 601,
      "y": 440,
      "width": 66,
      "height": 188,
      "kind": "chip",
      "code": "11B",
      "score": 0.348,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2763,
      "y": 1797,
      "width": 63,
      "height": 186,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.81,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 595,
      "y": 1248,
      "width": 56,
      "height": 83,
      "kind": "gate",
      "gate": "buffer",
      "code": "34E",
      "score": 0.365,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2705,
      "y": 1172,
      "width": 66,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "4E",
      "score": 0.345,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1019,
      "y": 2125,
      "width": 61,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "18E",
      "score": 0.346,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2308,
      "y": 1762,
      "width": 60,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "15D",
      "score": 0.382,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2953,
      "y": 1309,
      "width": 58,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "4E",
      "score": 0.486,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1971,
      "y": 2259,
      "width": 60,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "9D",
      "score": 0.304,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3390,
      "y": 672,
      "width": 54,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "4E",
      "score": 0.319,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 436,
      "y": 2187,
      "width": 51,
      "height": 69,
      "kind": "gate",
      "gate": "and",
      "code": "15B",
      "score": 0.445,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3253,
      "y": 682,
      "width": 49,
      "height": 71,
      "kind": "gate",
      "gate": "nand",
      "code": "5F",
      "score": 0.386,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3049,
      "y": 849,
      "width": 58,
      "height": 59,
      "kind": "gate",
      "gate": "or",
      "code": "9D",
      "score": 0.365,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2300,
      "y": 1942,
      "width": 38,
      "height": 87,
      "kind": "gate",
      "gate": "nor",
      "code": "6D",
      "score": 0.364,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3386,
      "y": 960,
      "width": 55,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "8D",
      "score": 0.59,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1473,
      "y": 2077,
      "width": 43,
      "height": 75,
      "kind": "gate",
      "gate": "nand",
      "code": "29D",
      "score": 0.414,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3159,
      "y": 1546,
      "width": 44,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "code": "5E",
      "score": 0.746,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2213,
      "y": 1766,
      "width": 40,
      "height": 80,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "score": 0.534,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 530,
      "y": 1695,
      "width": 58,
      "height": 54,
      "kind": "gate",
      "gate": "and",
      "code": "1D",
      "score": 0.417,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3265,
      "y": 1139,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "4B",
      "score": 0.334,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 430,
      "y": 2070,
      "width": 55,
      "height": 56,
      "kind": "gate",
      "gate": "or",
      "code": "15D",
      "score": 0.321,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1734,
      "y": 2115,
      "width": 47,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "17D",
      "score": 0.391,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3077,
      "y": 743,
      "width": 34,
      "height": 80,
      "kind": "gate",
      "gate": "nand",
      "code": "9D",
      "score": 0.573,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 556,
      "y": 1136,
      "width": 51,
      "height": 52,
      "kind": "gate",
      "gate": "and",
      "code": "34E",
      "score": 0.456,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1995,
      "y": 2162,
      "width": 45,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "code": "9D",
      "score": 0.411,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 563,
      "y": 1408,
      "width": 36,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "11D",
      "score": 0.708,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1668,
      "y": 1105,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "score": 0.577,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3253,
      "y": 1641,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4D",
      "score": 0.584,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3074,
      "y": 1060,
      "width": 33,
      "height": 69,
      "kind": "gate",
      "gate": "nor",
      "code": "5F",
      "score": 0.753,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2157,
      "y": 1105,
      "width": 33,
      "height": 68,
      "kind": "gate",
      "gate": "nor",
      "code": "5E",
      "score": 0.721,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3164,
      "y": 1455,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "5F",
      "score": 0.823,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1704,
      "y": 360,
      "width": 37,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "19E",
      "score": 0.611,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1517,
      "y": 732,
      "width": 36,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "12E",
      "score": 0.651,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1602,
      "y": 2086,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "26C",
      "score": 0.515,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2983,
      "y": 1217,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "14D",
      "score": 0.6,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2742,
      "y": 798,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "11D",
      "score": 0.726,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3162,
      "y": 1641,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "5E",
      "score": 0.606,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2007,
      "y": 770,
      "width": 37,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "10F",
      "score": 0.606,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 714,
      "y": 1427,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "23C",
      "score": 0.639,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1355,
      "y": 1918,
      "width": 37,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "10F",
      "score": 0.646,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1912,
      "y": 2058,
      "width": 28,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "23C",
      "score": 0.759,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2067,
      "y": 1205,
      "width": 29,
      "height": 57,
      "kind": "gate",
      "gate": "nor",
      "code": "5E",
      "score": 0.774,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 568,
      "y": 887,
      "width": 29,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "score": 0.505,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2096,
      "y": 2170,
      "width": 27,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "score": 0.431,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1888,
      "y": 1786,
      "width": 155,
      "height": 575,
      "kind": "chip",
      "code": "13E",
      "score": 0.367,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2515,
      "y": 1842,
      "width": 133,
      "height": 463,
      "kind": "chip",
      "code": "21C",
      "score": 0.521,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 546,
      "y": 1800,
      "width": 128,
      "height": 436,
      "kind": "chip",
      "code": "21G",
      "score": 0.418,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 559,
      "y": 470,
      "width": 109,
      "height": 488,
      "kind": "chip",
      "code": "19H",
      "score": 0.3,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3027,
      "y": 963,
      "width": 133,
      "height": 327,
      "kind": "chip",
      "code": "22H",
      "score": 0.326,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2166,
      "y": 835,
      "width": 104,
      "height": 294,
      "kind": "chip",
      "code": "23H",
      "score": 0.489,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1081,
      "y": 1301,
      "width": 65,
      "height": 291,
      "kind": "chip",
      "code": "17H",
      "score": 0.866,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3284,
      "y": 1825,
      "width": 76,
      "height": 225,
      "kind": "chip",
      "code": "25E",
      "score": 0.301,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 929,
      "y": 429,
      "width": 58,
      "height": 291,
      "kind": "chip",
      "code": "24F",
      "score": 0.802,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 922,
      "y": 697,
      "width": 71,
      "height": 235,
      "kind": "chip",
      "code": "15F",
      "score": 0.69,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1141,
      "y": 2088,
      "width": 58,
      "height": 284,
      "kind": "chip",
      "code": "16G",
      "type": "74166",
      "score": 0.901,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1737,
      "y": 520,
      "width": 57,
      "height": 237,
      "kind": "chip",
      "code": "3G",
      "score": 0.858,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1580,
      "y": 2185,
      "width": 59,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "23D",
      "score": 0.43,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2264,
      "y": 2189,
      "width": 59,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "21B",
      "score": 0.374,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1046,
      "y": 1097,
      "width": 40,
      "height": 90,
      "kind": "gate",
      "gate": "nand",
      "code": "8D",
      "score": 0.349,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2421,
      "y": 1057,
      "width": 58,
      "height": 57,
      "kind": "gate",
      "gate": "or",
      "code": "3E",
      "score": 0.553,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2111,
      "y": 1760,
      "width": 54,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "9D",
      "score": 0.314,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2421,
      "y": 934,
      "width": 57,
      "height": 57,
      "kind": "gate",
      "gate": "or",
      "code": "3E",
      "score": 0.643,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1954,
      "y": 842,
      "width": 56,
      "height": 57,
      "kind": "gate",
      "gate": "or",
      "code": "23D",
      "score": 0.32,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3462,
      "y": 1492,
      "width": 47,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "24H",
      "score": 0.31,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2202,
      "y": 1307,
      "width": 55,
      "height": 48,
      "kind": "gate",
      "gate": "or",
      "code": "2B",
      "score": 0.539,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2202,
      "y": 1431,
      "width": 55,
      "height": 47,
      "kind": "gate",
      "gate": "and",
      "code": "3E",
      "score": 0.559,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3190,
      "y": 639,
      "width": 41,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "score": 0.481,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2165,
      "y": 2267,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.656,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 398,
      "y": 1098,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "9E",
      "score": 0.558,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1892,
      "y": 1022,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "23C",
      "score": 0.729,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 957,
      "y": 1222,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "23A",
      "score": 0.504,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2261,
      "y": 1884,
      "width": 36,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.612,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3468,
      "y": 1413,
      "width": 37,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "24H",
      "score": 0.571,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1110,
      "y": 2434,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "10F",
      "score": 0.619,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1948,
      "y": 1744,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "5E",
      "score": 0.719,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2884,
      "y": 1522,
      "width": 36,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "24H",
      "score": 0.63,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2260,
      "y": 2010,
      "width": 36,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "score": 0.646,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3286,
      "y": 1241,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "19E",
      "score": 0.662,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3070,
      "y": 636,
      "width": 38,
      "height": 52,
      "kind": "gate",
      "gate": "nand",
      "score": 0.536,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2882,
      "y": 1415,
      "width": 39,
      "height": 48,
      "kind": "gate",
      "gate": "not",
      "code": "24H",
      "score": 0.624,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 552,
      "y": 1460,
      "width": 36,
      "height": 52,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "score": 0.537,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2880,
      "y": 2112,
      "width": 36,
      "height": 52,
      "kind": "gate",
      "gate": "nand",
      "code": "24A",
      "score": 0.471,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3069,
      "y": 1427,
      "width": 33,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.481,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2731,
      "y": 49,
      "width": 111,
      "height": 386,
      "kind": "chip",
      "code": "11A",
      "type": "7486",
      "score": 0.721,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2040,
      "y": 94,
      "width": 116,
      "height": 352,
      "kind": "chip",
      "code": "10G",
      "score": 0.476,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3097,
      "y": 72,
      "width": 114,
      "height": 324,
      "kind": "chip",
      "code": "13G",
      "score": 0.394,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1633,
      "y": 616,
      "width": 90,
      "height": 364,
      "kind": "chip",
      "code": "4B",
      "score": 0.557,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1937,
      "y": 73,
      "width": 97,
      "height": 330,
      "kind": "chip",
      "code": "24G",
      "score": 0.312,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1029,
      "y": 1519,
      "width": 66,
      "height": 471,
      "kind": "chip",
      "code": "15H",
      "type": "7411",
      "score": 0.773,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2711,
      "y": 1287,
      "width": 95,
      "height": 239,
      "kind": "chip",
      "code": "11G",
      "type": "VP12",
      "score": 0.462,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1036,
      "y": 185,
      "width": 68,
      "height": 283,
      "kind": "chip",
      "code": "30C",
      "score": 0.57,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1038,
      "y": 1205,
      "width": 56,
      "height": 330,
      "kind": "chip",
      "code": "14H",
      "type": "7417",
      "score": 0.897,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 513,
      "y": 114,
      "width": 59,
      "height": 304,
      "kind": "chip",
      "code": "30B",
      "score": 0.859,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 337,
      "y": 804,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "19E",
      "score": 0.625,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 852,
      "y": 776,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.578,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2843,
      "y": 49,
      "width": 125,
      "height": 386,
      "kind": "chip",
      "score": 0,
      "finder": "side by side, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2968,
      "y": 49,
      "width": 124,
      "height": 386,
      "kind": "chip",
      "score": 0,
      "finder": "side by side, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3092,
      "y": 49,
      "width": 124,
      "height": 386,
      "kind": "chip",
      "score": 0,
      "finder": "side by side, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1393,
      "y": 457,
      "width": 103,
      "height": 256,
      "kind": "chip",
      "code": "7C",
      "score": 0.321,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1005,
      "y": 371,
      "width": 78,
      "height": 299,
      "kind": "chip",
      "code": "27C",
      "score": 0.487,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 651,
      "y": 361,
      "width": 78,
      "height": 229,
      "kind": "chip",
      "code": "24C",
      "score": 0.402,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3451,
      "y": 530,
      "width": 68,
      "height": 231,
      "kind": "chip",
      "code": "9E",
      "score": 0.601,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2080,
      "y": 1902,
      "width": 68,
      "height": 219,
      "kind": "chip",
      "code": "7C",
      "score": 0.68,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3452,
      "y": 904,
      "width": 65,
      "height": 220,
      "kind": "chip",
      "code": "26F",
      "score": 0.706,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1048,
      "y": 1826,
      "width": 72,
      "height": 180,
      "kind": "chip",
      "code": "4A",
      "type": "7472",
      "score": 0.423,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 843,
      "y": 1088,
      "width": 61,
      "height": 199,
      "kind": "chip",
      "score": 0.438,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2401,
      "y": 1441,
      "width": 117,
      "height": 239,
      "kind": "gate",
      "gate": "other",
      "code": "6F",
      "score": 0.352,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2640,
      "y": 606,
      "width": 154,
      "height": 79,
      "kind": "gate",
      "gate": "nor",
      "code": "15A",
      "score": 0.329,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 917,
      "y": 1576,
      "width": 59,
      "height": 72,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "4C",
      "score": 0.365,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2568,
      "y": 1668,
      "width": 51,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "score": 0.368,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2004,
      "y": 2291,
      "width": 54,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "score": 0.315,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2264,
      "y": 1052,
      "width": 51,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "score": 0.402,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2692,
      "y": 1670,
      "width": 50,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "26C",
      "score": 0.359,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2077,
      "y": 1055,
      "width": 47,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "26C",
      "score": 0.331,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1334,
      "y": 919,
      "width": 43,
      "height": 69,
      "kind": "gate",
      "gate": "nor",
      "score": 0.439,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3361,
      "y": 445,
      "width": 36,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "17A",
      "score": 0.33,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1145,
      "y": 2376,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "12F",
      "score": 0.403,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2010,
      "y": 2193,
      "width": 43,
      "height": 43,
      "kind": "gate",
      "gate": "not",
      "code": "13D",
      "score": 0.435,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1541,
      "y": 858,
      "width": 66,
      "height": 384,
      "kind": "chip",
      "code": "4F",
      "score": 0.904,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 527,
      "y": 381,
      "width": 71,
      "height": 297,
      "kind": "chip",
      "code": "7B",
      "score": 0.627,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1847,
      "y": 1616,
      "width": 63,
      "height": 332,
      "kind": "chip",
      "code": "29B",
      "score": 0.571,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2910,
      "y": 334,
      "width": 64,
      "height": 290,
      "kind": "chip",
      "code": "9A",
      "score": 0.835,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1852,
      "y": 373,
      "width": 67,
      "height": 242,
      "kind": "chip",
      "code": "4A",
      "score": 0.825,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2912,
      "y": 773,
      "width": 60,
      "height": 217,
      "kind": "chip",
      "code": "29F",
      "score": 0.372,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2168,
      "y": 407,
      "width": 59,
      "height": 206,
      "kind": "chip",
      "code": "9B",
      "score": 0.605,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3284,
      "y": 1120,
      "width": 59,
      "height": 195,
      "kind": "chip",
      "code": "27C",
      "score": 0.331,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1851,
      "y": 975,
      "width": 63,
      "height": 139,
      "kind": "chip",
      "code": "6B",
      "score": 0.671,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2899,
      "y": 888,
      "width": 76,
      "height": 84,
      "kind": "gate",
      "gate": "not",
      "score": 0.437,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2006,
      "y": 1699,
      "width": 56,
      "height": 61,
      "kind": "gate",
      "gate": "other",
      "code": "20A",
      "score": 0.416,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1688,
      "y": 1501,
      "width": 45,
      "height": 74,
      "kind": "gate",
      "gate": "nand",
      "code": "25A",
      "score": 0.307,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1680,
      "y": 619,
      "width": 43,
      "height": 70,
      "kind": "gate",
      "gate": "nor",
      "code": "23C",
      "score": 0.63,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2437,
      "y": 871,
      "width": 50,
      "height": 56,
      "kind": "gate",
      "gate": "and",
      "code": "3A",
      "score": 0.409,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1824,
      "y": 225,
      "width": 38,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "13F",
      "score": 0.628,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 828,
      "y": 622,
      "width": 38,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "23A",
      "score": 0.69,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1852,
      "y": 1421,
      "width": 36,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "26C",
      "score": 0.563,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 640,
      "y": 1068,
      "width": 33,
      "height": 59,
      "kind": "gate",
      "gate": "nor",
      "code": "27A",
      "score": 0.788,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3406,
      "y": 1330,
      "width": 34,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "23A",
      "score": 0.672,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    }
  ]
}
