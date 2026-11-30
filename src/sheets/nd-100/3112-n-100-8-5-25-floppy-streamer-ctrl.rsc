{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2026-11-30T00:56:14Z"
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
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324012-B1.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324012-B2.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324012-C1.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324012-C2.jpg",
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
  }
}
