{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2027-01-01T21:21:21Z"
  },
  "sheet": {
    "id": "3109",
    "title": "N-100 MPM LINE DRIVER",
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
    "number": "3109",
    "partNumber": "324111",
    "title": "N-100 MPM Line Driver",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "MPM line driver.",
    "printVersion": "A",
    "ecoVersion": "D",
    "printVersions": [
      {
        "print": "A",
        "eco": "D"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 367,
        "heightMm": 280
      },
      "layers": 4
    },
    "connectors": [
      {
        "id": "A",
        "text": "(A) Address and control"
      },
      {
        "id": "B",
        "text": "(B) Data and control"
      },
      {
        "id": "C",
        "text": "(C) Standard ND-100 system bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-324111.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324111.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324111.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324111.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324111.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324111.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324111.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324111.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324111.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324111.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324111.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-324111.html",
        "confidence": "read"
      }
    }
  },
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324111-A1.jpg",
        "catalogueFile": "324111/324111-Component Side - PCB Version A.jpg",
        "side": "component",
        "version": "A",
        "caption": "Component side, PCB version A"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324111-A2.jpg",
        "catalogueFile": "324111/324111-Solder Side - PCB Version A.jpg",
        "side": "solder",
        "version": "A",
        "caption": "Solder side, PCB version A"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-324111.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      },
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the research on the ND-100 cards emulated in RetroCore and nd100x; no drawing of ours and no original schematic in the repository. The catalogue has 2 boards with card number 3109 (part numbers 324111, 324118); the board section is the first."
  },
  "io": {
    "summary": "Card 3096 - N-100 Octobus/MPM Line Driver, and Card 3109 - N-100 MPM Line Driver / Octobus & MPM Line Driver",
    "role": "device",
    "addresses": [
      {
        "range": "100400-100407",
        "setting": "0",
        "ident": "40 / 41",
        "levels": "13",
        "dma": "no (the ND-100 reaches shared memory as MPM memory, not by DMA from this card)",
        "source": "ND-05.017.01 p.247; ND-NDSH02-03 p.160 (logical devno 2400); RetroCore 2124-2128, 2155; nd100x .c 883-886",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "range": "100410-100417",
        "setting": "1",
        "ident": "42 / 43",
        "levels": "13",
        "dma": "no",
        "source": "same; RetroCore 2130-2134; nd100x 890-893",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "range": "100420-100427",
        "setting": "2",
        "ident": "44 / 45",
        "levels": "13",
        "dma": "no",
        "source": "same",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "range": "100430-100437",
        "setting": "3",
        "ident": "46 / 47",
        "levels": "13",
        "dma": "no",
        "source": "same",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "range": "not used (\"only four of its 16 positions\")",
        "setting": "4-15",
        "source": "ND-05.017.01 p.247; RetroCore throws (2148-2149); nd100x returns NULL",
        "confidence": "proven",
        "status": "PROVEN"
      }
    ],
    "registers": [
      {
        "offset": "0",
        "access": "read",
        "name": "read receive data",
        "meaning": "pop one word from the 16-word receive FIFO; FIFO empty -> last value",
        "source": "abs: 100400; RetroCore: Read 2702-2737; nd100x: .c 490-522; manual: ND-210523G 2.2.8.1; ND-05.017.01 p.230 (MFB)",
        "confidence": "proven",
        "status": "PROVEN (name); FIFO depth 16 EMULATOR-ONLY (TPE test 3 cited)",
        "note": "Register table (thumbwheel 0, base 100400)"
      },
      {
        "offset": "1",
        "access": "write",
        "name": "(not used)",
        "meaning": "RetroCore/nd100x store the word in the input data register",
        "source": "abs: 100401; RetroCore: Write 2819-2822; nd100x: .c 574-580; manual: ND-05.017.01 p.230 \"1 - Not used\" (MFB)",
        "confidence": "unknown",
        "status": "CONFLICT (small): manual table for the same gate array says not used; both emulators give it a meaning",
        "note": "Register table (thumbwheel 0, base 100400)"
      },
      {
        "offset": "2",
        "access": "read",
        "name": "read receive status",
        "meaning": "see bit table; bits 8-13 always read as own station",
        "source": "abs: 100402; RetroCore: Read 2739-2761; nd100x: .c 524-538; SINTRAN: OCSTART presence probe PH-P2-OPPSTART.NPL:4049-4050; manual: ND-210523G; p.230",
        "confidence": "proven",
        "status": "PROVEN (name), MATCHES-SINTRAN (offset)",
        "note": "Register table (thumbwheel 0, base 100400)"
      },
      {
        "offset": "3",
        "access": "write",
        "name": "write receive control",
        "meaning": "see control bits; 20 = clear",
        "source": "abs: 100403; RetroCore: Write 2824-2831 -> ProcessControlChange; nd100x: .c 582-586; SINTRAN: T:=HDEV+DCONT; 20 PH-P2-OPPSTART.NPL:4054; manual: ND-210523G; p.230",
        "confidence": "proven",
        "status": "PROVEN (name), MATCHES-SINTRAN (offset, value 20)",
        "note": "Register table (thumbwheel 0, base 100400)"
      },
      {
        "offset": "4",
        "access": "read",
        "name": "(not used)",
        "meaning": "RetroCore/nd100x return the last word written to +5",
        "source": "abs: 100404; RetroCore: Read 2764-2767; nd100x: .c 540-544; manual: p.230 \"4 - Not used\" (MFB)",
        "confidence": "unknown",
        "status": "CONFLICT (small), as offset 1",
        "note": "Register table (thumbwheel 0, base 100400)"
      },
      {
        "offset": "5",
        "access": "write",
        "name": "write transmit data",
        "meaning": "the 16-bit software frame: bit 15 C, 14 B, 13-8 destination station, 7 E, 6 K, 5 M, 4 S, 3-0 code/number",
        "source": "abs: 100405; RetroCore: Write 2834-2838 -> ProcessCommand 2999-3053; nd100x: .c 588-680; SINTRAN: CH5CPUPRESENT PH-P2-OPPSTART.NPL:3929-3932 (master clear + continue ACCP frames); manual: ND-210523G; frame format ND-05.020.01 Appendix 2 (cited by RetroCore 902-906, not re-read here)",
        "confidence": "proven",
        "status": "PROVEN (name), MATCHES-SINTRAN",
        "note": "Register table (thumbwheel 0, base 100400)"
      },
      {
        "offset": "6",
        "access": "read",
        "name": "read transmit status",
        "meaning": "see bit table; SINTRAN waits for bit 3",
        "source": "abs: 100406; RetroCore: Read 2769-2776; nd100x: .c 546-548; SINTRAN: T:=100406; *IOXT ... WHILE A NBIT 3 PH-P2-OPPSTART.NPL:3923-3928; manual: ND-210523G (TPE \"decoded\")",
        "confidence": "proven",
        "status": "PROVEN (name), MATCHES-SINTRAN (bit 3)",
        "note": "Register table (thumbwheel 0, base 100400)"
      },
      {
        "offset": "7",
        "access": "write",
        "name": "write transmit control",
        "meaning": "same layout as +3",
        "source": "abs: 100407; RetroCore: Write 2840-2851; nd100x: .c 681-686; SINTRAN: T+4 after +3 PH-P2-OPPSTART.NPL:4055; manual: ND-210523G; p.230",
        "confidence": "proven",
        "status": "PROVEN (name), MATCHES-SINTRAN",
        "note": "Register table (thumbwheel 0, base 100400)"
      }
    ],
    "bits": [
      {
        "register": "Receive status (+2)",
        "bit": "0",
        "meaning": "interrupt enabled (copy of control bit 0)",
        "access": "read",
        "source": "RetroCore: 1194; nd100x: .h 154",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Receive status (+2)",
        "bit": "1",
        "meaning": "not used",
        "access": "read",
        "source": "RetroCore: 1199; nd100x: 155",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Receive status (+2)",
        "bit": "2",
        "meaning": "FIFO NOT full (1 = room)",
        "access": "read",
        "source": "RetroCore: 1216, 2639-2648; nd100x: 156",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY (TPE test 3 cited)"
      },
      {
        "register": "Receive status (+2)",
        "bit": "3",
        "meaning": "ready for transfer = FIFO holds data",
        "access": "read",
        "source": "RetroCore: 1223, 2662-2669; nd100x: 157 \"dataAvailable\"",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY; same function, different name"
      },
      {
        "register": "Receive status (+2)",
        "bit": "4-5",
        "meaning": "speed field (never set)",
        "access": "read",
        "source": "RetroCore: 1228-1234; nd100x: 158-159",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY (claim from a TPE carve: \"+2 == station<<8 \\"
      },
      {
        "register": "Receive status (+2)",
        "bit": "6-7",
        "meaning": "not used",
        "access": "read",
        "source": "RetroCore: 1239-1244; nd100x: 160-161",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Receive status (+2)",
        "bit": "8-13",
        "meaning": "own station number (read always shows the card's own station)",
        "access": "read",
        "source": "RetroCore: 1248-1258, 2758; nd100x: 162-164, .c 535-536",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY (TPE carve)"
      },
      {
        "register": "Receive status (+2)",
        "bit": "14-15",
        "meaning": "not used",
        "access": "read",
        "source": "nd100x: 165-166",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Transmit status (+6)",
        "bit": "0",
        "meaning": "interrupt enabled",
        "access": "read",
        "source": "RetroCore: 1128; nd100x: .h 238",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Transmit status (+6)",
        "bit": "1",
        "meaning": "not used",
        "access": "read",
        "source": "RetroCore: 1133; nd100x: 239",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Transmit status (+6)",
        "bit": "2",
        "meaning": "request on (never set)",
        "access": "read",
        "source": "RetroCore: 1138; nd100x: 240",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Transmit status (+6)",
        "bit": "3",
        "meaning": "ready for transfer",
        "access": "read",
        "source": "RetroCore: 1145; nd100x: 241",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (PH-P2-OPPSTART.NPL:3927)"
      },
      {
        "register": "Transmit status (+6)",
        "bit": "4",
        "meaning": "error (set with bit 6 when no station answers)",
        "access": "read",
        "source": "RetroCore: 1150, 3128; nd100x: 242, .c 642-645",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY, code itself marks the position \"[INFERENCE]\""
      },
      {
        "register": "Transmit status (+6)",
        "bit": "5",
        "meaning": "retry counter 0 (never set)",
        "access": "read",
        "source": "RetroCore: 1155; nd100x: 243",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Transmit status (+6)",
        "bit": "6",
        "meaning": "not present",
        "access": "read",
        "source": "RetroCore: 1160; nd100x: 244",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY, \"[INFERENCE]\""
      },
      {
        "register": "Transmit status (+6)",
        "bit": "7",
        "meaning": "busy (loopback FIFO full)",
        "access": "read",
        "source": "RetroCore: 1165; nd100x: 245",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Transmit status (+6)",
        "bit": "8",
        "meaning": "parity error (never set)",
        "access": "read",
        "source": "RetroCore: 1170; nd100x: 246",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Transmit status (+6)",
        "bit": "9-14",
        "meaning": "not used",
        "access": "read",
        "source": "RetroCore: 1172; nd100x: 247-252",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Transmit status (+6)",
        "bit": "15",
        "meaning": "master (never set)",
        "access": "read",
        "source": "RetroCore: 1178; nd100x: 253",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Control word (+3 receive, +7 transmit - one layout)",
        "bit": "0",
        "name": "interrupt enable (copied to status bit 0)",
        "access": "write",
        "source": "nd100x (.h 176-196, .c 426-473): same",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Control word (+3 receive, +7 transmit - one layout)",
        "bit": "1",
        "name": "reserved",
        "access": "write",
        "source": "nd100x (.h 176-196, .c 426-473): not used",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Control word (+3 receive, +7 transmit - one layout)",
        "bit": "2",
        "name": "\"TransmitEnable\" - named, no effect",
        "access": "write",
        "source": "nd100x (.h 176-196, .c 426-473): \"not used\"",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY; the two emulators name it differently"
      },
      {
        "register": "Control word (+3 receive, +7 transmit - one layout)",
        "bit": "3",
        "name": "\"ReceiveEnable\" - named, no effect",
        "access": "write",
        "source": "nd100x (.h 176-196, .c 426-473): \"not used\"",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY; named differently"
      },
      {
        "register": "Control word (+3 receive, +7 transmit - one layout)",
        "bit": "4",
        "name": "clear this controller (value 20)",
        "access": "write",
        "source": "nd100x (.h 176-196, .c 426-473): \"deviceClear\", same",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (PH-P2-OPPSTART.NPL:4054 \"CLEAR INTERFACE\")"
      },
      {
        "register": "Control word (+3 receive, +7 transmit - one layout)",
        "bit": "5",
        "name": "\"continue ACCP\" - calls each ND-5000 station's ContinueAccp",
        "access": "write",
        "source": "nd100x (.h 176-196, .c 426-473): same via a hook",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY; RetroCore's own comment (2968-2971) says its hardware existence is UNVERIFIED and SINTRAN sends continue-ACCP as a frame on +5"
      },
      {
        "register": "Control word (+3 receive, +7 transmit - one layout)",
        "bit": "6",
        "name": "reset this controller",
        "access": "write",
        "source": "nd100x (.h 176-196, .c 426-473): same",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Control word (+3 receive, +7 transmit - one layout)",
        "bit": "7",
        "name": "test mode -> loopback on",
        "access": "write",
        "source": "nd100x (.h 176-196, .c 426-473): same",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY"
      },
      {
        "register": "Control word (+3 receive, +7 transmit - one layout)",
        "bit": "8-15",
        "access": "write",
        "source": "nd100x (.h 176-196, .c 426-473): not used",
        "confidence": "unknown"
      }
    ],
    "facts": [
      {
        "text": "Research summary row: 3096 / 3109 octobus and MPM line driver; IOX at the default setting 100400 / 10 / 20 / 30; ident 40/41 .. 46/47; level 13; DMA no (MPM window); RetroCore NDBusOctobus; nd100x octobus",
        "source": "the detailed tables below",
        "confidence": "unknown"
      },
      {
        "text": "card number: 3096; ND part number: 324133; pcb.json title: N-100 Octobus/MPM Line Driver; ndSystem: 100; photos: 2/2; sourceUrl: http://sintran.com/hardware/nd-100/nd-324133.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card number: 3109; ND part number: 324111; pcb.json title: N-100 MPM Line Driver; ndSystem: 100; photos: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324111.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card number: 3109; ND part number: 324118; pcb.json title: N-100 Octobus & MPM Line Driver; ndSystem: 100; photos: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324118.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "RetroCore: class NDBusOctobus - Emulated.HW\\ND\\CPU\\NDBUS\\NDBusOctobus.cs:872; constructor 2081-2212; IDENT 2523-2561; Read 2684-2785; Write 2796-2857; ProcessControlChange 2866-2979; ProcessCommand 2999-3053; Reset 3381-3420. Wired: ND100Machine.cs:605-609 (3096, 3109, ND5000). The bus itself is OctobusFabric.cs:39 (not a card). Header comment (746-752) names both 3109 (324118) and 3096 (324133) and \"the ND-OBCON chip\".",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "nd100x: src/devices/octobus/device_octobus.h (registers 132-141, bit layouts 151-280) and device_octobus.c (read 475-559, write 561-698, control 426-473, ident 700-741, create 856-935); created by src/devices/devicemanager.c:453-457, device type DEVICE_TYPE_OCTOBUS (devices_types.h:152). The C file says it is a port of the RetroCore class, with RetroCore line numbers in its comments.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "\"DMA no\" is my reading of the code (no DMA path in either class); no manual sentence found either way - EMULATOR-ONLY.",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      },
      {
        "text": "Octobus station number: TH3 (most) / TH4 (least), octal; \"Octobus station number for the ND-100 is defined to be number 1\" (ND-05.017.01 p.248). Both emulators fix it at 1 (RetroCore ND100StationNumber = 1, NDBusOctobus.cs:2222, reset 3413; nd100x OCTOBUS_ND100_STATION 1, .h:105). PROVEN.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Speed: TH5 0 = 4.0 MHz, 1 = 1.0, 2 = 1.0, 3 = 0.5 (ND-05.017.01 p.248). Neither emulator models speed; receive status bits 4-5 read 0.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "IDENT one-shot (clears request AND enable): RetroCore 2523-2561, nd100x 700-741. EMULATOR-ONLY (code says measured against TPE OCTOBUS B00).",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      },
      {
        "text": "SINTRAN only drives interface 0 (\"THIS OCTOBUS DRIVER ONLY HANDLE ONE OCTOBUS INTERFACE (DEVICE 0)\", PH-P2-OPPSTART.NPL:4036).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Register table (thumbwheel 0, base 100400): ND-210523G 2.2.8.1 lists exactly six registers: READ-RECEIVE-DATA, READ-RECEIVE-STATUS, WRITE-RECEIVE-CONTROL, WRITE-TRANSMIT-DATA, READ-TRANSMIT-STATUS, WRITE-TRANSMIT-CONTROL (no offsets). ND-05.017.01 p.230 gives offsets 0-7 for the same six on the MFbus controller's octobus controller (same gate array): 0 read receive data, 1 not used, 2 read receive status, 3 write receive control, 4 not used, 5 write transmit data, 6 read transmit status, 7 write transmit control. That table is for the MFbus controller, not this card - so offsets below are PROVEN for the names, and MATCHES-SINTRAN for this card where SINTRAN uses them.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Transmit status (+6): Source given in both emulators for this layout: \"hardware decode with value 0377 octal\" (RetroCore 1118, nd100x .h 208-209) - a TPE decode, no ND manual found. The ND-05.017.01 p.247 card drawing has an LED \"MASTER - I am master\" and a switch \"REMOVE - Remove master\", which fits bit 15 but does not prove the bit position.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Control word (+3 receive, +7 transmit - one layout): Both apply the bits in the same order: reset, test, enable, clear, continue (RetroCore 2869-2978; nd100x 432-472).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Octobus stations the emulators put behind the card: RetroCore (station numbers decimal in code, octal in brackets):",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Octobus stations the emulators put behind the card: 1 (1B): the ND-100 card's own receive side, ND100StationAdapter (NDBusOctobus.cs:2198-2200, 3665). Always.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Octobus stations the emulators put behind the card: 10 (12B): OctobusSimpleStation, type SCSI, answers the octobus test protocol (OMD 0) only (NDBusOctobus.cs:2206, 666-742). Always registered.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Octobus stations the emulators put behind the card: 56-62 (70B-76B): OctobusND5000Station - an ND-5000 CPU's access module (ACCP) modelled in C#, plus mailbox servicer; default 56 + (cpu - 1) (OctobusND5000Station.cs:61-70; attached by ND100Machine.ND5000.cs:191-301 and :517-563). Opt-in.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Octobus stations the emulators put behind the card: 16 (20B) by default: AccpOctobusStation - the real dumped ACCP MC68000 firmware (ND-324716) on the fabric (AccpOctobusStation.cs:13-34; ND100Machine.ND5000.cs:421-474, default accpStationNumber = 0x10). Opt-in.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Octobus stations the emulators put behind the card: 11 (13B): OctobusScsiDiocStation - DOMINO SCSI DIOC skeleton, NUCLEUS message endpoint (OctobusScsiDiocStation.cs:16-51, 72; ND100Machine.ScsiDioc.cs:81-109). Opt-in.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Octobus stations the emulators put behind the card: nd100x (src/machine/mfbus_bridge.c, built only with ND100X_WITH_ND500):",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Octobus stations the emulators put behind the card: 1 (1B): the ND-100 (mfbus_bridge.c:4479-4494).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Octobus stations the emulators put behind the card: 56-59 (70B-73B): up to four ND-5000 CPUs from nd500x (machine_config.h:202-209; registration mfbus_bridge.c:4022-4050; the station code accepts 70B-76B).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Octobus stations the emulators put behind the card: No SCSI station 12B, no real-ACCP card, no DIOC.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Octobus stations the emulators put behind the card: Differences RetroCore vs nd100x for this card: same register map, same ident pairs, same order of control bits; nd100x calls control bits 2/3 \"not used\" where RetroCore names them; nd100x with no bus attached echoes every frame back (.c 623-630, its own comment says \"NO C# COUNTERPART\"); RetroCore always has station 10 present, nd100x does not.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Octobus stations the emulators put behind the card: Documents: ND-05.017.01 ch. 9 pages 247-248 (switches, IOX, idents), page 257 (Double Bus Controller), ch. 8 page 230 (MFB octobus register functions); ND-05.020.01 page 39 and Table 37 page 325; ND-210523G OCTOBUS-B test program section; ND-NDSH02-03-EN page 160; frame format ND-05.020.01 Appendix 2 (per emulator comments; I did not re-read it). The MPM-5 manual ND-10.004.01 describes a different line driver (PCB 5154, between MPM banks, md line 1140) - not this card.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      }
    ],
    "conflicts": [
      {
        "what": "difference: Older ident claims refuted inside RetroCore's own comments: \"60/61\" in the Regis",
        "sides": [
          {
            "text": "Older ident claims refuted inside RetroCore's own comments: \"60/61\" in the Register enum doc (NDBusOctobus.cs:951-952, 982, 1018) and \"37B/40B\" (894). The code uses 40/41. CONFLICT inside RetroCore comments only; the code matches the manual.",
            "source": "research notes",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "register 1 (not used)",
        "sides": [
          {
            "text": "CONFLICT (small): manual table for the same gate array says not used; both emulators give it a meaning; abs: 100401; RetroCore: Write 2819-2822; nd100x: .c 574-580; manual: ND-05.017.01 p.230 \"1 - Not used\" (MFB)",
            "source": "abs: 100401; RetroCore: Write 2819-2822; nd100x: .c 574-580; manual: ND-05.017.01 p.230 \"1 - Not used\" (MFB)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "register 4 (not used)",
        "sides": [
          {
            "text": "CONFLICT (small), as offset 1; abs: 100404; RetroCore: Read 2764-2767; nd100x: .c 540-544; manual: p.230 \"4 - Not used\" (MFB)",
            "source": "abs: 100404; RetroCore: Read 2764-2767; nd100x: .c 540-544; manual: p.230 \"4 - Not used\" (MFB)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Octobus stations the emulators put behind the card: RetroCore also creates the 5MPM shared window (0x420000, 8 MB) in the card const",
        "sides": [
          {
            "text": "RetroCore also creates the 5MPM shared window (0x420000, 8 MB) in the card constructor (NDBusOctobus.cs:2169-2177) with the comment \"the MPM-5 is HARDWARE on the octobus/MPM card\". ND-05.020.01 Table 37 calls the card a line driver to the MFbus; the memory is on the MFbus RAM cards. CONFLICT (comment only; the window itself is a memory mapping, not an IOX register).",
            "source": "Octobus stations the emulators put behind the card",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "io-devices.json: Octobus receive status (+2) bits 1-2",
        "sides": [
          {
            "text": "bit 1 not used, bit 2 FIFO not full",
            "source": "our receive status bits (RetroCore, nd100x)",
            "confidence": "emulator-only"
          },
          {
            "text": "bit 1 FifoNotFull, bit 2 RequestOn",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      },
      {
        "what": "io-devices.json: Octobus receive status (+2) bits 4-8",
        "sides": [
          {
            "text": "bits 4-5 speed field, 6-7 not used, 8-13 own station number",
            "source": "our receive status bits (RetroCore, nd100x)",
            "confidence": "emulator-only"
          },
          {
            "text": "bit 4 Error, 5 RetryCounter0, 6 NotPresent, 7 Busy, 8 ParityError",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      },
      {
        "what": "io-devices.json: Octobus +1 write",
        "sides": [
          {
            "text": "not used (manual: \"1 - not used\")",
            "source": "our register table, ND-05.017.01 p.230",
            "confidence": "unknown"
          },
          {
            "text": "+1 Input Write Data: write data to input controller",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      },
      {
        "what": "io-devices.json: Octobus +4 read",
        "sides": [
          {
            "text": "not used (manual: \"4 - Not used\")",
            "source": "our register table, ND-05.017.01 p.230",
            "confidence": "unknown"
          },
          {
            "text": "+4 Output Read Data: read data from output controller",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      },
      {
        "what": "io-devices.json: Octobus +5 write",
        "sides": [
          {
            "text": "write transmit data: the 16-bit frame (bit 15 C, 14 B, 13-8 destination station, ...)",
            "source": "our register table (ND-210523G 2.2.8, SINTRAN)",
            "confidence": "proven"
          },
          {
            "text": "+5 Output Write Command: CMMACLE (master clear) or CMACONT (continue ACCP)",
            "source": "nd100-definitions specs/io-devices.json (no source given)",
            "confidence": "unsourced"
          }
        ]
      },
      {
        "what": "io-devices.json: Octobus control bit 4",
        "sides": [
          {
            "text": "clear this controller (value 20)",
            "source": "our control word bits (SINTRAN writes 20 = clear)",
            "confidence": "inferred"
          },
          {
            "text": "bit 4 MasterClear (CMMACLE): reset SAMSON",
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
