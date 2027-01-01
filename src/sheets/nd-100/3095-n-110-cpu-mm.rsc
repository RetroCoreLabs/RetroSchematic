{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 5,
    "modified": "2027-01-01T21:21:14Z"
  },
  "sheet": {
    "id": "3095",
    "title": "N-110 CPU & MM",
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
    "number": "3095",
    "partNumber": "324139",
    "title": "N-110 CX/II CPU & MM 48 Bit",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "The Norsk Data 16 bits 110 CPU version II (rask), with CPU & MMS on one PCB board. Extended (CX) instruction set. 48 bits floating point arithmetic.",
    "printVersion": "B",
    "ecoVersion": "J",
    "printVersions": [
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
      "layers": 10
    },
    "releaseDate": "10. Aug. 1989",
    "leds": [
      {
        "id": "LED1",
        "color": "green",
        "text": "LED1 (green) - Selftest passed, microprogram running"
      },
      {
        "id": "LED2",
        "color": "red",
        "text": "LED2 (red) - Selftest failed, selftest running"
      },
      {
        "id": "LED3",
        "color": "red",
        "text": "LED3 (red) - Cache disabled, see switch in J21"
      }
    ],
    "switches": [
      {
        "id": "SW1 (J30)",
        "text": "SW1 (J30) - Master clear switch"
      },
      {
        "id": "TH1 (J29)",
        "text": "TH1 (J29) - ALD selector (Automatic Load Descriptor)"
      },
      {
        "id": "SW2 (J21)",
        "text": "SW2 (J21) - Cache disable switch"
      },
      {
        "id": "TH2 (J9)",
        "text": "TH2 (J9) - Console baudrate selector"
      },
      {
        "id": "PT1 (J7)",
        "text": "PT1 (J7) Frequency adjustment for selftest oscillator (factory adjusted)"
      }
    ],
    "connectors": [
      {
        "id": "A",
        "text": "(A) Console and panel"
      },
      {
        "id": "B",
        "text": "(B) Trace bus"
      },
      {
        "id": "C",
        "text": "(C) Standard ND-100 system bus"
      }
    ],
    "chipset": [
      {
        "name": "37501B"
      },
      {
        "name": "37502A"
      },
      {
        "name": "37503A"
      },
      {
        "name": "37504C"
      },
      {
        "name": "37505C"
      },
      {
        "name": "37506C"
      },
      {
        "name": "37507B"
      },
      {
        "name": "37508A"
      },
      {
        "name": "37601B"
      },
      {
        "name": "37602E"
      },
      {
        "name": "37603A"
      },
      {
        "name": "37604B"
      },
      {
        "name": "37701B"
      },
      {
        "name": "37702B"
      },
      {
        "name": "37703B"
      },
      {
        "name": "37704C"
      },
      {
        "name": "37705A"
      },
      {
        "name": "37706C"
      },
      {
        "name": "37707B"
      },
      {
        "name": "37801F"
      },
      {
        "name": "37802A"
      },
      {
        "name": "37803A"
      },
      {
        "name": "37804B"
      },
      {
        "name": "37805C"
      },
      {
        "name": "37948L"
      },
      {
        "name": "37949L"
      },
      {
        "name": "44100A"
      },
      {
        "name": "ND-BUFALU"
      },
      {
        "name": "ND-RMAC"
      },
      {
        "name": "ND-RMIC"
      },
      {
        "name": "74F403",
        "description": "FIFO x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/74F403.pdf"
      },
      {
        "name": "AM2914",
        "description": "Interrupt Controller x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/AM2914.pdf"
      },
      {
        "name": "IM6402",
        "description": "UART",
        "url": "http://sintran.com/library/libother/extern/IM6402.pdf"
      },
      {
        "name": "AM99C68",
        "description": "SRAM x 49 pieces",
        "url": "http://sintran.com/library/libother/extern/AM99C68.pdf"
      },
      {
        "name": "IMS1423",
        "description": "SRAM x 49 pieces",
        "url": "http://sintran.com/library/libother/extern/IMS1423.pdf"
      },
      {
        "name": "TMM2068",
        "description": "SRAM x 49 pieces",
        "url": "http://sintran.com/library/libother/extern/TMM2068.pdf"
      },
      {
        "name": "MM58274",
        "description": "RTC",
        "url": "http://sintran.com/library/libother/extern/MM58274.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324139-B1.jpg",
        "catalogueFile": "324139/324139-Component Side - PCB Version B.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324139-B2.jpg",
        "catalogueFile": "324139/324139-Solder Side - PCB Version B.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324139.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      }
    ],
    "note": "Card file made 2026-11-29 from the ND manuals in NDInsight, SINTRAN, RetroCore and nd100x; no drawing of ours and no original schematic in the repository."
  },
  "io": {
    "summary": "Card 3095 - ND-110 CPU and memory management on one board: issues every IOX cycle on the ND-100 bus (bus master, no IOX address of its own); built onto the board: console terminal 1, real-time clock and the operator panel's processor",
    "role": "cpu",
    "drives": [
      {
        "signal": "BD1",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD3",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD5",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD7",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD9",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD11",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD13",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD15",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BREF",
        "what": "driven by the CPU (table: source C, used M; seen from an I/O card: not used by I/O cards)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "SEMRQ",
        "what": "driven by the CPU (880630 table: source C, used M; semaphore request, active low)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-100 / General Product Information, ND-100-BUS termination, dated 880630, page 2 table: a17 SEMRQ, source C (CPU), used M (memory); owner's decision 2026-11-30 (the 1980 table's older name PANREQ gave source I). That ND-110 uses the same plug C is stated in NDInsight only, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BINPUT",
        "what": "driven by the CPU (table: source CI, used CM; seen from an I/O card: out, wired OR (shared))",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BDRY",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BAPR",
        "what": "driven by the CPU (table: source CI, used MI; seen from an I/O card: bidir, wired OR (shared))",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "INIDENT",
        "what": "driven by the CPU (table: source CI, used I; the card receives IN... and gives OUT... (text F.2); seen from an I/O card: in)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "INGRANT",
        "what": "driven by the CPU (table: source CI, used I; the card receives IN... and gives OUT... (text F.2); seen from an I/O card: in)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD16",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD17",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD18",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD19",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD20",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD21",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD22",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD23",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "RUN",
        "what": "driven by the CPU (table: source C, used I; seen from an I/O card: in)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BINACK",
        "what": "driven by the CPU (table: source C, used I; seen from an I/O card: in)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BMCL",
        "what": "driven by the CPU (table: source CI, used CMI; seen from an I/O card: bidir, wired OR (shared))",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD0",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD2",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD4",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD6",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD8",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD10",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD12",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BD14",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BDAP",
        "what": "driven by the CPU (source and used both CMI (CPU, memory, I/O); seen from an I/O card: bidir)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BIOXE",
        "what": "driven by the CPU (table: source C, used I; seen from an I/O card: in)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "BMEM",
        "what": "driven by the CPU (table: source C, used MI; seen from an I/O card: in)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "OUTIDENT",
        "what": "driven by the CPU (table: source CI, used I; passed on to the next position (text F.2); seen from an I/O card: out)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "signal": "OUTGRANT",
        "what": "driven by the CPU (table: source CI, used I; passed on to the next position (text F.2); seen from an I/O card: out)",
        "source": "catalog/signals/nd-bus-nd100.json: ND-06.016.01 NORD-100 Input/Output System, Appendix F.2 NORD-100 Backplane Table, printed page F-2, PDF page 214 (read from the page image), source column names C (CPU). The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      }
    ],
    "cycles": [
      {
        "name": "iox write",
        "what": "the CPU starts it: set BD = {address}; set BAPR 0; wait 50 ns; set BAPR 1; set BD = {value}; wait 40 ns; set BIOXE 0; await BDRY active max 8 us; set BIOXE 1; set BD = Z",
        "source": "catalog/signals/nd-bus-nd100.json cycles: ND-06.016.01 printed pages III-2-7 to III-2-10, Fig. III.2.4. The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      },
      {
        "name": "iox read",
        "what": "the CPU starts it: set BD = {address}; set BAPR 0; wait 50 ns; set BAPR 1; set BD = {wda}; set BIOXE 0; await BINPUT active max 8 us; set BD = Z; wait 75 ns; set BINACK 0; await BDRY active max 8 us; read BD; set BIOXE 1; set BINACK 1",
        "source": "catalog/signals/nd-bus-nd100.json cycles: ND-06.016.01 printed pages III-2-7 to III-2-10, Fig. III.2.5. The table is the NORD-100 bus table; that ND-110 and ND-120 use the same plug C is stated in NDInsight only (catalogue machineNote), not in an ND manual here, so for this card it is inferred.",
        "confidence": "inferred"
      }
    ],
    "builtIn": [
      {
        "name": "Console terminal 1",
        "range": "300-307",
        "setting": "none (on the CPU board)",
        "ident": "unknown (the ND-110 manuals give no ident table; the ND-100 manuals say 1)",
        "levels": "12 input, 10 output",
        "source": "NDInsight Reference-Manuals/ND-06.026-1-EN ND-110 Functional Description.md:6108 ('The real-time clock and console terminal interface are located on the CPU board.'), :6114 ('occupies the I/O address range 300-307'), :5800 (level 12 input, level 10 output, terminal number 1 is 300); parts list :833-841; SINTRAN NPL-SOURCE PH-P2-MEMTOF.NPL:252-258 and 373-380 (IOX 302, 300, 303, 306, 305 on the console); RetroCore Emulated.HW/ND/CPU/NDBUS/NDBusTerminal.cs:385 (address 300, ident 1), :476 (level 10, 12 for input); nd100x src/devices/terminal/device_terminal.c:48 (0300, ident 01), :647 (level 10). Both emulators put it on the bus, the same for every CPU card",
        "confidence": "proven",
        "status": "PROVEN address and levels; ident unknown for the ND-110"
      },
      {
        "name": "Real-time clock",
        "range": "10-13",
        "setting": "none (on the CPU board)",
        "ident": "unknown (not in the ND-110 manuals; the ND-100 manuals say 1)",
        "levels": "13",
        "source": "NDInsight Reference-Manuals/ND-06.026-1-EN ND-110 Functional Description.md:6233 ('The real-time clock on the CPU board occupies device-register address range 10-13'), :2023 (level 13); SINTRAN NPL-SOURCE IP-P2-SCSI-DISK.NPL:457 ('IOX 12 % READ RT CLOCK STATUS'), :459 ('IOX 13 % REMOVE CLOCK INTERRUPT'); MP-P2-2.NPL:151 (ENT13, IOX DCONT RTCLD = IOX 13) and PH-P2-RESTART.NPL:600, 602; RTCLD = 000010 in SYMBOLS/J/FILSYS-SYMBOLS.SYMB.TXT:387; RetroCore NDBusRTC.cs:400-403 (address 010, 4 registers, ident 01, level 13); nd100x src/devices/rtc/device_rtc.c:376-379 (010-013, ident 01, level 13)",
        "confidence": "proven",
        "status": "PROVEN address and level; ident unknown for the ND-110"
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
        "text": "Operator panel: the panel interface is on the CPU card ('A microprocessor controls the operator's panel and optional display'); internal registers PANS (TRA PANS, read) and PANC (TRR PANC, write); no IOX address; panel interrupts are inside the CPU.",
        "source": "NDInsight Reference-Manuals/ND-06.026-1-EN ND-110 Functional Description.md:841, :1148, :1751, section 6.5.5 :6244-6300",
        "confidence": "proven"
      },
      {
        "text": "Memory management and cache are on the CPU card and are internal registers, not IOX devices.",
        "source": "NDInsight Reference-Manuals/ND-06.026-1-EN ND-110 Functional Description.md:3386, :833-840",
        "confidence": "proven"
      },
      {
        "text": "ECCR is not on the CPU card: 'Error Correction Control Registers (TRR ECCR) on memory modules'. TRR register number 15 (an internal number, not an IOX address).",
        "source": "NDInsight Reference-Manuals/ND-06.026-1-EN ND-110 Functional Description.md:5232, :4974-4978; NDInsight Reference-Manuals/ND-06.029.1 EN ND-110 Instruction Set.md:7163",
        "confidence": "proven"
      },
      {
        "text": "The older print of the same CPU is 3090; the VERSN instruction tells 3090 from 3095.",
        "source": "NDInsight Reference-Manuals/ND-06.026-1-EN ND-110 Functional Description.md:8262, :8557",
        "confidence": "proven"
      },
      {
        "text": "Switches: SW1 (J30) master clear, TH1 (J29) ALD selector, SW2 (J21) cache disable, TH2 (J9) console baud rate selector, PT1 (J7) self-test oscillator adjustment (factory adjusted). LEDs: LED1 green self-test passed, LED2 red self-test failed, LED3 red cache disabled. Connectors: A console and panel, B trace bus, C ND-100 bus.",
        "source": "pcb.json 324139",
        "confidence": "proven"
      },
      {
        "text": "The catalogue has 5 boards with card number 3095: 324139 'N-110 CX/II CPU & MM 48 Bit', 324140 'N-110/II CPU & MM 32 Bit', 324141 'N-110/II CPU & MM 48 Bit' (no photos in the local copy), 324535 'N-110 CX/II CPU & MM 32 Bit', 350100 'N-110 CX CPU & MM 48 Bit'; the board section is the first.",
        "source": "pcb.json (the ND PCB catalogue)",
        "confidence": "proven"
      },
      {
        "text": "Emulator CPU models ND-110 and ND-110/CX (RetroCore CpuND100.cs:61-62; nd100x cpu_types.h:582-584, nd100x default ND-110/CX cpu.c:188) match 3095 by title only; both codes say the board's print number and straps are not known (CpuND100.cs:402-405, 498-503, 521-522).",
        "source": "RetroCore and nd100x code",
        "confidence": "emulator-only"
      },
      {
        "text": "io-devices.json gives the console (300-307) ident 1, levels 10/12, and RTC1 (10-13) ident 1, level 13. It does not say which CPU; our file has both idents unknown for the ND-110.",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced"
      }
    ],
    "documents": [
      "nd100-definitions specs/io-devices.json (owner's device list, read only, no source given for any fact): compared 2026-11-30, see docs/IO-DEVICES-COMPARE.md."
    ]
  }
}
