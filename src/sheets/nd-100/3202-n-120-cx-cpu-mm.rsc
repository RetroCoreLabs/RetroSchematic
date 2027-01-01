{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 6,
    "modified": "2027-01-01T21:21:25Z"
  },
  "sheet": {
    "id": "3202",
    "title": "N-120 CX CPU & MM",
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
    "number": "3202",
    "partNumber": "350002",
    "title": "N-120 CX CPU & MM 32 Bit 6 MB",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "ND-120 CX CPU with 32 bit floating point and 6MB on board memory. One of the PCBs (version D) have its THM91070 RAM modules in sockets, but also a very lousy executed ECO. Using 6 pieces of the 9 bits DRAM modules, 1048576 x 9 bits x 6 pieces (total 6.75 MB). Using 10 pieces of the SRAM modules for internal memory, 2048 x 8 bits x 10 pieces (total 20 KB). Using 32 pieces of SRAM chips for the cache, 4096 x 4 bits x 32 pieces (total 64 KB). Using an onboard RTC (Real Time Clock) with battery backup.",
    "printVersion": "D",
    "ecoVersion": "P",
    "printVersions": [
      {
        "print": "C",
        "eco": "P"
      },
      {
        "print": "D",
        "eco": "P"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 367,
        "heightMm": 280
      },
      "layers": 10
    },
    "releaseDate": "05. Mar. 1990",
    "leds": [
      {
        "id": "LED3",
        "color": "green",
        "text": "LED3 (green) - Selftest passed"
      },
      {
        "id": "LED2",
        "color": "red",
        "text": "LED2 (red) - Selftest failed"
      },
      {
        "id": "LED1",
        "color": "red",
        "text": "LED1 (red) - Cache disabled"
      },
      {
        "id": "LED6",
        "color": "green",
        "text": "LED6 (green) - CPU grant"
      },
      {
        "id": "LED7",
        "color": "yellow",
        "text": "LED7 (yellow) - Bus grant"
      },
      {
        "id": "LED4",
        "color": "red",
        "text": "LED4 (red) - Parity error detected"
      },
      {
        "id": "LED5",
        "color": "red",
        "text": "LED5 (red) - Parity error disabled"
      },
      {
        "text": "Memory upper limit display"
      }
    ],
    "straps": [
      {
        "id": "STR1, STR16",
        "text": "STR1, STR16-18 (H29) - Internal data bus to B connector"
      },
      {
        "id": "STR5",
        "text": "STR5-9 (A30) - ECO level"
      },
      {
        "id": "STR13",
        "text": "STR13-15 (G26) -"
      },
      {
        "id": "STR19 (F10)",
        "text": "STR19 (F10) -"
      },
      {
        "id": "STR20 (B30)",
        "text": "STR20 (B30) - Chargeable clock battery installed"
      }
    ],
    "switches": [
      {
        "id": "SW3",
        "text": "SW3 - Master clear"
      },
      {
        "id": "TH1",
        "text": "TH1 - ALD selector"
      },
      {
        "id": "TH2",
        "text": "TH2 - Console baudrate selector"
      },
      {
        "id": "SW1",
        "text": "SW1 - Cache disable switch"
      },
      {
        "id": "SW2",
        "text": "SW2 - Local memory disable switch"
      },
      {
        "id": "SW4",
        "text": "SW4 - Parity error detection disable switch"
      }
    ],
    "connectors": [
      {
        "id": "G27",
        "text": "(G27) TP1-6 - Test pins"
      },
      {
        "id": "A33",
        "text": "(A33) TP7 - Test pin"
      },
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
        "name": "44100A"
      },
      {
        "name": "44302B"
      },
      {
        "name": "44303B"
      },
      {
        "name": "44304F"
      },
      {
        "name": "44305D"
      },
      {
        "name": "44306A"
      },
      {
        "name": "44307C"
      },
      {
        "name": "44310D"
      },
      {
        "name": "44401B"
      },
      {
        "name": "44402D"
      },
      {
        "name": "44403D"
      },
      {
        "name": "44404D"
      },
      {
        "name": "44407A"
      },
      {
        "name": "44465B"
      },
      {
        "name": "44466B"
      },
      {
        "name": "44511A"
      },
      {
        "name": "44601B"
      },
      {
        "name": "44608A"
      },
      {
        "name": "44801A"
      },
      {
        "name": "44803A"
      },
      {
        "name": "44902B"
      },
      {
        "name": "44904B"
      },
      {
        "name": "45001C"
      },
      {
        "name": "45008B"
      },
      {
        "name": "45009B"
      },
      {
        "name": "45132L"
      },
      {
        "name": "45133L"
      },
      {
        "name": "DEL CGA",
        "description": "the main CPU, Delilah customer gate array"
      },
      {
        "name": "ND-DGA"
      },
      {
        "name": "THM91020",
        "description": "DRAM x 6 pieces",
        "url": "http://sintran.com/library/libother/extern/THM91020.pdf"
      },
      {
        "name": "THM91070",
        "description": "DRAM x 6 pieces",
        "url": "http://sintran.com/library/libother/extern/THM91070.pdf"
      },
      {
        "name": "SCN2661",
        "description": "EPCI",
        "url": "http://sintran.com/library/libother/extern/SCN2661.pdf"
      },
      {
        "name": "HM65768",
        "description": "SRAM x 32 pieces",
        "url": "http://sintran.com/library/libother/extern/IMS1423.pdf"
      },
      {
        "name": "IDT6168",
        "description": "SRAM x 32 pieces",
        "url": "http://sintran.com/library/libother/extern/IDT6168.pdf"
      },
      {
        "name": "IMS1423",
        "description": "SRAM x 32 pieces",
        "url": "http://sintran.com/library/libother/extern/IMS1423.pdf"
      },
      {
        "name": "MM58274",
        "description": "RTC",
        "url": "http://sintran.com/library/libother/extern/MM58274.pdf"
      },
      {
        "name": "TMM2018",
        "description": "SRAM x 10 pieces",
        "url": "http://sintran.com/library/libother/extern/TMM2018.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "straps": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page01-3202-rev-d-p01.png",
      "title": "sheet 1 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page02-3202-rev-d-p02.png",
      "title": "sheet 2 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page03-3202-rev-d-p03.png",
      "title": "sheet 3 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page04-3202-rev-d-p04.png",
      "title": "sheet 4 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page05-3202-rev-d-p05.png",
      "title": "sheet 5 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page06-3202-rev-d-p06.png",
      "title": "sheet 6 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page07-3202-rev-d-p07.png",
      "title": "sheet 7 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page08-3202-rev-d-p08.png",
      "title": "sheet 8 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page09-3202-rev-d-p09.png",
      "title": "sheet 9 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page10-3202-rev-d-p10.png",
      "title": "sheet 10 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page11-3202-rev-d-p11.png",
      "title": "sheet 11 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page12-3202-rev-d-p12.png",
      "title": "sheet 12 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page13-3202-rev-d-p13.png",
      "title": "sheet 13 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page14-3202-rev-d-p14.png",
      "title": "sheet 14 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page15-3202-rev-d-p15.png",
      "title": "sheet 15 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page16-3202-rev-d-p16.png",
      "title": "sheet 16 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page17-3202-rev-d-p17.png",
      "title": "sheet 17 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page18-3202-rev-d-p18.png",
      "title": "sheet 18 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page19-3202-rev-d-p19.png",
      "title": "sheet 19 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page20-3202-rev-d-p20.png",
      "title": "sheet 20 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page21-3202-rev-d-p21.png",
      "title": "sheet 21 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page22-3202-rev-d-p22.png",
      "title": "sheet 22 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page23-3202-rev-d-p23.png",
      "title": "sheet 23 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page24-3202-rev-d-p24.png",
      "title": "sheet 24 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page25-3202-rev-d-p25.png",
      "title": "sheet 25 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page26-3202-rev-d-p26.png",
      "title": "sheet 26 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page27-3202-rev-d-p27.png",
      "title": "sheet 27 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page28-3202-rev-d-p28.png",
      "title": "sheet 28 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page29-3202-rev-d-p29.png",
      "title": "sheet 29 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page30-3202-rev-d-p30.png",
      "title": "sheet 30 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page31-3202-rev-d-p31.png",
      "title": "sheet 31 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page32-3202-rev-d-p32.png",
      "title": "sheet 32 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page33-3202-rev-d-p33.png",
      "title": "sheet 33 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page34-3202-rev-d-p34.png",
      "title": "sheet 34 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page35-3202-rev-d-p35.png",
      "title": "sheet 35 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page36-3202-rev-d-p36.png",
      "title": "sheet 36 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page37-3202-rev-d-p37.png",
      "title": "sheet 37 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page38-3202-rev-d-p38.png",
      "title": "sheet 38 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page39-3202-rev-d-p39.png",
      "title": "sheet 39 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page40-3202-rev-d-p40.png",
      "title": "sheet 40 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page41-3202-rev-d-p41.png",
      "title": "sheet 41 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page42-3202-rev-d-p42.png",
      "title": "sheet 42 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page43-3202-rev-d-p43.png",
      "title": "sheet 43 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page44-3202-rev-d-p44.png",
      "title": "sheet 44 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page45-3202-rev-d-p45.png",
      "title": "sheet 45 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page46-3202-rev-d-p46.png",
      "title": "sheet 46 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page47-3202-rev-d-p47.png",
      "title": "sheet 47 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page48-3202-rev-d-p48.png",
      "title": "sheet 48 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page49-3202-rev-d-p49.png",
      "title": "sheet 49 of 50 - 3202 rev D"
    },
    {
      "file": "3202-n-120-cx-cpu-mm-files/sources/page50-3202-rev-d-p50.png",
      "title": "sheet 50 of 50 - 3202 rev D"
    }
  ],
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-350002-C1.jpg",
        "side": "component",
        "version": "C",
        "caption": "Component side, PCB version C",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-350002-C2.jpg",
        "side": "solder",
        "version": "C",
        "caption": "Solder side, PCB version C",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-350002-D1.jpg",
        "catalogueFile": "350002/350002-Component Side - PCB Version D THM91020.jpg",
        "side": "component",
        "version": "D",
        "variant": "THM91020",
        "caption": "Component side, PCB version D, THM91020"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-350002-D2.jpg",
        "catalogueFile": "350002/350002-Solder Side - PCB Version D THM91020.jpg",
        "side": "solder",
        "version": "D",
        "variant": "THM91020",
        "caption": "Solder side, PCB version D, THM91020"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-350002-D3.jpg",
        "catalogueFile": "350002/350002-Component Side - PCB Version D THM91070.jpg",
        "side": "component",
        "version": "D",
        "variant": "THM91070",
        "caption": "Component side, PCB version D, THM91070"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-350002-D4.jpg",
        "catalogueFile": "350002/350002-Solder Side - PCB Version D THM91070.jpg",
        "side": "solder",
        "version": "D",
        "variant": "THM91070",
        "caption": "Solder side, PCB version D, THM91070"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-350002.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      },
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the research on the ND-100 cards emulated in RetroCore and nd100x; no drawing of ours and no original schematic in the repository. The catalogue has 11 boards with card number 3202 (part numbers 350002, 350102, 350103, 350104, 350105, 350106, 350108, 350109, 350110, 350112, 350178); the board section is the first."
  },
  "io": {
    "summary": "Card 3202 - ND-120 CX CPU and memory on one board: issues every IOX cycle on the ND-100 bus (bus master, no IOX address of its own); built onto the board: console UART (2661), real-time clock and panel processor",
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
        "source": "catalog/signals/nd-bus-nd100.json: ND-100 / General Product Information, ND-100-BUS termination, dated 880630, page 2 table: a17 SEMRQ, source C (CPU), used M (memory); owner's decision 2026-11-30 (the 1980 table's older name PANREQ gave source I). On this card the plug pin is drawn SEMRQ~ at C A17, 3202D schematic sheet 4 of 50, into 74F244 at 5C; the driving gate was not read on the schematic here (the ND-120 Verilog drives it from BIF_BCTL_BDRV_7), so inferred.",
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
        "name": "Console terminal 1 (2661 UART)",
        "range": "300-307",
        "setting": "unknown",
        "ident": "unknown",
        "levels": "10 output (read); 12 input not stated for the ND-120",
        "source": "NDInsight Reference-Manuals/ND-06.031.1 EN ND-110 and ND-120 Microprogrammer's Guide.md:919 ('In ND-120, enable the UART ... 2661 UART'), :941 ('Set terminal #1 in OPCOM (console)'), :945 (output interrupt on level 10 from terminal #1), :1140; SINTRAN NPL-SOURCE PH-P2-MEMTOF.NPL:252-258 and 373-380 (IOX 302, 300, 303, 306, 305 on the console); RetroCore Emulated.HW/ND/CPU/NDBUS/NDBusTerminal.cs:385 (address 300, ident 1), :476 (level 10, 12 for input); nd100x src/devices/terminal/device_terminal.c:48 (0300, ident 01), :647 (level 10). Both emulators put it on the bus, the same for every CPU card",
        "confidence": "proven",
        "status": "On the card: PROVEN (Microprogrammer's Guide :919, the 2661 UART of the ND-120). Address 300-307 and level 10: the ND-100 console address SINTRAN uses; ident and strap: no ND-120 manual here gives them"
      },
      {
        "name": "Real-time clock",
        "range": "10-13",
        "setting": "unknown",
        "ident": "unknown",
        "levels": "unknown (every 20 ms the clock gives a panel interrupt inside the CPU, MPG:995)",
        "source": "NDInsight Reference-Manuals/ND-06.031.1 EN ND-110 and ND-120 Microprogrammer's Guide.md:940 ('Reset real time clock'), :995 (CLRTC); pcb.json 350002 ('an onboard RTC (Real Time Clock) with battery backup'); SINTRAN NPL-SOURCE IP-P2-SCSI-DISK.NPL:457 ('IOX 12 % READ RT CLOCK STATUS'), :459 ('IOX 13 % REMOVE CLOCK INTERRUPT'); MP-P2-2.NPL:151 (ENT13, IOX DCONT RTCLD = IOX 13) and PH-P2-RESTART.NPL:600, 602; RTCLD = 000010 in SYMBOLS/J/FILSYS-SYMBOLS.SYMB.TXT:387; RetroCore NDBusRTC.cs:400-403 (address 010, 4 registers, ident 01, level 13); nd100x src/devices/rtc/device_rtc.c:376-379 (010-013, ident 01, level 13)",
        "confidence": "proven",
        "status": "On the card: PROVEN (catalogue text, Microprogrammer's Guide :940, :995). Address 10-13 and level 13: the ND-100 clock address SINTRAN uses; ident: no ND-120 manual here gives it"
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
        "note": "Console terminal 1 (2661 UART) - from io-devices.json"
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
        "note": "Console terminal 1 (2661 UART) - from io-devices.json"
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
        "note": "Console terminal 1 (2661 UART) - from io-devices.json"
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
        "note": "Console terminal 1 (2661 UART) - from io-devices.json"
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
        "note": "Console terminal 1 (2661 UART) - from io-devices.json"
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
        "note": "Console terminal 1 (2661 UART) - from io-devices.json"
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
        "note": "Console terminal 1 (2661 UART) - from io-devices.json"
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
        "note": "Console terminal 1 (2661 UART) - from io-devices.json"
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
        "text": "Panel processor: internal registers PANS (TRA PANS, read) and PANC (TRR PANC, write); no IOX address; LDPANC loads the panel processor FIFO.",
        "source": "NDInsight Reference-Manuals/ND-06.031.1 EN ND-110 and ND-120 Microprogrammer's Guide.md:923, :1122-1123 (panel status), :1129 (panel interrupt vector)",
        "confidence": "proven"
      },
      {
        "text": "The MPG lines on terminal #1 and the clock (:934-945) are not marked ND-120 only; the manual shows ND-110/ND-120 differences in italics (:778), which the OCR text lost, so which CPU they are for cannot be told from the text.",
        "source": "NDInsight Reference-Manuals/ND-06.031.1 EN ND-110 and ND-120 Microprogrammer's Guide.md:778, :934-945",
        "confidence": "unknown"
      },
      {
        "text": "The ident codes and the console strap of the devices built onto the ND-120 board are in ND-06.030 'ND-110 and ND-120 Functional Description' and ND-30.080 ND-120 Installation Guide, which are not in NDInsight (named in the Microprogrammer's Guide :77-78; wanted in NDInsight History/OCR-WANTED.md:148).",
        "source": "NDInsight",
        "confidence": "unknown"
      },
      {
        "text": "The catalogue has 11 boards with card number 3202; one of them, 350178, is titled 'N-125 CX CPU & MM 32 Bit 16 MB' (an ND-125 filed under 3202).",
        "source": "pcb.json (the ND PCB catalogue)",
        "confidence": "proven"
      },
      {
        "text": "Research summary row: 3202 ND-120 CX CPU (tied by the CPU version code); the CPU issues IOX and has no IOX address of its own (TRR ECCR becomes IOXT 100115, answered by the memory cards); RetroCore CpuND100; nd100x cpu",
        "source": "the detailed tables below",
        "confidence": "unknown"
      },
      {
        "text": "emulator CPU model: ND-1, ND-4; nd100x: cpu_types.h:576-577, cpu_model.c:31-32; card it matches: not ND-100 cards",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "emulator CPU model: ND-10; RetroCore: CpuND100.cs:57 (adds NORD-50 regs, memory parity, rack controller - ND100Memory.cs:158-167); nd100x: cpu_types.h:578; card it matches: NORD-10 CPU; the catalogue's 3002 \"NORD 10/M CPU (N0100 CPU)\" is the only NORD-10 CPU row in the ND-100 list; how sure: title only, code names no card - EMULATOR-ONLY",
        "source": "the row itself names its sources",
        "confidence": "emulator-only"
      },
      {
        "text": "emulator CPU model: ND-100, ND-100/CE; RetroCore: CpuND100.cs:58-59; nd100x: cpu_types.h:579-580; card it matches: no card number in code; 3033 is the CX card only; how sure: not tied",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "emulator CPU model: ND-100/CX; RetroCore: CpuND100.cs:60 - RetroCore machine DEFAULT (ND100Machine.cs:70); nd100x: cpu_types.h:581; card it matches: 3033 by title (\"N-100 CPU ... CX Version\"); how sure: title only, not in code",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "emulator CPU model: ND-110, ND-110/CE (nd100x only), ND-110/CX; RetroCore: CpuND100.cs:61-62; nd100x: cpu_types.h:582-584; nd100x DEFAULT ND-110/CX (cpu.c:188); card it matches: 3095 by title (\"N-110 CX/II CPU & MM\"); how sure: title only. Both codes say the ND-110 board's print number / straps are UNKNOWN (CpuND100.cs:402-405, 498-503, 521-522)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "emulator CPU model: ND-110/PCX; nd100x: cpu_types.h:585, used cpu_instr.c:7533-7698; card it matches: 3401 (+3402 local bus) by title; how sure: title only",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "emulator CPU model: ND-120/CX; RetroCore: CpuND100.cs:63; nd100x: cpu_types.h:586; card it matches: 3202 - VERSN returns print number 5 = \"3202\", release D, ECO 20 (CpuND100.cs:526-531, 552-555; nd100x cpu_instr.c:6772-6787); how sure: the code cites the ND-120 DELILAH-L microcode listing line 129 \"BIT 15-13=101 => 3202\" and a 3202 Verilog file; I did not open those - EMULATOR-ONLY as far as this check goes",
        "source": "the row itself names its sources",
        "confidence": "emulator-only"
      },
      {
        "text": "emulator CPU model: MMS; RetroCore: MMSType MMS1 / MMS2 (CpuND100.cs:72-84); default MMS2 (ND100Machine.cs:71); nd100x: mms 1 / 2 (machine_config.h MC_Runtime); card it matches: 3104 \"MMS and Cache II\" by title only; how sure: not tied",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "emulator CPU model: Trace adapter 3116; RetroCore: not found (searched card number and \"trace adapter\" in Emulated.HW\\ND, Emulated.Machines\\ND); nd100x: not found (searched src/); how sure: no emulation",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "CPU-side registers that answer IOX addresses: ECCR bits (write): 0 simulate error in bit 0; 1 simulate error in bit 15; 2 ANY - interrupt on every error (0 = only multiple-bit); 3 DIS - disable correction and parity interrupt (codes still generated on write); 4 simulate error in bit 6; 5-15 not assigned. ND-06.015.02 5.8.1, PROVEN. RetroCore Registers.MMS.cs:96-124; nd100x uses the same bit numbers (cpu_mms.c:1244-1347). Both say \"Test #5 in MEMORY D00 fails\" in the handler comment.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "IOX the CPU issues, not an address of the CPU card: IOX 100115 - ECCR - error correction control register (physically on the memory cards). PROVEN",
        "source": "RetroCore: Instructions.SystemControlInstructions.cs:619-641 (UpdateMemoryIO, case 0x804D) -> Registers.MMS.cs:161-199; also reached by TRR ECCR (Registers.cs:478-479); nd100x: cpu_instr.c:810-829 (update_memory_io); manual: ND-06.015.02 5.8.1 (md 5270-5302) and 5.x \"TRR ECCR is converted to IOXT 100115\" (md 5842-5844); ND-06.016.01 md 1182-1186; device table md 10414",
        "confidence": "proven"
      },
      {
        "text": "IOX the CPU issues, not an address of the CPU card: IOX 100000-100777 except 100115 and 100400-100437 - \"system control registers via the ND-100 bus\". PROVEN range; no other register modelled",
        "source": "RetroCore: logged, then passed to the bus (:621-640); nd100x: passed to the bus; manual: ND-06.015.02 md 5842",
        "confidence": "proven"
      },
      {
        "text": "IOX the CPU issues, not an address of the CPU card: IOX 0, 2, 5 - none - RetroCore REDIRECTS IOX 0 -> 300, 2 -> 302, 5 -> 305 (console terminal) for \"some TPA programs\". EMULATOR-ONLY. Side effect: on the ND-10 model IOX 5 can never reach NDBusMemoryParity (IOX 4-7) and IOX 2 can never reach the rack controller (1-3)",
        "source": "RetroCore: Instructions.SystemControlInstructions.cs:642-662, marked \"HACK\"; nd100x: not present (searched cpu_instr.c for the remap)",
        "confidence": "emulator-only"
      },
      {
        "text": "io-devices.json gives the console (300-307) ident 1, levels 10/12, and RTC1 (10-13) ident 1, level 13. It does not say which CPU; our file has the setting, the idents and the RTC level unknown for the ND-120.",
        "source": "nd100-definitions specs/io-devices.json (no source given)",
        "confidence": "unsourced"
      }
    ],
    "documents": [
      "nd100-definitions specs/io-devices.json (owner's device list, read only, no source given for any fact): compared 2026-11-30, see docs/IO-DEVICES-COMPARE.md."
    ]
  }
}
