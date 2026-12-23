{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-12-23T19:53:37Z"
  },
  "sheet": {
    "id": "3041",
    "title": "N-100 ST 506 DISK CONTROL",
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
    "number": "3041",
    "partNumber": "322671",
    "title": "N-100 ST 506 Disk Control",
    "ndSystem": "ND-100",
    "group": "1E",
    "description": "Disc controller for connecting one or two ST-506 (AT) discs. ND was using Micropolis 1304 formated as 23MB or 45MB and Micropolis 1325 formated as 28MB, 45MB or 74MB. Using 4 piece of FIFO buffer chips, 16 x 4 bits x 4 piece (total 32 bytes).",
    "printVersion": "K",
    "ecoVersion": "L",
    "printVersions": [
      {
        "print": "B",
        "eco": "L"
      },
      {
        "print": "E",
        "eco": "L"
      },
      {
        "print": "J",
        "eco": "L"
      },
      {
        "print": "K",
        "eco": "L"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 367,
        "heightMm": 280
      },
      "layers": 4
    },
    "releaseDate": "12. Jan. 1987",
    "leds": [
      {
        "id": "LD7",
        "color": "yellow",
        "text": "LD7 - ?? (yellow)"
      },
      {
        "id": "WCO on",
        "color": "yellow",
        "text": "WCO on (yellow): See switch in position J15"
      },
      {
        "id": "LD1",
        "color": "yellow",
        "text": "LD1 - Read (yellow)"
      },
      {
        "id": "LD2",
        "color": "yellow",
        "text": "LD2 - Write (yellow)"
      },
      {
        "id": "LD3",
        "color": "yellow",
        "text": "LD3 - Parity (yellow)"
      },
      {
        "id": "LD4",
        "color": "yellow",
        "text": "LD4 - Compare (yellow)"
      },
      {
        "id": "LD5",
        "color": "yellow",
        "text": "LD5 - Active (yellow)"
      },
      {
        "id": "LD6",
        "color": "red",
        "text": "LD6 - Error (red)"
      }
    ],
    "switches": [
      {
        "id": "SW1 (J15)",
        "text": "SW1 (J15) - Switch the WCO (Write preCOmpensation) on/off"
      },
      {
        "id": "TH1 (J9)",
        "text": "TH1 (J9) - Device number (missing entries are illegal): No.Device nameDevice no.Ident.Log. dev. no."
      }
    ],
    "connectors": [
      {
        "id": "A",
        "text": "(A) Control lines"
      },
      {
        "id": "B",
        "text": "(B) Data lines"
      },
      {
        "id": "C",
        "text": "(C) Standard ND-100 system bus"
      }
    ],
    "chipset": [
      {
        "name": "300012 PROM"
      },
      {
        "name": "Microprogram 01200B"
      },
      {
        "name": "9403",
        "description": "FIFO x 4 pieces",
        "url": "http://sintran.com/library/libother/extern/9403.pdf"
      },
      {
        "name": "AD558",
        "description": "DAC",
        "url": "http://sintran.com/library/libother/extern/AD558.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "3041-n-100-st-506-disk-control-files/sources/page1-nd-11.015.01-p36.png",
      "title": "Page 1 - serial data (ND-11.015.01 page 28)"
    },
    {
      "file": "3041-n-100-st-506-disk-control-files/sources/page2-nd-11.015.01-p37.png",
      "title": "Page 2 - control cable (ND-11.015.01 page 29)"
    },
    {
      "file": "3041-n-100-st-506-disk-control-files/sources/page3-nd-11.015.01-p38.png",
      "title": "Page 3 - control (ND-11.015.01 page 30)"
    },
    {
      "file": "3041-n-100-st-506-disk-control-files/sources/page4-nd-11.015.01-p39.png",
      "title": "Page 4 - data transceivers, disk address, control and status registers (ND-11.015.01 page 31)"
    },
    {
      "file": "3041-n-100-st-506-disk-control-files/sources/page5-nd-11.015.01-p40.png",
      "title": "Page 5 - memory address register, FIFO (ND-11.015.01 page 32)"
    },
    {
      "file": "3041-n-100-st-506-disk-control-files/sources/page6-nd-11.015.01-p41.png",
      "title": "Page 6 - control, DMA and ident (ND-11.015.01 page 33)"
    }
  ],
  "card": {
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322671-B1.jpg",
        "side": "component",
        "version": "B",
        "caption": "Component side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322671-B2.jpg",
        "side": "solder",
        "version": "B",
        "caption": "Solder side, PCB version B"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322671-E1.jpg",
        "side": "component",
        "version": "E",
        "caption": "Component side, PCB version E"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322671-E2.jpg",
        "side": "solder",
        "version": "E",
        "caption": "Solder side, PCB version E"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322671-J1.jpg",
        "side": "component",
        "version": "J",
        "caption": "Component side, PCB version J",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322671-J2.jpg",
        "side": "solder",
        "version": "J",
        "caption": "Solder side, PCB version J",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322671-K1.jpg",
        "side": "component",
        "version": "K",
        "caption": "Component side, PCB version K",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322671-K2.jpg",
        "side": "solder",
        "version": "K",
        "caption": "Solder side, PCB version K",
        "note": "the catalogue lists it; the picture is not in the local copy of the catalogue"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-100/nd-322671.html",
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
    "summary": "Card 3041 - N-100 ST 506 Disk Control (5 1/4 inch Winchester / ST-506 disk controller)",
    "role": "device",
    "addresses": [
      {
        "range": "500-507",
        "setting": "0",
        "ident": "1",
        "levels": "11 (decimal)",
        "dma": "yes, 24-bit address",
        "source": "MAN sec 3.1 (page 15) and sec 4.1 table (page 21); ND-06.015.02 D.26.1; ND-NDSH02-03 device table (ServiceManuals, line 5997: \"ST506 5\" DISC CONTR. 1, 500-507, ident 1, level 11, log. dev 1224\"); ND-830005.3 line 2415/2476; RC:235-243; NX:1425-1429, 1443; SIN datafield MDWIN WIGDI,1,500 HDEV=500 (s3vs-4.symb:3235, 3248), ident table ITB11/WIGDI (s3vs-4.symb:76789), MTDITABLE STMT4,WIGDI,1224,1 (PH-P2-START-BASE.NPL:270)",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "510-517",
        "setting": "1",
        "ident": "5",
        "levels": "11",
        "dma": "yes",
        "source": "MAN sec 3.1 (\"For disk system 2, add 10 (octal)\", ident 5); MAN 4.1; ND-06.015.02 D.26.1; ND-NDSH02-03 line 5998 (log. dev 1231); RC:244-251; NX:1430-1434; SIN MTDITABLE STMT3,WIGD2,1231,5 (PH-P2-START-BASE.NPL:270)",
        "confidence": "proven",
        "status": "PROVEN (the s3vs-4 build has no WIGD2 datafield generated, so its HDEV is not in that listing)",
        "note": "Addressing"
      },
      {
        "range": "520-527 / 530-537 / 540-547 / 550-557 / 600-607 / 1600-1607 / 1540-1547 / 1550-1557",
        "setting": "2-9",
        "ident": "3 / 7 / 2 / 6 / 4 / 14 / 17 / 20",
        "source": "MAN sec 4.1 table, ND-06.015.02 D.26.1: \"reserved for\" mag tape 1/2, drum 1/2, Versatec 1/2, SMD 1/2 (a device-number PROM 1200B maps the wheel)",
        "confidence": "proven",
        "status": "PROVEN that the wheel has these positions; neither emulator accepts them (RC:253-254 throws, NX:1435-1440 returns NULL)",
        "note": "Addressing"
      },
      {
        "range": "not reserved",
        "setting": "10-15",
        "source": "MAN 4.1",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      }
    ],
    "registers": [
      {
        "offset": "0",
        "iox": "500",
        "access": "read",
        "name": "Read memory address (RMAR)",
        "meaning": "1st read = low 16 bits, 2nd read = upper 8 bits (selection flip-flop)",
        "source": "RC: RC:576-580, 2169-2180; NX: NX:256-268; SIN (22-WINCHESTER-RES.NPL): RMAR=0 (123); RMAR1/RMAR2 read low then upper, upper masked 377, compared with start + word count (230-238, error MEMER \"CORE ADDRESS REGISTER NOT AS EXPECTED\"); MAN: sec 3.1, 3.2, test 5.2",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Registers (default thumbwheel 0, base 500)"
      },
      {
        "offset": "1",
        "iox": "501",
        "access": "write",
        "name": "Load memory address (LMAR)",
        "meaning": "1st write = upper 8 bits (A bits 0-7 -> address 16-23), 2nd write = low 16 bits",
        "source": "RC: RC:668-670, 1961-1973; NX: NX:321-334; SIN (22-WINCHESTER-RES.NPL): LMAR=1 (124); LMAR1 upper (bank, MORER if >= 400), LMAR2 lower (447-452); LMAR3/LMAR4 same order (352-354); MAN: sec 3.2, test 5.2, 5.4",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Registers (default thumbwheel 0, base 500)"
      },
      {
        "offset": "2",
        "iox": "502",
        "access": "read",
        "name": "MAN: \"Not used\". SIN names it RSEEK=2 % READ SEEK CONDITION (s3vs-4: RSEE=2) but never issues it. RC: \"ReadSectorCounter\". NX: \"read sector counter\" in the .h, returns 0 in the .c",
        "meaning": "Both emulators return 0 (RC returns field sectorCounter, which is only ever set to 0: RC:1847, 1893, 1934)",
        "source": "RC: RC:582-584; NX: NX:270-276 (comment: \"Not used\"); SIN (22-WINCHESTER-RES.NPL): 125 (defined, no IOX uses it); MAN: sec 3.1",
        "confidence": "emulator-only",
        "status": "CONFLICT in the name only (manual \"not used\", SINTRAN \"read seek condition\", RC \"sector counter\"); value 0 is EMULATOR-ONLY",
        "note": "Registers (default thumbwheel 0, base 500)"
      },
      {
        "offset": "3",
        "iox": "503",
        "access": "write",
        "name": "Load block (disk) address (LDAD / LBLOCK)",
        "meaning": "bits 15-5 cylinder, bits 4-0 sector",
        "source": "RC: RC:672-678, 1980-1990; NX: NX:336-341; SIN (22-WINCHESTER-RES.NPL): LDAD=3 (126); DAD1 LCYLI SHZ 5 \\/ sector (441-442); DAD3 reload after mismatch (349); MAN: sec 3.3, test 5.1",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Registers (default thumbwheel 0, base 500)"
      },
      {
        "offset": "4",
        "iox": "504",
        "access": "read",
        "name": "Read status (RSTAT)",
        "meaning": "status word, bit table below; also resets the address flip-flop",
        "source": "RC: RC:586-632, 2111-2167; NX: NX:278-280, 172-241; SIN (22-WINCHESTER-RES.NPL): RSTAT=4 (127); STAT1/STAT2/STAT3 (221, 244, 467); MAN: sec 3.5, 3.2",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Registers (default thumbwheel 0, base 500)"
      },
      {
        "offset": "5",
        "iox": "505",
        "access": "write",
        "name": "Load control word (LCONT)",
        "meaning": "bit table below",
        "source": "RC: RC:680-769, 2015-2102; NX: NX:351-444; SIN (22-WINCHESTER-RES.NPL): LCONT=5 (128); CONT1-CONT6 (242-243, 323, 405-406, 465); MAN: sec 3.4",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Registers (default thumbwheel 0, base 500)"
      },
      {
        "offset": "6",
        "iox": "506",
        "access": "read",
        "name": "Read block (disk) address (RDAD / RBLOCK)",
        "meaning": "returns the block address register",
        "source": "RC: RC:634-641; NX: NX:282-288 (the .h line 68 still says \"test mode only\"; the .c no longer gates it); SIN (22-WINCHESTER-RES.NPL): RDAD=6 (129); DAD2 after an address mismatch: A-1=:ADMIA % SAVE FAILING BLOCK ADDRESS, A/\\177740 % BACK TO FIRST SECTOR (344-346); MAN: sec 3.1 (no qualifier), test 5.1",
        "confidence": "proven",
        "status": "PROVEN (register); that the card moves the sector field one past each sector done is EMULATOR-ONLY, inferred from SIN line 345 (RC:1993-2008, NX:776-780)",
        "note": "Registers (default thumbwheel 0, base 500)"
      },
      {
        "offset": "7",
        "iox": "507",
        "access": "write",
        "name": "Load word count / step count (LWORD)",
        "meaning": "ONE write. Transfer: number of words. M4 seek: number of cylinders to step. M5 format: 2 words per sector",
        "source": "RC: RC:771-773; NX: NX:343-349; SIN (22-WINCHESTER-RES.NPL): LWORD=7 (130); WORD1 step count (418), WORD2 word count = sectors x words/sector (453-454), WORD3 seek to alternate track (387), WORD4 = 1 to read one sector of a bad track (355-356); MAN: sec 3.1, 3.4, 3.4.5, 3.4.6, test 5.4",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Registers (default thumbwheel 0, base 500)"
      }
    ],
    "bits": [
      {
        "register": "Control word, IOX 505 (write)",
        "bit": "0",
        "name": "Enable interrupt on device not active",
        "meaning": "copied to status bit 0",
        "access": "write",
        "source": "sources: MAN 3.4; RC:2060-2063; NX:354-355; SIN WDACT adds 5 = bits 0+2 (22-WINCHESTER-RES.NPL:464)",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "Control word, IOX 505 (write)",
        "bit": "1",
        "name": "Enable interrupt on errors",
        "meaning": "copied to status bit 1; neither emulator uses it to raise an interrupt (the interrupt comes at every completion from bit 0)",
        "access": "write",
        "source": "sources: MAN 3.4; RC:2065-2068; NX:356-357",
        "confidence": "proven",
        "status": "PROVEN (bit); what it does to BINT11 is not described in MAN"
      },
      {
        "register": "Control word, IOX 505 (write)",
        "bit": "2",
        "name": "Activate device operation",
        "meaning": "starts the operation (except M6)",
        "access": "write",
        "source": "sources: MAN 3.4 table; RC:740-756; NX:402-423; SIN \"+5 % ... ACTIVATE & INT. ENABLE\" (464) and status check IF A NBIT ACTIV GO CNACT (468)",
        "confidence": "proven",
        "status": "PROVEN. Note MAN text under the table says \"bit 3 (activate device)\" - the table (bit 2), the test words (100254, 4) and SINTRAN all say bit 2; the \"bit 3\" text is a manual slip (CONFLICT inside MAN)"
      },
      {
        "register": "Control word, IOX 505 (write)",
        "bit": "3",
        "name": "Test mode",
        "meaning": "data path runs from an on-card test pattern generator, no drive needed; MAN test word 100254",
        "access": "write",
        "source": "sources: MAN 3.4, 5.4; RC:2070, 1018-1023, 1126-1168; NX:359, 797-839",
        "confidence": "proven",
        "status": "PROVEN. Pattern 052525/125252 and \"ends with CRC error\" in both emulators come from the MAN 5.4 expected memory and status (41030). Test mode deselects the drive (RC:835, NX:221) - EMULATOR-ONLY, from the drawings sec 7.9 (not readable in the OCR, not verified by me)"
      },
      {
        "register": "Control word, IOX 505 (write)",
        "bit": "4",
        "name": "Device clear",
        "meaning": "\"clears the drive & controller\"; MAN: two device clears may be needed before status is right",
        "access": "write",
        "source": "sources: MAN 3.4; RC:690-695, 2096-2099, 1916-1952; NX:385-388, 150-170; SIN CONT1+CONT2 and CONT5+CONT6 are two clears in a row (242-243, 405-406), CONT4 = 20 alone (322-323)",
        "confidence": "proven",
        "status": "PROVEN. What is cleared: both emulators clear active, errors, memory address, word count, flip-flops, but NOT the unit and NOT the block address (RC:1926-1942, NX:162-167) - EMULATOR-ONLY, inferred from SIN IERR reading RDAD after CONT4"
      },
      {
        "register": "Control word, IOX 505 (write)",
        "bit": "5-8",
        "name": "Head number",
        "meaning": "during M6 (3038 only): extra control bits 5 data strobe early (Finch), 6 data strobe late (Finch), 7 reduce write current (Shugart)",
        "access": "write",
        "source": "sources: MAN 3.3, 3.4, 3.4.7; RC:2072; NX:360; SIN WDACT SHEAD SHZ 5 (461)",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN. Neither emulator models the M6 bits"
      },
      {
        "register": "Control word, IOX 505 (write)",
        "bit": "9",
        "name": "Unit number (0 or 1)",
        "meaning": "selects drive 0 or 1",
        "access": "write",
        "source": "sources: MAN 3.3, 3.4; RC:2074; NX:361; SIN puts T-reg bits 6-7 into control bits 9-10 (9TREG/\\300 SHZ 3, 241; SHZ 3/\\3000, 464)",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "Control word, IOX 505 (write)",
        "bit": "10",
        "name": "MAN: \"Not used\"",
        "meaning": "SIN s3vs-4 version: STRLATE=12 \"BIT IN CONTR. WORD TO SET READ STROBE\" - late read strobe, set on retries (s3vs-4.symb:27396, ELTE 27777-27788, passed through by TRG/\\142000 at WDACT). The older 85.09.04 copy also passes T bit 10 (\"LATE DATA STROBE\") into control bit 10 (22-WINCHESTER-RES.NPL:39, 462). SIN also lets unit bit 7 land here. Both emulators ignore bit 10",
        "access": "write",
        "source": "sources: MAN 3.4; SIN as given",
        "confidence": "unknown",
        "status": "CONFLICT (manual \"not used\" vs SINTRAN \"late read strobe\")"
      },
      {
        "register": "Control word, IOX 505 (write)",
        "bit": "11-13",
        "name": "Device operation code",
        "meaning": "000 M0 read, 001 M1 write, 010 M2 read parity, 011 M3 compare, 100 M4 seek, 101 M5 write format, 110 M6 load extra control bits (3038 only, not activated), 111 M7 return to zero seek",
        "access": "write",
        "source": "sources: MAN 3.4 table; RC:2076 (enum RC:1694-1768); NX:362 (.h 103-112); SIN 3/\\9TREG SHZ 13 M0-M3 (456), T:=20000 M4 (426), T:=60000 M4 + bit 14 (392), T:=34000 M7 (368)",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "Control word, IOX 505 (write)",
        "bit": "14",
        "name": "Direction (M4 only): 0 = towards cylinder 0",
        "meaning": "MAN 3.4.5",
        "access": "write",
        "source": "sources: MAN 3.4, 3.4.5; RC:2085-2088; NX:365; SIN DSEEK sets bit 14 = 1 when the new cylinder is higher (BLDC 170 DA / BSTA 160 DT, 416, 426); DBAD seek 60000 = M4 + bit 14 (392)",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN. Also: SIN s3vs-4 STREARLY=16 uses bit 14 as \"early read strobe\" on read retries (s3vs-4.symb:27396, 27777-27788) - CONFLICT with MAN (bit 14 is only the direction, used during M4). Both emulators read bit 14 only for M4"
      },
      {
        "register": "Control word, IOX 505 (write)",
        "bit": "15",
        "name": "Bad track",
        "meaning": "accept an address field that carries the bad-track flag (read a re-allocated track to find its new address)",
        "access": "write",
        "source": "sources: MAN 2.3, 3.4; RC:2090, 1478-1519; NX:366, 707-760; SIN T:=100000 % SET BAD TRACK BIT (357), A:=100000=:BADTR=:BADIP (343), passed by /\\142000 and \\/BADIP (462-463)",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "0",
        "name": "Controller not active interrupt enabled",
        "access": "read",
        "source": "RC: from control bit 0 (RC:1795, 2060); NX: NX:128, 354",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "1",
        "name": "Error interrupt enabled",
        "access": "read",
        "source": "RC: from control bit 1 (RC:1796); NX: NX:129",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "2",
        "name": "Controller active",
        "access": "read",
        "source": "RC: set at activation, cleared at end or device clear (RC:1797, 744, 1544, 1923); NX: NX:130, 407, 476, 154; SIN use: ACTIV=2: busy exit if set (223), CNACT error if not set after activate (468)",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "3",
        "name": "Controller finished with a device operation",
        "access": "read",
        "source": "RC: RC:1798; NX: NX:131; SIN use: - (MAN 5.4 test loop waits on bit 3: BSKP ONE 30 DA)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "4",
        "name": "Inclusive or of errors (bits 5-13)",
        "access": "read",
        "source": "RC: computed on read from bits 5-11 only (RC:2138-2144); NX: same, bits 5-11 (NX:177-182); SIN use: ICERR=4: go to error routine IERR (227)",
        "confidence": "unknown",
        "status": "CONFLICT: MAN says bits 5-13; both emulators use 5-11 because on a 3041 bit 13 is always 1 (comments RC:2138-2140, NX:177-179). SINTRAN only tests bit 4"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "5",
        "name": "3038: 0 (not used); 3041: trying to read or write while performing RTZ",
        "access": "read",
        "source": "RC: defined, never set (RC:1800-1804); NX: defined, never set (NX:133)",
        "confidence": "proven",
        "status": "PROVEN (meaning); not modelled"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "6",
        "name": "Timeout",
        "access": "read",
        "source": "RC: defined, never set (RC:1805); NX: never set (NX:134)",
        "confidence": "proven",
        "status": "PROVEN (meaning); not modelled"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "7",
        "name": "Disk fault or missing clocks",
        "access": "read",
        "source": "RC: set for no such unit, no pack, write protect, image read/write failure (RC:1011, 1032, 1206, 1298, 1316); NX: same cases (NX:790, 848, 951, 1083, 1095)",
        "confidence": "proven",
        "status": "PROVEN (meaning); the cases are EMULATOR-ONLY"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "8",
        "name": "Address mismatch",
        "access": "read",
        "source": "RC: CHS outside the drive, address field not found on the arm's cylinder, flagged bad track without control bit 15 (RC:1189-1197, 1236-1245); NX: same (NX:927-945, 1006-1022); SIN use: ADDMI=10 (= bit 8): if not set go RETZ, if set start the bad-track search (341-346)",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN. MAN 10.3 (Satellite 5 note) says illegal cylinders give \"status error bit 0 (address mismatch)\" - OCR or manual slip for bit 8"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "9",
        "name": "CRC error",
        "access": "read",
        "source": "RC: set at end of every test-mode transfer (RC:1163); never on a real-drive read; NX: NX:832",
        "confidence": "proven",
        "status": "PROVEN (meaning); MAN 5.4 expects 41030 (bit 9 set) after the test loop"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "10",
        "name": "Compare error",
        "access": "read",
        "source": "RC: M3 mismatch (RC:1151-1154, 1377-1381); NX: NX:821-824, 1125-1128",
        "confidence": "proven",
        "status": "PROVEN (MAN 3.4.4; 5.4 gives 43030)"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "11",
        "name": "FIFO over/under-run or DMA channel error",
        "access": "read",
        "source": "RC: failed memory cycle (RC:1146, 1276, 1373, 1438); NX: NX:814, 978, 1055, 1070, 1122",
        "confidence": "proven",
        "status": "PROVEN (meaning; MAN 4.2 FIFO rule). FIFO timing not modelled (RC:1403-1404)"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "12",
        "name": "0 (Not used)",
        "access": "read",
        "source": "RC: 3041: the selected drive's TR00 (track 0) line, 1 when unit attached, not test mode, arm on cylinder 0 (RC:813-841, 2146-2150); NX: same (NX:199-232)",
        "confidence": "unknown",
        "status": "CONFLICT: MAN sec 3.5 says 0, both emulators say TR00 and cite the logic drawings sec 7.11/7.9 (74LS244 at 11F pin 13 -> DB12) and the real-card trace 070010 (RC:2209, 2264). The drawing pages are not readable in the OCR, so I could not verify the drawing claim"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "13",
        "name": "3038: read or write gate active; 3041: always 1 (tells 3038 from 3041)",
        "access": "read",
        "source": "RC: 1 when type is 3041 (RC:2152-2153); 3038 path gives 0 (gate not modelled); NX: NX:197",
        "confidence": "proven",
        "status": "PROVEN for 3041. MAN 5.4 expected status 41030 has bit 13 = 0, which does not fit a 3041 (both emulators note this: RC:1161-1162, NX:831)"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "14",
        "name": "On cylinder",
        "access": "read",
        "source": "RC: from the selected unit: 0 while a seek runs or no pack (RC:805-811, 2156-2159); NX: NX:186-193; SIN use: ONCYL=16 (= bit 14): if not set go RETZ, recalibrate (224)",
        "confidence": "proven",
        "status": "PROVEN, MATCHES-SINTRAN"
      },
      {
        "register": "Status word, IOX 504 (read)",
        "bit": "15",
        "name": "0, tells it from the 10 Mb controller",
        "access": "read",
        "source": "RC: always 0 (RC:2161); NX: NX:234-235",
        "confidence": "proven",
        "status": "PROVEN"
      }
    ],
    "facts": [
      {
        "text": "Research summary row: 3041 ST-506 Winchester; IOX at the default setting 500 / 510; ident 1 / 5; level 11; DMA yes; RetroCore NDBusDiscControllerWinchester; nd100x winchester",
        "source": "the detailed tables below",
        "confidence": "unknown"
      },
      {
        "text": "MAN = ND-11.015.01 \"5 1/4 INCH (ST506) & 8 INCH WINCHESTER DISK CONTROLLER\", Aug 1983 (Reference-Manuals\\Devices\\ND-11.015.01 Winchester Disk Controller.md). One manual covers BOTH card 3041 (5 1/4 inch ST-506) and card 3038 (8 inch).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "RC = RetroCore Emulated.HW\\ND\\CPU\\NDBUS\\NDBusDiscControllerWinchester.cs",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "NX = nd100x (WSL, newest) src/devices/winchester/device_winchester.c (.h = device_winchester.h)",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "SIN = SINTRAN driver WINCHESTER:NPL (HUT-2475 A.6). Read in full: NDInsight\\SINTRAN\\NPL-SOURCE-2\\NPL\\22-WINCHESTER-RES.NPL (version \"last changed 85.09.04\"). The s3vs-4.symb copy (lines 27330-27830, a later version \"86.01.29\") was also checked where it differs; the same driver is also at s3vs-4.symb 29372 and 73752.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Identity: card number: 3041; ND part number(s): 322671 (PCB versions B, E, J, K listed); pcb.json title: N-100 ST 506 Disk Control; ndSystem: 100; photos present/total: 4/8 (versions B and E present; J and K marked missing); sourceUrl: http://norsk-data.com/hardware/nd-100/nd-322671.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Identity: Card 3041 = ST-506 5 1/4 inch controller: PROVEN, MAN page 9 sec 1 (\"The ST506 (5 1/4 inch Disk Controller, card 3041 ...\"); ND-06.015.02 ND-100 Functional Description sec D.26 (page 362) \"5 1/4'' Disk Controller (3041)\"; ND-40.004.7 Documentation Catalogue line 1946.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Identity: Other manual: ND-11.016 \"Winchester Disk Control, 8-In.\" (ND-40.004.7 line 5308) - not in NDInsight (RC line 21 also says \"no scan available\").",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: RC class NDBusDiscControllerWinchester (RC:147), constructor RC:231 (thumbwheel, maxunits = 2, type default Controller_3041). Register enum RC:150-215, Read RC:569-651, Write RC:659-778, operations RC:1005-1548, Regs class RC:1681-2181. A real-card trace (3041 + Micropolis 1325, DISC-TEMA) is kept as a comment at RC:2185-2280.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: Wired into the ND-100 machine: YES. ND100Machine.cs:572-577 - device strings \"HD\", \"WD\", \"506\" create it (bus type \"HD\"); registered as controller winchester{n} (ND100Machine.cs:312-318). Not in the default device list (ND100Memory.cs has no disk device). The 3038 variant (Controller_3038) exists in code but nothing in the machine creates it.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: Hidden dependency: the addresses are written as strings \"500\"/\"510\" (RC:236, RC:245) and parsed by Numeric.ParseIntValue, whose default base is HEX (Emulated.Lib\\Numeric.cs:44). They come out octal only because ND100Machine.cs:186 (and every test) sets octal first. EMULATOR-ONLY observation.",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      },
      {
        "text": "Emulator code: NX: device_winchester.c, create wd_create_winchester_device NX:1374-1451, read wd_read NX:243-301, write wd_write NX:303-449, status wd_read_status NX:172-241, operations wd_execute_go NX:782-1172, ident NX:1180-1208, master clear NX:1210-1251. Always built as a 3041 (NX:1396).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: Wired: opt-in only. devmgr_add_device(DEVICE_TYPE_DISC_WINCHESTER, ...) from frontend/nd100x/nd100x.c:601 (when Winchester is enabled, thumbwheel 0), machine/machine_config_apply.c:129 (config, any wheel), frontend/nd100wasm/nd100wasm.c:1412. Factory case devices/devicemanager.c:503. devicemanager.c:606-630 refuses a second card on an overlapping IOX block (Winchester 500-507 vs the CDC disc).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: Thumbwheel: one switch, positions 0-15 decimal (MAN 4.1, D.26.1). Lower three IOX address bits pick one of eight registers (MAN 4.1). PROVEN.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Addressing: Interrupt: BINT11 is active while status bit 3 = 1 AND status bit 0 = 1 (MAN 4.1). IDENT PL11 then gives the ident code (MAN 4.1, 5.3). PROVEN. Both emulators raise the line on a control word without activate when bit 0 is set (RC:767-768, NX:439-443) and at the end of every activated operation (RC:1535-1548, NX:460-487). IDENT clears status bit 0 in both (RC:294-299, NX:1198-1201) - EMULATOR-ONLY (MAN does not say IDENT clears the enable). NX answers IDENT only when its interrupt bit is set (NX:1193); RC's base IDENT (NDBusDeviceBase.cs:286-297) always returns the code - whether the bus only asks a device with a pending interrupt was not checked.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Addressing: The same IOX block 500-507 / ident 1 / log. dev 1224 is also listed for \"STC MAG TAPE CONTR. 4\" in ND-NDSH02-03 line 6002, and NX notes a clash with the CDC disc (device_winchester.h:58-59). One card per block. PROVEN (table), NX note EMULATOR-ONLY.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Addressing: SINTRAN computes every IOX from HDEV at run time: the driver's IOX instructions are assembled as IOX 500 (SYMBOL IOXIN=164500 % IOX 500 DISC SYSTEM 1, 22-WINCHESTER-RES.NPL:131) and patched on first call with HDEV+164004 (read status) plus the register offsets (22-WINCHESTER-RES.NPL:208-217). MATCHES-SINTRAN.",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Addressing: ND-110 front panel load: \"20500 Bootstrap load from Winchester disk (500) and run\" (ND-06.026-1 ND-110 Functional Description, page 194, ALD 13). PROVEN. NX has a boot routine wd_boot NX:1265 (reads 1K words, comment cites ND-06.014.2A 4.2.5.2).",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Registers (default thumbwheel 0, base 500): Address selection flip-flop (one for load, one for read in both emulators) is reset by master clear, programmed device clear (control bit 4), read status, and activation (control bit 2): MAN sec 3.2. RC:1899-1909 (called at 742, 1545, 1896, 1948, 2164-2165); NX:97-101 (called at 156, 238, 405, 478, 1248). PROVEN.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Registers (default thumbwheel 0, base 500): A word count that is not a whole number of sectors: both emulators move whole sectors (round up) (RC:1227-1230, NX:1027-1031). SIN loads word count 1 to read one sector (22-WINCHESTER-RES.NPL:355-356, comment \"LOAD WORD COUNT = 1 SECTOR\"). MATCHES-SINTRAN; MAN does not say.",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Registers (default thumbwheel 0, base 500): After a transfer both emulators leave memory address = start + words moved and word count = rest (RC:1283-1287, 1333-1337; NX:1153-1155). SIN checks exactly that (22-WINCHESTER-RES.NPL:230-238). MATCHES-SINTRAN.",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Registers (default thumbwheel 0, base 500): M2 read parity: both emulators run the memory address and word count through the sectors without memory cycles (RC:1341-1360, NX:1134-1146). MAN 3.4.3 only says \"No data transfer to the computer memory\". EMULATOR-ONLY (inferred from SIN's MAR check and DISC-TEMA). The comment at RC:1351 \"nd100x leaves both registers unchanged on M2\" is out of date - NX now advances them.",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Control word, IOX 505 (write): Control word without bit 2: both emulators set status bit 3 (ready) and raise BINT11 if bit 0 is set (RC:758-768, NX:425-443). The trace at RC:2192-2217 (real card, control 0 / 100000 -> status 070010) shows bit 3 set. EMULATOR-ONLY (trace kept in code, not an ND document); MAN 4.1 gives the interrupt rule.",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      },
      {
        "text": "Control word, IOX 505 (write): Operations by unit with no disk pack: both end with status bit 7 (RC:1029-1035, NX:845-851). A write to a write-protected image also gives bit 7 (RC:1203-1209, NX:947-954). EMULATOR-ONLY (MAN has no write-protect bit; nd100x BUGS.md W4 is cited for the absent-drive case).",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      },
      {
        "text": "Control word, IOX 505 (write): Activation drops status bit 3 and the interrupt, clears errors, sets bit 2 (RC:742-752, NX:405-419). End of operation sets bit 3, clears bit 2, puts the unit back on cylinder (RC:1535-1548, NX:460-487). The end always comes later through a queued delay, never inside the IOX (RC:855-858, NX:501-507), because SIN reads status straight after activating and treats \"not active\" as an error (22-WINCHESTER-RES.NPL:467-468, CNACT 484). MATCHES-SINTRAN.",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Status word, IOX 504 (read): SINTRAN driver status bit numbers: SYMBOL ACTIV=2 , ICERR=4 , ADDMI=10 , ONCYL=16 , TEST=10 (22-WINCHESTER-RES.NPL:62; s3vs-4.symb:27395). These are bit numbers in octal used with BIT/NBIT (ADDMI = bit 8, ONCYL = bit 14). TEST=10 is bit 8 of the caller's T register (\"TRACK TEST\"), not a status bit.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Status word, IOX 504 (read): SINTRAN's own error codes on the error exit (T-reg bits 8-15, not hardware status): MORER bank > 377, MEMER memory address not as expected, LAOUR logical address outside device, DILLC illegal code, CNACT controller not active after activate (22-WINCHESTER-RES.NPL:480-484). MATCHES-SINTRAN (software only).",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      }
    ],
    "conflicts": [
      {
        "what": "Identity: Sister card 3038 (8 inch, \"floppy like\" drives: CDC Finch, Memorex, Fujitsu, Shu",
        "sides": [
          {
            "text": "Sister card 3038 (8 inch, \"floppy like\" drives: CDC Finch, Memorex, Fujitsu, Shugart): MAN page 9. NOT in pcb.json (searched number 3038 and titles \"Winch\", \"8 inch\", \"506\"). MAN arrangement drawings name ID numbers 324105 (\"8\" DISK CONTROLLER CDC FINCH\", page 47) and 322660 (\"8\" DISC CONTROLLER\", print 3038, page 48). CONFLICT: pcb.json gives 322660 to card 3030 \"N-100 Bus Master\"; the OCR of MAN page 48 may be wrong - not verified against the scan.",
            "source": "Identity",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "register 2 MAN: \"Not used\". SIN names it RSEEK=2 % READ SEEK CONDITION (s3vs-4: RSEE=2) but never issues it. RC: \"ReadSectorCounter\". NX: \"read sector counter\" in the .h, returns 0 in the .c",
        "sides": [
          {
            "text": "CONFLICT in the name only (manual \"not used\", SINTRAN \"read seek condition\", RC \"sector counter\"); value 0 is EMULATOR-ONLY; RC: RC:582-584; NX: NX:270-276 (comment: \"Not used\"); SIN (22-WINCHESTER-RES.NPL): 125 (defined, no IOX uses it); MAN: sec 3.1",
            "source": "RC: RC:582-584; NX: NX:270-276 (comment: \"Not used\"); SIN (22-WINCHESTER-RES.NPL): 125 (defined, no IOX uses it); MAN: sec 3.1",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 2 of Control word, IOX 505 (write) (Activate device operation)",
        "sides": [
          {
            "text": "PROVEN. Note MAN text under the table says \"bit 3 (activate device)\" - the table (bit 2), the test words (100254, 4) and SINTRAN all say bit 2; the \"bit 3\" text is a manual slip (CONFLICT inside MAN); sources: MAN 3.4 table; RC:740-756; NX:402-423; SIN \"+5 % ... ACTIVATE & INT. ENABLE\" (464) and status check IF A NBIT ACTIV GO CNACT (468)",
            "source": "sources: MAN 3.4 table; RC:740-756; NX:402-423; SIN \"+5 % ... ACTIVATE & INT. ENABLE\" (464) and status check IF A NBIT ACTIV GO CNACT (468)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 10 of Control word, IOX 505 (write) (MAN: \"Not used\")",
        "sides": [
          {
            "text": "CONFLICT (manual \"not used\" vs SINTRAN \"late read strobe\"); sources: MAN 3.4; SIN as given",
            "source": "sources: MAN 3.4; SIN as given",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 14 of Control word, IOX 505 (write) (Direction (M4 only): 0 = towards cylinder 0)",
        "sides": [
          {
            "text": "PROVEN, MATCHES-SINTRAN. Also: SIN s3vs-4 STREARLY=16 uses bit 14 as \"early read strobe\" on read retries (s3vs-4.symb:27396, 27777-27788) - CONFLICT with MAN (bit 14 is only the direction, used during M4). Both emulators read bit 14 only for M4; sources: MAN 3.4, 3.4.5; RC:2085-2088; NX:365; SIN DSEEK sets bit 14 = 1 when the new cylinder is higher (BLDC 170 DA / BSTA 160 DT, 416, 426); DBAD seek 60000 = M4 + bit 14 (392)",
            "source": "sources: MAN 3.4, 3.4.5; RC:2085-2088; NX:365; SIN DSEEK sets bit 14 = 1 when the new cylinder is higher (BLDC 170 DA / BSTA 160 DT, 416, 426); DBAD seek 60000 = M4 + bit 14 (392)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 4 of Status word, IOX 504 (read) (Inclusive or of errors (bits 5-13))",
        "sides": [
          {
            "text": "CONFLICT: MAN says bits 5-13; both emulators use 5-11 because on a 3041 bit 13 is always 1 (comments RC:2138-2140, NX:177-179). SINTRAN only tests bit 4; RC: computed on read from bits 5-11 only (RC:2138-2144); NX: same, bits 5-11 (NX:177-182); SIN use: ICERR=4: go to error routine IERR (227)",
            "source": "RC: computed on read from bits 5-11 only (RC:2138-2144); NX: same, bits 5-11 (NX:177-182); SIN use: ICERR=4: go to error routine IERR (227)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 12 of Status word, IOX 504 (read) (0 (Not used))",
        "sides": [
          {
            "text": "CONFLICT: MAN sec 3.5 says 0, both emulators say TR00 and cite the logic drawings sec 7.11/7.9 (74LS244 at 11F pin 13 -> DB12) and the real-card trace 070010 (RC:2209, 2264). The drawing pages are not readable in the OCR, so I could not verify the drawing claim; RC: 3041: the selected drive's TR00 (track 0) line, 1 when unit attached, not test mode, arm on cylinder 0 (RC:813-841, 2146-2150); NX: same (NX:199-232)",
            "source": "RC: 3041: the selected drive's TR00 (track 0) line, 1 when unit attached, not test mode, arm on cylinder 0 (RC:813-841, 2146-2150); NX: same (NX:199-232)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manual: IOX 502: MAN \"not used\"; SIN symbol \"READ SEEK CONDITION\" (never used); RC \"read",
        "sides": [
          {
            "text": "IOX 502: MAN \"not used\"; SIN symbol \"READ SEEK CONDITION\" (never used); RC \"read sector counter\" (always 0); NX returns 0 and says \"not used\". Same observable value in both emulators; three different names.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manual",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manual: Status bit 12: MAN \"0 (not used)\"; both emulators return the drive's TR00 line o",
        "sides": [
          {
            "text": "Status bit 12: MAN \"0 (not used)\"; both emulators return the drive's TR00 line on the 3041 (drawing claim not verified here).",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manual",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manual: Status bit 4 OR covers bits 5-13 in MAN, bits 5-11 in both emulators.",
        "sides": [
          {
            "text": "Status bit 4 OR covers bits 5-13 in MAN, bits 5-11 in both emulators.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manual",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manual: Control bits 10 and 14: SINTRAN (s3vs-4 version) sets them as late/early read st",
        "sides": [
          {
            "text": "Control bits 10 and 14: SINTRAN (s3vs-4 version) sets them as late/early read strobe on retries; MAN calls bit 10 unused and bit 14 seek direction only; both emulators ignore them outside M4.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manual",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manual: MAN text says \"bit 3 (activate device)\"; MAN table, SINTRAN and both emulators u",
        "sides": [
          {
            "text": "MAN text says \"bit 3 (activate device)\"; MAN table, SINTRAN and both emulators use bit 2.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manual",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manual: Block address after an operation: RC advances both the register and its own deco",
        "sides": [
          {
            "text": "Block address after an operation: RC advances both the register and its own decoded sector (RC:2003-2008); NX advances only the register, its decoded regs->sector stays (NX:776-780). A second operation without reloading IOX 503 would start at a different sector in the two emulators.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manual",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manual: IDENT: NX answers only with its interrupt pending (NX:1193); RC base always retu",
        "sides": [
          {
            "text": "IDENT: NX answers only with its interrupt pending (NX:1193); RC base always returns the code (NDBusDeviceBase.cs:286-297).",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manual",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manual: Comment drift: RC:1351 says NX leaves registers unchanged on M2 - NX now advance",
        "sides": [
          {
            "text": "Comment drift: RC:1351 says NX leaves registers unchanged on M2 - NX now advances them (NX:1134-1146). NX .h:68 says IOX 506 is \"test mode only\" - the .c no longer gates it (NX:282-288).",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manual",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manual: Card 3038: both emulators hold a 3038 type, nothing creates it (RC default 3041 ",
        "sides": [
          {
            "text": "Card 3038: both emulators hold a 3038 type, nothing creates it (RC default 3041 at RC:231; NX hard-wires 3041 at NX:1396). Not in pcb.json.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manual",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "Differences RetroCore vs nd100x vs SINTRAN vs manual: Thumbwheel 2-15: the card accepts them (MAN 4.1); both emulators reject them.",
        "sides": [
          {
            "text": "Thumbwheel 2-15: the card accepts them (MAN 4.1); both emulators reject them.",
            "source": "Differences RetroCore vs nd100x vs SINTRAN vs manual",
            "confidence": "unknown"
          }
        ]
      }
    ],
    "documents": [
      "ND-11.015.01 Winchester Disk Controller (Aug 1983): sec 1 cards (p.9), 2.1 drive tables (p.11-12), 2.2 controller (p.12), 2.3 bad tracks (p.13), 3.1 IOX table (p.15), 3.2 memory address (p.15), 3.3 block address (p.15), 3.4 control word and M0-M7 (p.16-18), 3.5 status (p.19), 4.1 IOX/ident/thumbwheel (p.21), 4.2 DMA/FIFO (p.21), 4.3-4.4 data separator and sector phases (p.22-23), 5.1-5.7 test loops and expected values (p.24-26), 7.7-7.13 ST-506 logic drawings (p.35-41, not readable in the OCR - images only), 9 layout (p.47-48), 10 cables (p.49-51).",
      "ND-06.015.02 ND-100 Functional Description, sec D.26 (p.362-363): 3041 LEDs and thumbwheel table.",
      "ND-NDSH02-03 service handbook, ND-100 hardware device table (p.161, lines 5997-5998).",
      "ND-830005.3 Test Program Description for ND-100/110: device tables (lines 2415, 2476), DISC-TEMA / ST506 notes (3563, 3684).",
      "ND-06.026-1 ND-110 Functional Description p.194: ALD 13 = bootstrap from Winchester at 500.",
      "ND-40.004.7 Documentation Catalogue lines 706, 1944-1946, 5308 (ND-11.016 8 inch manual, not available).",
      "SINTRAN WINCHESTER:NPL (HUT-2475 A.6): NPL-SOURCE-2\\NPL\\22-WINCHESTER-RES.NPL and 23-WINCHESTER-POF.NPL; s3vs-4.symb 27330-27830 (later version with strobe bits), datafield macro MDWIN s3vs-4.symb:3088-3110 and instance 3234-3254."
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 3550,
      "y": 454,
      "width": 115,
      "height": 134,
      "kind": "gate",
      "gate": "nor",
      "score": 0.388,
      "finder": "det-L3, 2026-12-23",
      "state": "rejected",
      "comment": "inside the 21H VCO chip drawing, not a gate - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 722,
      "y": 1482,
      "width": 70,
      "height": 132,
      "kind": "gate",
      "gate": "other",
      "code": "16A",
      "readBy": "a person, 2026-12-23",
      "score": 0.347,
      "finder": "det-L3, 2026-12-23",
      "state": "fixed",
      "comment": "26LS32 line receiver (no catalogue file) - Claude, 2026-12-23",
      "found": {
        "x": 699,
        "y": 1493,
        "width": 105,
        "height": 122
      }
    },
    {
      "source": 1,
      "x": 720,
      "y": 1945,
      "width": 70,
      "height": 132,
      "kind": "gate",
      "gate": "or",
      "code": "16A",
      "readBy": "a person, 2026-12-23",
      "score": 0.337,
      "finder": "det-L3, 2026-12-23",
      "state": "fixed",
      "comment": "26LS32 line receiver (no catalogue file) - Claude, 2026-12-23",
      "found": {
        "x": 692,
        "y": 1970,
        "width": 117,
        "height": 104
      }
    },
    {
      "source": 1,
      "x": 3708,
      "y": 1093,
      "width": 81,
      "height": 146,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.532,
      "finder": "det-L3, 2026-12-23",
      "state": "rejected",
      "comment": "inside the 25H 74S64 chip drawing, not a separate gate - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 1430,
      "y": 1945,
      "width": 68,
      "height": 132,
      "kind": "gate",
      "gate": "and",
      "code": "14A",
      "readBy": "a person, 2026-12-23",
      "score": 0.327,
      "finder": "det-L3, 2026-12-23",
      "state": "fixed",
      "comment": "26LS32 line receiver (no catalogue file) - Claude, 2026-12-23",
      "found": {
        "x": 1411,
        "y": 1969,
        "width": 121,
        "height": 95
      }
    },
    {
      "source": 1,
      "x": 1435,
      "y": 1482,
      "width": 70,
      "height": 132,
      "kind": "gate",
      "gate": "other",
      "code": "14A",
      "readBy": "a person, 2026-12-23",
      "score": 0.406,
      "finder": "det-L3, 2026-12-23",
      "state": "fixed",
      "comment": "26LS32 line receiver (no catalogue file) - Claude, 2026-12-23",
      "found": {
        "x": 1426,
        "y": 1496,
        "width": 94,
        "height": 116
      }
    },
    {
      "source": 1,
      "x": 2170,
      "y": 205,
      "width": 70,
      "height": 205,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18B",
      "type": "74LS51",
      "readBy": "a person, 2026-12-23",
      "score": 0.386,
      "finder": "det-L3, 2026-12-23",
      "state": "fixed",
      "found": {
        "x": 2171,
        "y": 255,
        "width": 71,
        "height": 122
      }
    },
    {
      "source": 1,
      "x": 1112,
      "y": 1284,
      "width": 68,
      "height": 133,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "readBy": "a person, 2026-12-23",
      "score": 0.353,
      "finder": "det-L3, 2026-12-23",
      "state": "fixed",
      "comment": "26LS31 line driver (no catalogue file) - Claude, 2026-12-23",
      "found": {
        "x": 1115,
        "y": 1306,
        "width": 77,
        "height": 103
      }
    },
    {
      "source": 1,
      "x": 385,
      "y": 1682,
      "width": 67,
      "height": 130,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "readBy": "a person, 2026-12-23",
      "score": 0.322,
      "finder": "det-L3, 2026-12-23",
      "state": "fixed",
      "comment": "26LS31 line driver (no catalogue file) - Claude, 2026-12-23",
      "found": {
        "x": 389,
        "y": 1700,
        "width": 72,
        "height": 104
      }
    },
    {
      "source": 1,
      "x": 390,
      "y": 1287,
      "width": 67,
      "height": 130,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "readBy": "a person, 2026-12-23",
      "score": 0.372,
      "finder": "det-L3, 2026-12-23",
      "state": "fixed",
      "comment": "26LS31 line driver (no catalogue file) - Claude, 2026-12-23",
      "found": {
        "x": 396,
        "y": 1309,
        "width": 70,
        "height": 97
      }
    },
    {
      "source": 1,
      "x": 1110,
      "y": 1679,
      "width": 70,
      "height": 133,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "readBy": "a person, 2026-12-23",
      "score": 0.327,
      "finder": "det-L3, 2026-12-23",
      "state": "fixed",
      "comment": "26LS31 line driver (no catalogue file) - Claude, 2026-12-23",
      "found": {
        "x": 1119,
        "y": 1703,
        "width": 69,
        "height": 97
      }
    },
    {
      "source": 1,
      "x": 2130,
      "y": 1047,
      "width": 70,
      "height": 135,
      "kind": "gate",
      "gate": "nand",
      "code": "28G",
      "type": "74S51",
      "readBy": "a person, 2026-12-23",
      "score": 0.398,
      "finder": "det-L3, 2026-12-23",
      "state": "fixed",
      "found": {
        "x": 2137,
        "y": 1069,
        "width": 58,
        "height": 113
      }
    },
    {
      "source": 1,
      "x": 3335,
      "y": 1943,
      "width": 58,
      "height": 78,
      "kind": "gate",
      "gate": "nand",
      "code": "21G",
      "readBy": "a person, 2026-12-23",
      "score": 0.618,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1986,
      "y": 1770,
      "width": 59,
      "height": 74,
      "kind": "gate",
      "gate": "nand",
      "code": "19F",
      "readBy": "a person, 2026-12-23",
      "score": 0.339,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 758,
      "y": 612,
      "width": 66,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "21G",
      "readBy": "a person, 2026-12-23",
      "score": 0.641,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 724,
      "y": 309,
      "width": 55,
      "height": 72,
      "kind": "gate",
      "gate": "nand",
      "code": "22A",
      "readBy": "a person, 2026-12-23",
      "score": 0.409,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2195,
      "y": 1700,
      "width": 51,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "code": "21E",
      "readBy": "a person, 2026-12-23",
      "score": 0.331,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 3842,
      "y": 1528,
      "width": 48,
      "height": 78,
      "kind": "gate",
      "gate": "not",
      "code": "25G",
      "readBy": "a person, 2026-12-23",
      "score": 0.315,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 3340,
      "y": 1530,
      "width": 46,
      "height": 75,
      "kind": "gate",
      "gate": "not",
      "code": "25G",
      "readBy": "a person, 2026-12-23",
      "score": 0.371,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1503,
      "y": 204,
      "width": 44,
      "height": 76,
      "kind": "gate",
      "gate": "nand",
      "code": "17G",
      "readBy": "a person, 2026-12-23",
      "score": 0.586,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 559,
      "y": 301,
      "width": 45,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "22A",
      "readBy": "a person, 2026-12-23",
      "score": 0.488,
      "finder": "det-L3, 2026-12-23",
      "state": "accepted"
    },
    {
      "source": 2,
      "x": 3371,
      "y": 756,
      "width": 123,
      "height": 544,
      "kind": "chip",
      "code": "3A",
      "score": 0.39,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2078,
      "y": 1634,
      "width": 63,
      "height": 248,
      "kind": "chip",
      "code": "7C",
      "score": 0.364,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2066,
      "y": 2088,
      "width": 85,
      "height": 246,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "4E",
      "score": 0.685,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2614,
      "y": 408,
      "width": 79,
      "height": 236,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "21E",
      "score": 0.654,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 701,
      "y": 883,
      "width": 60,
      "height": 108,
      "kind": "gate",
      "gate": "nand",
      "code": "24F",
      "score": 0.739,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 697,
      "y": 1284,
      "width": 60,
      "height": 108,
      "kind": "gate",
      "gate": "nand",
      "code": "27F",
      "score": 0.59,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 699,
      "y": 687,
      "width": 64,
      "height": 103,
      "kind": "gate",
      "gate": "nand",
      "code": "24F",
      "score": 0.574,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 701,
      "y": 786,
      "width": 60,
      "height": 106,
      "kind": "gate",
      "gate": "nand",
      "code": "24F",
      "score": 0.63,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 702,
      "y": 593,
      "width": 59,
      "height": 95,
      "kind": "gate",
      "gate": "nand",
      "code": "24A",
      "score": 0.725,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 703,
      "y": 992,
      "width": 68,
      "height": 84,
      "kind": "gate",
      "gate": "nand",
      "code": "27F",
      "score": 0.552,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 697,
      "y": 1192,
      "width": 59,
      "height": 95,
      "kind": "gate",
      "gate": "nand",
      "code": "27F",
      "score": 0.638,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1438,
      "y": 2101,
      "width": 66,
      "height": 81,
      "kind": "gate",
      "gate": "or",
      "score": 0.407,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1700,
      "y": 1905,
      "width": 71,
      "height": 74,
      "kind": "gate",
      "gate": "or",
      "code": "9A",
      "score": 0.407,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 711,
      "y": 400,
      "width": 64,
      "height": 82,
      "kind": "gate",
      "gate": "nand",
      "code": "22F",
      "score": 0.569,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 702,
      "y": 498,
      "width": 59,
      "height": 88,
      "kind": "gate",
      "gate": "nand",
      "code": "21F",
      "score": 0.759,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2851,
      "y": 738,
      "width": 70,
      "height": 75,
      "kind": "gate",
      "gate": "or",
      "code": "22F",
      "score": 0.303,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2873,
      "y": 1735,
      "width": 71,
      "height": 69,
      "kind": "gate",
      "gate": "or",
      "code": "27A",
      "score": 0.525,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 706,
      "y": 1100,
      "width": 61,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "code": "27F",
      "score": 0.381,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2677,
      "y": 1704,
      "width": 41,
      "height": 97,
      "kind": "gate",
      "gate": "nor",
      "code": "4F",
      "score": 0.575,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3449,
      "y": 618,
      "width": 41,
      "height": 96,
      "kind": "gate",
      "gate": "nor",
      "code": "2D",
      "score": 0.652,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2666,
      "y": 2506,
      "width": 52,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "21B",
      "score": 0.381,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1904,
      "y": 1698,
      "width": 43,
      "height": 79,
      "kind": "gate",
      "gate": "nor",
      "code": "7C",
      "score": 0.82,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2739,
      "y": 2660,
      "width": 43,
      "height": 76,
      "kind": "gate",
      "gate": "nor",
      "code": "7A",
      "score": 0.668,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 698,
      "y": 2138,
      "width": 44,
      "height": 71,
      "kind": "gate",
      "gate": "not",
      "code": "27E",
      "score": 0.659,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3114,
      "y": 1282,
      "width": 41,
      "height": 76,
      "kind": "gate",
      "gate": "nor",
      "code": "22C",
      "score": 0.827,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3282,
      "y": 782,
      "width": 42,
      "height": 73,
      "kind": "gate",
      "gate": "not",
      "code": "22D",
      "score": 0.645,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2844,
      "y": 470,
      "width": 52,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "27D",
      "score": 0.313,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1863,
      "y": 2241,
      "width": 49,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "score": 0.71,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1431,
      "y": 1785,
      "width": 47,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "4E",
      "score": 0.336,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 697,
      "y": 1975,
      "width": 45,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "27E",
      "score": 0.67,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 860,
      "y": 2569,
      "width": 46,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "score": 0.653,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 695,
      "y": 2241,
      "width": 49,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "29C",
      "score": 0.629,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 695,
      "y": 2334,
      "width": 42,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "29C",
      "score": 0.692,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2848,
      "y": 833,
      "width": 41,
      "height": 70,
      "kind": "gate",
      "gate": "nor",
      "code": "22F",
      "score": 0.823,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3714,
      "y": 1686,
      "width": 40,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "score": 0.523,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3584,
      "y": 636,
      "width": 42,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.737,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2416,
      "y": 490,
      "width": 44,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.675,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2740,
      "y": 2400,
      "width": 41,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "4C",
      "score": 0.876,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1864,
      "y": 2340,
      "width": 46,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "score": 0.582,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 477,
      "y": 400,
      "width": 44,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "score": 0.541,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 691,
      "y": 2573,
      "width": 46,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "11E",
      "score": 0.688,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3114,
      "y": 1154,
      "width": 41,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "22C",
      "score": 0.539,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3117,
      "y": 1018,
      "width": 37,
      "height": 69,
      "kind": "gate",
      "gate": "nor",
      "score": 0.756,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2146,
      "y": 494,
      "width": 44,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "22C",
      "score": 0.497,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 3016,
      "y": 923,
      "width": 40,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "25F",
      "score": 0.608,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 408,
      "y": 500,
      "width": 40,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.707,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 2778,
      "y": 1858,
      "width": 39,
      "height": 56,
      "kind": "gate",
      "gate": "nor",
      "code": "24E",
      "score": 0.727,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 2,
      "x": 1006,
      "y": 1998,
      "width": 35,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "code": "21E",
      "score": 0.447,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 670,
      "y": 1335,
      "width": 178,
      "height": 446,
      "kind": "chip",
      "code": "23B",
      "score": 0.316,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2728,
      "y": 2207,
      "width": 110,
      "height": 322,
      "kind": "chip",
      "score": 0.306,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2097,
      "y": 633,
      "width": 108,
      "height": 294,
      "kind": "chip",
      "code": "2D",
      "score": 0.306,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 622,
      "y": 616,
      "width": 79,
      "height": 286,
      "kind": "chip",
      "code": "18F",
      "score": 0.331,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 583,
      "y": 1958,
      "width": 124,
      "height": 259,
      "kind": "gate",
      "gate": "other",
      "code": "14C",
      "score": 0.683,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1157,
      "y": 406,
      "width": 121,
      "height": 251,
      "kind": "gate",
      "gate": "other",
      "score": 0.465,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2422,
      "y": 822,
      "width": 86,
      "height": 250,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "21D",
      "score": 0.372,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3893,
      "y": 830,
      "width": 80,
      "height": 181,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.519,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 489,
      "y": 923,
      "width": 65,
      "height": 135,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.528,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2797,
      "y": 286,
      "width": 58,
      "height": 114,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.355,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 926,
      "y": 251,
      "width": 76,
      "height": 77,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "score": 0.378,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2666,
      "y": 1195,
      "width": 72,
      "height": 78,
      "kind": "gate",
      "gate": "or",
      "code": "22C",
      "score": 0.513,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2190,
      "y": 1774,
      "width": 64,
      "height": 85,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "2D",
      "score": 0.446,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1624,
      "y": 205,
      "width": 61,
      "height": 91,
      "kind": "gate",
      "gate": "nand",
      "code": "7D",
      "score": 0.596,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3368,
      "y": 497,
      "width": 73,
      "height": 71,
      "kind": "gate",
      "gate": "or",
      "code": "27C",
      "score": 0.511,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 926,
      "y": 158,
      "width": 77,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "8A",
      "score": 0.336,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 458,
      "y": 2041,
      "width": 70,
      "height": 70,
      "kind": "gate",
      "gate": "or",
      "code": "14E",
      "score": 0.457,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2938,
      "y": 286,
      "width": 70,
      "height": 69,
      "kind": "gate",
      "gate": "or",
      "code": "27C",
      "score": 0.402,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1393,
      "y": 1628,
      "width": 61,
      "height": 77,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "22A",
      "score": 0.491,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2489,
      "y": 1148,
      "width": 60,
      "height": 75,
      "kind": "gate",
      "gate": "nor",
      "code": "21D",
      "score": 0.495,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1727,
      "y": 1480,
      "width": 62,
      "height": 68,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "2C",
      "score": 0.5,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3698,
      "y": 763,
      "width": 40,
      "height": 102,
      "kind": "gate",
      "gate": "nor",
      "code": "24F",
      "score": 0.525,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3664,
      "y": 1354,
      "width": 44,
      "height": 93,
      "kind": "gate",
      "gate": "nand",
      "code": "27C",
      "score": 0.367,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1203,
      "y": 2198,
      "width": 58,
      "height": 70,
      "kind": "gate",
      "gate": "other",
      "code": "4F",
      "score": 0.304,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2896,
      "y": 1351,
      "width": 44,
      "height": 91,
      "kind": "gate",
      "gate": "nor",
      "code": "22D",
      "score": 0.461,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2762,
      "y": 791,
      "width": 45,
      "height": 87,
      "kind": "gate",
      "gate": "nor",
      "code": "7D",
      "score": 0.351,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1493,
      "y": 470,
      "width": 45,
      "height": 82,
      "kind": "gate",
      "gate": "nor",
      "score": 0.741,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3267,
      "y": 822,
      "width": 46,
      "height": 78,
      "kind": "gate",
      "gate": "nor",
      "score": 0.625,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 421,
      "y": 1365,
      "width": 47,
      "height": 75,
      "kind": "gate",
      "gate": "nand",
      "code": "3D",
      "score": 0.457,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1593,
      "y": 1904,
      "width": 47,
      "height": 74,
      "kind": "gate",
      "gate": "nor",
      "code": "4E",
      "score": 0.712,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3698,
      "y": 900,
      "width": 40,
      "height": 86,
      "kind": "gate",
      "gate": "nor",
      "code": "24F",
      "score": 0.418,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2897,
      "y": 1489,
      "width": 41,
      "height": 84,
      "kind": "gate",
      "gate": "nor",
      "code": "22D",
      "score": 0.502,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2869,
      "y": 944,
      "width": 47,
      "height": 71,
      "kind": "gate",
      "gate": "not",
      "code": "21B",
      "score": 0.406,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3629,
      "y": 1496,
      "width": 48,
      "height": 69,
      "kind": "gate",
      "gate": "nor",
      "code": "27C",
      "score": 0.521,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1658,
      "y": 2064,
      "width": 40,
      "height": 81,
      "kind": "gate",
      "gate": "nor",
      "code": "11A",
      "score": 0.78,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2873,
      "y": 811,
      "width": 40,
      "height": 80,
      "kind": "gate",
      "gate": "nor",
      "code": "2E",
      "score": 0.781,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 961,
      "y": 358,
      "width": 49,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "21D",
      "score": 0.628,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2365,
      "y": 342,
      "width": 47,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "23D",
      "score": 0.625,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3906,
      "y": 197,
      "width": 43,
      "height": 73,
      "kind": "gate",
      "gate": "not",
      "code": "25E",
      "score": 0.715,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3698,
      "y": 1038,
      "width": 39,
      "height": 78,
      "kind": "gate",
      "gate": "nor",
      "code": "24F",
      "score": 0.611,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 961,
      "y": 451,
      "width": 41,
      "height": 75,
      "kind": "gate",
      "gate": "not",
      "code": "21D",
      "score": 0.555,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 459,
      "y": 1270,
      "width": 47,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "22C",
      "score": 0.626,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 925,
      "y": 634,
      "width": 46,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "23C",
      "score": 0.582,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3231,
      "y": 1995,
      "width": 45,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "14G",
      "score": 0.513,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1725,
      "y": 1605,
      "width": 45,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.584,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1331,
      "y": 662,
      "width": 41,
      "height": 72,
      "kind": "gate",
      "gate": "nor",
      "code": "7C",
      "score": 0.654,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2329,
      "y": 1943,
      "width": 35,
      "height": 83,
      "kind": "gate",
      "gate": "nor",
      "score": 0.553,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 791,
      "y": 634,
      "width": 43,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "27C",
      "score": 0.579,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3268,
      "y": 666,
      "width": 44,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "25E",
      "score": 0.59,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2527,
      "y": 1963,
      "width": 39,
      "height": 74,
      "kind": "gate",
      "gate": "nand",
      "code": "17A",
      "score": 0.77,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2631,
      "y": 1968,
      "width": 45,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "score": 0.6,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1099,
      "y": 1199,
      "width": 42,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "22D",
      "score": 0.581,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1426,
      "y": 1214,
      "width": 47,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "code": "1A",
      "score": 0.353,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1064,
      "y": 796,
      "width": 39,
      "height": 73,
      "kind": "gate",
      "gate": "not",
      "code": "12D",
      "score": 0.661,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3163,
      "y": 768,
      "width": 53,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "score": 0.543,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1095,
      "y": 2290,
      "width": 40,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "score": 0.632,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2529,
      "y": 1671,
      "width": 44,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.501,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 556,
      "y": 2311,
      "width": 47,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "score": 0.601,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 590,
      "y": 227,
      "width": 46,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "27C",
      "score": 0.518,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3166,
      "y": 900,
      "width": 46,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "score": 0.602,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1197,
      "y": 1212,
      "width": 42,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "7A",
      "score": 0.63,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2367,
      "y": 246,
      "width": 44,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "23D",
      "score": 0.598,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3268,
      "y": 1295,
      "width": 38,
      "height": 73,
      "kind": "gate",
      "gate": "not",
      "code": "1D",
      "score": 0.561,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3330,
      "y": 2059,
      "width": 41,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "14C",
      "score": 0.619,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 594,
      "y": 1156,
      "width": 46,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.679,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2934,
      "y": 406,
      "width": 44,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "21D",
      "score": 0.637,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2367,
      "y": 571,
      "width": 35,
      "height": 73,
      "kind": "gate",
      "gate": "not",
      "code": "23D",
      "score": 0.564,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3902,
      "y": 601,
      "width": 43,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "15E",
      "score": 0.556,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2433,
      "y": 643,
      "width": 43,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.598,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 558,
      "y": 2457,
      "width": 35,
      "height": 70,
      "kind": "gate",
      "gate": "nand",
      "code": "4D",
      "score": 0.625,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3166,
      "y": 1006,
      "width": 43,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "score": 0.324,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1130,
      "y": 1616,
      "width": 43,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "score": 0.345,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3071,
      "y": 174,
      "width": 42,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "score": 0.71,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1627,
      "y": 2206,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "score": 0.637,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 764,
      "y": 1156,
      "width": 41,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.564,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 1693,
      "y": 1180,
      "width": 42,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "11D",
      "score": 0.694,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 458,
      "y": 2164,
      "width": 37,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "14E",
      "score": 0.789,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2763,
      "y": 574,
      "width": 38,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "score": 0.484,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3133,
      "y": 1813,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "score": 0.383,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3035,
      "y": 1103,
      "width": 35,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "13A",
      "score": 0.739,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3168,
      "y": 675,
      "width": 42,
      "height": 47,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "score": 0.415,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 2430,
      "y": 1825,
      "width": 38,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "score": 0.53,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 3,
      "x": 3170,
      "y": 1376,
      "width": 28,
      "height": 40,
      "kind": "gate",
      "gate": "nand",
      "code": "6E",
      "score": 0.327,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2793,
      "y": 1075,
      "width": 123,
      "height": 392,
      "kind": "chip",
      "score": 0.329,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2809,
      "y": 610,
      "width": 92,
      "height": 311,
      "kind": "chip",
      "code": "2F",
      "score": 0.36,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1450,
      "y": 1184,
      "width": 86,
      "height": 316,
      "kind": "chip",
      "code": "5D",
      "score": 0.466,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 644,
      "y": 856,
      "width": 81,
      "height": 312,
      "kind": "chip",
      "code": "6A",
      "score": 0.388,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1854,
      "y": 1174,
      "width": 81,
      "height": 312,
      "kind": "chip",
      "code": "4D",
      "score": 0.714,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1654,
      "y": 1820,
      "width": 77,
      "height": 298,
      "kind": "chip",
      "code": "6D",
      "score": 0.565,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3204,
      "y": 868,
      "width": 68,
      "height": 300,
      "kind": "chip",
      "code": "7F",
      "score": 0.673,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 651,
      "y": 1696,
      "width": 73,
      "height": 222,
      "kind": "chip",
      "code": "4A",
      "score": 0.431,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1858,
      "y": 736,
      "width": 81,
      "height": 196,
      "kind": "chip",
      "score": 0.454,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1656,
      "y": 2319,
      "width": 73,
      "height": 215,
      "kind": "chip",
      "score": 0.405,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 649,
      "y": 1856,
      "width": 79,
      "height": 104,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "score": 0.385,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 655,
      "y": 670,
      "width": 67,
      "height": 91,
      "kind": "gate",
      "gate": "nand",
      "code": "1E",
      "score": 0.437,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 657,
      "y": 2658,
      "width": 64,
      "height": 88,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "score": 0.332,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2164,
      "y": 1634,
      "width": 72,
      "height": 74,
      "kind": "gate",
      "gate": "or",
      "code": "7D",
      "score": 0.498,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1690,
      "y": 2732,
      "width": 41,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "5E",
      "score": 0.622,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2871,
      "y": 1710,
      "width": 40,
      "height": 73,
      "kind": "gate",
      "gate": "nor",
      "code": "14F",
      "score": 0.82,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 1858,
      "y": 1625,
      "width": 36,
      "height": 72,
      "kind": "gate",
      "gate": "nand",
      "code": "13G",
      "score": 0.412,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 2030,
      "y": 1775,
      "width": 38,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.576,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 4,
      "x": 3002,
      "y": 1866,
      "width": 40,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "code": "7A",
      "score": 0.317,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2135,
      "y": 148,
      "width": 167,
      "height": 523,
      "kind": "chip",
      "code": "8G",
      "score": 0.412,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3279,
      "y": 937,
      "width": 149,
      "height": 571,
      "kind": "chip",
      "code": "4G",
      "score": 0.658,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2133,
      "y": 948,
      "width": 138,
      "height": 532,
      "kind": "chip",
      "code": "10G",
      "type": "7445",
      "score": 0.546,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3314,
      "y": 194,
      "width": 129,
      "height": 520,
      "kind": "chip",
      "code": "6G",
      "score": 0.625,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1305,
      "y": 557,
      "width": 68,
      "height": 290,
      "kind": "chip",
      "code": "12B",
      "score": 0.803,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1304,
      "y": 865,
      "width": 68,
      "height": 282,
      "kind": "chip",
      "code": "6B",
      "score": 0.626,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1293,
      "y": 1914,
      "width": 66,
      "height": 264,
      "kind": "chip",
      "code": "4D",
      "type": "7411",
      "score": 0.602,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1309,
      "y": 188,
      "width": 66,
      "height": 261,
      "kind": "chip",
      "code": "11B",
      "score": 0.829,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3867,
      "y": 1598,
      "width": 70,
      "height": 191,
      "kind": "chip",
      "score": 0.318,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1313,
      "y": 555,
      "width": 62,
      "height": 133,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "score": 0.363,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1313,
      "y": 166,
      "width": 65,
      "height": 113,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "score": 0.316,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2342,
      "y": 1533,
      "width": 63,
      "height": 73,
      "kind": "gate",
      "gate": "or",
      "code": "27H",
      "score": 0.32,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3516,
      "y": 776,
      "width": 66,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "27H",
      "score": 0.31,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1594,
      "y": 2496,
      "width": 56,
      "height": 76,
      "kind": "gate",
      "gate": "and",
      "code": "5D",
      "score": 0.313,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3354,
      "y": 773,
      "width": 54,
      "height": 73,
      "kind": "gate",
      "gate": "or",
      "code": "7H",
      "score": 0.328,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2208,
      "y": 1633,
      "width": 59,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "7H",
      "score": 0.35,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 828,
      "y": 2462,
      "width": 60,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "5H",
      "score": 0.317,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 616,
      "y": 2460,
      "width": 46,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "score": 0.351,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1314,
      "y": 1185,
      "width": 47,
      "height": 58,
      "kind": "gate",
      "gate": "nor",
      "code": "4E",
      "score": 0.318,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1236,
      "y": 1300,
      "width": 35,
      "height": 71,
      "kind": "gate",
      "gate": "nor",
      "code": "12C",
      "score": 0.693,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2558,
      "y": 2336,
      "width": 40,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "14D",
      "score": 0.551,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1692,
      "y": 2134,
      "width": 37,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "score": 0.59,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 485,
      "y": 2467,
      "width": 41,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "score": 0.465,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 2756,
      "y": 2335,
      "width": 36,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "31A",
      "score": 0.428,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 3632,
      "y": 1842,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "25D",
      "score": 0.821,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1827,
      "y": 2119,
      "width": 36,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "score": 0.769,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1236,
      "y": 1440,
      "width": 36,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "score": 0.603,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 724,
      "y": 2449,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "17A",
      "score": 0.667,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 5,
      "x": 1825,
      "y": 2220,
      "width": 33,
      "height": 59,
      "kind": "gate",
      "gate": "nor",
      "code": "2D",
      "score": 0.77,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1132,
      "y": 2422,
      "width": 142,
      "height": 309,
      "kind": "chip",
      "code": "1H",
      "score": 0.33,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2586,
      "y": 1584,
      "width": 74,
      "height": 377,
      "kind": "chip",
      "code": "9E",
      "score": 0.844,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2049,
      "y": 368,
      "width": 79,
      "height": 350,
      "kind": "chip",
      "code": "8E",
      "score": 0.628,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2045,
      "y": 1089,
      "width": 84,
      "height": 329,
      "kind": "chip",
      "code": "9F",
      "score": 0.332,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2295,
      "y": 1621,
      "width": 104,
      "height": 253,
      "kind": "chip",
      "code": "9F",
      "score": 0.408,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2584,
      "y": 1928,
      "width": 76,
      "height": 291,
      "kind": "chip",
      "code": "5C",
      "score": 0.7,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3089,
      "y": 1185,
      "width": 85,
      "height": 236,
      "kind": "chip",
      "code": "3A",
      "score": 0.518,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2054,
      "y": 642,
      "width": 68,
      "height": 292,
      "kind": "chip",
      "code": "8F",
      "score": 0.564,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3088,
      "y": 1996,
      "width": 71,
      "height": 273,
      "kind": "chip",
      "code": "2A",
      "score": 0.454,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3088,
      "y": 1664,
      "width": 71,
      "height": 207,
      "kind": "chip",
      "code": "3B",
      "score": 0.307,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 409,
      "y": 1835,
      "width": 79,
      "height": 84,
      "kind": "gate",
      "gate": "and",
      "code": "13C",
      "score": 0.351,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1214,
      "y": 1025,
      "width": 75,
      "height": 84,
      "kind": "gate",
      "gate": "and",
      "code": "16E",
      "score": 0.396,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3456,
      "y": 830,
      "width": 55,
      "height": 114,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5D",
      "score": 0.427,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 808,
      "y": 2506,
      "width": 70,
      "height": 83,
      "kind": "gate",
      "gate": "and",
      "code": "1F",
      "score": 0.36,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1512,
      "y": 1311,
      "width": 52,
      "height": 111,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.542,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3661,
      "y": 429,
      "width": 71,
      "height": 77,
      "kind": "gate",
      "gate": "and",
      "code": "33A",
      "score": 0.371,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3654,
      "y": 561,
      "width": 77,
      "height": 71,
      "kind": "gate",
      "gate": "and",
      "code": "33A",
      "score": 0.378,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3798,
      "y": 326,
      "width": 68,
      "height": 80,
      "kind": "gate",
      "gate": "and",
      "code": "2B",
      "score": 0.427,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1219,
      "y": 898,
      "width": 67,
      "height": 78,
      "kind": "gate",
      "gate": "and",
      "code": "16E",
      "score": 0.517,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1148,
      "y": 2151,
      "width": 42,
      "height": 123,
      "kind": "gate",
      "gate": "nor",
      "score": 0.356,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1548,
      "y": 2081,
      "width": 70,
      "height": 74,
      "kind": "gate",
      "gate": "or",
      "code": "11A",
      "score": 0.383,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2358,
      "y": 2611,
      "width": 70,
      "height": 73,
      "kind": "gate",
      "gate": "or",
      "code": "12J",
      "score": 0.42,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 381,
      "y": 952,
      "width": 71,
      "height": 70,
      "kind": "gate",
      "gate": "and",
      "code": "1D",
      "score": 0.422,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 381,
      "y": 1282,
      "width": 70,
      "height": 72,
      "kind": "gate",
      "gate": "and",
      "code": "7D",
      "score": 0.436,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 384,
      "y": 1050,
      "width": 66,
      "height": 75,
      "kind": "gate",
      "gate": "or",
      "code": "1D",
      "score": 0.512,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2560,
      "y": 1466,
      "width": 65,
      "height": 73,
      "kind": "gate",
      "gate": "and",
      "code": "1D",
      "score": 0.446,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3660,
      "y": 688,
      "width": 65,
      "height": 71,
      "kind": "gate",
      "gate": "and",
      "code": "3F",
      "score": 0.417,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2352,
      "y": 1044,
      "width": 52,
      "height": 87,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.458,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 952,
      "y": 570,
      "width": 48,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "code": "3H",
      "score": 0.444,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1219,
      "y": 786,
      "width": 69,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "27A",
      "score": 0.467,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3865,
      "y": 1726,
      "width": 43,
      "height": 103,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "score": 0.496,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 752,
      "y": 470,
      "width": 59,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "1F",
      "score": 0.428,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2355,
      "y": 2410,
      "width": 43,
      "height": 86,
      "kind": "gate",
      "gate": "nand",
      "code": "4E",
      "score": 0.397,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 838,
      "y": 2024,
      "width": 50,
      "height": 71,
      "kind": "gate",
      "gate": "nand",
      "code": "8D",
      "score": 0.341,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 546,
      "y": 1122,
      "width": 44,
      "height": 82,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "score": 0.322,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 448,
      "y": 1741,
      "width": 47,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "code": "13C",
      "score": 0.387,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1044,
      "y": 2038,
      "width": 46,
      "height": 72,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "score": 0.523,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1016,
      "y": 2662,
      "width": 40,
      "height": 80,
      "kind": "gate",
      "gate": "nand",
      "score": 0.39,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2359,
      "y": 1189,
      "width": 36,
      "height": 87,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.44,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 750,
      "y": 685,
      "width": 48,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "18H",
      "score": 0.306,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1045,
      "y": 1940,
      "width": 45,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "score": 0.442,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 685,
      "y": 954,
      "width": 45,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "35E",
      "score": 0.436,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 850,
      "y": 788,
      "width": 44,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "5H",
      "score": 0.484,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3226,
      "y": 1134,
      "width": 44,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.676,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3695,
      "y": 878,
      "width": 41,
      "height": 71,
      "kind": "gate",
      "gate": "nand",
      "score": 0.591,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 681,
      "y": 2652,
      "width": 41,
      "height": 72,
      "kind": "gate",
      "gate": "nand",
      "code": "14E",
      "score": 0.454,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3460,
      "y": 614,
      "width": 42,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "21D",
      "score": 0.576,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2086,
      "y": 2408,
      "width": 50,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "score": 0.542,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3796,
      "y": 432,
      "width": 43,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "score": 0.606,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1445,
      "y": 2568,
      "width": 45,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "5H",
      "score": 0.532,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3228,
      "y": 1498,
      "width": 40,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "score": 0.523,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 952,
      "y": 451,
      "width": 38,
      "height": 74,
      "kind": "gate",
      "gate": "nand",
      "code": "3H",
      "score": 0.345,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1546,
      "y": 1952,
      "width": 39,
      "height": 72,
      "kind": "gate",
      "gate": "nor",
      "code": "11A",
      "score": 0.786,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2695,
      "y": 1098,
      "width": 35,
      "height": 78,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.305,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3458,
      "y": 414,
      "width": 40,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "score": 0.478,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 948,
      "y": 899,
      "width": 40,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "score": 0.353,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1424,
      "y": 2449,
      "width": 47,
      "height": 57,
      "kind": "gate",
      "gate": "other",
      "code": "5H",
      "score": 0.457,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1649,
      "y": 1414,
      "width": 46,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "5E",
      "score": 0.5,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3562,
      "y": 336,
      "width": 43,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.636,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 440,
      "y": 2439,
      "width": 46,
      "height": 57,
      "kind": "gate",
      "gate": "and",
      "code": "11A",
      "score": 0.351,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3458,
      "y": 715,
      "width": 40,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "21C",
      "score": 0.586,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3728,
      "y": 2161,
      "width": 40,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "2E",
      "score": 0.672,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2892,
      "y": 2435,
      "width": 42,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "score": 0.596,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 750,
      "y": 1452,
      "width": 44,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "score": 0.512,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2322,
      "y": 376,
      "width": 42,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "5E",
      "score": 0.613,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2960,
      "y": 608,
      "width": 44,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "5E",
      "score": 0.555,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 415,
      "y": 1454,
      "width": 44,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "score": 0.595,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1315,
      "y": 1532,
      "width": 43,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "5E",
      "score": 0.547,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1085,
      "y": 911,
      "width": 35,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "code": "17A",
      "score": 0.654,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1284,
      "y": 525,
      "width": 45,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "8E",
      "score": 0.637,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1316,
      "y": 1775,
      "width": 39,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "2E",
      "score": 0.699,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3595,
      "y": 804,
      "width": 44,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "score": 0.548,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2990,
      "y": 2504,
      "width": 44,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "1A",
      "score": 0.595,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 3092,
      "y": 371,
      "width": 40,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "1E",
      "score": 0.484,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 386,
      "y": 429,
      "width": 42,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "5E",
      "score": 0.571,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1548,
      "y": 2221,
      "width": 38,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "4F",
      "score": 0.632,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2425,
      "y": 570,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "4E",
      "score": 0.747,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 685,
      "y": 1156,
      "width": 44,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "13H",
      "score": 0.628,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 1425,
      "y": 2690,
      "width": 45,
      "height": 49,
      "kind": "gate",
      "gate": "other",
      "code": "16E",
      "score": 0.425,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2290,
      "y": 2088,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "3G",
      "score": 0.446,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2360,
      "y": 2521,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "4E",
      "score": 0.573,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2195,
      "y": 1044,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "score": 0.651,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2460,
      "y": 1289,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "score": 0.66,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 6,
      "x": 2356,
      "y": 2721,
      "width": 34,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "code": "12J",
      "score": 0.521,
      "finder": "det-L3, 2026-12-23",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 330,
      "y": 285,
      "width": 132,
      "height": 100,
      "kind": "chip",
      "score": 0,
      "state": "added",
      "comment": "20 MHz crystal oscillator, no position code printed - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 900,
      "y": 275,
      "width": 70,
      "height": 135,
      "kind": "chip",
      "code": "22H",
      "type": "74S74",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 1205,
      "y": 305,
      "width": 72,
      "height": 140,
      "kind": "chip",
      "code": "23H",
      "type": "74S74",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 898,
      "y": 600,
      "width": 72,
      "height": 143,
      "kind": "chip",
      "code": "22H",
      "type": "74S74",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 1560,
      "y": 270,
      "width": 70,
      "height": 140,
      "kind": "chip",
      "code": "23G",
      "type": "74S74",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 1555,
      "y": 575,
      "width": 70,
      "height": 130,
      "kind": "chip",
      "code": "22G",
      "type": "74S74",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 1863,
      "y": 340,
      "width": 70,
      "height": 165,
      "kind": "chip",
      "code": "22G",
      "type": "74S74",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 1863,
      "y": 570,
      "width": 67,
      "height": 135,
      "kind": "chip",
      "code": "23G",
      "type": "74S74",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 2305,
      "y": 235,
      "width": 65,
      "height": 150,
      "kind": "chip",
      "code": "20G",
      "type": "74S112",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 2570,
      "y": 340,
      "width": 95,
      "height": 365,
      "kind": "chip",
      "code": "19G",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "HY5010-100 delay line (no catalogue file, see BUGS.md) - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 2873,
      "y": 340,
      "width": 68,
      "height": 135,
      "kind": "chip",
      "code": "19H",
      "type": "74S112",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 2873,
      "y": 565,
      "width": 68,
      "height": 135,
      "kind": "chip",
      "code": "19H",
      "type": "74S112",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 3273,
      "y": 410,
      "width": 150,
      "height": 190,
      "kind": "chip",
      "code": "20H",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "TL081 op-amp (no catalogue file) - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 3543,
      "y": 355,
      "width": 105,
      "height": 200,
      "kind": "chip",
      "code": "21H",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "VCO chip (pins Cx, RNG, FC, EN, Y); type not printed on the scan - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 3543,
      "y": 700,
      "width": 100,
      "height": 200,
      "kind": "chip",
      "code": "17H",
      "type": "ICL7660",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 1860,
      "y": 932,
      "width": 70,
      "height": 130,
      "kind": "chip",
      "code": "28H",
      "type": "74S74",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 1860,
      "y": 1167,
      "width": 65,
      "height": 135,
      "kind": "chip",
      "code": "28H",
      "type": "74S74",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 2060,
      "y": 1597,
      "width": 70,
      "height": 135,
      "kind": "chip",
      "code": "17E",
      "type": "74S74",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 2330,
      "y": 1627,
      "width": 65,
      "height": 135,
      "kind": "chip",
      "code": "17E",
      "type": "74S74",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 2460,
      "y": 1692,
      "width": 70,
      "height": 170,
      "kind": "chip",
      "code": "16E",
      "type": "74LS393",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 2455,
      "y": 1995,
      "width": 70,
      "height": 165,
      "kind": "chip",
      "code": "16E",
      "type": "74LS393",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 2730,
      "y": 1692,
      "width": 135,
      "height": 333,
      "kind": "chip",
      "code": "16F",
      "type": "AD558",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 3203,
      "y": 1007,
      "width": 70,
      "height": 300,
      "kind": "chip",
      "code": "26G",
      "type": "74S175",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 3708,
      "y": 972,
      "width": 65,
      "height": 370,
      "kind": "chip",
      "code": "25H",
      "type": "74S64",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 3203,
      "y": 1372,
      "width": 65,
      "height": 370,
      "kind": "chip",
      "code": "26H",
      "type": "74S64",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 3703,
      "y": 1372,
      "width": 70,
      "height": 370,
      "kind": "chip",
      "code": "27H",
      "type": "74S64",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 3203,
      "y": 1772,
      "width": 65,
      "height": 368,
      "kind": "chip",
      "code": "24H",
      "type": "74S64",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 3468,
      "y": 1772,
      "width": 70,
      "height": 368,
      "kind": "chip",
      "code": "24G",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "HY5010-100 delay line (no catalogue file) - Claude, 2026-12-23"
    },
    {
      "source": 1,
      "x": 2505,
      "y": 240,
      "width": 55,
      "height": 85,
      "kind": "gate",
      "code": "21G",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "kind: and"
    },
    {
      "source": 1,
      "x": 3778,
      "y": 440,
      "width": 45,
      "height": 70,
      "kind": "gate",
      "code": "25G",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "kind: not"
    },
    {
      "source": 1,
      "x": 1815,
      "y": 1782,
      "width": 40,
      "height": 50,
      "kind": "gate",
      "code": "19F",
      "readBy": "a person, 2026-12-23",
      "score": 0,
      "state": "added",
      "comment": "kind: nand"
    }
  ]
}
