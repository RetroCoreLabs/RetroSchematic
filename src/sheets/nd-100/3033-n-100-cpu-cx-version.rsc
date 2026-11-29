{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 3,
    "modified": "2026-11-29T22:47:28Z"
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
        "side": "component",
        "version": "E",
        "caption": "Component side, PCB version E"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-32266391-E2.jpg",
        "side": "solder",
        "version": "E",
        "caption": "Solder side, PCB version E"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-32266391-S1.jpg",
        "side": "component",
        "version": "S",
        "caption": "Component side, PCB version S"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-32266391-S2.jpg",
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
    "summary": "Card 3033 - ND-100/CX CPU: console terminal 1 and real-time clock on the CPU card; the operator panel's display processor is on the memory management card, not here",
    "addresses": [
      {
        "range": "300-307",
        "setting": "none (fixed on the CPU board; a strap on the CPU board removes it)",
        "ident": "1 (120 when the 4 current-loop modules are fitted)",
        "levels": "12 input, 10 output",
        "dma": "no",
        "source": "NDInsight Reference-Manuals/ND-06.015.02 ND-100 Functional Description.md:6742 ('The terminal with device number 300 is located on the CPU board, unless a strap on the CPU board is removed'), :6748, table :10247 ('300-307** | 10/12 | 1 | 1(120)***'), :10258, :10260; NDInsight Reference-Manuals/ND-06.016.01_NORD-100_Input_Output_System.md:5234, :4009; NDInsight Reference-Manuals/ND-06.014.2A EN ND-100 Reference Manual.md:3552, :3573; SINTRAN NPL-SOURCE PH-P2-MEMTOF.NPL:252-258 and 373-380 (IOX 302, 300, 303, 306, 305 on the console); RetroCore Emulated.HW/ND/CPU/NDBUS/NDBusTerminal.cs:385 (address 300, ident 1), :476 (level 10, 12 for input); nd100x src/devices/terminal/device_terminal.c:48 (0300, ident 01), :647 (level 10). Both emulators put it on the bus, the same for every CPU card",
        "confidence": "proven",
        "status": "PROVEN for the ND-100 CPU in general (FD 6.9 does not name 3033; D.21 at NDInsight Reference-Manuals/ND-06.015.02 ND-100 Functional Description.md:11769 covers 3033 by name but not the strap)",
        "note": "Console terminal 1"
      },
      {
        "range": "10-13",
        "setting": "none (always on the CPU board)",
        "ident": "1",
        "levels": "13",
        "dma": "no",
        "source": "NDInsight Reference-Manuals/ND-06.015.02 ND-100 Functional Description.md:6742 ('always located on the CPU board'), :6823, table :10220 ('10-13 | 13 | | 1'); NDInsight Reference-Manuals/ND-06.016.01_NORD-100_Input_Output_System.md:5207, :4011; NDInsight Reference-Manuals/ND-06.014.2A EN ND-100 Reference Manual.md:3552, :3562; SINTRAN NPL-SOURCE IP-P2-SCSI-DISK.NPL:457 ('IOX 12 % READ RT CLOCK STATUS'), :459 ('IOX 13 % REMOVE CLOCK INTERRUPT'); MP-P2-2.NPL:151 (ENT13, IOX DCONT RTCLD = IOX 13) and PH-P2-RESTART.NPL:600, 602; RTCLD = 000010 in SYMBOLS/J/FILSYS-SYMBOLS.SYMB.TXT:387; RetroCore NDBusRTC.cs:400-403 (address 010, 4 registers, ident 01, level 13); nd100x src/devices/rtc/device_rtc.c:376-379 (010-013, ident 01, level 13)",
        "confidence": "proven",
        "status": "PROVEN for the ND-100 CPU in general",
        "note": "Real-time clock"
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
      }
    ]
  }
}
