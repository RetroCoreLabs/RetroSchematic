{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2026-11-30T00:56:07Z"
  },
  "sheet": {
    "id": "3002",
    "title": "NORD 10/M CPU (N0100 CPU)",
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
    "number": "3002",
    "partNumber": "322602",
    "title": "NORD 10/M CPU (N0100 CPU)",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "This is the NORD-10 CPU squeezed into one board, originally meant for the OEM marked. The birth of the NORD-100 (later renamed to ND-100). The board have the same size and contacts as the other/newer ND-100 boards. A real beauty, from approx 1977/78. I have framed it and put it up on my wall.",
    "printVersion": "A",
    "ecoVersion": "A",
    "printVersions": [
      {
        "print": "A",
        "eco": "A"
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
        "id": "LED1",
        "color": "red",
        "text": "LED1 (red) -"
      },
      {
        "id": "LED1",
        "color": "red",
        "text": "LED1 (red) -"
      }
    ],
    "switches": [
      {
        "text": "Console baud rate"
      }
    ],
    "connectors": [
      {
        "id": "A",
        "text": "(A) Operator panel and display"
      },
      {
        "id": "B",
        "text": "(B) Memory management"
      },
      {
        "id": "C",
        "text": "(C) Standard ND-100 system bus"
      }
    ],
    "chipset": [
      {
        "name": "MMI 67S380",
        "description": "8 bits latch x 2 pieces"
      },
      {
        "name": "PROM",
        "description": "x 16 pieces"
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
        "name": "AM2914",
        "description": "Interrupt Controller x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/AM2914.pdf"
      },
      {
        "name": "AM2918",
        "description": "4 bits register x 6 pieces",
        "url": "http://sintran.com/library/libother/extern/AM2918.pdf"
      },
      {
        "name": "SN74LS377",
        "description": "8 bits Flip-Flop x 6 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74LS377.pdf"
      },
      {
        "name": "SN74S482",
        "description": "4 bits slice x 3 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74482.pdf"
      },
      {
        "name": "TMS6011",
        "description": "UART",
        "url": "http://sintran.com/library/libother/extern/TMS6011.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322602-A1.jpg",
        "side": "component",
        "version": "A",
        "caption": "Component side, PCB version A"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322602-A2.jpg",
        "side": "solder",
        "version": "A",
        "caption": "Solder side, PCB version A"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322602.html",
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
    "summary": "Card 3002 - NORD-100 CPU: issues every IOX cycle on the ND-100 bus (bus master, no IOX address of its own); built onto the board: console terminal 1 and real-time clock 1",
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
        "setting": "none (fixed on CPU; strap removes it)",
        "ident": "1",
        "levels": "12 input, 10 output",
        "source": "IOS App. A (5202-5390); IOS B.1 (5477); FD 6.9 (6740); RC NDBusTerminal.cs:382-451 entry 1; NX device_terminal.c:46-113 entry 1",
        "confidence": "proven",
        "status": "PROVEN, both emulators agree"
      },
      {
        "name": "Real-time clock",
        "range": "10-13",
        "setting": "RTC1, on CPU",
        "ident": "1",
        "levels": "13",
        "source": "IOS App. A; FD 6.9.2 (6821); RC NDBusRTC.cs:395-423 thumbwheel 0; NX device_rtc.c thumbwheel 0",
        "confidence": "proven",
        "status": "PROVEN, both agree"
      }
    ],
    "registers": [
      {
        "offset": "0",
        "iox": "300",
        "access": "read",
        "name": "read data",
        "meaning": "returns the received character",
        "source": "RetroCore: NDBusTerminal.cs:694-734 (returns buffer, clears buffer, clears ready bit 3, updates level 12); nd100x: device_terminal.c:248-299; SINTRAN: MP-P2-TERM-DRIV.NPL:1077-1079 and 1208-1210 (IOAPD/TIAPD: \"T+DDR-DST\" read data after status); manual: IOS B.1",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN",
        "note": "Console terminal 1 - registers (manual IOS B.1 line 5477, FD 6.9.1, FD110 line 6106 on)"
      },
      {
        "offset": "1",
        "iox": "301",
        "access": "write",
        "name": "(CPU console) no operation; (card terminals) data rate / speed register",
        "meaning": "see note",
        "source": "RetroCore: NDBusTerminal.cs:735-847: no-op; nd100x: device_terminal.c:335-426: no-op; SINTRAN: MP-P2-TERM-DRIV.NPL:1186 (FSPEED, 060763): \"A=:TSPEED; T:=HDEV+DSPEED; IOXT % WRITE TO SPEED SELECTION REGISTER\"; manual: IOS B.1 says \"no operation\" for 301; FD App. B.1 (line 9450) gives the data rate register at group device + 1 (bits 0-3 input, bits 4-7 output) for card terminals",
        "confidence": "proven",
        "status": "PROVEN for both, see differences",
        "note": "Console terminal 1 - registers (manual IOS B.1 line 5477, FD 6.9.1, FD110 line 6106 on)"
      },
      {
        "offset": "2",
        "iox": "302",
        "access": "read",
        "name": "input status",
        "meaning": "bits below",
        "source": "RetroCore: NDBusTerminal.cs:694-734 (bit 4 computed from bits 5-7); nd100x: device_terminal.c:248-299; SINTRAN: MP-P2-TERM-DRIV.NPL:1077, 1208; manual: IOS B.1",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Console terminal 1 - registers (manual IOS B.1 line 5477, FD 6.9.1, FD110 line 6106 on)"
      },
      {
        "offset": "3",
        "iox": "303",
        "access": "write",
        "name": "input control",
        "meaning": "bits below",
        "source": "RetroCore: NDBusTerminal.cs:735-847; nd100x: device_terminal.c:303-333; SINTRAN: MP-P2-TERM-DRIV.NPL:179-208 (XOFTR), 1223 (PINRE: CNTREG to DCONT); manual: IOS B.1",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Console terminal 1 - registers (manual IOS B.1 line 5477, FD 6.9.1, FD110 line 6106 on)"
      },
      {
        "offset": "4",
        "iox": "304",
        "access": "read",
        "name": "(none)",
        "meaning": "returns 0",
        "source": "RetroCore: NDBusTerminal.cs:694-734 returns 0; nd100x: device_terminal.c:248-299 returns 0; SINTRAN: not used; manual: IOS B.1 \"returns 0\"; FD110 \"not used\"",
        "confidence": "proven",
        "status": "PROVEN, both agree",
        "note": "Console terminal 1 - registers (manual IOS B.1 line 5477, FD 6.9.1, FD110 line 6106 on)"
      },
      {
        "offset": "5",
        "iox": "305",
        "access": "write",
        "name": "write data",
        "meaning": "character to send",
        "source": "RetroCore: NDBusTerminal.cs:735-847 (7-bit mask, NUL IS sent, optional tx FIFO, test-mode loopback, WriteEnd after CharacterTicks); nd100x: device_terminal.c:335-426 (7-bit mask, value 0 is DROPPED, test-mode loopback, write_end after IODELAY_TERMINAL); SINTRAN: MP-P2-TERM-DRIV.NPL:144-152 (ECAPD: write DDW after BIT 3 ready test); manual: IOS B.1",
        "confidence": "proven",
        "status": "PROVEN; CONFLICT between emulators on NUL",
        "note": "Console terminal 1 - registers (manual IOS B.1 line 5477, FD 6.9.1, FD110 line 6106 on)"
      },
      {
        "offset": "6",
        "iox": "306",
        "access": "read",
        "name": "output status",
        "meaning": "bits 0 and 3",
        "source": "RetroCore: NDBusTerminal.cs:694-734; nd100x: device_terminal.c:248-299; SINTRAN: MP-P2-TERM-DRIV.NPL:144-152 (DST, BIT 3), 300 (DWRITE: \"IF BIT 13\" = bit 11 carrier missing); manual: IOS B.1 (bits 1-2 and 4-15 zero); FD 6.9.1 OCR says \"bits 1-2 and 4-5 zero\"",
        "confidence": "proven",
        "status": "PROVEN; OCR difference noted",
        "note": "Console terminal 1 - registers (manual IOS B.1 line 5477, FD 6.9.1, FD110 line 6106 on)"
      },
      {
        "offset": "7",
        "iox": "307",
        "access": "write",
        "name": "output control",
        "meaning": "bit 0 enable interrupt",
        "source": "RetroCore: NDBusTerminal.cs:735-847 (bit 0 to output status bit 0, level 10); nd100x: device_terminal.c:335-426; SINTRAN: MP-P2-TERM-DRIV.NPL:144-152 writes DACT (4) then DACT+DPIN (5) to DCONT of the output datafield; 1109 (OUTRA) DACT+DPIN; manual: IOS B.1 bit 0 only; FD110 \"bit 0 only\"; FD App. B.1 card terminals: bits 0, 1, 2",
        "confidence": "proven",
        "status": "PROVEN; SINTRAN writes bit 2 which the CPU console ignores",
        "note": "Console terminal 1 - registers (manual IOS B.1 line 5477, FD 6.9.1, FD110 line 6106 on)"
      },
      {
        "offset": "0",
        "iox": "10",
        "access": "read",
        "meaning": "manual: returns 0",
        "source": "RetroCore: returns rtc_counter (internal tick count), NDBusRTC.cs:585-607; nd100x: returns rtcCounter; SINTRAN: not used; manual: FD 6.9.2; FD110 \"IOX 10 returns 0\"",
        "confidence": "unknown",
        "status": "CONFLICT: both emulators return a counter, manual says 0",
        "note": "Real-time clock - registers"
      },
      {
        "offset": "1",
        "iox": "11",
        "access": "write",
        "name": "clear counter",
        "meaning": "next pulse comes exactly 20 ms later",
        "source": "RetroCore: ClearClockTicks (reload countdown), clears ready bit 3, updates interrupt, NDBusRTC.cs:608-728; nd100x: clears ready and interrupt (countdown reload is on control bit 15 instead); SINTRAN: PH-P2-RESTART.NPL:602 (\"9TIM0; *IOX DDW RTCLD\", 9TIM0 = 004114, K03 SYMBOL-1-LIST.SYMB.TXT:3185); manual: FD 6.9.2",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN; nd100x does not reload the countdown on IOX 11 (difference)",
        "note": "Real-time clock - registers"
      },
      {
        "offset": "2",
        "iox": "12",
        "access": "read",
        "name": "status",
        "meaning": "bit 0 interrupt enabled, bit 3 ready",
        "source": "RetroCore: NDBusRTC.cs:585-607; nd100x: device_rtc.c; SINTRAN: not traced; manual: FD 6.9.2 (OCR prints \"Bit 0-1\"); FD110 bits 0 and 3",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Real-time clock - registers"
      },
      {
        "offset": "3",
        "iox": "13",
        "access": "write",
        "name": "control",
        "meaning": "bits below",
        "source": "RetroCore: NDBusRTC.cs:608-728; nd100x: device_rtc.c; SINTRAN: MP-P2-2.NPL:151 (ENT13, 070775: \"FREQU+60001; *IOX DCONT RTCLD\" = 62001 after CALL ID13 at line 150); PH-P2-RESTART.NPL:600 (034006: \"FREQU+160001\" = 162001); manual: FD 6.9.2; FD110",
        "confidence": "proven",
        "status": "PROVEN for bits 0 and 13",
        "note": "Real-time clock - registers"
      }
    ],
    "bits": [
      {
        "register": "Console terminal 1 - input status (302) bits",
        "bit": "0",
        "name": "interrupt enabled",
        "meaning": "copy of control bit 0",
        "access": "read",
        "source": "sources: IOS B.1; RC NDBusTerminal.cs:735-847; NX device_terminal.c:303-333",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Console terminal 1 - input status (302) bits",
        "bit": "1",
        "name": "error interrupt enabled",
        "meaning": "card terminals only",
        "access": "read",
        "source": "sources: FD App. B.1 (9450)",
        "confidence": "proven",
        "status": "PROVEN for card terminals; IOS B.1 says always 0 on CPU console"
      },
      {
        "register": "Console terminal 1 - input status (302) bits",
        "bit": "2",
        "name": "device active",
        "meaning": "card terminals only",
        "access": "read",
        "source": "sources: FD App. B.1; RC Reset NDBusTerminal.cs:624-635 sets it; NX reset sets it",
        "confidence": "unknown",
        "status": "CONFLICT for the CPU console: IOS B.1 says bits 1-2 always zero, both emulators set bit 2 after reset"
      },
      {
        "register": "Console terminal 1 - input status (302) bits",
        "bit": "3",
        "name": "ready for transfer",
        "meaning": "a character is waiting",
        "access": "read",
        "source": "sources: IOS B.1; MP-P2-TERM-DRIV.NPL:1077",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "Console terminal 1 - input status (302) bits",
        "bit": "4",
        "name": "error (OR of 5-7)",
        "access": "read",
        "source": "sources: IOS B.1; RC computes it NDBusTerminal.cs:694-734; MP-P2-TERM-DRIV.NPL:1077-1079 (\"BIT 4 = error\")",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "Console terminal 1 - input status (302) bits",
        "bit": "5",
        "name": "framing error",
        "access": "read",
        "source": "sources: IOS B.1; MP-P2-TERM-DRIV.NPL:1077-1079",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Console terminal 1 - input status (302) bits",
        "bit": "6",
        "name": "parity error",
        "access": "read",
        "source": "sources: IOS B.1",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Console terminal 1 - input status (302) bits",
        "bit": "7",
        "name": "overrun",
        "access": "read",
        "source": "sources: IOS B.1; NX input queue of 256 sets it on overflow",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Console terminal 1 - input status (302) bits",
        "bit": "11",
        "name": "carrier missing",
        "meaning": "V24 modem modules only",
        "access": "read",
        "source": "sources: IOS B.2.2 (5821); RC status bit 11 NoCarrier; NX carrierMissing; MP-P2-TERM-DRIV.NPL:1077 (\"D BIT 13\")",
        "confidence": "proven",
        "status": "PROVEN for modem module, MATCHES-SINTRAN"
      },
      {
        "register": "Console terminal 1 - input status (302) bits",
        "bit": "15",
        "name": "motor stopped",
        "meaning": "card terminals only",
        "access": "read",
        "source": "sources: FD App. B.1",
        "confidence": "proven",
        "status": "PROVEN for card terminals, not modelled"
      },
      {
        "register": "Console terminal 1 - input status (302) bits",
        "bit": "8-10, 12-14",
        "meaning": "always 0 on CPU console",
        "access": "read",
        "source": "sources: IOS B.1",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Console terminal 1 - input control (303) bits",
        "bit": "0",
        "name": "enable interrupt (level 12)",
        "access": "write",
        "source": "sources: IOS B.1; RC and NX copy to status bit 0",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Console terminal 1 - input control (303) bits",
        "bit": "1",
        "name": "error interrupt enable",
        "meaning": "card terminals",
        "access": "write",
        "source": "sources: FD App. B.1",
        "confidence": "proven",
        "status": "PROVEN for card terminals, not modelled in either emulator"
      },
      {
        "register": "Console terminal 1 - input control (303) bits",
        "bit": "2",
        "name": "activate",
        "meaning": "card terminals (FD App. B.1); CPU console and 4/8 current loop module do not use it (IOS B.1 lists only bit 0, 11-14; IOS B.2.1 \"no need for separate activation\", bits 2 and 4 not used)",
        "access": "write",
        "source": "sources: RC and NX copy bit 2 to status bit 2; SINTRAN MP-P2-TERM-DRIV.NPL:1283-1294 (XONREAD: \"CNTREG BONE 2 ... % UNLOCK FIFO\", \"BZERO 2 ... % LOCK FIFO\") and 179-208 (XOFTR sets/clears bit 2 on XOFF/XON)",
        "confidence": "unknown",
        "status": "CONFLICT: three meanings (activate on FD B.1 card, not used on CPU console, FIFO lock on FIFO cards per SINTRAN)"
      },
      {
        "register": "Console terminal 1 - input control (303) bits",
        "bit": "3",
        "name": "test mode",
        "meaning": "loop back",
        "access": "write",
        "source": "sources: IOS B.2.1 (all four lines in test); FD App. B.1; RC/NX loop back in write +5",
        "confidence": "proven",
        "status": "PROVEN for module cards; not listed in IOS B.1 for CPU console"
      },
      {
        "register": "Console terminal 1 - input control (303) bits",
        "bit": "4",
        "name": "device clear",
        "meaning": "card terminals (FD App. B.1); V24 module: starts a 20 second time-out (IOS B.2.2)",
        "access": "write",
        "source": "sources: RC calls Reset(); NX clears input and output status",
        "confidence": "unknown",
        "status": "CONFLICT: different meaning on V24 modem module; not listed for CPU console"
      },
      {
        "register": "Console terminal 1 - input control (303) bits",
        "bit": "7",
        "name": "V.24 pin 19",
        "access": "write",
        "source": "sources: MP-P2-TERM-DRIV.NPL ~1106 (XONCHECK: \"CNTREG BZERO 7 % RESET PIN 19 (V.24)\")",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN only, no manual found, not modelled"
      },
      {
        "register": "Console terminal 1 - input control (303) bits",
        "bit": "11-12",
        "name": "character length",
        "meaning": "11=1,12=1: 5 bits; 11=0,12=1: 6; 11=1,12=0: 7; 0,0: 8",
        "access": "write",
        "source": "sources: IOS B.1; RC sets length (bits 11-12)",
        "confidence": "proven",
        "status": "PROVEN; nd100x: not verified that it uses them"
      },
      {
        "register": "Console terminal 1 - input control (303) bits",
        "bit": "13",
        "name": "stop bits",
        "access": "write",
        "source": "sources: IOS B.1",
        "confidence": "proven",
        "status": "PROVEN, not modelled"
      },
      {
        "register": "Console terminal 1 - input control (303) bits",
        "bit": "14",
        "name": "parity (even parity)",
        "access": "write",
        "source": "sources: IOS B.1, B.2.1; RC adds parity bit 7 for 7-bit with bit 14 (Clock 860-893)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Console terminal 1 - input control (303) bits",
        "bit": "15",
        "name": "motor autostop",
        "meaning": "card terminals",
        "access": "write",
        "source": "sources: FD App. B.1",
        "confidence": "proven",
        "status": "PROVEN for card terminals, not modelled"
      },
      {
        "register": "306",
        "bit": "0",
        "name": "interrupt enabled",
        "access": "write",
        "source": "sources: IOS B.1",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "306",
        "bit": "2",
        "name": "active (busy)",
        "access": "write",
        "source": "sources: FD App. B.1 (card terminals)",
        "confidence": "proven",
        "status": "PROVEN for card terminals only"
      },
      {
        "register": "306",
        "bit": "3",
        "name": "ready for transfer",
        "access": "write",
        "source": "sources: IOS B.1; MP-P2-TERM-DRIV.NPL:144-152",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "306",
        "bit": "4-5",
        "name": "loop broken",
        "access": "write",
        "source": "sources: FD App. B.1 (card terminals)",
        "confidence": "proven",
        "status": "PROVEN for card terminals, not modelled"
      },
      {
        "register": "306",
        "bit": "11",
        "name": "carrier missing",
        "access": "write",
        "source": "sources: IOS B.2.2 (V24 modem); MP-P2-TERM-DRIV.NPL:300 (DWRITE \"IF BIT 13\")",
        "confidence": "proven",
        "status": "PROVEN for modem module, MATCHES-SINTRAN; NOT modelled on output status in either emulator"
      },
      {
        "register": "307",
        "bit": "0",
        "name": "enable interrupt (level 10)",
        "access": "write",
        "source": "sources: IOS B.1; RC/NX",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "307",
        "bit": "1",
        "name": "error interrupt",
        "access": "write",
        "source": "sources: FD App. B.1",
        "confidence": "proven",
        "status": "PROVEN for card terminals, not modelled"
      },
      {
        "register": "307",
        "bit": "2",
        "name": "activate",
        "access": "write",
        "source": "sources: FD App. B.1; SINTRAN writes it (MP-P2-TERM-DRIV.NPL:144-152, 1109)",
        "confidence": "proven",
        "status": "PROVEN for card terminals, MATCHES-SINTRAN; not modelled"
      },
      {
        "register": "Real-time clock - status (12) bits",
        "bit": "0",
        "name": "interrupt enabled",
        "access": "read",
        "source": "sources: FD 6.9.2; FD110; RC; NX",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Real-time clock - status (12) bits",
        "bit": "2",
        "name": "external hold",
        "access": "read",
        "source": "sources: RC only under #if PROGRAMMABLE_CLOCK (not defined); NX has an external-hold flag cleared by control bit 14",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY (from NORD-10 1166 Programmable Clock, manual ND-06.019.01 page 6-1-6 quoted in RC comments, that manual not found in NDInsight)"
      },
      {
        "register": "Real-time clock - status (12) bits",
        "bit": "3",
        "name": "ready for transfer (20 ms tick)",
        "access": "read",
        "source": "sources: FD 6.9.2; FD110; RC; NX",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Real-time clock - status (12) bits",
        "bit": "1, 4-15",
        "name": "always 0",
        "access": "read",
        "source": "sources: FD 6.9.2",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Real-time clock - control (13) bits",
        "bit": "0",
        "name": "enable interrupt (mask 1)",
        "access": "write",
        "source": "mask: 1; RetroCore: sets IE; off also clears the interrupt; nd100x: sets IE; SINTRAN: written (62001, 162001); manual: FD 6.9.2, FD110",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "Real-time clock - control (13) bits",
        "bit": "10",
        "name": "FREQU (mask 2000)",
        "access": "write",
        "source": "mask: 2000; RetroCore: only under #if PROGRAMMABLE_CLOCK (off); nd100x: not handled (not verified); SINTRAN: written (FREQU symbol); manual: no ND-100 manual; NORD-10 1166 manual not found",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN only"
      },
      {
        "register": "Real-time clock - control (13) bits",
        "bit": "12",
        "name": "- (mask 10000)",
        "access": "write",
        "source": "mask: 10000; RetroCore: #if PROGRAMMABLE_CLOCK only; nd100x: not verified; SINTRAN: not written in the values found; manual: none found",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Real-time clock - control (13) bits",
        "bit": "13",
        "name": "clear ready (mask 20000)",
        "access": "write",
        "source": "mask: 20000; RetroCore: clears ready and interrupt; nd100x: clears ready and level 13 bit; SINTRAN: written (62001, 162001); manual: FD 6.9.2, FD110",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "Real-time clock - control (13) bits",
        "bit": "14",
        "name": "- (mask 40000)",
        "access": "write",
        "source": "mask: 40000; RetroCore: #if PROGRAMMABLE_CLOCK only; nd100x: clears external hold; SINTRAN: written (62001, 162001); manual: none for ND-100",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN; meaning EMULATOR-ONLY"
      },
      {
        "register": "Real-time clock - control (13) bits",
        "bit": "15",
        "name": "- (mask 100000)",
        "access": "write",
        "source": "mask: 100000; RetroCore: resets wall-clock pacing counters (diagnostic); nd100x: reloads the countdown; SINTRAN: written at restart (162001, PH-P2-RESTART.NPL:600); manual: none for ND-100",
        "confidence": "unknown",
        "status": "CONFLICT between emulators; no manual"
      },
      {
        "register": "Real-time clock - control (13) bits",
        "bit": "10-11",
        "name": "frequency select",
        "meaning": "0 = stop, 1 = 100 us, 2 = 10 us, 3 = 1 us (our file knows only bit 10, mask 2000, from SINTRAN FREQU)",
        "access": "write",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      },
      {
        "register": "Real-time clock - control (13) bits",
        "bit": "12",
        "name": "external hold enable",
        "meaning": "1 = enable, 0 = disable",
        "access": "write",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      },
      {
        "register": "Real-time clock - control (13) bits",
        "bit": "14",
        "name": "clear external hold signal",
        "access": "write",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      },
      {
        "register": "Real-time clock - control (13) bits",
        "bit": "15",
        "name": "restart clock (preset to N-1)",
        "access": "write",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced",
        "status": "ADDED 2026-11-30 from io-devices.json"
      }
    ],
    "facts": [
      {
        "text": "Research summary row: 3002 (CPU card) real-time clock; IOX at the default setting 10-13; ident 1; level 13; DMA no; RetroCore NDBusRTC; nd100x rtc",
        "source": "the detailed tables below",
        "confidence": "unknown"
      },
      {
        "text": "Research summary row: 3002 (CPU card) console terminal 1; IOX at the default setting 300-307; ident 1; level 10 out / 12 in; DMA no; RetroCore NDBusTerminal; nd100x terminal",
        "source": "the detailed tables below",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3002; part no(s): 322602; pcb.json title: NORD 10/M CPU (N0100 CPU); ndSystem: 100; photos present/total: 3/3; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322602.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3033; part no(s): 322663 (two rows: \"N-100 CPU 32 Bit CX Version\" and \"48 Bit\"); pcb.json title: as written; ndSystem: 100; photos present/total: 4/6 each; sourceUrl: from pcb-all.tsv",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3095; part no(s): 324139, 324140, 324141, 324535, 350100; pcb.json title: ND-110 CPU variants; ndSystem: 110; photos present/total: see pcb-all.tsv; sourceUrl: from pcb-all.tsv",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3202; part no(s): several; pcb.json title: ND-120 CPU variants; ndSystem: 120; photos present/total: see pcb-all.tsv; sourceUrl: from pcb-all.tsv",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "\"Terminal 1\" (300-307) and the RTC (10-13) are on the CPU module. IOS line 3464; IOS Appendix A footnote  (lines 5202-5390). PROVEN.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "IDENT for these two is answered inside the CPU (microprogram), not by a bus card. IOS lines 4009-4011. PROVEN.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "FD section 6.9 (line 6740): the RTC is always on the CPU board; terminal 300 is on the CPU board unless a strap is removed. PROVEN.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "IOS Appendix G/E card page for 3002 (ID 322602): IM 6402 UART, strap \"S: IN = CONSOLE AS TTT / OUT = CONSOLE NOT AS TTT\". PROVEN.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "FD110 line 6106 and on: on the ND-110 the console is also on the CPU board at 300-307, and the RTC at 10-13. PROVEN.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Which later CPU card (3033, 3095, 3202) carries it: FD110 says \"CPU board\" for ND-110 (3095 by pcb.json title). For 3033 and 3202 not verified from a manual.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Console terminal 1 - emulator code: The RetroCore and nd100x terminal class is ONE class for all terminals (console and card terminals). The register and bit tables below are for that class. Differences between what the CPU console has and what the card terminals have are marked.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Real-time clock - control (13) bits: IDENT (level 13): RC reloads the tick counter and clears status bit 0 (NDBusRTC.cs:745-768); NX clears interrupt-enable. Manual: IDENT is answered inside the CPU (IOS 4009-4011). Tick rate: RC TicksPer20Ms = 10150, NX TICKS_20MS = 10550 - the emulators differ (both EMULATOR-ONLY; wall-clock pacing at 20 ms in both).",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      },
      {
        "text": "Not on this card: Console terminal 1 at 300-307 with CPU console strapped off and a 3010/3013 on group 0 (card thumbwheel group 0), ident 120 (terminal 1), 121, 122, 123 (terminals 2-4), level 12 / 10. PROVEN in manual; NOT modelled by either emulator",
        "source": "IOS C.2.2; FD D.7 / D.9; RC NDBusTerminal.cs:19-47 (comment only)",
        "confidence": "proven"
      },
      {
        "text": "Not on this card: Real-time clock at 14-17 (RTC2), ident 2, level 13. PROVEN (address/ident); which card carries RTC2/RTC3 on an ND-100: not found",
        "source": "IOS App. A; RC thumbwheel 1; NX thumbwheel 1",
        "confidence": "proven"
      },
      {
        "text": "Not on this card: Real-time clock at 20-23 (RTC3), ident 6, level 13. PROVEN (address/ident)",
        "source": "IOS App. A; RC thumbwheel 2; NX thumbwheel 2",
        "confidence": "proven"
      },
      {
        "text": "io-devices.json also lists Real Time Clock 2 at 14-17 (ident 2, level 13) and Real Time Clock 3 at 20-23 (ident 6, level 13); the device table in ND-06.015.02 ND-100 Functional Description (Appendix) gives the same. Neither says which card holds them; no card file has them.",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced"
      }
    ],
    "conflicts": [
      {
        "what": "register 5 write data",
        "sides": [
          {
            "text": "PROVEN; CONFLICT between emulators on NUL; RetroCore: NDBusTerminal.cs:735-847 (7-bit mask, NUL IS sent, optional tx FIFO, test-mode loopback, WriteEnd after CharacterTicks); nd100x: device_terminal.c:335-426 (7-bit mask, value 0 is DROPPED, test-mode loopback, write_end after IODELAY_TERMINAL); SINTRAN: MP-P2-TERM-DRIV.NPL:144-152 (ECAPD: write DDW after BIT 3 ready test); manual: IOS B.1",
            "source": "RetroCore: NDBusTerminal.cs:735-847 (7-bit mask, NUL IS sent, optional tx FIFO, test-mode loopback, WriteEnd after CharacterTicks); nd100x: device_terminal.c:335-426 (7-bit mask, value 0 is DROPPED, test-mode loopback, write_end after IODELAY_TERMINAL); SINTRAN: MP-P2-TERM-DRIV.NPL:144-152 (ECAPD: write DDW after BIT 3 ready test); manual: IOS B.1",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 2 of Console terminal 1 - input status (302) bits (device active)",
        "sides": [
          {
            "text": "CONFLICT for the CPU console: IOS B.1 says bits 1-2 always zero, both emulators set bit 2 after reset; sources: FD App. B.1; RC Reset NDBusTerminal.cs:624-635 sets it; NX reset sets it",
            "source": "sources: FD App. B.1; RC Reset NDBusTerminal.cs:624-635 sets it; NX reset sets it",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 2 of Console terminal 1 - input control (303) bits (activate)",
        "sides": [
          {
            "text": "CONFLICT: three meanings (activate on FD B.1 card, not used on CPU console, FIFO lock on FIFO cards per SINTRAN); sources: RC and NX copy bit 2 to status bit 2; SINTRAN MP-P2-TERM-DRIV.NPL:1283-1294 (XONREAD: \"CNTREG BONE 2 ... % UNLOCK FIFO\", \"BZERO 2 ... % LOCK FIFO\") and 179-208 (XOFTR sets/clears bit 2 on XOFF/XON)",
            "source": "sources: RC and NX copy bit 2 to status bit 2; SINTRAN MP-P2-TERM-DRIV.NPL:1283-1294 (XONREAD: \"CNTREG BONE 2 ... % UNLOCK FIFO\", \"BZERO 2 ... % LOCK FIFO\") and 179-208 (XOFTR sets/clears bit 2 on XOFF/XON)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 4 of Console terminal 1 - input control (303) bits (device clear)",
        "sides": [
          {
            "text": "CONFLICT: different meaning on V24 modem module; not listed for CPU console; sources: RC calls Reset(); NX clears input and output status",
            "source": "sources: RC calls Reset(); NX clears input and output status",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "register 0 ",
        "sides": [
          {
            "text": "CONFLICT: both emulators return a counter, manual says 0; RetroCore: returns rtc_counter (internal tick count), NDBusRTC.cs:585-607; nd100x: returns rtcCounter; SINTRAN: not used; manual: FD 6.9.2; FD110 \"IOX 10 returns 0\"",
            "source": "RetroCore: returns rtc_counter (internal tick count), NDBusRTC.cs:585-607; nd100x: returns rtcCounter; SINTRAN: not used; manual: FD 6.9.2; FD110 \"IOX 10 returns 0\"",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 15 of Real-time clock - control (13) bits (- (mask 100000))",
        "sides": [
          {
            "text": "CONFLICT between emulators; no manual; mask: 100000; RetroCore: resets wall-clock pacing counters (diagnostic); nd100x: reloads the countdown; SINTRAN: written at restart (162001, PH-P2-RESTART.NPL:600); manual: none for ND-100",
            "source": "mask: 100000; RetroCore: resets wall-clock pacing counters (diagnostic); nd100x: reloads the countdown; SINTRAN: written at restart (162001, PH-P2-RESTART.NPL:600); manual: none for ND-100",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences (card 3002 functions): Terminals 2-4 ident: RC 5/6/7, NX 121/122/123. IOS App. A gives 5/6/7 normally a",
        "sides": [
          {
            "text": "Terminals 2-4 ident: RC 5/6/7, NX 121/122/123. IOS App. A gives 5/6/7 normally and 121/122/123 \"for 4-current-loop modules\" (footnote *). Both are PROVEN for some configuration; the emulators picked different ones. Which one SINTRAN expects: not verified.",
            "source": "Differences (card 3002 functions)",
            "confidence": "proven"
          }
        ]
      },
      {
        "what": "Differences (card 3002 functions): Terminal 4 name: RC calls it \"TET15\" (wrong), NX \"TET13\".",
        "sides": [
          {
            "text": "Terminal 4 name: RC calls it \"TET15\" (wrong), NX \"TET13\".",
            "source": "Differences (card 3002 functions)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences (card 3002 functions): NUL on write +5: RC sends it, NX drops it. Manual says nothing about dropping NU",
        "sides": [
          {
            "text": "NUL on write +5: RC sends it, NX drops it. Manual says nothing about dropping NUL. NX dropping it is EMULATOR-ONLY.",
            "source": "Differences (card 3002 functions)",
            "confidence": "emulator-only"
          }
        ]
      },
      {
        "what": "Differences (card 3002 functions): Receive pacing: RC only delivers a character while the transmitter is ready; NX ",
        "sides": [
          {
            "text": "Receive pacing: RC only delivers a character while the transmitter is ready; NX delivers one per terminal_char_ticks without waiting (NX cites the manual). Not verified which is right.",
            "source": "Differences (card 3002 functions)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences (card 3002 functions): Status bit 2 after reset: both set it; IOS B.1 says it is always 0 on the CPU co",
        "sides": [
          {
            "text": "Status bit 2 after reset: both set it; IOS B.1 says it is always 0 on the CPU console. CONFLICT.",
            "source": "Differences (card 3002 functions)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences (card 3002 functions): Speed register +1: SINTRAN writes it (FSPEED); both emulators ignore it. Correct",
        "sides": [
          {
            "text": "Speed register +1: SINTRAN writes it (FSPEED); both emulators ignore it. Correct for the CPU console (IOS B.1 no-op), not for card terminals (FD App. B.1).",
            "source": "Differences (card 3002 functions)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences (card 3002 functions): Output carrier-missing bit 11: SINTRAN reads it, neither emulator sets it.",
        "sides": [
          {
            "text": "Output carrier-missing bit 11: SINTRAN reads it, neither emulator sets it.",
            "source": "Differences (card 3002 functions)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences (card 3002 functions): RTC IOX 10: both return a counter; manual says 0.",
        "sides": [
          {
            "text": "RTC IOX 10: both return a counter; manual says 0.",
            "source": "Differences (card 3002 functions)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences (card 3002 functions): RTC bits 10, 14, 15: SINTRAN writes them, ND-100 manuals do not describe them.",
        "sides": [
          {
            "text": "RTC bits 10, 14, 15: SINTRAN writes them, ND-100 manuals do not describe them.",
            "source": "Differences (card 3002 functions)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences (card 3002 functions): RetroCore / nd100x options not in any manual: --txfifo, --rxfifo, --baud (RC); E",
        "sides": [
          {
            "text": "RetroCore / nd100x options not in any manual: --txfifo, --rxfifo, --baud (RC); EMULATOR-ONLY.",
            "source": "Differences (card 3002 functions)",
            "confidence": "emulator-only"
          }
        ]
      },
      {
        "what": "io-devices.json: RTC IOX 12 (status) bit 2",
        "sides": [
          {
            "text": "Bits 1-2 and 4-15 are always zero",
            "source": "ND-06.015.02 ND-100 Functional Description 6.9.2 (IOX 12)",
            "confidence": "proven"
          },
          {
            "text": "bit 2 = External Hold Pulse received",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      },
      {
        "what": "io-devices.json: RTC IOX 13 (control) bit 1",
        "sides": [
          {
            "text": "The manual lists only bit 0 (enable interrupt) and bit 13 (clear ready) for IOX 13; our file has no bit 1",
            "source": "ND-06.015.02 ND-100 Functional Description 6.9.2 (IOX 13)",
            "confidence": "proven"
          },
          {
            "text": "bit 1 = Return address on opcom segment (RETSG)",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          },
          {
            "text": "RETSG is a SINTRAN symbol whose value is 114346 (an address), not a bit name",
            "source": "NDInsight SINTRAN/NPL-SOURCE/SYMBOLS/J/SYMBOL-1-LIST.SYMB.TXT:3565 and SYMBOL-2-LIST.SYMB.TXT:81",
            "confidence": "proven"
          }
        ]
      },
      {
        "what": "io-devices.json: console IOX 302 (input status) bit 2",
        "sides": [
          {
            "text": "Bits 1-2 and 8-15 are always zero (CPU console)",
            "source": "ND-06.015.02 ND-100 Functional Description 6.9.1 (IOX 302)",
            "confidence": "proven"
          },
          {
            "text": "bit 2 = Device Activated",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      },
      {
        "what": "io-devices.json: console IOX 303 (input control) bits 2 and 4",
        "sides": [
          {
            "text": "The manual lists only bits 0, 11-12, 13 and 14 for the CPU console; our file marks bit 2 (activate) and bit 4 (device clear) unknown",
            "source": "ND-06.015.02 ND-100 Functional Description 6.9.1 (IOX 303); IOS B.1, B.2.1",
            "confidence": "proven"
          },
          {
            "text": "bit 2 = Activate Device, bit 4 = Device Clear",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      },
      {
        "what": "io-devices.json: console IOX 306 (output status) bit direction",
        "sides": [
          {
            "text": "IOX 306 is read output status; our file marks its bits 0, 2, 3, 4-5 and 11 as access write (a mistake in our file, kept until it is checked)",
            "source": "ND-06.015.02 ND-100 Functional Description 6.9.1 (IOX 306)",
            "confidence": "proven"
          },
          {
            "text": "IOX 306 Read Output Status, bits read",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      }
    ],
    "emulators": [
      {
        "emulator": "RetroCore",
        "code": "NDBusTerminal, RC\\NDBusTerminal.cs (971 lines) lines ctor 455-482, Read 694-734, Write 735-847, IDENT 957-969, Reset 624-635, Clock 860-893",
        "wired": "YES: console NDBusTerminal(0) always added, RCM\\ND100Memory.cs:150-183; more with \"TERM\" in CreateAndRegisterDevice, RCM\\ND100Machine.cs:408"
      },
      {
        "emulator": "nd100x",
        "code": "NX/terminal/device_terminal.c (674 lines), .h (236 lines) lines table 46-113, read 248-299, input control 303-333, write 335-426, IDENT 428-450, tick 151-246",
        "wired": "YES: terminal 0 (300) in devmgr_add_all_devices, NX/devicemanager.c:105-150; terminals 5-11 added in src/nd100x.c:547-565; configured ones in machine_config_apply.c:86"
      },
      {
        "emulator": "RetroCore",
        "code": "NDBusRTC, RC\\NDBusRTC.cs (770 lines) lines ctor 395-423, Read 585-607, Write 608-728, IDENT 745-768",
        "wired": "YES, NDBusRTC(0) always added, RCM\\ND100Memory.cs:150-183 (wall-clock pacing off in Test environment)"
      },
      {
        "emulator": "nd100x",
        "code": "NX/rtc/device_rtc.c (415 lines) lines read/write/IDENT handlers in that file (exact lines not recorded)",
        "wired": "YES, RTC 0 in devmgr_add_all_devices, NX/devicemanager.c:105-150. Comment at devicemanager.c:112 wrongly says \"RTC at octal 1570-1577\" (code uses 10-13)"
      }
    ],
    "documents": [
      "ND-06.016.01 NORD-100 Input Output System: line 3464 (CPU module), 4009-4011 (internal IDENT), Appendix A (5202-5390), B.1 (5477), C.1.2 (console baud switch), Appendix G/E card page 3002.",
      "ND-06.015.02 ND-100 Functional Description: 6.9 (6740), 6.9.1, 6.9.2 (6821), D.1 (CPU 3002, ALD table, console speed switch).",
      "ND-06.026-1-EN ND-110 Functional Description: line 6106 onward (console and RTC on ND-110 CPU board).",
      "nd100-definitions specs/io-devices.json (owner's device list, read only, no source given for any fact): compared 2026-11-30, see docs/IO-DEVICES-COMPARE.md."
    ]
  }
}
