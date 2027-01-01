{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 6,
    "modified": "2027-01-01T21:21:18Z"
  },
  "sheet": {
    "id": "3106",
    "title": "N-100 FLOPPY & STREAMER CONTROLLER",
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
    "number": "3106",
    "partNumber": "324006",
    "title": "N-100 Floppy & Streamer Controller",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "Floppy disc (both 8\" and 5¼\") and Streamer tape controller. Up to 3 floppy disc drives can be connected, unit 0, 1 and 2. One Streamer drive can be connected, unit 0. The streamer drive did not have it's own driver/data field in Sintran III, only accessible from the Backup-System. Connected to hardware interrupt level 11. Using 2 piece of SRAM chips, 2048 x 8 bits x 2 piece (total 4 KB).",
    "printVersion": "D",
    "ecoVersion": "L",
    "printVersions": [
      {
        "print": "C",
        "eco": "L"
      },
      {
        "print": "D",
        "eco": "L"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 367,
        "heightMm": 280
      },
      "layers": 3
    },
    "leds": [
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
        "name": "SN74LS461",
        "description": "8-bit counter x 3 pieces",
        "url": "http://sintran.com/library/libother/extern/SM74461.pdf"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "3106-n-100-floppy-streamer-controller-files/sources/page1-nd-11.021.1-p104.png",
      "title": "page 1 - ND-11.021.1 p104"
    },
    {
      "file": "3106-n-100-floppy-streamer-controller-files/sources/page2-nd-11.021.1-p105.png",
      "title": "page 2 - ND-11.021.1 p105"
    },
    {
      "file": "3106-n-100-floppy-streamer-controller-files/sources/page3-nd-11.021.1-p106.png",
      "title": "page 3 - ND-11.021.1 p106"
    },
    {
      "file": "3106-n-100-floppy-streamer-controller-files/sources/page4-nd-11.021.1-p107.png",
      "title": "page 4 - ND-11.021.1 p107"
    },
    {
      "file": "3106-n-100-floppy-streamer-controller-files/sources/page5-nd-11.021.1-p108.png",
      "title": "page 5 - ND-11.021.1 p108"
    },
    {
      "file": "3106-n-100-floppy-streamer-controller-files/sources/page6-nd-11.021.1-p109.png",
      "title": "page 6 - ND-11.021.1 p109"
    }
  ],
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324006-C1.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324006-C2.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324006-D1.jpg",
        "catalogueFile": "324006/324006-Component Side - PCB Version D.jpg",
        "side": "component",
        "version": "D",
        "caption": "Component side, PCB version D"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324006-D2.jpg",
        "catalogueFile": "324006/324006-Solder Side - PCB Version D.jpg",
        "side": "solder",
        "version": "D",
        "caption": "Solder side, PCB version D"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324006.html",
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
      "x": 1075,
      "y": 2142,
      "width": 134,
      "height": 319,
      "kind": "chip",
      "code": "4B",
      "score": 0.363,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1080,
      "y": 1741,
      "width": 123,
      "height": 298,
      "kind": "chip",
      "code": "7C",
      "score": 0.526,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3124,
      "y": 1616,
      "width": 69,
      "height": 468,
      "kind": "chip",
      "code": "12D",
      "score": 0.83,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1085,
      "y": 1349,
      "width": 114,
      "height": 265,
      "kind": "chip",
      "code": "7B",
      "score": 0.581,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2975,
      "y": 1139,
      "width": 93,
      "height": 310,
      "kind": "chip",
      "code": "5D",
      "type": "74151",
      "score": 0.412,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2257,
      "y": 377,
      "width": 81,
      "height": 313,
      "kind": "chip",
      "code": "12A",
      "score": 0.909,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1388,
      "y": 383,
      "width": 83,
      "height": 303,
      "kind": "chip",
      "code": "11A",
      "score": 0.717,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1071,
      "y": 389,
      "width": 80,
      "height": 298,
      "kind": "chip",
      "code": "8B",
      "score": 0.851,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2978,
      "y": 740,
      "width": 97,
      "height": 243,
      "kind": "chip",
      "code": "3C",
      "score": 0.516,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1820,
      "y": 392,
      "width": 74,
      "height": 292,
      "kind": "chip",
      "code": "9B",
      "score": 0.835,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2980,
      "y": 388,
      "width": 94,
      "height": 228,
      "kind": "chip",
      "score": 0.394,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 640,
      "y": 407,
      "width": 69,
      "height": 303,
      "kind": "chip",
      "code": "9A",
      "score": 0.898,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1072,
      "y": 799,
      "width": 70,
      "height": 287,
      "kind": "chip",
      "code": "3B",
      "score": 0.868,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 634,
      "y": 1904,
      "width": 65,
      "height": 284,
      "kind": "chip",
      "code": "3A",
      "score": 0.9,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 636,
      "y": 1352,
      "width": 66,
      "height": 269,
      "kind": "chip",
      "code": "8A",
      "score": 0.703,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 636,
      "y": 699,
      "width": 67,
      "height": 261,
      "kind": "chip",
      "code": "2A",
      "score": 0.812,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1388,
      "y": 814,
      "width": 67,
      "height": 257,
      "kind": "chip",
      "code": "1B",
      "score": 0.724,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1447,
      "y": 1350,
      "width": 63,
      "height": 265,
      "kind": "chip",
      "code": "6B",
      "score": 0.726,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1445,
      "y": 1753,
      "width": 65,
      "height": 250,
      "kind": "chip",
      "code": "6C",
      "score": 0.705,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3317,
      "y": 344,
      "width": 65,
      "height": 227,
      "kind": "chip",
      "code": "10C",
      "score": 0.408,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2166,
      "y": 1504,
      "width": 64,
      "height": 228,
      "kind": "chip",
      "code": "1D",
      "score": 0.66,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2689,
      "y": 1841,
      "width": 64,
      "height": 227,
      "kind": "chip",
      "code": "2C",
      "score": 0.622,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2688,
      "y": 1255,
      "width": 67,
      "height": 215,
      "kind": "chip",
      "code": "9C",
      "score": 0.398,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 641,
      "y": 1656,
      "width": 58,
      "height": 237,
      "kind": "chip",
      "code": "1A",
      "score": 0.745,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3317,
      "y": 758,
      "width": 58,
      "height": 209,
      "kind": "chip",
      "code": "1C",
      "score": 0.742,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2261,
      "y": 855,
      "width": 58,
      "height": 198,
      "kind": "chip",
      "code": "4C",
      "score": 0.79,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1446,
      "y": 2235,
      "width": 62,
      "height": 84,
      "kind": "chip",
      "code": "5C",
      "score": 0.307,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2164,
      "y": 1664,
      "width": 74,
      "height": 92,
      "kind": "gate",
      "gate": "buffer",
      "code": "1D",
      "score": 0.514,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2166,
      "y": 1605,
      "width": 63,
      "height": 90,
      "kind": "gate",
      "gate": "buffer",
      "code": "1D",
      "score": 0.401,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1722,
      "y": 1505,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "9D",
      "score": 0.335,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2157,
      "y": 1738,
      "width": 65,
      "height": 63,
      "kind": "gate",
      "gate": "buffer",
      "code": "1D",
      "score": 0.366,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3316,
      "y": 1084,
      "width": 60,
      "height": 68,
      "kind": "gate",
      "gate": "and",
      "code": "4C",
      "score": 0.492,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2163,
      "y": 1494,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "buffer",
      "code": "1D",
      "score": 0.454,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3313,
      "y": 1429,
      "width": 58,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "4E",
      "score": 0.429,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1837,
      "y": 2065,
      "width": 57,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "score": 0.504,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1845,
      "y": 1419,
      "width": 49,
      "height": 70,
      "kind": "gate",
      "gate": "nand",
      "code": "4D",
      "score": 0.529,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3322,
      "y": 1186,
      "width": 46,
      "height": 72,
      "kind": "gate",
      "gate": "and",
      "code": "10F",
      "score": 0.388,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2159,
      "y": 1432,
      "width": 63,
      "height": 52,
      "kind": "gate",
      "gate": "buffer",
      "code": "1D",
      "score": 0.329,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1860,
      "y": 1862,
      "width": 36,
      "height": 89,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "score": 0.418,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1845,
      "y": 1330,
      "width": 49,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4D",
      "score": 0.499,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3338,
      "y": 1810,
      "width": 56,
      "height": 56,
      "kind": "gate",
      "gate": "or",
      "code": "15D",
      "score": 0.302,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1839,
      "y": 2161,
      "width": 52,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "score": 0.481,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2414,
      "y": 1563,
      "width": 38,
      "height": 77,
      "kind": "gate",
      "gate": "nand",
      "code": "11D",
      "score": 0.456,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1964,
      "y": 2504,
      "width": 44,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "1E",
      "score": 0.429,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1844,
      "y": 1972,
      "width": 45,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "score": 0.531,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2994,
      "y": 1791,
      "width": 48,
      "height": 55,
      "kind": "gate",
      "gate": "and",
      "code": "13B",
      "score": 0.343,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3368,
      "y": 1894,
      "width": 36,
      "height": 73,
      "kind": "gate",
      "gate": "nor",
      "code": "1D",
      "score": 0.478,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2093,
      "y": 2272,
      "width": 42,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "10F",
      "score": 0.521,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3246,
      "y": 1254,
      "width": 55,
      "height": 46,
      "kind": "gate",
      "gate": "and",
      "code": "15A",
      "score": 0.527,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3369,
      "y": 1991,
      "width": 41,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "8E",
      "score": 0.412,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2095,
      "y": 2491,
      "width": 37,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "score": 0.603,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2121,
      "y": 2280,
      "width": 43,
      "height": 53,
      "kind": "gate",
      "gate": "nand",
      "code": "10F",
      "score": 0.383,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3345,
      "y": 1307,
      "width": 36,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "10F",
      "score": 0.668,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2502,
      "y": 2366,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "score": 0.463,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2291,
      "y": 1371,
      "width": 36,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "score": 0.654,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2415,
      "y": 1372,
      "width": 37,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "score": 0.586,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3375,
      "y": 1715,
      "width": 29,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "code": "15D",
      "score": 0.57,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1331,
      "y": 132,
      "width": 78,
      "height": 435,
      "kind": "chip",
      "code": "11E",
      "score": 0.571,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1480,
      "y": 769,
      "width": 62,
      "height": 338,
      "kind": "chip",
      "code": "6F",
      "score": 0.734,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1481,
      "y": 1235,
      "width": 65,
      "height": 263,
      "kind": "chip",
      "code": "7F",
      "score": 0.854,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1076,
      "y": 1615,
      "width": 59,
      "height": 271,
      "kind": "chip",
      "code": "2B",
      "score": 0.863,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 521,
      "y": 423,
      "width": 67,
      "height": 238,
      "kind": "chip",
      "code": "11B",
      "score": 0.467,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1078,
      "y": 1241,
      "width": 57,
      "height": 266,
      "kind": "chip",
      "code": "9F",
      "score": 0.862,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 525,
      "y": 89,
      "width": 59,
      "height": 209,
      "kind": "chip",
      "code": "2B",
      "type": "7432",
      "score": 0.412,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2727,
      "y": 1767,
      "width": 63,
      "height": 191,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.805,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2907,
      "y": 1289,
      "width": 72,
      "height": 58,
      "kind": "gate",
      "gate": "and",
      "code": "4E",
      "score": 0.373,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 950,
      "y": 2110,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "18E",
      "score": 0.328,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3345,
      "y": 653,
      "width": 67,
      "height": 59,
      "kind": "gate",
      "gate": "and",
      "code": "4E",
      "score": 0.367,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3229,
      "y": 1104,
      "width": 57,
      "height": 68,
      "kind": "gate",
      "gate": "or",
      "code": "2D",
      "score": 0.334,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1919,
      "y": 2235,
      "width": 60,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "9D",
      "score": 0.408,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2250,
      "y": 1918,
      "width": 41,
      "height": 87,
      "kind": "gate",
      "gate": "nor",
      "code": "6D",
      "score": 0.363,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2262,
      "y": 1735,
      "width": 56,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "15D",
      "score": 0.381,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 519,
      "y": 1803,
      "width": 56,
      "height": 63,
      "kind": "gate",
      "gate": "buffer",
      "code": "32C",
      "score": 0.362,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2665,
      "y": 1144,
      "width": 59,
      "height": 59,
      "kind": "gate",
      "gate": "and",
      "code": "4E",
      "score": 0.334,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3354,
      "y": 927,
      "width": 55,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "7D",
      "score": 0.57,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1676,
      "y": 2088,
      "width": 50,
      "height": 68,
      "kind": "gate",
      "gate": "and",
      "code": "17D",
      "score": 0.353,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3038,
      "y": 710,
      "width": 39,
      "height": 87,
      "kind": "gate",
      "gate": "nand",
      "code": "9D",
      "score": 0.521,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3014,
      "y": 817,
      "width": 56,
      "height": 59,
      "kind": "gate",
      "gate": "or",
      "code": "9D",
      "score": 0.372,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 362,
      "y": 2052,
      "width": 55,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "15D",
      "score": 0.366,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 366,
      "y": 2172,
      "width": 48,
      "height": 68,
      "kind": "gate",
      "gate": "and",
      "code": "15A",
      "score": 0.506,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1943,
      "y": 2131,
      "width": 45,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "9D",
      "score": 0.482,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 476,
      "y": 1680,
      "width": 52,
      "height": 59,
      "kind": "gate",
      "gate": "and",
      "code": "1A",
      "score": 0.492,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 461,
      "y": 1116,
      "width": 51,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "score": 0.475,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3220,
      "y": 650,
      "width": 43,
      "height": 71,
      "kind": "gate",
      "gate": "nand",
      "code": "5F",
      "score": 0.562,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 483,
      "y": 1392,
      "width": 36,
      "height": 75,
      "kind": "gate",
      "gate": "nor",
      "code": "1D",
      "score": 0.759,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2162,
      "y": 1747,
      "width": 38,
      "height": 70,
      "kind": "gate",
      "gate": "nand",
      "code": "5E",
      "score": 0.537,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 487,
      "y": 867,
      "width": 37,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "score": 0.564,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 640,
      "y": 1408,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "gate": "nor",
      "code": "23C",
      "score": 0.677,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1949,
      "y": 738,
      "width": 37,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "1F",
      "score": 0.575,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1448,
      "y": 714,
      "width": 42,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "12E",
      "score": 0.616,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1856,
      "y": 2032,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "23C",
      "score": 0.676,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3128,
      "y": 1611,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "5E",
      "score": 0.688,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3130,
      "y": 1422,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "5F",
      "score": 0.792,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3222,
      "y": 1610,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4D",
      "score": 0.625,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1639,
      "y": 340,
      "width": 38,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "19E",
      "score": 0.555,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1542,
      "y": 2062,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "26C",
      "score": 0.487,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1605,
      "y": 1084,
      "width": 36,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "score": 0.536,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2698,
      "y": 768,
      "width": 31,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "1D",
      "score": 0.663,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2103,
      "y": 1085,
      "width": 35,
      "height": 58,
      "kind": "gate",
      "gate": "nor",
      "score": 0.702,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1293,
      "y": 1898,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "1E",
      "score": 0.693,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3040,
      "y": 1033,
      "width": 29,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "5F",
      "score": 0.669,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2945,
      "y": 1193,
      "width": 34,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "14D",
      "score": 0.625,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2043,
      "y": 2144,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.566,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3130,
      "y": 1521,
      "width": 31,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "5B",
      "score": 0.534,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2011,
      "y": 1182,
      "width": 30,
      "height": 54,
      "kind": "gate",
      "gate": "nor",
      "code": "5E",
      "score": 0.657,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1906,
      "y": 1749,
      "width": 152,
      "height": 529,
      "kind": "chip",
      "code": "13E",
      "score": 0.461,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2529,
      "y": 1751,
      "width": 155,
      "height": 517,
      "kind": "chip",
      "code": "27C",
      "score": 0.316,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 558,
      "y": 1739,
      "width": 137,
      "height": 445,
      "kind": "chip",
      "code": "21G",
      "type": "7416",
      "score": 0.403,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3046,
      "y": 816,
      "width": 138,
      "height": 403,
      "kind": "chip",
      "code": "22H",
      "score": 0.303,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 572,
      "y": 2056,
      "width": 109,
      "height": 379,
      "kind": "chip",
      "score": 0.335,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2190,
      "y": 721,
      "width": 96,
      "height": 345,
      "kind": "chip",
      "code": "23H",
      "score": 0.464,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3464,
      "y": 389,
      "width": 99,
      "height": 258,
      "kind": "chip",
      "score": 0.334,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 935,
      "y": 333,
      "width": 77,
      "height": 273,
      "kind": "chip",
      "code": "24F",
      "score": 0.656,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1747,
      "y": 393,
      "width": 72,
      "height": 289,
      "kind": "chip",
      "code": "1E",
      "score": 0.834,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 936,
      "y": 627,
      "width": 69,
      "height": 246,
      "kind": "chip",
      "code": "15F",
      "score": 0.819,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1094,
      "y": 1252,
      "width": 67,
      "height": 243,
      "kind": "chip",
      "code": "17H",
      "score": 0.829,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3314,
      "y": 1773,
      "width": 63,
      "height": 226,
      "kind": "chip",
      "code": "25F",
      "score": 0.416,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1160,
      "y": 2065,
      "width": 60,
      "height": 210,
      "kind": "chip",
      "code": "6G",
      "score": 0.632,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1596,
      "y": 2126,
      "width": 59,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "23D",
      "score": 0.446,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2268,
      "y": 2134,
      "width": 67,
      "height": 55,
      "kind": "gate",
      "gate": "or",
      "code": "21B",
      "score": 0.439,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2439,
      "y": 849,
      "width": 61,
      "height": 59,
      "kind": "gate",
      "gate": "and",
      "code": "3E",
      "score": 0.581,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2129,
      "y": 1692,
      "width": 59,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "9D",
      "score": 0.361,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1977,
      "y": 755,
      "width": 51,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "23D",
      "score": 0.332,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2440,
      "y": 980,
      "width": 58,
      "height": 53,
      "kind": "gate",
      "gate": "or",
      "code": "3E",
      "score": 0.608,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2223,
      "y": 1228,
      "width": 55,
      "height": 52,
      "kind": "gate",
      "gate": "or",
      "code": "12A",
      "score": 0.633,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2222,
      "y": 1355,
      "width": 56,
      "height": 47,
      "kind": "gate",
      "gate": "or",
      "code": "12C",
      "score": 0.593,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3493,
      "y": 1426,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "24H",
      "score": 0.581,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 412,
      "y": 1023,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "1E",
      "score": 0.481,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3493,
      "y": 1331,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "24H",
      "score": 0.582,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2184,
      "y": 2209,
      "width": 38,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.627,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 971,
      "y": 1148,
      "width": 37,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "23A",
      "score": 0.525,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1969,
      "y": 1674,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "5E",
      "score": 0.732,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2280,
      "y": 1819,
      "width": 36,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.608,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1126,
      "y": 2377,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "10F",
      "score": 0.611,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3493,
      "y": 1522,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "24H",
      "score": 0.616,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3089,
      "y": 1355,
      "width": 40,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.47,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3310,
      "y": 1159,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "19E",
      "score": 0.645,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1912,
      "y": 943,
      "width": 35,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "23C",
      "score": 0.705,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2280,
      "y": 1946,
      "width": 36,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "score": 0.637,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2900,
      "y": 2042,
      "width": 34,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "score": 0.358,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3215,
      "y": 562,
      "width": 39,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "score": 0.554,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3092,
      "y": 546,
      "width": 35,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "score": 0.623,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 568,
      "y": 1396,
      "width": 35,
      "height": 43,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "score": 0.532,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2748,
      "y": 218,
      "width": 130,
      "height": 341,
      "kind": "chip",
      "code": "8C",
      "type": "7486",
      "score": 0.602,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1948,
      "y": 256,
      "width": 121,
      "height": 328,
      "kind": "chip",
      "code": "26G",
      "score": 0.391,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1051,
      "y": 1681,
      "width": 74,
      "height": 507,
      "kind": "chip",
      "code": "15H",
      "type": "7414",
      "score": 0.727,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3128,
      "y": 244,
      "width": 115,
      "height": 290,
      "kind": "chip",
      "code": "35D",
      "score": 0.459,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2072,
      "y": 238,
      "width": 111,
      "height": 301,
      "kind": "chip",
      "code": "1G",
      "score": 0.526,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1665,
      "y": 789,
      "width": 88,
      "height": 331,
      "kind": "chip",
      "code": "3A",
      "score": 0.65,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1052,
      "y": 1344,
      "width": 81,
      "height": 359,
      "kind": "chip",
      "code": "4H",
      "score": 0.713,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2739,
      "y": 1431,
      "width": 100,
      "height": 254,
      "kind": "chip",
      "code": "16G",
      "type": "VP5",
      "score": 0.782,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 532,
      "y": 260,
      "width": 71,
      "height": 259,
      "kind": "chip",
      "code": "3B",
      "score": 0.373,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 355,
      "y": 973,
      "width": 41,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "12E",
      "score": 0.669,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 872,
      "y": 943,
      "width": 34,
      "height": 52,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.597,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2871,
      "y": 218,
      "width": 127,
      "height": 341,
      "kind": "chip",
      "score": 0,
      "finder": "side by side, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2998,
      "y": 218,
      "width": 124,
      "height": 341,
      "kind": "chip",
      "score": 0,
      "finder": "side by side, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3122,
      "y": 218,
      "width": 125,
      "height": 341,
      "kind": "chip",
      "score": 0,
      "finder": "side by side, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1566,
      "y": 2152,
      "width": 103,
      "height": 424,
      "kind": "chip",
      "code": "29D",
      "score": 0.576,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3222,
      "y": 492,
      "width": 102,
      "height": 317,
      "kind": "chip",
      "code": "5C",
      "score": 0.654,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1132,
      "y": 1443,
      "width": 72,
      "height": 360,
      "kind": "chip",
      "code": "1E",
      "score": 0.581,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2300,
      "y": 2185,
      "width": 74,
      "height": 330,
      "kind": "chip",
      "code": "3E",
      "score": 0.336,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1601,
      "y": 470,
      "width": 105,
      "height": 232,
      "kind": "chip",
      "code": "3E",
      "type": "7437",
      "score": 0.469,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1011,
      "y": 2104,
      "width": 91,
      "height": 229,
      "kind": "chip",
      "code": "27D",
      "score": 0.329,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1012,
      "y": 2421,
      "width": 94,
      "height": 221,
      "kind": "chip",
      "code": "27D",
      "score": 0.346,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 384,
      "y": 1180,
      "width": 72,
      "height": 234,
      "kind": "chip",
      "score": 0.397,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 388,
      "y": 711,
      "width": 63,
      "height": 247,
      "kind": "chip",
      "code": "27E",
      "type": "7427",
      "score": 0.323,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1886,
      "y": 1635,
      "width": 66,
      "height": 235,
      "kind": "chip",
      "code": "28B",
      "type": "7428",
      "score": 0.479,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2417,
      "y": 485,
      "width": 65,
      "height": 209,
      "kind": "chip",
      "code": "31F",
      "score": 0.307,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2404,
      "y": 1194,
      "width": 85,
      "height": 158,
      "kind": "chip",
      "code": "31A",
      "score": 0.48,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3162,
      "y": 1871,
      "width": 63,
      "height": 199,
      "kind": "chip",
      "code": "5D",
      "type": "7414",
      "score": 0.327,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2823,
      "y": 1557,
      "width": 55,
      "height": 201,
      "kind": "chip",
      "code": "6A",
      "score": 0.322,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2020,
      "y": 595,
      "width": 48,
      "height": 69,
      "kind": "chip",
      "code": "3D",
      "score": 0.304,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3098,
      "y": 1363,
      "width": 50,
      "height": 105,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "16A",
      "score": 0.493,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1429,
      "y": 2307,
      "width": 70,
      "height": 74,
      "kind": "gate",
      "gate": "and",
      "code": "7D",
      "score": 0.343,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 377,
      "y": 2519,
      "width": 52,
      "height": 73,
      "kind": "gate",
      "gate": "and",
      "code": "26C",
      "score": 0.378,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 379,
      "y": 2235,
      "width": 49,
      "height": 77,
      "kind": "gate",
      "gate": "nand",
      "code": "27A",
      "score": 0.403,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3112,
      "y": 1835,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "18E",
      "score": 0.319,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 379,
      "y": 2425,
      "width": 48,
      "height": 76,
      "kind": "gate",
      "gate": "and",
      "code": "27A",
      "score": 0.328,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 381,
      "y": 1860,
      "width": 44,
      "height": 79,
      "kind": "gate",
      "gate": "and",
      "code": "28A",
      "score": 0.532,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 381,
      "y": 2329,
      "width": 44,
      "height": 79,
      "kind": "gate",
      "gate": "nand",
      "code": "27A",
      "score": 0.564,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 380,
      "y": 2144,
      "width": 46,
      "height": 74,
      "kind": "gate",
      "gate": "nand",
      "code": "27A",
      "score": 0.358,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 397,
      "y": 1762,
      "width": 38,
      "height": 89,
      "kind": "gate",
      "gate": "nand",
      "code": "29A",
      "score": 0.52,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 382,
      "y": 1578,
      "width": 42,
      "height": 79,
      "kind": "gate",
      "gate": "nand",
      "code": "29A",
      "score": 0.466,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1435,
      "y": 2630,
      "width": 59,
      "height": 55,
      "kind": "gate",
      "gate": "and",
      "code": "8D",
      "score": 0.35,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 396,
      "y": 2048,
      "width": 40,
      "height": 81,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "score": 0.339,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 382,
      "y": 1957,
      "width": 42,
      "height": 75,
      "kind": "gate",
      "gate": "nand",
      "code": "28A",
      "score": 0.558,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 398,
      "y": 1482,
      "width": 36,
      "height": 85,
      "kind": "gate",
      "gate": "nand",
      "code": "29A",
      "score": 0.58,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 382,
      "y": 1674,
      "width": 41,
      "height": 75,
      "kind": "gate",
      "gate": "nand",
      "code": "29A",
      "score": 0.568,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3114,
      "y": 2121,
      "width": 58,
      "height": 52,
      "kind": "gate",
      "gate": "or",
      "code": "15D",
      "score": 0.361,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3503,
      "y": 1844,
      "width": 41,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "4F",
      "score": 0.302,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3312,
      "y": 1689,
      "width": 41,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "score": 0.301,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1443,
      "y": 2224,
      "width": 49,
      "height": 51,
      "kind": "gate",
      "gate": "and",
      "code": "1A",
      "score": 0.366,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1834,
      "y": 1489,
      "width": 41,
      "height": 59,
      "kind": "gate",
      "gate": "or",
      "code": "4D",
      "score": 0.37,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2880,
      "y": 605,
      "width": 52,
      "height": 44,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.521,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1476,
      "y": 869,
      "width": 37,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "7C",
      "score": 0.426,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1978,
      "y": 2026,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "score": 0.517,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3413,
      "y": 1380,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "4D",
      "score": 0.617,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3225,
      "y": 1708,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "4D",
      "score": 0.543,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3412,
      "y": 1865,
      "width": 35,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.561,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2536,
      "y": 600,
      "width": 45,
      "height": 42,
      "kind": "gate",
      "gate": "not",
      "code": "14B",
      "score": 0.316,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3318,
      "y": 1866,
      "width": 34,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "19C",
      "score": 0.564,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2476,
      "y": 2606,
      "width": 36,
      "height": 49,
      "kind": "gate",
      "gate": "nand",
      "code": "26F",
      "score": 0.398,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 389,
      "y": 2626,
      "width": 34,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "26C",
      "score": 0.584,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2538,
      "y": 843,
      "width": 40,
      "height": 43,
      "kind": "gate",
      "gate": "not",
      "code": "31H",
      "score": 0.645,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1420,
      "y": 1563,
      "width": 34,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "code": "26C",
      "score": 0.509,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 753,
      "y": 447,
      "width": 39,
      "height": 33,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.335,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 752,
      "y": 606,
      "width": 41,
      "height": 30,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.343,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2753,
      "y": 2088,
      "width": 33,
      "height": 37,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "score": 0.411,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 754,
      "y": 419,
      "width": 37,
      "height": 30,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.395,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1885,
      "y": 2048,
      "width": 27,
      "height": 34,
      "kind": "gate",
      "gate": "nand",
      "code": "4F",
      "score": 0.381,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 538,
      "y": 411,
      "width": 85,
      "height": 351,
      "kind": "chip",
      "code": "2B",
      "score": 0.656,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2184,
      "y": 386,
      "width": 70,
      "height": 374,
      "kind": "chip",
      "score": 0.868,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2937,
      "y": 383,
      "width": 65,
      "height": 344,
      "kind": "chip",
      "code": "9F",
      "score": 0.873,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1879,
      "y": 356,
      "width": 65,
      "height": 241,
      "kind": "chip",
      "code": "4B",
      "score": 0.369,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2937,
      "y": 842,
      "width": 63,
      "height": 244,
      "kind": "chip",
      "score": 0.327,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1874,
      "y": 1033,
      "width": 64,
      "height": 229,
      "kind": "chip",
      "code": "6B",
      "score": 0.421,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1565,
      "y": 1037,
      "width": 65,
      "height": 175,
      "kind": "chip",
      "code": "6B",
      "type": "7483",
      "score": 0.752,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2939,
      "y": 953,
      "width": 68,
      "height": 111,
      "kind": "gate",
      "gate": "not",
      "score": 0.479,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2421,
      "y": 944,
      "width": 85,
      "height": 75,
      "kind": "gate",
      "gate": "and",
      "code": "5F",
      "score": 0.487,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1712,
      "y": 1590,
      "width": 76,
      "height": 71,
      "kind": "gate",
      "gate": "and",
      "code": "25C",
      "score": 0.344,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2032,
      "y": 1796,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "27A",
      "score": 0.683,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1847,
      "y": 289,
      "width": 38,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "23F",
      "score": 0.636,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 844,
      "y": 695,
      "width": 44,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "21F",
      "score": 0.625,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1871,
      "y": 1512,
      "width": 41,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "26C",
      "score": 0.601,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3429,
      "y": 1418,
      "width": 38,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "23A",
      "score": 0.764,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 658,
      "y": 1141,
      "width": 31,
      "height": 69,
      "kind": "gate",
      "gate": "nor",
      "code": "22F",
      "score": 0.846,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1704,
      "y": 702,
      "width": 36,
      "height": 52,
      "kind": "gate",
      "gate": "nor",
      "code": "7A",
      "score": 0.712,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    }
  ]
}
