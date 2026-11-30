# io-devices.json compared with the ND-100 card files (2026-11-30)

The owner's device list `nd100-definitions specs/io-devices.json` (kept in its own repository,
read only here) holds 11 device types with registers and bits and 37 device instances with an
octal IOX range, interrupt level and ident. It names no source for any fact, so in the card
files its facts carry the confidence `unsourced` (below ND manuals, SINTRAN and emulator code,
above only `unknown`; [CARD-LIBRARY.md](CARD-LIBRARY.md), "Trust order") and the source
"nd100-definitions specs/io-devices.json (no source given)".

How it was done:

1. Each instance was tied to card files by its IOX range only (a type can sit on several cards).
2. Every register, bit, direction, address, level and ident was compared with what the card file
   says, by reading both side by side (not by searching).
3. A disagreement is written into the card file as an `io.conflicts` entry whose `what` starts
   with `io-devices.json:`, with our side (its source and confidence) and the io-devices side.
   Nothing in our files was overwritten or removed.
4. A fact our file lacks, or marks `unknown`, was added with the `unsourced` mark and the status
   "ADDED 2026-11-30 from io-devices.json". Where an ND manual in NDInsight covers it, the manual
   was read: it agreed and the fact was added as `proven` from the manual, or it disagreed and
   the fact became a conflict.
5. Each changed file also lists io-devices.json in `io.documents`.

Manuals read (NDInsight `Reference-Manuals`): ND-06.015.02 ND-100 Functional Description
(6.9.1 console, 6.9.2 real-time clock, the device table in the appendix), ND-06.016.01 NORD-100
Input Output System (Appendix A), ND-30.013.02 Test Micro Program Descriptions for ND-500
(3.1, 3.2, 3.14), ND-12.055.1 Ethernet II Controller (pages 44-45).

## Totals

| | Count |
|---|---|
| Instances tied to a card file | 27 of 37 |
| Instances with no card file (RTC2, RTC3, PTR1, PTR2, LP1-LP6) | 10 |
| Instances whose range, level and ident all agree with the card file | 26 of 27 (SMD3 ident differs) |
| Facts added (unique) | 77: 65 `unsourced`, 12 `proven` (ND-500 status bits, from ND-30.013.02) |
| Conflicts (unique) | 26 |
| Entries written over all files (families share copies) | 86 added, 52 conflicts, in 23 files |

Registers and bits that agree are counted per device below.

## Per device

### Real-time clock (rtc) - 3002, 3033, 3095, 3202 (built into the CPU)

- **RTC1 10-13, level 13, ident 1**: matches 3002 and 3033. 3095 and 3202 have the idents
  unknown: a fact with the io-devices values was added (it does not say which CPU).
- **Registers** (3002): offsets 0-3 match in direction and meaning (IOX 10 returns 0 agrees with
  the manual; our entry is unknown because both emulators return a counter). Status bits 0, 3 and
  "1, 4-15 always 0" match; control bits 0 and 13 match.
- **Added** (3002, unsourced): control bits 10-11 frequency select (our file knows only bit 10,
  mask 2000, from SINTRAN), 12 external hold enable, 14 clear external hold, 15 restart clock.
- **Added** (3033, 3095, 3202): the 4 RTC registers and the 8 console registers, unsourced, each
  noted with its built-in device. These CPU files had no register entries.
- **Conflicts**: status bit 2 (manual: always zero; io-devices: external hold pulse); control
  bit 1 (see "looks wrong" below).
- RTC2 (14-17, ident 2) and RTC3 (20-23, ident 6) agree with the ND-06.015.02 device table; no
  card holds them. Written as a fact in 3002.

### Console terminal (terminal) - 3002, 3033, 3095, 3202; range also on 3010

- **CON 300-307, levels 10/12, ident 1**: matches.
- **Registers**: all 8 match in direction and meaning. Input status bits 0, 3-7, 11 and input
  control bits 0, 3, 11-12 (same coding), 13, 14 match; output status 0, 3 and output control 0
  match.
- **Conflicts** (3002): input status bit 2 "Device Activated" (manual: bits 1-2 always zero on
  the CPU console); input control bits 2 and 4 (activate, device clear; the manual lists neither
  for the CPU console); output status 306 bit direction - io-devices says read, which is right,
  and our file marks those bits write: **a mistake in our 3002 file**, kept as a conflict until
  someone fixes it by hand.

### SMD disk (smd) - 3018, 3019, 3043, 3044

- **SMD1 1540-1547 ident 17, SMD2 1550-1557 ident 20, SMD4 550-557 ident 6, level 11**: match.
- **SMD3 540-547**: io-devices ident 23; ND-06.016.01 Appendix A says 540-547 is Drum 1, ident 2.
  Our file has "2 / 23" (inferred). Conflict.
- **Registers**: all 8 offsets match, both banks (CWR15 = 0 and 1). Seek condition bits 0-15,
  control word bits 0-15 and status bits 0-8, 10, 13-15 match.
- **Conflicts**: status bit 9 (ours: data error, io-devices: reserved), bits 11-12 (ours: DMA
  channel error, abnormal completion; io-devices: reserved). Ours is from the ND manuals.

### Floppy DMA (floppy_dma) - 3106, 3112, 3027; range also on 3010

- **FLP1 1560-1567 ident 21, FLP2 1570-1577 ident 22, level 11**: match on all four cards.
- **Registers 3106/3112**: offsets 0, 1, 2, 3, 5, 6, 7 match. Status 1 bits 1-7, 15 and control
  bits 1-5, 8 match.
- **Conflicts 3106/3112**: IOX +4 (manual: same status as +2; io-devices: a second status word
  with sector size and density - those fields are in status word 2 in memory in our file);
  error code bits (ours 9-14, io-devices 8-14); control bits 9-15 (ours: step rate, in use,
  precompensation, 96 TPI, compare, test number 9-15; io-devices: test data 9-13, 14-15 unused).
- **Added 3027** (unsourced): the 8 registers; 3027 had none. A fact says they are tied to 3027
  only by its IOX range.
- **Conflict 3010**: 3010 is the old PIO floppy (ND-11.012.01) with different registers at +1,
  +4, +5, +6, +7.

### ND-500 interface (nd500_interface) - 3022

- **60-77 ident 16, 1060-1077 ident 116, 660-677 ident 36, 760-777 ident 114, 560-577 ident 76,
  level 12**: match.
- **Registers**: offsets 0-3, 10-13 and 17 (octal) match; the control register bits 0-15 match
  ND-30.013.02 3.1 and our file.
- **Added**: the STATUS bits 0-15 (12 entries) as `proven` from ND-30.013.02 3.2 (io-devices
  agrees word for word; our file had no status bits). Unsourced: register entries for offsets 4,
  5, 7, 10, 12 and control bit 4, where our entries are unknown.
- **Conflicts**: IOX 74, 75, 76 (manual and ours: set locked, clock DATA, release lock;
  io-devices: read locked, write data, read locked); IOX 66 direction.

### HDLC (hdlc) - 3015, 3023

- **HDLC1-6 1640-1777, idents 150-155, levels 12/13**: match.
- **Registers**: all 16 match in direction and name. All RRTS, WRTC, RTTS and WTTC bits that
  io-devices lists match ours (it seems to come from the same emulator code).
- **Added** (unsourced): WCHL bits 0-2, 3-4, 5-7; WDCR bits 0-3 (bank) and 8-10 (command codes).
- No conflicts. No ND manual for this card is in NDInsight Reference-Manuals.

### Octobus (octobus) - 3096, 3109

- **OCT1-4 100400-100437, idents 40/41 ... 46/47, level 13**: match.
- **Registers**: offsets 0, 2, 3, 6, 7 match. Transmit status bits 0, 2-8, 15 and control bits 0,
  2, 3, 5, 6, 7 match.
- **Conflicts**: receive status bits 1-2 and 4-8; +1 and +4 (manual: not used); +5 (ours: transmit
  frame word; io-devices: master clear / continue ACCP command); control bit 4 (ours: clear this
  controller; io-devices: master clear of SAMSON).

### Ethernet II (ethernet) - 3094

- **ETH1 140360-140363 ident 140034, ETH2 140364-140367 ident 140035, level 12**: match.
- **Register +3**: write control matches the manual (io-devices: read/write control/status).
- **Conflicts**: +0, +1, +2 (manual: status at +0/+2, control at +1/+3; io-devices: data low, data
  high, address); control bits 1-3 (manual: not used, ND interrupt, start OPCOM; io-devices:
  reset 68000, bank select, ready).

### SCSI (scsi) - 3201, 3204, 3205, 3206, 3207

- **SCSI1 144300-144377 ident 140440, SCSI2 144400-144477 ident 140441, level 11**: match.
- **Registers**: the 8 io-devices registers match ours by offset, name and direction.
- **Added** (unsourced): an address entry for 144400-144477, where ours is unknown.
- **Conflicts**: status bits 2, 4, 5; control bits 1-8 (io-devices has a different layout).

### Paper tape reader, line printer - no card file

- PTR1 400-403 (ident 2, level 12), PTR2 404-407 (ident 22), LP1 430-433 (ident 3, level 10), LP2
  434-437 (ident 23) agree with ND-06.016.01 Appendix A and ND-06.015.02.
- LP3-LP6 at 160-177: see below. No card file, so nothing was written.

## Looks wrong in io-devices.json

| Entry | io-devices.json says | Evidence |
|---|---|---|
| rtc control (IOX 13) bit 1 | "Return address on opcom segment (RETSG)" | ND-06.015.02 6.9.2 lists only bits 0 and 13 for IOX 13. RETSG is a SINTRAN symbol with the value 114346, an address (NDInsight SINTRAN/NPL-SOURCE/SYMBOLS/J/SYMBOL-1-LIST.SYMB.TXT line 3565, SYMBOL-2-LIST line 81), not a clock bit |
| rtc status (IOX 12) bit 2 | "External Hold Pulse received" | ND-06.015.02 6.9.2: "Bits 1-2 and 4-15 are always zero". Only RetroCore code behind a switch that is off has it |
| terminal input status bit 2 | "Device Activated" | ND-06.015.02 6.9.1: bits 1-2 always zero on the CPU console (true only for card terminals, FD App. B.1) |
| nd500_interface offsets 12, 13, 14 (IOX 74, 75, 76) | read locked, write data, read locked | ND-30.013.02 3.14: SLOC set locked, CLKD clock DATA, UNLC release locked |
| ethernet registers +0, +1, +2 | data low, data high, address | ND-12.055.1 pages 44-45: status at +0/+2, control at +1/+3 |
| ethernet control bits 1, 2, 3 | reset 68000, bank select, ready | ND-12.055.1 page 44: 1 not used, 2 ND interrupt, 3 start OPCOM |
| scsi status bits 0, 2, 4, 5 | interrupt enabled, interrupt set for ND-100, reset active, halt | word for word the Ethernet II status register (ND-12.055.1 page 45); copied from the wrong card, it seems |
| smd status bits 9, 11, 12 | reserved | ND-11.013.01A / ND-11.020.01 (our file): data error, DMA channel error, abnormal completion |
| smd instance SMD3 ident | 023 at 540-547 | ND-06.016.01 Appendix A: 540-547 Drum 1, ident 2 |
| line_printer LP3-LP6 at 160-177 | line printers, idents 35, 36, 33, 32 | ND-06.016.01 Appendix A (line 5224-5225) and ND-06.015.02: 160-167 Sync. Modem 7, 170-177 Sync. Modem 8, level 10/12 |
| floppy_dma IOX +4 | status register 2 (sector size, sides, density) | ND-11.021.1 3.1 (our 3106 file): +4 returns the same status as +2 |

This list is only the entries with evidence against them. Entries with no evidence either way
are in the card files as `unsourced`.
