{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 1,
    "modified": "2026-11-29T19:05:03Z"
  },
  "sheet": {
    "id": "3004",
    "title": "10 MB DISK CONTROLLER",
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
    "number": "3004",
    "title": "10 MB Disk Controller",
    "ndSystem": "ND-100"
  },
  "card": {
    "links": [
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the research on the ND-100 cards emulated in RetroCore and nd100x; no drawing of ours and no original schematic in the repository. The ND PCB catalogue has no board with this card number."
  },
  "io": {
    "summary": "Card 3004 - 10M byte disk controller (fits nd100x CDC device); Card 3004 - 10 MB Disk Controller / Disk Module (ND-100), and its NORD-10 predecessor (cards 1036, 1039, 1107, 1013, 1037, 1014, 1022)",
    "role": "device",
    "addresses": [
      {
        "range": "500-507",
        "setting": "0",
        "ident": "1",
        "levels": "11 (dec)",
        "dma": "yes",
        "source": "[FD-100] D.2.1 line 10535 \"Pos 0: Disk system 1, Device no. 500, Ident no. 1\"; [IO-100] C.4 line 6491; [IO-100] device table line 5273 \"500-507 / 11 / 1 / 1 / Disk System 1\"; [CART-N10] p.20 line 623 \"level is 11 and the ident number for the first disc system is 1\"; [HAWK-N10] 5 line 1264 \"wired to interrupt level 11 dec\"; DMA [HAWK-N10] 1.3 line 349. RC:245-253 (0500, length 8, level 11, ident 01). NX device_cdc.c:805, 814-816, device_cdc.h:254-255.",
        "confidence": "proven",
        "status": "PROVEN; RC and NX agree"
      },
      {
        "range": "510-517",
        "setting": "1",
        "ident": "5",
        "levels": "11",
        "dma": "yes",
        "source": "[FD-100] D.2.1 \"Pos 1: Disk system 2, Device no. 510, Ident no. 5\"; [IO-100] C.4 line 6492 and table line 5274; [HAWK-N10] 1.1 line 243 and [CART-N10] line 332 \"for disk system II add 10 octal\". RC:256-265 (0510, level 11, ident 05). NX: not supported (thumbwheel 1 returns NULL, device_cdc.c:807-812).",
        "confidence": "proven",
        "status": "PROVEN; RC matches; NX lacks it"
      },
      {
        "range": "-",
        "setting": "2-15",
        "source": "[FD-100] D.2.1 / [IO-100] C.4 \"Not used\". RC throws for >1 (RC:267-268).",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "range": "IOX address bit 15 active inhibits the card",
        "source": "[FD-100] D.2.1, [IO-100] C.4 line 6494",
        "confidence": "proven",
        "status": "PROVEN; neither emulator models it (not checked further)"
      }
    ],
    "registers": [
      {
        "offset": "0",
        "iox": "500",
        "access": "read",
        "name": "Read Core (Memory) Address",
        "meaning": "Returns the DMA address register (maintenance; it counts up during transfer, also after read parity). ND-100 3004: 24-bit address read as two IOX 500: first = low 16 bits, second = high 8 bits; sequence re-started by master clear, device clear or read status; during a transfer only the low 16 bits can be read.",
        "source": "RC: RC:313-315 returns low 16 bits of coreAddress; no two-read form; bits 16-17 not returned; NX: NX device_cdc.c:187-199 two-read form (low 16 then high 8); RST resets the phase (:184), LCA and device clear also reset it (:243, :285); SINTRAN: none (no driver); manual: [HAWK-N10] 1.1 line 247; [CART-N10] 5.2.1 lines 479-489; [IO-100] B.4 line 6146 and footnote",
        "confidence": "proven",
        "status": "PROVEN (N10 16-bit; ND-100 two-read). CONFLICT: RC = NORD-10 form only; NX = two-read form"
      },
      {
        "offset": "1",
        "iox": "501",
        "access": "write",
        "name": "Load Core (Memory) Address",
        "meaning": "Loads the DMA address. NORD-10: one 16-bit write, bits 16-17 come from control word bits 5-6. ND-100 3004: two IOX 501: first = high 8 bits, second = low 16 bits.",
        "source": "RC: RC:368-370 one 16-bit write; NX: NX device_cdc.c:235-244 one 16-bit write (deliberately not the ND-100 two-write form, device_cdc.h:316-325); SINTRAN: none; manual: [HAWK-N10] 1.1 line 248; [CART-N10] 5.1.1; [IO-100] B.4 line 6152",
        "confidence": "proven",
        "status": "PROVEN. CONFLICT for ND-100 card 3004: both emulators use the NORD-10 single write, [IO-100] says two writes"
      },
      {
        "offset": "2",
        "iox": "502",
        "access": "read",
        "name": "Read Sector Counter",
        "meaning": "Current rotational position of the selected unit; only bits 0-4 are meaningful.",
        "source": "RC: RC:316-318 returns sectorCounter, which is never written anywhere in the class -> always 0; NX: NX device_cdc.c:201-203 returns the last sector number transferred (:310), not a rotating position; SINTRAN: none; manual: [HAWK-N10] 1.1 line 249; [CART-N10] 5.2.2 lines 499-504",
        "confidence": "proven",
        "status": "PROVEN (manual). Both emulators: EMULATOR-ONLY behaviour, neither rotates"
      },
      {
        "offset": "3",
        "iox": "503",
        "access": "write",
        "name": "Load Block Address",
        "meaning": "Disk address: bits 0-4 sector, bit 5 surface S, bits 6-14 cylinder, bit 15 D (1 = fixed disc, 0 = removable cartridge). Write-format test needs 125252.",
        "source": "RC: RC:371-389 stores value & 077777 (bit 15 dropped) and fixedDrive (never used); NX: NX device_cdc.c:246-248 stores the whole word but treats it as a linear 256-word sector number (device_cdc.c:70-73, :305-306); SINTRAN: none; manual: [HAWK-N10] 3.1 lines 700-727 (figure 3.1); [CART-N10] 3.1 lines ~228-245",
        "confidence": "proven",
        "status": "PROVEN (format). CONFLICT with both emulators' decoding (see differences)"
      },
      {
        "offset": "4",
        "iox": "504",
        "access": "read",
        "name": "Read Status Register",
        "meaning": "Status word, bit table below. ND-100: also re-starts the two-access address sequence.",
        "source": "RC: RC:319-347 (bit 4 computed from bits 5-11 at read time); NX: NX device_cdc.c:181-185; SINTRAN: none; manual: [HAWK-N10] 1.1 line 251, 6 lines 1591-1615; [CART-N10] 5.2.3; [IO-100] B.4 p.190",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "offset": "5",
        "iox": "505",
        "access": "write",
        "name": "Load Control Word",
        "meaning": "Control word, bit table below; a word with bit 2 (activate) starts the transfer.",
        "source": "RC: RC:390-482; NX: NX device_cdc.c:254-287; SINTRAN: none; manual: [HAWK-N10] 1.1 line 252, 7; [CART-N10] 5.1.3; [IO-100] B.4 p.189",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "offset": "6",
        "iox": "506",
        "access": "read",
        "name": "Seek Instruction / Read Block Address",
        "meaning": "Normal use: starts a seek to the cylinder in the block address register for the unit in the control word; afterwards another unit may be selected ([CART-N10] p.19 lines 591-599). With control word bit 3 (test mode) set, returns the last loaded block address (\"maintenance only\"). [IO-100] calls it only \"Read Block Address\".",
        "source": "RC: RC:348-351 always returns the block address (15 bits), test mode not checked, no seek; NX: NX device_cdc.c:205-216 test mode -> block address; otherwise returns the status word (EMULATOR-ONLY choice; \"TSS's XDISK does exactly this\"); SINTRAN: none; manual: [HAWK-N10] 1.1 line 253, 1.2 lines 264-271; [CART-N10] lines 342-346, 591-599; [IO-100] p.189",
        "confidence": "proven",
        "status": "PROVEN (manual). CONFLICT: RC ignores test-mode gate; value returned for a plain seek is not stated by any manual (NX's status return is EMULATOR-ONLY)"
      },
      {
        "offset": "7",
        "iox": "507",
        "access": "write",
        "name": "Load Word Count Register",
        "meaning": "Number of words; min 200 (one sector, 128 dec words), max 6000 (one track, 24 dec sectors). Counts down per word; transfer ends at word count 0 plus next sector pulse.",
        "source": "RC: RC:483-485 (no limit check); NX: NX device_cdc.c:250-252 (no limit check); SINTRAN: none; manual: [HAWK-N10] 1.1 line 254-256, 6.1.13; [CART-N10] 5.1.4 lines 465-475; [IO-100] p.188 says max \"25 sectors\" (CONFLICT inside the manuals, probably OCR or print error; the others say 24 dec)",
        "confidence": "proven",
        "status": "PROVEN"
      }
    ],
    "bits": [
      {
        "register": "unknown",
        "bit": "0",
        "name": "Enable interrupt on device ready for transfer",
        "meaning": "Sets the \"Device Interrupt Enable\" flip-flop; device interrupt on Busy -> not Busy. Read back as SB0.",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 7.1.1, 5 lines 1283-1309; [CART-N10] p.14; [IO-100] p.189. RC:432-435 copies to status bit 0, and RC:448-451 raises the interrupt AT ONCE when this bit goes 0 -> 1 (not on completion). NX: stored in control only, status bit 0 never set, completion interrupt raised always (device_cdc.c:258-267, :475).",
        "confidence": "proven",
        "status": "PROVEN. CONFLICT: RC's immediate interrupt is not in the manual; NX ignores the enable"
      },
      {
        "register": "unknown",
        "bit": "1",
        "name": "Enable interrupt on errors",
        "meaning": "Sets \"Error Interrupt Enable\"; error interrupt when SB4 sets. Read back as SB1.",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 7.1.2, 5.2; RC:437-440; NX not used",
        "confidence": "proven",
        "status": "PROVEN. NX CONFLICT (never gates, never shown in SB1)"
      },
      {
        "register": "unknown",
        "bit": "2",
        "name": "Activate device",
        "meaning": "Sets Busy, starts 300 ms time-out one-shot, starts seek + transfer.",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 7.1.3 lines ~2393-2400, 3.1 lines 721-728; RC:443-446, 478-481 (also CLEARS Busy when a control word without bit 2 is written - not stated in any manual, EMULATOR-ONLY); NX device_cdc.c:256-268",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "3",
        "name": "Test mode",
        "meaning": "Maintenance: controller works without a drive; a Read Transfer returns even words 125252 and odd words 052525; block address must be 125252. Enables IOX 506 read-back.",
        "access": "unknown",
        "source": "sources: [CART-N10] p.14 lines 402-409; [HAWK-N10] 7.1.4 (lines ~2480-2720, block address 125252 at lines 2687-2718), 1.2. RC: not implemented (RC:108-109, TestMode defined RC:216 but never used). NX: implemented for read (device_cdc.c:337-357)",
        "confidence": "proven",
        "status": "PROVEN. RC missing"
      },
      {
        "register": "unknown",
        "bit": "4",
        "name": "Device clear",
        "meaning": "Clears SB10, SB11, SB12, Device Request and Busy; resets both interrupt enables; commands Return-to-Zero seek if a time-out happened.",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 7.1.5 line 2747, 5 lines 1286-1295. RC:454-462 clears core/block address, word count, SB7, SB10, SB4 and sets SB3 (does NOT clear SB11 or SB12; clears SB7 and registers, which the manual does not list). NX device_cdc.c:269-286 clears SB2, SB4-SB11, SB13 (not SB12), only when bit 2 is not also set",
        "confidence": "proven",
        "status": "PROVEN (manual). CONFLICT: both emulators clear a different set of bits than the manual"
      },
      {
        "register": "unknown",
        "bit": "5",
        "name": "Address bit 16 (NORD-10) / Not assigned (ND-100)",
        "meaning": "NORD-10: memory address bit 16; one transfer must stay in one 64K bank. ND-100 3004: not assigned (24-bit address via two IOX 501).",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 7.1.6; [CART-N10] p.14; [IO-100] p.189 \"5 Not assigned\". RC:464 (address bits). RC:466 ALSO uses bits 5-6 as the unit number (bug, see 9-10). NX device_cdc.c:85",
        "confidence": "proven",
        "status": "PROVEN per generation. CONFLICT between NORD-10 and ND-100 manuals; both emulators follow NORD-10"
      },
      {
        "register": "unknown",
        "bit": "6",
        "name": "Address bit 17 (NORD-10) / Not assigned (ND-100)",
        "meaning": "as bit 5",
        "access": "unknown",
        "source": "sources: same",
        "confidence": "unknown",
        "status": "same"
      },
      {
        "register": "unknown",
        "bit": "7",
        "name": "Not assigned (NORD-10) / Marginal recovery (ND-100)",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 7 table; [CART-N10] \"7-8 Not assigned\"; [IO-100] p.189 \"7 Marginal recovery\"",
        "confidence": "proven",
        "status": "PROVEN per generation; CONFLICT between generations. Neither emulator uses it"
      },
      {
        "register": "unknown",
        "bit": "8",
        "name": "Not assigned",
        "access": "unknown",
        "source": "sources: all three manuals",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "9-10",
        "name": "Unit select",
        "meaning": "00 unit 0, 01 unit 1, 10 unit 2, 11 unit 3 (bit 10 high). One unit is always selected.",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 7.1.8 lines 2932-2945, 1.2 lines 293-300; [CART-N10] p.14-15; [IO-100] p.189. RC:466 reads the unit from bits 5-6 ((value >> 5) & 3) - wrong bits, the RC comment at RC:401-415 itself says 9-10. NX ignores unit select (field defined device_cdc.h:129, never used)",
        "confidence": "proven",
        "status": "PROVEN. CONFLICT: RC bug; NX has one unit only"
      },
      {
        "register": "unknown",
        "bit": "11-12",
        "name": "Device operation",
        "meaning": "00 read transfer (M0), 01 write transfer (M1), 10 read parity (M2, no data to memory, check-word test, sets SB9), 11 compare test (M3, disc vs memory bit by bit, sets SB10).",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 7.1.9 lines 2958-2966; [CART-N10] p.15 lines 430-453; [IO-100] p.189. RC:467 (value >> 11) & 3; NX device_cdc.h:130, device_cdc.c:304",
        "confidence": "proven",
        "status": "PROVEN; both emulators match"
      },
      {
        "register": "unknown",
        "bit": "13",
        "name": "Marginal recovery (NORD-10 sec. 7) / Not assigned",
        "access": "unknown",
        "source": "sources: [HAWK-N10] section 7 table and TOC 7.5.1 \"CW13 - Marginal Recovery\", signal MARG \"initiated from CW13\" (signal list); but [HAWK-N10] 1.2 table (line 289-290) says 13 not assigned and 14 marginal recovery; [CART-N10] \"13-14 Not assigned\"; [IO-100] \"13 Not assigned\"",
        "confidence": "unknown",
        "status": "CONFLICT inside [HAWK-N10]: 3 places say CW13, section 1.2 says CW14. RC:225 uses bit 14 (from section 1.2) and does nothing with it"
      },
      {
        "register": "unknown",
        "bit": "14",
        "name": "Not assigned (or Marginal recovery per [HAWK-N10] 1.2)",
        "access": "unknown",
        "source": "sources: as above",
        "confidence": "unknown",
        "status": "CONFLICT (see 13)"
      },
      {
        "register": "unknown",
        "bit": "15",
        "name": "Write format",
        "meaning": "With the FORMAT switch on (on card 1107 in NORD-10) and a write transfer: writes the address tags of all 30 octal sectors of a track from memory; word count 30. Also read back as SB15. Signal list: DHS1 \"Head select one (CW15)\".",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 7.5.3, 6.1.16; [CART-N10] p.16 lines 461-463; [IO-100] p.189. RC:469-473 sets SB15; RC:613-616 only logs, writes nothing. NX: field only (device_cdc.h:132), not implemented, SB15 never set",
        "confidence": "proven",
        "status": "PROVEN. Both emulators: not implemented"
      },
      {
        "register": "unknown",
        "bit": "0",
        "name": "Ready for transfer, interrupt enabled",
        "meaning": "State of Device Interrupt Enable FF (CW0).",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.1; [CART-N10] p.17; [IO-100] p.190. RC:432-435 (and cleared by IDENT RC:287-291). NX never set",
        "confidence": "proven",
        "status": "PROVEN. NX CONFLICT"
      },
      {
        "register": "unknown",
        "bit": "1",
        "name": "Error interrupt enabled",
        "meaning": "State of Error Interrupt Enable FF (CW1).",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.2; RC:437-440; NX never set",
        "confidence": "proven",
        "status": "PROVEN. NX CONFLICT"
      },
      {
        "register": "unknown",
        "bit": "2",
        "name": "Device active (Busy)",
        "meaning": "Set by CW2; cleared at end of operation (word count 0 + next sector pulse), by device clear, or by time-out / errors (SB5-SB8).",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.3, 5.1 lines 1488-1553; [CART-N10] 5.4.3 (BSKP ZERO bit 2 to wait). RC:443-446, ReadEnd RC:691-696; NX device_cdc.c:330, :451",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "3",
        "name": "Device ready for transfer (N10 Hawk, ND-100) / Device finished ([CART-N10])",
        "meaning": "Set when the previous operation is finished (\"FINISHED\"); cleared by device clear per [HAWK-N10] 6.1.4 (the OCR text there is confused: it writes \"SB2 = (Busy -> not Busy) x Action\").",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.4; [CART-N10] line 518; [IO-100] p.190. RC: set at reset and device clear (RC:282, 461), never cleared. NX: set at end (device_cdc.c:454), never cleared except reset",
        "confidence": "proven",
        "status": "PROVEN (name). Clearing rule doubtful OCR; both emulators keep it at 1"
      },
      {
        "register": "unknown",
        "bit": "4",
        "name": "Inclusive OR of errors (SB5-SB11)",
        "meaning": "Error interrupt source; check after completion: 0 = good transfer.",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.5, 5.2; [CART-N10] p.19-20. RC:340-346 computed on read; NX set by engine",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "5",
        "name": "Write protect violate",
        "meaning": "Write to a protected plate. [CART-N10] p.21: \"The protect bit in the status word does not work with Hawk disc units.\"",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.6; [CART-N10] p.19, p.21. Neither emulator ever sets it",
        "confidence": "proven",
        "status": "PROVEN. CONFLICT inside manuals about whether it works on Hawk"
      },
      {
        "register": "unknown",
        "bit": "6",
        "name": "Time out",
        "meaning": "Busy for more than 300 ms (one-shot on 1037); also set for a nonexistent track; causes Return-to-Zero seek.",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.7; [CART-N10] p.18. Never set by either emulator",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "7",
        "name": "Hardware error (N10) / Missing clock, Disk fault, Seek error (ND-100)",
        "meaning": "Seek error or fault from the drive (SB6 together with SB7 = seek error; SB7 alone = fault).",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.8, 5.1; [IO-100] p.190. RC sets it on host storage failure (RC:592, 635, 659); NX never",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "8",
        "name": "Address mismatch",
        "meaning": "Address read from disk in phase 2 is not the block address register.",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.9; [CART-N10] p.18. RC never; NX sets it for out-of-range image access and for a wrong test block (device_cdc.c:351, 364, EMULATOR-ONLY use)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "9",
        "name": "Parity error (Read parity error)",
        "meaning": "Check word mismatch on address or data.",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.10; [CART-N10] p.18. Never set by either",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "10",
        "name": "Compare error",
        "meaning": "Mismatch during compare test (M3).",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.11; RC:674; NX device_cdc.c:417",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "11",
        "name": "Missing clock(s) / DMA channel error / Missing read clocks / DMA error",
        "meaning": "Missing clock in phase 5 (one-shot; the OCR prints \"400ms\" data cell and \"600ms\" one-shot, the unit is doubtful). Names differ per manual.",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.12; [CART-N10] p.18; [IO-100] p.190 \"DMA error\". Never set",
        "confidence": "proven",
        "status": "PROVEN (names differ)"
      },
      {
        "register": "unknown",
        "bit": "12",
        "name": "Transfer complete",
        "meaning": "Word count 0 and next sector pulse. Cleared by device clear.",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.13, 7.1.5; RC:693 (cleared at start RC:571); NX device_cdc.c:453",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "13",
        "name": "Transfer on",
        "meaning": "Read or write gate active. ([HAWK-N10] heading 6.1.14 misprints it as \"SB14\".)",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.14; [CART-N10] p.18. RC:587, 619, cleared RC:694; NX :331, :452",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "14",
        "name": "On cylinder",
        "meaning": "Heads have reached the last cylinder given; driver checks it before a transfer.",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.15; [CART-N10] p.17, p.19. RC always 1 (RC:294, 476, 582); NX always 1 (device_cdc.c:535)",
        "confidence": "proven",
        "status": "PROVEN"
      },
      {
        "register": "unknown",
        "bit": "15",
        "name": "Bit 15 loaded by previous control word",
        "meaning": "Copy of CW15 (write format).",
        "access": "unknown",
        "source": "sources: [HAWK-N10] 6.1.16. RC:469-473; NX never set",
        "confidence": "proven",
        "status": "PROVEN. NX missing"
      }
    ],
    "facts": [
      {
        "text": "Research summary row: 3004 10 MB (Hawk/CDC) disk; IOX at the default setting 500 / 510; ident 1 / 5; level 11; DMA yes; RetroCore NDBusDiscControllerHawk (only tests create it); nd100x cdc (only with --cdc=)",
        "source": "the detailed tables below",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3004; part no: 322604 (manual ID); pcb.json title: not found in pcb.json (searched number 3004 in pcb-all.tsv)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "nd100x NX/cdc/device_cdc.h/.c: CDC 9427 cartridge disc, written from ND-11.008.01 (NORD-10). 500-507, ident 1, level 11. Added only when configured. RetroCore: not found as a CDC class (RetroCore has HAWK etc., not in this group).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "CDCMAN: \"Read Core Address IOX 500\" (line 336); \"The disc interrupt level is 11 and the ident number for the first disc system is 1\" (line 623). PROVEN for NORD-10.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "IOS App. A: Disk 1 500-507 level 11 ident 1; Disk 2 510-517 ident 5. IOS C.4 / FD D.2: card 3004, thumbwheel 0 = 500 ident 1, thumbwheel 1 = 510 ident 5. PROVEN.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "nd100x registers: 500 RCA (read core address, two reads), 501 LCA (load core address), 502 RSECT (sector counter), 503 LBA (block address), 504 RST (status), 505 LCW (control, starts the transfer), 506 SEEK (block address in test mode), 507 LWC (word count). Control bits: 0 interrupt on ready, 1 interrupt on error, 2 activate, 3 test, 4 clear, 5-6 address bits 16-17, 9-10 unit, 11-12 operation, 15 write format. Status bits 0-15 (bit 2 active, 4 error OR, 14 on cylinder, ...). These follow CDCMAN; bit-by-bit check against CDCMAN not done in this group (not verified). nd100x supports only thumbwheel 0 (510/ident 5 not found in the code as read).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "NORD-10 disc cards 1036-1039 are in pcb.json; their link to 500 is not verified (CDCMAN as searched gives no card number).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Documents: CDCMAN; IOS C.4, B.4 (6138); FD D.2.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-100: card 3004. [IO-100] C.4 line 6487 \"SWITCHES ON THE 10MB DISK MODULE (3004)\"; [FD-100] D.2 line 10529 \"SWITCH AND INDICATORS ON THE 10MB DISK CONTROLLER (3004)\". PROVEN. The name \"Hawk\" is NOT used for 3004 in either manual; the tie to Hawk is only that it has the same IOX block (500-507 / 510-517), ident codes (1 / 5), level 11 and the same register list as the NORD-10 Hawk controller (compare [IO-100] B.4 with [HAWK-N10] 1.1). The register map is the same; some control-word bits differ (see the bit table).",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "NORD-10: a set of cards. [HAWK-N10] card position table under \"DISK CONTROL EK 2411\", just before Appendix D (lines 4100-4108) and Appendix E (line ~3238-3250): position 32 Transceiver 1036, 31 Timing 1039, 30 Sequence 1107, 29 Reg. 1013, 28 Control 1037, 27 DMA 1014; Appendix E adds 1022 \"Bus control\". PROVEN. (Figure 7.9 at line 3224 also prints 1012, 1021, 1023, 1024, 1027, 1029, 1032, 1038 - that figure is a garbled OCR of a drawing; I do not tie those cards to the controller.)",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "card number: 3004; ND part number(s): not found; pcb.json title: not found in pcb.json (searched number 3004, part 322604, titles \"10 MB\", \"10MB\", \"Disk Mod\", \"cartridge\", \"Hawk\" in pcb.json and pcb-all.tsv (kept outside the repository)); ndSystem: 100; tie to this controller: PROVEN by [IO-100] C.4 and [FD-100] D.2",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card number: 1036; ND part number(s): 322035; pcb.json title: Disc Transceiver; ndSystem: 10; photos present/total: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322035.html; tie to this controller: PROVEN [HAWK-N10] position table + App. E",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card number: 1039; ND part number(s): 322038; pcb.json title: Disc Timing; ndSystem: 10; photos present/total: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322038.html; tie to this controller: PROVEN [HAWK-N10] position table + App. E",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card number: 1107; ND part number(s): 322333; pcb.json title: Disc Sequence; ndSystem: 10; photos present/total: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322333.html; tie to this controller: PROVEN [HAWK-N10] position table + App. E",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card number: 1037; ND part number(s): 322036; pcb.json title: Disc Control; ndSystem: 10; photos present/total: 8/8; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322036.html; tie to this controller: PROVEN [HAWK-N10] position table + App. E",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card number: 1013; ND part number(s): 322012; pcb.json title: Device Registers; ndSystem: 10; photos present/total: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322012.html; tie to this controller: PROVEN [HAWK-N10] position table + App. E (\"Reg.\", \"Device Registers\")",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card number: 1014; ND part number(s): 322013; pcb.json title: DMA Registers; ndSystem: 10; photos present/total: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322013.html; tie to this controller: PROVEN [HAWK-N10] position table + App. E",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card number: 1022; ND part number(s): 322021; pcb.json title: Bus Control; ndSystem: 10; photos present/total: 6/6; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322021.html; tie to this controller: PROVEN [HAWK-N10] App. E and signal list (CLINT, DEQL, LEV11 originate on 1022, lines ~3780-3860)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card number: 1038; ND part number(s): 322037; pcb.json title: Disc Sequence; ndSystem: 10; photos present/total: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322037.html; tie to this controller: NOT tied: the manual's sequence card is 1107; 1038 appears only in the garbled figure 7.9. pcb.json gives 1038 and 1107 the same title. Whether 1038 is an older sequence card for this controller: not verified.",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "RetroCore: class NDBusDiscControllerHawk in RC (whole file 1-698). It is NOT wired into the ND-100 machine. ND100Machine.cs:567-570 maps the device name \"HAWK\" to new NDBusDiscControllerSMD(ControllerType.SMD_10MHZ_CONTR, ...) (an SMD controller at 1540+, NDBusDiscControllerSMD.cs:916-942), so \"HAWK\" in RetroCore gives an SMD card, not this register map. The only places that create NDBusDiscControllerHawk are the tests Emulated.Tests.ND100\\ControllerDiscHawk\\TestNDBusDiscControllerHawk.cs:54 and :247. ND100Machine.cs:327-333 would register it as hawk{n} if it were ever on the bus. The file header says \"ND-100 10 MB Disk Controller, Implemented from ND-11.010.01_NORD-10_HAWK_DISK_CONTROLLER\" (RC:22-23), i.e. it follows the NORD-10 manual, not the ND-100 3004 specification.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "nd100x: no device called Hawk, but src/devices/cdc/ is this controller: device_cdc.h:9-14 \"CDC / NCR cartridge system-disc controller for NORD TSS (IOX 500-507) ... the 'cartridge disc' controller (CDC 9427 'Hawk') ... IDENT code 01, interrupt level 11\". Created by devicemanager.c:527-533 (DEVICE_TYPE_CDC), added only when --cdc=FILE is given (frontend/nd100x/nd100x.c:516-524, config.c:104). Thumbwheel 0 only (device_cdc.c:801-813). nd100x refuses to fit it together with the Winchester card because both answer 500-507 (devicemanager.c:607-628). nd100x models it from [CART-N10] and tests it against the NORD TSS driver (TSS1.SYMB / TSS2.SYMB - not checked by me).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "RetroCore class is never put on the ND-100 bus; \"HAWK\" makes an SMD card at 1540 (ND100Machine.cs:567-570). nd100x has a working device (DEVICE_TYPE_CDC, --cdc=FILE), thumbwheel 0 only.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Unit select: RC reads bits 5-6 (RC:466), manual says 9-10. NX ignores the unit.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Block address decoding: manual: sector bits 0-4 (24 dec sectors 0-27 octal per track), S bit 5, cylinder bits 6-14 (408 dec cylinders), D bit 15; heads HS0 = S, HS1 = D ([HAWK-N10] figure 3.1, signal list \"DHS0/DHS1\"). RC: drops bit 15 (RC:387), takes cylinder from bits 8-14 only (RC:532, 7 bits - wrong), 30 dec sectors per track (RC:491; manual says 24 dec = 30 octal), 1 head (RC:492), so LBA = (cyl + S) * 30 + sector (RC:508) - overlapping blocks. NX: no CHS at all, the block address is a linear sector number (device_cdc.c:70-73) because the NORD TSS driver it serves converts first (device_cdc.h:294-304, nd100x claim, not checked).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Memory address width: NORD-10 18 bits (CW5-6); ND-100 3004 24 bits through two IOX 500 / two IOX 501 ([IO-100] B.4). RC: NORD-10 only. NX: NORD-10 write, ND-100 two-read. Neither models the 3004 two-write load.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Control word bits 5-7, 13-14 differ between [HAWK-N10] 1.2, [HAWK-N10] 7, [CART-N10] and [IO-100]; see bit table.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Interrupt gating: RC raises an interrupt as soon as CW0 is set (RC:448-451) and on completion only if CW0 (RC:695); errors interrupt only if CW1. NX always interrupts on completion. Manual: completion interrupt only if CW0, error interrupt only if CW1.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Test mode: NX implements the 125252/052525 read; RC does not.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Not implemented in either: write format, read parity check (both just complete), time-out, write protect, address mismatch from disk, parity, missing clock, sector counter rotation, seek via IOX 506, word count limits.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "RC Compare reads memory without address bits 16-17 (RC:669), unlike read/write (RC:602, 625).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-11.010.01 \"NORD-10/HAWK Disk Controller\" (03/76): whole manual; registers 1.1 (p.1-1), status 6 (p.6-1 to 6-11), control word 7 (p.7-1 to 7-23), interrupts 5 (p.5-1 to 5-6), block address 3.1 (p.3-2), card layout Appendix B and E.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-11.008.01 Rev. A \"Cartridge Disc System for NORD-10\" (also ND-11.008.01A December 1973 copy in the same folder, not read): programming specification, pages 10-21.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-06.016.01 \"NORD-100 Input/Output System\": B.4 pages 188-190 (ND-100 register map, two-access address, control/status words), C.4 (card 3004 thumbwheel), device table page 164.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-06.015.02 \"ND-100 Functional Description\": D.2 (card 3004 thumbwheel and LEDs: Error, Op.Ind, Compare, Parity, Write, Read).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-11.009.01 \"HAWK Disk System\": the CDC 9427H drive and its interface signals (table 4.2 lists controller card types 1036, 1039, 1107 as signal ends); no programming data.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "ND-60230-5 SINTRAN III K-version release information, 1.3: 10 MB discs dropped from VSX K.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Not an ND document: RetroCore Emulated.HW\\ND\\CPU\\NDBUS\\DiscTypes.md:232 (DISC-10MB-n = \"ND511 disk unit CDC 9427 HAWK (2x5 Mbyte)\") - EMULATOR-ONLY note, source not given.",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      }
    ],
    "conflicts": [
      {
        "what": "register 0 Read Core (Memory) Address",
        "sides": [
          {
            "text": "PROVEN (N10 16-bit; ND-100 two-read). CONFLICT: RC = NORD-10 form only; NX = two-read form; RC: RC:313-315 returns low 16 bits of coreAddress; no two-read form; bits 16-17 not returned; NX: NX device_cdc.c:187-199 two-read form (low 16 then high 8); RST resets the phase (:184), LCA and device clear also reset it (:243, :285); SINTRAN: none (no driver); manual: [HAWK-N10] 1.1 line 247; [CART-N10] 5.2.1 lines 479-489; [IO-100] B.4 line 6146 and footnote",
            "source": "RC: RC:313-315 returns low 16 bits of coreAddress; no two-read form; bits 16-17 not returned; NX: NX device_cdc.c:187-199 two-read form (low 16 then high 8); RST resets the phase (:184), LCA and device clear also reset it (:243, :285); SINTRAN: none (no driver); manual: [HAWK-N10] 1.1 line 247; [CART-N10] 5.2.1 lines 479-489; [IO-100] B.4 line 6146 and footnote",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "register 1 Load Core (Memory) Address",
        "sides": [
          {
            "text": "PROVEN. CONFLICT for ND-100 card 3004: both emulators use the NORD-10 single write, [IO-100] says two writes; RC: RC:368-370 one 16-bit write; NX: NX device_cdc.c:235-244 one 16-bit write (deliberately not the ND-100 two-write form, device_cdc.h:316-325); SINTRAN: none; manual: [HAWK-N10] 1.1 line 248; [CART-N10] 5.1.1; [IO-100] B.4 line 6152",
            "source": "RC: RC:368-370 one 16-bit write; NX: NX device_cdc.c:235-244 one 16-bit write (deliberately not the ND-100 two-write form, device_cdc.h:316-325); SINTRAN: none; manual: [HAWK-N10] 1.1 line 248; [CART-N10] 5.1.1; [IO-100] B.4 line 6152",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "register 3 Load Block Address",
        "sides": [
          {
            "text": "PROVEN (format). CONFLICT with both emulators' decoding (see differences); RC: RC:371-389 stores value & 077777 (bit 15 dropped) and fixedDrive (never used); NX: NX device_cdc.c:246-248 stores the whole word but treats it as a linear 256-word sector number (device_cdc.c:70-73, :305-306); SINTRAN: none; manual: [HAWK-N10] 3.1 lines 700-727 (figure 3.1); [CART-N10] 3.1 lines ~228-245",
            "source": "RC: RC:371-389 stores value & 077777 (bit 15 dropped) and fixedDrive (never used); NX: NX device_cdc.c:246-248 stores the whole word but treats it as a linear 256-word sector number (device_cdc.c:70-73, :305-306); SINTRAN: none; manual: [HAWK-N10] 3.1 lines 700-727 (figure 3.1); [CART-N10] 3.1 lines ~228-245",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "register 6 Seek Instruction / Read Block Address",
        "sides": [
          {
            "text": "PROVEN (manual). CONFLICT: RC ignores test-mode gate; value returned for a plain seek is not stated by any manual (NX's status return is EMULATOR-ONLY); RC: RC:348-351 always returns the block address (15 bits), test mode not checked, no seek; NX: NX device_cdc.c:205-216 test mode -> block address; otherwise returns the status word (EMULATOR-ONLY choice; \"TSS's XDISK does exactly this\"); SINTRAN: none; manual: [HAWK-N10] 1.1 line 253, 1.2 lines 264-271; [CART-N10] lines 342-346, 591-599; [IO-100] p.189",
            "source": "RC: RC:348-351 always returns the block address (15 bits), test mode not checked, no seek; NX: NX device_cdc.c:205-216 test mode -> block address; otherwise returns the status word (EMULATOR-ONLY choice; \"TSS's XDISK does exactly this\"); SINTRAN: none; manual: [HAWK-N10] 1.1 line 253, 1.2 lines 264-271; [CART-N10] lines 342-346, 591-599; [IO-100] p.189",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 0 of unknown (Enable interrupt on device ready for transfer)",
        "sides": [
          {
            "text": "PROVEN. CONFLICT: RC's immediate interrupt is not in the manual; NX ignores the enable; sources: [HAWK-N10] 7.1.1, 5 lines 1283-1309; [CART-N10] p.14; [IO-100] p.189. RC:432-435 copies to status bit 0, and RC:448-451 raises the interrupt AT ONCE when this bit goes 0 -> 1 (not on completion). NX: stored in control only, status bit 0 never set, completion interrupt raised always (device_cdc.c:258-267, :475).",
            "source": "sources: [HAWK-N10] 7.1.1, 5 lines 1283-1309; [CART-N10] p.14; [IO-100] p.189. RC:432-435 copies to status bit 0, and RC:448-451 raises the interrupt AT ONCE when this bit goes 0 -> 1 (not on completion). NX: stored in control only, status bit 0 never set, completion interrupt raised always (device_cdc.c:258-267, :475).",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 1 of unknown (Enable interrupt on errors)",
        "sides": [
          {
            "text": "PROVEN. NX CONFLICT (never gates, never shown in SB1); sources: [HAWK-N10] 7.1.2, 5.2; RC:437-440; NX not used",
            "source": "sources: [HAWK-N10] 7.1.2, 5.2; RC:437-440; NX not used",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 4 of unknown (Device clear)",
        "sides": [
          {
            "text": "PROVEN (manual). CONFLICT: both emulators clear a different set of bits than the manual; sources: [HAWK-N10] 7.1.5 line 2747, 5 lines 1286-1295. RC:454-462 clears core/block address, word count, SB7, SB10, SB4 and sets SB3 (does NOT clear SB11 or SB12; clears SB7 and registers, which the manual does not list). NX device_cdc.c:269-286 clears SB2, SB4-SB11, SB13 (not SB12), only when bit 2 is not also set",
            "source": "sources: [HAWK-N10] 7.1.5 line 2747, 5 lines 1286-1295. RC:454-462 clears core/block address, word count, SB7, SB10, SB4 and sets SB3 (does NOT clear SB11 or SB12; clears SB7 and registers, which the manual does not list). NX device_cdc.c:269-286 clears SB2, SB4-SB11, SB13 (not SB12), only when bit 2 is not also set",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 5 of unknown (Address bit 16 (NORD-10) / Not assigned (ND-100))",
        "sides": [
          {
            "text": "PROVEN per generation. CONFLICT between NORD-10 and ND-100 manuals; both emulators follow NORD-10; sources: [HAWK-N10] 7.1.6; [CART-N10] p.14; [IO-100] p.189 \"5 Not assigned\". RC:464 (address bits). RC:466 ALSO uses bits 5-6 as the unit number (bug, see 9-10). NX device_cdc.c:85",
            "source": "sources: [HAWK-N10] 7.1.6; [CART-N10] p.14; [IO-100] p.189 \"5 Not assigned\". RC:464 (address bits). RC:466 ALSO uses bits 5-6 as the unit number (bug, see 9-10). NX device_cdc.c:85",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 7 of unknown (Not assigned (NORD-10) / Marginal recovery (ND-100))",
        "sides": [
          {
            "text": "PROVEN per generation; CONFLICT between generations. Neither emulator uses it; sources: [HAWK-N10] 7 table; [CART-N10] \"7-8 Not assigned\"; [IO-100] p.189 \"7 Marginal recovery\"",
            "source": "sources: [HAWK-N10] 7 table; [CART-N10] \"7-8 Not assigned\"; [IO-100] p.189 \"7 Marginal recovery\"",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 9-10 of unknown (Unit select)",
        "sides": [
          {
            "text": "PROVEN. CONFLICT: RC bug; NX has one unit only; sources: [HAWK-N10] 7.1.8 lines 2932-2945, 1.2 lines 293-300; [CART-N10] p.14-15; [IO-100] p.189. RC:466 reads the unit from bits 5-6 ((value >> 5) & 3) - wrong bits, the RC comment at RC:401-415 itself says 9-10. NX ignores unit select (field defined device_cdc.h:129, never used)",
            "source": "sources: [HAWK-N10] 7.1.8 lines 2932-2945, 1.2 lines 293-300; [CART-N10] p.14-15; [IO-100] p.189. RC:466 reads the unit from bits 5-6 ((value >> 5) & 3) - wrong bits, the RC comment at RC:401-415 itself says 9-10. NX ignores unit select (field defined device_cdc.h:129, never used)",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 13 of unknown (Marginal recovery (NORD-10 sec. 7) / Not assigned)",
        "sides": [
          {
            "text": "CONFLICT inside [HAWK-N10]: 3 places say CW13, section 1.2 says CW14. RC:225 uses bit 14 (from section 1.2) and does nothing with it; sources: [HAWK-N10] section 7 table and TOC 7.5.1 \"CW13 - Marginal Recovery\", signal MARG \"initiated from CW13\" (signal list); but [HAWK-N10] 1.2 table (line 289-290) says 13 not assigned and 14 marginal recovery; [CART-N10] \"13-14 Not assigned\"; [IO-100] \"13 Not assigned\"",
            "source": "sources: [HAWK-N10] section 7 table and TOC 7.5.1 \"CW13 - Marginal Recovery\", signal MARG \"initiated from CW13\" (signal list); but [HAWK-N10] 1.2 table (line 289-290) says 13 not assigned and 14 marginal recovery; [CART-N10] \"13-14 Not assigned\"; [IO-100] \"13 Not assigned\"",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 14 of unknown (Not assigned (or Marginal recovery per [HAWK-N10] 1.2))",
        "sides": [
          {
            "text": "CONFLICT (see 13); sources: as above",
            "source": "sources: as above",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 0 of unknown (Ready for transfer, interrupt enabled)",
        "sides": [
          {
            "text": "PROVEN. NX CONFLICT; sources: [HAWK-N10] 6.1.1; [CART-N10] p.17; [IO-100] p.190. RC:432-435 (and cleared by IDENT RC:287-291). NX never set",
            "source": "sources: [HAWK-N10] 6.1.1; [CART-N10] p.17; [IO-100] p.190. RC:432-435 (and cleared by IDENT RC:287-291). NX never set",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 1 of unknown (Error interrupt enabled)",
        "sides": [
          {
            "text": "PROVEN. NX CONFLICT; sources: [HAWK-N10] 6.1.2; RC:437-440; NX never set",
            "source": "sources: [HAWK-N10] 6.1.2; RC:437-440; NX never set",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "bit 5 of unknown (Write protect violate)",
        "sides": [
          {
            "text": "PROVEN. CONFLICT inside manuals about whether it works on Hawk; sources: [HAWK-N10] 6.1.6; [CART-N10] p.19, p.21. Neither emulator ever sets it",
            "source": "sources: [HAWK-N10] 6.1.6; [CART-N10] p.19, p.21. Neither emulator ever sets it",
            "confidence": "unknown"
          }
        ]
      },
      {
        "what": "difference: Sector size: manual 128 words (2048 bits data field, [HAWK-N10] figure 3.2; [CAR",
        "sides": [
          {
            "text": "Sector size: manual 128 words (2048 bits data field, [HAWK-N10] figure 3.2; [CART-N10]). RC 256 bytes = 128 words (RC:566) - matches. NX 256 words per sector (device_cdc.h:230) - CONFLICT with the manual (nd100x says it follows TSS's 256-word transfers).",
            "source": "research notes",
            "confidence": "unknown"
          }
        ]
      }
    ],
    "note": "Some research sections cover several cards; their rows are copied into each card's file. Read the row's own note to see which card it is for."
  }
}
