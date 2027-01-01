{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2027-01-01T21:21:09Z"
  },
  "sheet": {
    "id": "3033",
    "title": "N-100 CPU CX Version",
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
    "number": "3033",
    "partNumber": "322663(91)",
    "title": "N-100 CPU 32 Bit CX Version",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "ND-100 CX CPU with 32 bit floating point. The ND-100 µprogram is stored in PROMs, arranged as 4K of 64 bits words. Using 4 pieces of the SRAM, 1024 x 4 bits x 4 pieces (total 2 KB).",
    "printVersion": "S",
    "ecoVersion": "V",
    "printVersions": [
      {
        "print": "B",
        "eco": "V"
      },
      {
        "print": "E",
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
      "layers": 6
    },
    "leds": [
      {
        "id": "LD4",
        "color": "green",
        "text": "LD4 (green) - Selftest passed"
      },
      {
        "id": "LD3",
        "color": "red",
        "text": "LD3 (red) - Selftest failed"
      }
    ],
    "switches": [
      {
        "id": "TH1 (J14)",
        "text": "TH1 (J14) - Console baudrate selector"
      },
      {
        "id": "TH2 (J12)",
        "text": "TH2 (J12) - ALD selector"
      },
      {
        "id": "TP1 (A28)",
        "text": "TP1 (A28) - RTC frequency adjustment (factory adjusted)"
      }
    ],
    "connectors": [
      {
        "id": "A",
        "text": "(A) Console and panel"
      },
      {
        "id": "B",
        "text": "(B) Internal CPU/MMS bus"
      },
      {
        "id": "C",
        "text": "(C) Standard ND-100 system bus"
      }
    ],
    "chipset": [
      {
        "name": "02600N"
      },
      {
        "name": "02601N"
      },
      {
        "name": "02602P"
      },
      {
        "name": "02603P"
      },
      {
        "name": "02604M"
      },
      {
        "name": "02805M"
      },
      {
        "name": "02606M"
      },
      {
        "name": "02607M"
      },
      {
        "name": "02608M"
      },
      {
        "name": "02609M"
      },
      {
        "name": "02610M"
      },
      {
        "name": "02611M"
      },
      {
        "name": "02612M"
      },
      {
        "name": "02613M"
      },
      {
        "name": "02614M"
      },
      {
        "name": "02615M"
      },
      {
        "name": "08500D"
      },
      {
        "name": "08501D"
      },
      {
        "name": "08502D"
      },
      {
        "name": "08503D"
      },
      {
        "name": "08504D"
      },
      {
        "name": "08505D"
      },
      {
        "name": "08506D"
      },
      {
        "name": "08507D"
      },
      {
        "name": "08508D"
      },
      {
        "name": "08509D"
      },
      {
        "name": "08510D"
      },
      {
        "name": "08511D"
      },
      {
        "name": "08512D"
      },
      {
        "name": "08513E"
      },
      {
        "name": "08514E"
      },
      {
        "name": "08515E"
      },
      {
        "name": "08600D"
      },
      {
        "name": "08601D"
      },
      {
        "name": "08602D"
      },
      {
        "name": "AM2149",
        "description": "SRAM x 4 pieces",
        "url": "http://sintran.com/library/libother/extern/AM2149.pdf"
      },
      {
        "name": "AM2901",
        "description": "4 bits microprocessor slice x 4 pieces",
        "url": "http://sintran.com/library/libother/extern/AM2901.pdf"
      },
      {
        "name": "AM2914",
        "description": "Interrupt Controller x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/AM2914.pdf"
      },
      {
        "name": "F4702",
        "description": "Bit-rate generator x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/F4702.pdf"
      },
      {
        "name": "SN74482",
        "description": "4-bit slice control x 3 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74482.pdf"
      },
      {
        "name": "IM6402",
        "description": "UART",
        "url": "http://sintran.com/library/libother/extern/IM6402.pdf"
      },
      {
        "name": "TR1863",
        "description": "UART",
        "url": "http://sintran.com/library/libother/extern/TR1863.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-32266391-B1.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-32266391-B2.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-32266391-E1.jpg",
        "catalogueFile": "32266391/32266391-Component Side - PCB Version E.jpg",
        "side": "component",
        "version": "E",
        "caption": "Component side, PCB version E"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-32266391-E2.jpg",
        "catalogueFile": "32266391/32266391-Solder Side - PCB Version E.jpg",
        "side": "solder",
        "version": "E",
        "caption": "Solder side, PCB version E"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-32266391-S1.jpg",
        "catalogueFile": "32266391/32266391-Component Side - PCB Version S.jpg",
        "side": "component",
        "version": "S",
        "caption": "Component side, PCB version S"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-32266391-S2.jpg",
        "catalogueFile": "32266391/32266391-Solder Side - PCB Version S.jpg",
        "side": "solder",
        "version": "S",
        "caption": "Solder side, PCB version S"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-32266391.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      }
    ],
    "note": "Card file made 2026-11-29 from the ND manuals in NDInsight, SINTRAN, RetroCore and nd100x; no drawing of ours and no original schematic in the repository."
  },
  "io": {
    "summary": "Card 3033 - ND-100/CX CPU: issues every IOX cycle on the ND-100 bus (bus master, no IOX address of its own); built onto the board: console terminal 1 and the real-time clock; the operator panel's display processor is on the memory management card, not here",
    "role": "cpu",
    "drives": [
      {
        "signal": "BD1",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD3",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD5",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD7",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD9",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD11",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD13",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD15",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BREF",
        "what": "driven by the CPU (table: source C, used M; seen from an I/O card: not used by I/O cards)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "SEMRQ",
        "what": "driven by the CPU (880630 table: source C, used M; semaphore request, active low)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-100 / General Product Information, ND-100-BUS termination, dated 880630, page 2 table: a17 SEMRQ, source C (CPU), used M (memory); owner's decision 2026-11-30 (the 1980 table's older name PANREQ gave source I)",
        "confidence": "proven"
      },
      {
        "signal": "BINPUT",
        "what": "driven by the CPU (table: source CI, used CM; seen from an I/O card: out, wired OR (shared))",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BDRY",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BAPR",
        "what": "driven by the CPU (table: source CI, used MI; seen from an I/O card: bidir, wired OR (shared))",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "INIDENT",
        "what": "driven by the CPU (table: source CI, used I; the card receives IN... and gives OUT... (text F.2); seen from an I/O card: in)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "INGRANT",
        "what": "driven by the CPU (table: source CI, used I; the card receives IN... and gives OUT... (text F.2); seen from an I/O card: in)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD16",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD17",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD18",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD19",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD20",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD21",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD22",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD23",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "RUN",
        "what": "driven by the CPU (table: source C, used I; seen from an I/O card: in)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BINACK",
        "what": "driven by the CPU (table: source C, used I; seen from an I/O card: in)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BMCL",
        "what": "driven by the CPU (table: source CI, used CMI; seen from an I/O card: bidir, wired OR (shared))",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD0",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD2",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD4",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD6",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD8",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD10",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD12",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BD14",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BDAP",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BIOXE",
        "what": "driven by the CPU (table: source C, used I; seen from an I/O card: in)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "BMEM",
        "what": "driven by the CPU (table: source C, used MI; seen from an I/O card: in)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "OUTIDENT",
        "what": "driven by the CPU (table: source CI, used I; passed on to the next position (text F.2); seen from an I/O card: out)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      },
      {
        "signal": "OUTGRANT",
        "what": "driven by the CPU (table: source CI, used I; passed on to the next position (text F.2); seen from an I/O card: out)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU)",
        "confidence": "proven"
      }
    ],
    "cycles": [
      {
        "name": "iox write",
        "what": "the CPU starts it: set BD = {address}; set BAPR 0; wait 50 ns; set BAPR 1; set BD = {value}; wait 40 ns; set BIOXE 0; await BDRY active max 8 us; set BIOXE 1; set BD = Z",
        "source": "catalog/signals/nd-bus-nd100.json cycles: ND-06.016.01 printed pages III-2-7 to III-2-10, Fig. III.2.4",
        "confidence": "proven"
      },
      {
        "name": "iox read",
        "what": "the CPU starts it: set BD = {address}; set BAPR 0; wait 50 ns; set BAPR 1; set BD = {wda}; set BIOXE 0; await BINPUT active max 8 us; set BD = Z; wait 75 ns; set BINACK 0; await BDRY active max 8 us; read BD; set BIOXE 1; set BINACK 1",
        "source": "catalog/signals/nd-bus-nd100.json cycles: ND-06.016.01 printed pages III-2-7 to III-2-10, Fig. III.2.5",
        "confidence": "proven"
      }
    ],
    "builtIn": [
      {
        "name": "Console terminal 1",
        "range": "300-307",
        "setting": "none (fixed on the CPU board; a strap on the CPU board removes it)",
        "ident": "1 (120 when the 4 current-loop modules are fitted)",
        "levels": "12 input, 10 output",
        "source": "NDInsight Reference-Manuals/ND-06.015.02 ND-100 Functional Description.md:6742 ('The terminal with device number 300 is located on the CPU board, unless a strap on the CPU board is removed'), :6748, table :10247 ('300-307** | 10/12 | 1 | 1(120)***'), :10258, :10260; NDInsight Reference-Manuals/ND-06.016.01_NORD-100_Input_Output_System.md:5234, :4009; NDInsight Reference-Manuals/ND-06.014.2A EN ND-100 Reference Manual.md:3552, :3573; SINTRAN NPL-SOURCE PH-P2-MEMTOF.NPL:252-258 and 373-380 (IOX 302, 300, 303, 306, 305 on the console); RetroCore Emulated.HW/ND/CPU/NDBUS/NDBusTerminal.cs:385 (address 300, ident 1), :476 (level 10, 12 for input); nd100x src/devices/terminal/device_terminal.c:48 (0300, ident 01), :647 (level 10). Both emulators put it on the bus, the same for every CPU card",
        "confidence": "proven",
        "status": "PROVEN for the ND-100 CPU in general (FD 6.9 does not name 3033; D.21 at NDInsight Reference-Manuals/ND-06.015.02 ND-100 Functional Description.md:11769 covers 3033 by name but not the strap)"
      },
      {
        "name": "Real-time clock",
        "range": "10-13",
        "setting": "none (always on the CPU board)",
        "ident": "1",
        "levels": "13",
        "source": "NDInsight Reference-Manuals/ND-06.015.02 ND-100 Functional Description.md:6742 ('always located on the CPU board'), :6823, table :10220 ('10-13 | 13 | | 1'); NDInsight Reference-Manuals/ND-06.016.01_NORD-100_Input_Output_System.md:5207, :4011; NDInsight Reference-Manuals/ND-06.014.2A EN ND-100 Reference Manual.md:3552, :3562; SINTRAN NPL-SOURCE IP-P2-SCSI-DISK.NPL:457 ('IOX 12 % READ RT CLOCK STATUS'), :459 ('IOX 13 % REMOVE CLOCK INTERRUPT'); MP-P2-2.NPL:151 (ENT13, IOX DCONT RTCLD = IOX 13) and PH-P2-RESTART.NPL:600, 602; RTCLD = 000010 in SYMBOLS/J/FILSYS-SYMBOLS.SYMB.TXT:387; RetroCore NDBusRTC.cs:400-403 (address 010, 4 registers, ident 01, level 13); nd100x src/devices/rtc/device_rtc.c:376-379 (010-013, ident 01, level 13)",
        "confidence": "proven",
        "status": "PROVEN for the ND-100 CPU in general"
      }
    ],
    "registers": [
      {
        "offset": "0",
        "iox": "300",
        "access": "read",
        "name": "read input data",
        "meaning": "read input data character",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json",
        "note": "Console terminal 1 - from io-devices.json"
      },
      {
        "offset": "1",
        "iox": "301",
        "access": "write",
        "name": "no operation",
        "meaning": "no operation",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json",
        "note": "Console terminal 1 - from io-devices.json"
      },
      {
        "offset": "2",
        "iox": "302",
        "access": "read",
        "name": "input status",
        "meaning": "bits 0 IE, 2 device activated, 3 ready, 4 error (OR of 5-7), 5 framing, 6 parity, 7 overrun, 11 carrier missing",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json",
        "note": "Console terminal 1 - from io-devices.json"
      },
      {
        "offset": "3",
        "iox": "303",
        "access": "write",
        "name": "input control",
        "meaning": "bits 0 IE, 2 activate, 3 test, 4 device clear, 11-12 length (0=8, 1=7, 2=6, 3=5), 13 stop bits (0=2, 1=1), 14 parity",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json",
        "note": "Console terminal 1 - from io-devices.json"
      },
      {
        "offset": "4",
        "iox": "304",
        "access": "read",
        "name": "returns 0",
        "meaning": "returns 0 in A, no other effect",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json",
        "note": "Console terminal 1 - from io-devices.json"
      },
      {
        "offset": "5",
        "iox": "305",
        "access": "write",
        "name": "write output data",
        "meaning": "character to send",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json",
        "note": "Console terminal 1 - from io-devices.json"
      },
      {
        "offset": "6",
        "iox": "306",
        "access": "read",
        "name": "output status",
        "meaning": "bits 0 IE, 3 ready",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json",
        "note": "Console terminal 1 - from io-devices.json"
      },
      {
        "offset": "7",
        "iox": "307",
        "access": "write",
        "name": "output control",
        "meaning": "bit 0 enable interrupt on ready",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json",
        "note": "Console terminal 1 - from io-devices.json"
      },
      {
        "offset": "0",
        "iox": "10",
        "access": "read",
        "name": "read data",
        "meaning": "returns 0",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json",
        "note": "Real-time clock - from io-devices.json"
      },
      {
        "offset": "1",
        "iox": "11",
        "access": "write",
        "name": "clear counter",
        "meaning": "next pulse exactly 20 ms later; done again and again, the clock never counts",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json",
        "note": "Real-time clock - from io-devices.json"
      },
      {
        "offset": "2",
        "iox": "12",
        "access": "read",
        "name": "status",
        "meaning": "bits 0 IE, 2 external hold, 3 ready",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json",
        "note": "Real-time clock - from io-devices.json"
      },
      {
        "offset": "3",
        "iox": "13",
        "access": "write",
        "name": "control",
        "meaning": "bits 0 IE, 1 RETSG (see the conflict in the 3002 file), 10-11 frequency, 12 external hold enable, 13 clear ready, 14 clear external hold, 15 restart",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json",
        "note": "Real-time clock - from io-devices.json"
      }
    ],
    "facts": [
      {
        "text": "Operator panel and display: not an IOX device; internal registers PANS (TRA PANS, read) and PANC (TRR PANC, write); no IOX address. The display processor is 'driven by an independent microprocessor, located on the memory management module', so it is not on 3033.",
        "source": "NDInsight Reference-Manuals/ND-06.015.02 ND-100 Functional Description.md:1281, :1392, :3265; PANS/PANC :7315, :7353",
        "confidence": "proven"
      },
      {
        "text": "Push buttons (master clear, LOAD, ALD) are handled by the CPU, not an IOX device. Connector A is 'Console and panel'.",
        "source": "NDInsight Reference-Manuals/ND-06.015.02 ND-100 Functional Description.md:6875, :6883; pcb.json 322663(91) connectors",
        "confidence": "proven"
      },
      {
        "text": "Switches on the card: TH1 (J14) console baud rate selector, TH2 (J12) ALD selector, TP1 (A28) RTC frequency adjustment (factory adjusted).",
        "source": "pcb.json 322663(91) switches; NDInsight Reference-Manuals/ND-06.015.02 ND-100 Functional Description.md D.21 at :11769 (console speed thumbwheel D.21.2, ALD switch)",
        "confidence": "proven"
      },
      {
        "text": "ECCR (memory error correction control): the ND-110 manual puts it 'on memory modules'; for the ND-100 no manual found says where it is.",
        "source": "NDInsight Reference-Manuals/ND-06.026-1-EN ND-110 Functional Description.md:5232",
        "confidence": "unknown"
      },
      {
        "text": "The catalogue has 2 boards with card number 3033: 322663(91) 'N-100 CPU 32 Bit CX Version' and 322663(96) 'N-100 CPU 48 Bit CX Version'; the board section is the first. Photos of PCB version B are not in the local copy of the catalogue.",
        "source": "pcb.json (the ND PCB catalogue)",
        "confidence": "proven"
      },
      {
        "text": "Emulator CPU model ND-100/CX (RetroCore CpuND100.cs:60, the RetroCore machine default, ND100Machine.cs:70; nd100x cpu_types.h:581) matches 3033 by title only; the code names no card.",
        "source": "RetroCore and nd100x code",
        "confidence": "emulator-only"
      },
      {
        "text": "io-devices.json does not name a CPU card. The ND-100 CPU board registers are proven in ND-06.015.02 ND-100 Functional Description 6.9 and kept in the 3002 file; the register entries here come from io-devices.json only.",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced"
      }
    ],
    "documents": [
      "nd100-definitions specs/io-devices.json (owner's device list, read only, no source given for any fact): compared 2026-11-30, see docs/IO-DEVICES-COMPARE.md."
    ]
  }
}
