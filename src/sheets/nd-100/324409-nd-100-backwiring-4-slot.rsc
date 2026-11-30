{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 4,
    "modified": "2026-11-30T15:58:29Z"
  },
  "sheet": {
    "id": "324409-4",
    "title": "ND-100 BACKWIRING, 4 SLOTS (after ND-100 Compact backwiring 324409)",
    "machine": "ND-100",
    "bus": "nd-100",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": ""
    },
    "note": "A design sheet, not a reading of an ND drawing: no ND drawing of 324409 is known. It cuts the 12-slot ND-100 Compact backwiring (PCB 6036, part 324409) down to 4 slots, for a later KiCad board. Bus pins come from the ND-100 C plug table; termination lines, values and rails from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages; chains read from ND-06.026.1 page 106 (OUT to IN, daisy-chain), chain ends inferred (left unconnected), position code values read from the same page with the rail for 0 and 1 open, pack pin order a layout choice, see docs/324409-4-slot-reading.md. Empty slots: fill slots 2, 3, 4 with no gap; an empty slot between the CPU and a card breaks the IDENT and GRANT chains (ND-06.016.01)."
  },
  "parts": [
    {
      "ref": "RN-L1",
      "type": "4610X104_221/331",
      "confidence": "read",
      "note": "Bus termination pack at the slot 1 (PL1) end. Value 220/330 ohm and rail (+5V and ground) READ from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages: the 24 BD lines are terminated 220/330 ohm, the same at both ends. Pin rule of the Bourns 4600X dual terminator (catalog/passives/bourns-4600x-104.json): pin 1 common for R2, pin 10 common for R1, so pin 1 goes to GND (330 ohm) and pin 10 to +5V (220 ohm). The document asks for DIL packs on the +5V lines and SIL packs on the +5V standby lines; this design uses SIL packs throughout, as on the Compact photos. Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table order); on the real 324409 board it is OPEN. Photo reading of the real board: standing packs \"M10-5 ...180/390... 8104\", flat 8-pin pack \"M08B 8502 R180/390\" (Bourns), both blurred; that the Compact fits 220/330 packs on BD as the document asks is OPEN (the photos saw only 180/390), see docs/324409-4-slot-reading.md."
    },
    {
      "ref": "RN-L2",
      "type": "4610X104_221/331",
      "confidence": "read",
      "note": "Bus termination pack at the slot 1 (PL1) end. Value 220/330 ohm and rail (+5V and ground) READ from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages: the 24 BD lines are terminated 220/330 ohm, the same at both ends. Pin rule of the Bourns 4600X dual terminator (catalog/passives/bourns-4600x-104.json): pin 1 common for R2, pin 10 common for R1, so pin 1 goes to GND (330 ohm) and pin 10 to +5V (220 ohm). The document asks for DIL packs on the +5V lines and SIL packs on the +5V standby lines; this design uses SIL packs throughout, as on the Compact photos. Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table order); on the real 324409 board it is OPEN. Photo reading of the real board: standing packs \"M10-5 ...180/390... 8104\", flat 8-pin pack \"M08B 8502 R180/390\" (Bourns), both blurred; that the Compact fits 220/330 packs on BD as the document asks is OPEN (the photos saw only 180/390), see docs/324409-4-slot-reading.md."
    },
    {
      "ref": "RN-L3",
      "type": "4610X104_221/331",
      "confidence": "read",
      "note": "Bus termination pack at the slot 1 (PL1) end. Value 220/330 ohm and rail (+5V and ground) READ from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages: the 24 BD lines are terminated 220/330 ohm, the same at both ends. Pin rule of the Bourns 4600X dual terminator (catalog/passives/bourns-4600x-104.json): pin 1 common for R2, pin 10 common for R1, so pin 1 goes to GND (330 ohm) and pin 10 to +5V (220 ohm). The document asks for DIL packs on the +5V lines and SIL packs on the +5V standby lines; this design uses SIL packs throughout, as on the Compact photos. Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table order); on the real 324409 board it is OPEN. Photo reading of the real board: standing packs \"M10-5 ...180/390... 8104\", flat 8-pin pack \"M08B 8502 R180/390\" (Bourns), both blurred; that the Compact fits 220/330 packs on BD as the document asks is OPEN (the photos saw only 180/390), see docs/324409-4-slot-reading.md."
    },
    {
      "ref": "RN-L4",
      "type": "4610X104_181/391",
      "confidence": "read",
      "note": "Bus termination pack at the slot 1 (PL1) end. Value 180/390 ohm and rail (+5V and ground) READ from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages: the control lines are terminated 180/390 ohm, the same at both ends. Pin rule of the Bourns 4600X dual terminator (catalog/passives/bourns-4600x-104.json): pin 1 common for R2, pin 10 common for R1, so pin 1 goes to GND (390 ohm) and pin 10 to +5V (180 ohm). The document asks for DIL packs on the +5V lines and SIL packs on the +5V standby lines; this design uses SIL packs throughout, as on the Compact photos. Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table order); on the real 324409 board it is OPEN. Photo reading of the real board: standing packs \"M10-5 ...180/390... 8104\", flat 8-pin pack \"M08B 8502 R180/390\" (Bourns), both blurred; that the Compact fits 220/330 packs on BD as the document asks is OPEN (the photos saw only 180/390), see docs/324409-4-slot-reading.md."
    },
    {
      "ref": "RN-L5",
      "type": "4610X104_181/391",
      "confidence": "read",
      "note": "Bus termination pack at the slot 1 (PL1) end. Value 180/390 ohm and rail (+5V and ground) READ from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages: the control lines are terminated 180/390 ohm, the same at both ends. Pin rule of the Bourns 4600X dual terminator (catalog/passives/bourns-4600x-104.json): pin 1 common for R2, pin 10 common for R1, so pin 1 goes to GND (390 ohm) and pin 10 to +5V (180 ohm). The document asks for DIL packs on the +5V lines and SIL packs on the +5V standby lines; this design uses SIL packs throughout, as on the Compact photos. Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table order); on the real 324409 board it is OPEN. Photo reading of the real board: standing packs \"M10-5 ...180/390... 8104\", flat 8-pin pack \"M08B 8502 R180/390\" (Bourns), both blurred; that the Compact fits 220/330 packs on BD as the document asks is OPEN (the photos saw only 180/390), see docs/324409-4-slot-reading.md."
    },
    {
      "ref": "RN-L6",
      "type": "4610X104_181/391",
      "confidence": "read",
      "note": "Bus termination pack at the slot 1 (PL1) end. Value 180/390 ohm and rail (+5V and ground) READ from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages: the control lines are terminated 180/390 ohm, the same at both ends. Pin rule of the Bourns 4600X dual terminator (catalog/passives/bourns-4600x-104.json): pin 1 common for R2, pin 10 common for R1, so pin 1 goes to GND (390 ohm) and pin 10 to +5V (180 ohm). The document asks for DIL packs on the +5V lines and SIL packs on the +5V standby lines; this design uses SIL packs throughout, as on the Compact photos. Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table order); on the real 324409 board it is OPEN. Photo reading of the real board: standing packs \"M10-5 ...180/390... 8104\", flat 8-pin pack \"M08B 8502 R180/390\" (Bourns), both blurred; that the Compact fits 220/330 packs on BD as the document asks is OPEN (the photos saw only 180/390), see docs/324409-4-slot-reading.md."
    },
    {
      "ref": "RN-L7",
      "type": "4608X104_181/391",
      "confidence": "read",
      "note": "Bus termination pack at the slot 1 (PL1) end. Value 180/390 ohm and rail (+5V standby and ground) READ from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages: the six lines that ND-100-BUS termination (880630) puts on +5V standby are terminated 180/390 ohm, the same at both ends. Pin rule of the Bourns 4600X dual terminator (catalog/passives/bourns-4600x-104.json): pin 1 common for R2, pin 8 common for R1, so pin 1 goes to GND (390 ohm) and pin 8 to +5V standby (180 ohm). The document asks for DIL packs on the +5V lines and SIL packs on the +5V standby lines; this design uses SIL packs throughout, as on the Compact photos. Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table order); on the real 324409 board it is OPEN. Photo reading of the real board: standing packs \"M10-5 ...180/390... 8104\", flat 8-pin pack \"M08B 8502 R180/390\" (Bourns), both blurred; that the Compact fits 220/330 packs on BD as the document asks is OPEN (the photos saw only 180/390), see docs/324409-4-slot-reading.md."
    },
    {
      "ref": "RN-R1",
      "type": "4610X104_221/331",
      "confidence": "read",
      "note": "Bus termination pack at the slot 4 end. Value 220/330 ohm and rail (+5V and ground) READ from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages: the 24 BD lines are terminated 220/330 ohm, the same at both ends. Pin rule of the Bourns 4600X dual terminator (catalog/passives/bourns-4600x-104.json): pin 1 common for R2, pin 10 common for R1, so pin 1 goes to GND (330 ohm) and pin 10 to +5V (220 ohm). The document asks for DIL packs on the +5V lines and SIL packs on the +5V standby lines; this design uses SIL packs throughout, as on the Compact photos. Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table order); on the real 324409 board it is OPEN. Photo reading of the real board: standing packs \"M10-5 ...180/390... 8104\", flat 8-pin pack \"M08B 8502 R180/390\" (Bourns), both blurred; that the Compact fits 220/330 packs on BD as the document asks is OPEN (the photos saw only 180/390), see docs/324409-4-slot-reading.md."
    },
    {
      "ref": "RN-R2",
      "type": "4610X104_221/331",
      "confidence": "read",
      "note": "Bus termination pack at the slot 4 end. Value 220/330 ohm and rail (+5V and ground) READ from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages: the 24 BD lines are terminated 220/330 ohm, the same at both ends. Pin rule of the Bourns 4600X dual terminator (catalog/passives/bourns-4600x-104.json): pin 1 common for R2, pin 10 common for R1, so pin 1 goes to GND (330 ohm) and pin 10 to +5V (220 ohm). The document asks for DIL packs on the +5V lines and SIL packs on the +5V standby lines; this design uses SIL packs throughout, as on the Compact photos. Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table order); on the real 324409 board it is OPEN. Photo reading of the real board: standing packs \"M10-5 ...180/390... 8104\", flat 8-pin pack \"M08B 8502 R180/390\" (Bourns), both blurred; that the Compact fits 220/330 packs on BD as the document asks is OPEN (the photos saw only 180/390), see docs/324409-4-slot-reading.md."
    },
    {
      "ref": "RN-R3",
      "type": "4610X104_221/331",
      "confidence": "read",
      "note": "Bus termination pack at the slot 4 end. Value 220/330 ohm and rail (+5V and ground) READ from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages: the 24 BD lines are terminated 220/330 ohm, the same at both ends. Pin rule of the Bourns 4600X dual terminator (catalog/passives/bourns-4600x-104.json): pin 1 common for R2, pin 10 common for R1, so pin 1 goes to GND (330 ohm) and pin 10 to +5V (220 ohm). The document asks for DIL packs on the +5V lines and SIL packs on the +5V standby lines; this design uses SIL packs throughout, as on the Compact photos. Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table order); on the real 324409 board it is OPEN. Photo reading of the real board: standing packs \"M10-5 ...180/390... 8104\", flat 8-pin pack \"M08B 8502 R180/390\" (Bourns), both blurred; that the Compact fits 220/330 packs on BD as the document asks is OPEN (the photos saw only 180/390), see docs/324409-4-slot-reading.md."
    },
    {
      "ref": "RN-R4",
      "type": "4610X104_181/391",
      "confidence": "read",
      "note": "Bus termination pack at the slot 4 end. Value 180/390 ohm and rail (+5V and ground) READ from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages: the control lines are terminated 180/390 ohm, the same at both ends. Pin rule of the Bourns 4600X dual terminator (catalog/passives/bourns-4600x-104.json): pin 1 common for R2, pin 10 common for R1, so pin 1 goes to GND (390 ohm) and pin 10 to +5V (180 ohm). The document asks for DIL packs on the +5V lines and SIL packs on the +5V standby lines; this design uses SIL packs throughout, as on the Compact photos. Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table order); on the real 324409 board it is OPEN. Photo reading of the real board: standing packs \"M10-5 ...180/390... 8104\", flat 8-pin pack \"M08B 8502 R180/390\" (Bourns), both blurred; that the Compact fits 220/330 packs on BD as the document asks is OPEN (the photos saw only 180/390), see docs/324409-4-slot-reading.md."
    },
    {
      "ref": "RN-R5",
      "type": "4610X104_181/391",
      "confidence": "read",
      "note": "Bus termination pack at the slot 4 end. Value 180/390 ohm and rail (+5V and ground) READ from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages: the control lines are terminated 180/390 ohm, the same at both ends. Pin rule of the Bourns 4600X dual terminator (catalog/passives/bourns-4600x-104.json): pin 1 common for R2, pin 10 common for R1, so pin 1 goes to GND (390 ohm) and pin 10 to +5V (180 ohm). The document asks for DIL packs on the +5V lines and SIL packs on the +5V standby lines; this design uses SIL packs throughout, as on the Compact photos. Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table order); on the real 324409 board it is OPEN. Photo reading of the real board: standing packs \"M10-5 ...180/390... 8104\", flat 8-pin pack \"M08B 8502 R180/390\" (Bourns), both blurred; that the Compact fits 220/330 packs on BD as the document asks is OPEN (the photos saw only 180/390), see docs/324409-4-slot-reading.md."
    },
    {
      "ref": "RN-R6",
      "type": "4610X104_181/391",
      "confidence": "read",
      "note": "Bus termination pack at the slot 4 end. Value 180/390 ohm and rail (+5V and ground) READ from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages: the control lines are terminated 180/390 ohm, the same at both ends. Pin rule of the Bourns 4600X dual terminator (catalog/passives/bourns-4600x-104.json): pin 1 common for R2, pin 10 common for R1, so pin 1 goes to GND (390 ohm) and pin 10 to +5V (180 ohm). The document asks for DIL packs on the +5V lines and SIL packs on the +5V standby lines; this design uses SIL packs throughout, as on the Compact photos. Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table order); on the real 324409 board it is OPEN. Photo reading of the real board: standing packs \"M10-5 ...180/390... 8104\", flat 8-pin pack \"M08B 8502 R180/390\" (Bourns), both blurred; that the Compact fits 220/330 packs on BD as the document asks is OPEN (the photos saw only 180/390), see docs/324409-4-slot-reading.md."
    },
    {
      "ref": "RN-R7",
      "type": "4608X104_181/391",
      "confidence": "read",
      "note": "Bus termination pack at the slot 4 end. Value 180/390 ohm and rail (+5V standby and ground) READ from ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages: the six lines that ND-100-BUS termination (880630) puts on +5V standby are terminated 180/390 ohm, the same at both ends. Pin rule of the Bourns 4600X dual terminator (catalog/passives/bourns-4600x-104.json): pin 1 common for R2, pin 8 common for R1, so pin 1 goes to GND (390 ohm) and pin 8 to +5V standby (180 ohm). The document asks for DIL packs on the +5V lines and SIL packs on the +5V standby lines; this design uses SIL packs throughout, as on the Compact photos. Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table order); on the real 324409 board it is OPEN. Photo reading of the real board: standing packs \"M10-5 ...180/390... 8104\", flat 8-pin pack \"M08B 8502 R180/390\" (Bourns), both blurred; that the Compact fits 220/330 packs on BD as the document asks is OPEN (the photos saw only 180/390), see docs/324409-4-slot-reading.md."
    }
  ],
  "gates": [],
  "nets": [
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "J.PL1.a1",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.a11",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.a24",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.a32",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.b1",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.b11",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.b24",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.b32",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.c1",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.c11",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.c24",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.c32",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.a1",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.a11",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.a24",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.a32",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.b1",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.b11",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.b24",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.b32",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.c1",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.c11",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.c24",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.c32",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.a1",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.a11",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.a24",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.a32",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.b1",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.b11",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.b24",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.b32",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.c1",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.c11",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.c24",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.c32",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.a1",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.a11",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.a24",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.a32",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.b1",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.b11",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.b24",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.b32",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.c1",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.c11",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.c24",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.c32",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "RN-L1.1",
          "confidence": "read",
          "note": "pull-down common of the pack (pin 1, R2) to ground: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-L2.1",
          "confidence": "read",
          "note": "pull-down common of the pack (pin 1, R2) to ground: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-L3.1",
          "confidence": "read",
          "note": "pull-down common of the pack (pin 1, R2) to ground: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-L4.1",
          "confidence": "read",
          "note": "pull-down common of the pack (pin 1, R2) to ground: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-L5.1",
          "confidence": "read",
          "note": "pull-down common of the pack (pin 1, R2) to ground: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-L6.1",
          "confidence": "read",
          "note": "pull-down common of the pack (pin 1, R2) to ground: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-L7.1",
          "confidence": "read",
          "note": "pull-down common of the pack (pin 1, R2) to ground: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-R1.1",
          "confidence": "read",
          "note": "pull-down common of the pack (pin 1, R2) to ground: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-R2.1",
          "confidence": "read",
          "note": "pull-down common of the pack (pin 1, R2) to ground: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-R3.1",
          "confidence": "read",
          "note": "pull-down common of the pack (pin 1, R2) to ground: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-R4.1",
          "confidence": "read",
          "note": "pull-down common of the pack (pin 1, R2) to ground: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-R5.1",
          "confidence": "read",
          "note": "pull-down common of the pack (pin 1, R2) to ground: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-R6.1",
          "confidence": "read",
          "note": "pull-down common of the pack (pin 1, R2) to ground: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-R7.1",
          "confidence": "read",
          "note": "pull-down common of the pack (pin 1, R2) to ground: ND-100-BUS termination (880630)"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it."
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "J.PL1.a2",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.a31",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.b2",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.b31",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.c2",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL1.c31",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.a2",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.a31",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.b2",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.b31",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.c2",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL2.c31",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.a2",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.a31",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.b2",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.b31",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.c2",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL3.c31",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.a2",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.a31",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.b2",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.b31",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.c2",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "J.PL4.c31",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it"
        },
        {
          "at": "RN-L1.10",
          "confidence": "read",
          "note": "pull-up common of the pack (pin 10, R1) to +5V: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-L2.10",
          "confidence": "read",
          "note": "pull-up common of the pack (pin 10, R1) to +5V: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-L3.10",
          "confidence": "read",
          "note": "pull-up common of the pack (pin 10, R1) to +5V: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-L4.10",
          "confidence": "read",
          "note": "pull-up common of the pack (pin 10, R1) to +5V: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-L5.10",
          "confidence": "read",
          "note": "pull-up common of the pack (pin 10, R1) to +5V: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-L6.10",
          "confidence": "read",
          "note": "pull-up common of the pack (pin 10, R1) to +5V: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-R1.10",
          "confidence": "read",
          "note": "pull-up common of the pack (pin 10, R1) to +5V: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-R2.10",
          "confidence": "read",
          "note": "pull-up common of the pack (pin 10, R1) to +5V: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-R3.10",
          "confidence": "read",
          "note": "pull-up common of the pack (pin 10, R1) to +5V: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-R4.10",
          "confidence": "read",
          "note": "pull-up common of the pack (pin 10, R1) to +5V: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-R5.10",
          "confidence": "read",
          "note": "pull-up common of the pack (pin 10, R1) to +5V: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-R6.10",
          "confidence": "read",
          "note": "pull-up common of the pack (pin 10, R1) to +5V: ND-100-BUS termination (880630)"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). the same C pins joined in every slot; the 324409 catalogue page names this supply, the photos do not trace it."
    },
    {
      "name": "BD1",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a3",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.a3",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.a3",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.a3",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L1.3",
          "confidence": "inferred",
          "note": "BD1 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R1.3",
          "confidence": "inferred",
          "note": "BD1 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD3",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a4",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.a4",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.a4",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.a4",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L1.5",
          "confidence": "inferred",
          "note": "BD3 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R1.5",
          "confidence": "inferred",
          "note": "BD3 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD5",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a5",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.a5",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.a5",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.a5",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L1.7",
          "confidence": "inferred",
          "note": "BD5 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R1.7",
          "confidence": "inferred",
          "note": "BD5 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD7",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a6",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.a6",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.a6",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.a6",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L1.9",
          "confidence": "inferred",
          "note": "BD7 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R1.9",
          "confidence": "inferred",
          "note": "BD7 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD9",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a7",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.a7",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.a7",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.a7",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L2.3",
          "confidence": "inferred",
          "note": "BD9 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R2.3",
          "confidence": "inferred",
          "note": "BD9 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD11",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a8",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.a8",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.a8",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.a8",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L2.5",
          "confidence": "inferred",
          "note": "BD11 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R2.5",
          "confidence": "inferred",
          "note": "BD11 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD13",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a9",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.a9",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.a9",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.a9",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L2.7",
          "confidence": "inferred",
          "note": "BD13 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R2.7",
          "confidence": "inferred",
          "note": "BD13 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD15",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a10",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.a10",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.a10",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.a10",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L2.9",
          "confidence": "inferred",
          "note": "BD15 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R2.9",
          "confidence": "inferred",
          "note": "BD15 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BREF",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a12",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.a12",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.a12",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.a12",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L7.2",
          "confidence": "inferred",
          "note": "BREF is terminated 180/390 ohm to +5V standby and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R7.2",
          "confidence": "inferred",
          "note": "BREF is terminated 180/390 ohm to +5V standby and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V standby/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BINT10",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a15",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.a15",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.a15",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.a15",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L4.6",
          "confidence": "inferred",
          "note": "BINT10 is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R4.6",
          "confidence": "inferred",
          "note": "BINT10 is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BINT12",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a16",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.a16",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.a16",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.a16",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L4.9",
          "confidence": "inferred",
          "note": "BINT12 is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R4.9",
          "confidence": "inferred",
          "note": "BINT12 is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BINPUT",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a18",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.a18",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.a18",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.a18",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L5.7",
          "confidence": "inferred",
          "note": "BINPUT is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R5.7",
          "confidence": "inferred",
          "note": "BINPUT is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BDRY",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a19",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.a19",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.a19",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.a19",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L7.3",
          "confidence": "inferred",
          "note": "BDRY is terminated 180/390 ohm to +5V standby and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R7.3",
          "confidence": "inferred",
          "note": "BDRY is terminated 180/390 ohm to +5V standby and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V standby/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BAPR",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a20",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.a20",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.a20",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.a20",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L6.3",
          "confidence": "inferred",
          "note": "BAPR is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R6.3",
          "confidence": "inferred",
          "note": "BAPR is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "+15V",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "J.PL1.a25",
          "confidence": "open",
          "note": "+15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL1.b25",
          "confidence": "open",
          "note": "+15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL1.c25",
          "confidence": "open",
          "note": "+15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL2.a25",
          "confidence": "open",
          "note": "+15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL2.b25",
          "confidence": "open",
          "note": "+15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL2.c25",
          "confidence": "open",
          "note": "+15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL3.a25",
          "confidence": "open",
          "note": "+15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL3.b25",
          "confidence": "open",
          "note": "+15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL3.c25",
          "confidence": "open",
          "note": "+15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL4.a25",
          "confidence": "open",
          "note": "+15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL4.b25",
          "confidence": "open",
          "note": "+15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL4.c25",
          "confidence": "open",
          "note": "+15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). +15V on a/b/c 25. ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages marks it \"Not Used\". Kept on the sheet as one net per supply so the pins are named; whether the real 324409 joins them is OPEN."
    },
    {
      "name": "AN.RETURN",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "J.PL1.a26",
          "confidence": "open",
          "note": "An. Return pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL1.b26",
          "confidence": "open",
          "note": "An. Return pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL1.c26",
          "confidence": "open",
          "note": "An. Return pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL2.a26",
          "confidence": "open",
          "note": "An. Return pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL2.b26",
          "confidence": "open",
          "note": "An. Return pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL2.c26",
          "confidence": "open",
          "note": "An. Return pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL3.a26",
          "confidence": "open",
          "note": "An. Return pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL3.b26",
          "confidence": "open",
          "note": "An. Return pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL3.c26",
          "confidence": "open",
          "note": "An. Return pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL4.a26",
          "confidence": "open",
          "note": "An. Return pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL4.b26",
          "confidence": "open",
          "note": "An. Return pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL4.c26",
          "confidence": "open",
          "note": "An. Return pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). An. Return on a/b/c 26. ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages marks it \"Not Used\". Kept on the sheet as one net per supply so the pins are named; whether the real 324409 joins them is OPEN."
    },
    {
      "name": "-15V",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "J.PL1.a27",
          "confidence": "open",
          "note": "-15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL1.b27",
          "confidence": "open",
          "note": "-15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL1.c27",
          "confidence": "open",
          "note": "-15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL2.a27",
          "confidence": "open",
          "note": "-15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL2.b27",
          "confidence": "open",
          "note": "-15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL2.c27",
          "confidence": "open",
          "note": "-15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL3.a27",
          "confidence": "open",
          "note": "-15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL3.b27",
          "confidence": "open",
          "note": "-15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL3.c27",
          "confidence": "open",
          "note": "-15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL4.a27",
          "confidence": "open",
          "note": "-15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL4.b27",
          "confidence": "open",
          "note": "-15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        },
        {
          "at": "J.PL4.c27",
          "confidence": "open",
          "note": "-15V pin of the ND-100 C plug; ND-100-BUS termination (880630) marks it \"Not Used\" on the bus; whether the Compact backwiring carries it at all is not known"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). -15V on a/b/c 27. ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages marks it \"Not Used\". Kept on the sheet as one net per supply so the pins are named; whether the real 324409 joins them is OPEN."
    },
    {
      "name": "+12V",
      "active": "none",
      "pins": [
        {
          "at": "J.PL1.a28",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +12V and ND-100-BUS termination (880630) lists it used by CPU, DMA and I/O cards; the photos do not trace it"
        },
        {
          "at": "J.PL1.b28",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +12V and ND-100-BUS termination (880630) lists it used by CPU, DMA and I/O cards; the photos do not trace it"
        },
        {
          "at": "J.PL1.c28",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +12V and ND-100-BUS termination (880630) lists it used by CPU, DMA and I/O cards; the photos do not trace it"
        },
        {
          "at": "J.PL2.a28",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +12V and ND-100-BUS termination (880630) lists it used by CPU, DMA and I/O cards; the photos do not trace it"
        },
        {
          "at": "J.PL2.b28",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +12V and ND-100-BUS termination (880630) lists it used by CPU, DMA and I/O cards; the photos do not trace it"
        },
        {
          "at": "J.PL2.c28",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +12V and ND-100-BUS termination (880630) lists it used by CPU, DMA and I/O cards; the photos do not trace it"
        },
        {
          "at": "J.PL3.a28",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +12V and ND-100-BUS termination (880630) lists it used by CPU, DMA and I/O cards; the photos do not trace it"
        },
        {
          "at": "J.PL3.b28",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +12V and ND-100-BUS termination (880630) lists it used by CPU, DMA and I/O cards; the photos do not trace it"
        },
        {
          "at": "J.PL3.c28",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +12V and ND-100-BUS termination (880630) lists it used by CPU, DMA and I/O cards; the photos do not trace it"
        },
        {
          "at": "J.PL4.a28",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +12V and ND-100-BUS termination (880630) lists it used by CPU, DMA and I/O cards; the photos do not trace it"
        },
        {
          "at": "J.PL4.b28",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +12V and ND-100-BUS termination (880630) lists it used by CPU, DMA and I/O cards; the photos do not trace it"
        },
        {
          "at": "J.PL4.c28",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +12V and ND-100-BUS termination (880630) lists it used by CPU, DMA and I/O cards; the photos do not trace it"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). +12V on a/b/c 28: named on the 324409 catalogue page; ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages lists it used by CPU, DMA and I/O (C, D, I). Joined in every slot: inferred."
    },
    {
      "name": "POW.SENSE",
      "active": "none",
      "pins": [
        {
          "at": "J.PL1.a29",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; ND-100-BUS termination (880630) lists POW. SENSE used by the CPU and the panel, so the backwiring must carry it to the CPU slot; joined in every slot is inferred, the photos do not trace it"
        },
        {
          "at": "J.PL1.b29",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; ND-100-BUS termination (880630) lists POW. SENSE used by the CPU and the panel, so the backwiring must carry it to the CPU slot; joined in every slot is inferred, the photos do not trace it"
        },
        {
          "at": "J.PL1.c29",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; ND-100-BUS termination (880630) lists POW. SENSE used by the CPU and the panel, so the backwiring must carry it to the CPU slot; joined in every slot is inferred, the photos do not trace it"
        },
        {
          "at": "J.PL2.a29",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; ND-100-BUS termination (880630) lists POW. SENSE used by the CPU and the panel, so the backwiring must carry it to the CPU slot; joined in every slot is inferred, the photos do not trace it"
        },
        {
          "at": "J.PL2.b29",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; ND-100-BUS termination (880630) lists POW. SENSE used by the CPU and the panel, so the backwiring must carry it to the CPU slot; joined in every slot is inferred, the photos do not trace it"
        },
        {
          "at": "J.PL2.c29",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; ND-100-BUS termination (880630) lists POW. SENSE used by the CPU and the panel, so the backwiring must carry it to the CPU slot; joined in every slot is inferred, the photos do not trace it"
        },
        {
          "at": "J.PL3.a29",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; ND-100-BUS termination (880630) lists POW. SENSE used by the CPU and the panel, so the backwiring must carry it to the CPU slot; joined in every slot is inferred, the photos do not trace it"
        },
        {
          "at": "J.PL3.b29",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; ND-100-BUS termination (880630) lists POW. SENSE used by the CPU and the panel, so the backwiring must carry it to the CPU slot; joined in every slot is inferred, the photos do not trace it"
        },
        {
          "at": "J.PL3.c29",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; ND-100-BUS termination (880630) lists POW. SENSE used by the CPU and the panel, so the backwiring must carry it to the CPU slot; joined in every slot is inferred, the photos do not trace it"
        },
        {
          "at": "J.PL4.a29",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; ND-100-BUS termination (880630) lists POW. SENSE used by the CPU and the panel, so the backwiring must carry it to the CPU slot; joined in every slot is inferred, the photos do not trace it"
        },
        {
          "at": "J.PL4.b29",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; ND-100-BUS termination (880630) lists POW. SENSE used by the CPU and the panel, so the backwiring must carry it to the CPU slot; joined in every slot is inferred, the photos do not trace it"
        },
        {
          "at": "J.PL4.c29",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; ND-100-BUS termination (880630) lists POW. SENSE used by the CPU and the panel, so the backwiring must carry it to the CPU slot; joined in every slot is inferred, the photos do not trace it"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). POW. SENSE on a/b/c 29: ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages lists it used by the CPU and the panel (C + Panel). Not named on the 324409 catalogue page; carried to every slot is inferred, how it reaches the panel is OPEN."
    },
    {
      "name": "5VSTBY",
      "active": "none",
      "pins": [
        {
          "at": "J.PL1.a30",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +5V standby and ND-100-BUS termination (880630) terminates six lines to it; the photos do not trace it"
        },
        {
          "at": "J.PL1.b30",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +5V standby and ND-100-BUS termination (880630) terminates six lines to it; the photos do not trace it"
        },
        {
          "at": "J.PL1.c30",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +5V standby and ND-100-BUS termination (880630) terminates six lines to it; the photos do not trace it"
        },
        {
          "at": "J.PL2.a30",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +5V standby and ND-100-BUS termination (880630) terminates six lines to it; the photos do not trace it"
        },
        {
          "at": "J.PL2.b30",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +5V standby and ND-100-BUS termination (880630) terminates six lines to it; the photos do not trace it"
        },
        {
          "at": "J.PL2.c30",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +5V standby and ND-100-BUS termination (880630) terminates six lines to it; the photos do not trace it"
        },
        {
          "at": "J.PL3.a30",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +5V standby and ND-100-BUS termination (880630) terminates six lines to it; the photos do not trace it"
        },
        {
          "at": "J.PL3.b30",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +5V standby and ND-100-BUS termination (880630) terminates six lines to it; the photos do not trace it"
        },
        {
          "at": "J.PL3.c30",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +5V standby and ND-100-BUS termination (880630) terminates six lines to it; the photos do not trace it"
        },
        {
          "at": "J.PL4.a30",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +5V standby and ND-100-BUS termination (880630) terminates six lines to it; the photos do not trace it"
        },
        {
          "at": "J.PL4.b30",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +5V standby and ND-100-BUS termination (880630) terminates six lines to it; the photos do not trace it"
        },
        {
          "at": "J.PL4.c30",
          "confidence": "inferred",
          "note": "the same C pins joined in every slot; the 324409 catalogue page names +5V standby and ND-100-BUS termination (880630) terminates six lines to it; the photos do not trace it"
        },
        {
          "at": "RN-L7.8",
          "confidence": "read",
          "note": "pull-up common of the pack (pin 8, R1) to +5V standby: ND-100-BUS termination (880630)"
        },
        {
          "at": "RN-R7.8",
          "confidence": "read",
          "note": "pull-up common of the pack (pin 8, R1) to +5V standby: ND-100-BUS termination (880630)"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). +5V standby on a/b/c 30: named on the 324409 catalogue page; ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages uses it as the pull-up rail of the SIL packs that terminate BREF, BDRY, BINACK, BMCL, BMEM and BMINH. Joined in every slot: inferred."
    },
    {
      "name": "BD16",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b3",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b3",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b3",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b3",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L3.2",
          "confidence": "inferred",
          "note": "BD16 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R3.2",
          "confidence": "inferred",
          "note": "BD16 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD17",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b4",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b4",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b4",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b4",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L3.3",
          "confidence": "inferred",
          "note": "BD17 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R3.3",
          "confidence": "inferred",
          "note": "BD17 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD18",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b5",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b5",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b5",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b5",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L3.4",
          "confidence": "inferred",
          "note": "BD18 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R3.4",
          "confidence": "inferred",
          "note": "BD18 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD19",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b6",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b6",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b6",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b6",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L3.5",
          "confidence": "inferred",
          "note": "BD19 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R3.5",
          "confidence": "inferred",
          "note": "BD19 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD20",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b7",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b7",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b7",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b7",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L3.6",
          "confidence": "inferred",
          "note": "BD20 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R3.6",
          "confidence": "inferred",
          "note": "BD20 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD21",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b8",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b8",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b8",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b8",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L3.7",
          "confidence": "inferred",
          "note": "BD21 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R3.7",
          "confidence": "inferred",
          "note": "BD21 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD22",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b9",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b9",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b9",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b9",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L3.8",
          "confidence": "inferred",
          "note": "BD22 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R3.8",
          "confidence": "inferred",
          "note": "BD22 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630)). The document notes ECO-100-653 against BD22."
    },
    {
      "name": "BD23",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b10",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b10",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b10",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b10",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L3.9",
          "confidence": "inferred",
          "note": "BD23 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R3.9",
          "confidence": "inferred",
          "note": "BD23 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "LOAD",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b12",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b12",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b12",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b12",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L4.2",
          "confidence": "inferred",
          "note": "LOAD is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R4.2",
          "confidence": "inferred",
          "note": "LOAD is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "RESTART",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b13",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b13",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b13",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b13",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L4.4",
          "confidence": "inferred",
          "note": "RESTART is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R4.4",
          "confidence": "inferred",
          "note": "RESTART is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "RUN",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b14",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b14",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b14",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b14",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L4.5",
          "confidence": "inferred",
          "note": "RUN is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R4.5",
          "confidence": "inferred",
          "note": "RUN is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "CONTINUE",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b15",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b15",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b15",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b15",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L4.7",
          "confidence": "inferred",
          "note": "CONTINUE is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R4.7",
          "confidence": "inferred",
          "note": "CONTINUE is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "STOP",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b16",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b16",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b16",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b16",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L5.2",
          "confidence": "inferred",
          "note": "STOP is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R5.2",
          "confidence": "inferred",
          "note": "STOP is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BLANK",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b17",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b17",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b17",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b17",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L5.5",
          "confidence": "inferred",
          "note": "BLANK is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R5.5",
          "confidence": "inferred",
          "note": "BLANK is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BPERR",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b18",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b18",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b18",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b18",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L5.8",
          "confidence": "inferred",
          "note": "BPARERR is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R5.8",
          "confidence": "inferred",
          "note": "BPARERR is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630)). The termination document names this pin BPARERR."
    },
    {
      "name": "BINACK",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b19",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b19",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b19",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b19",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L7.4",
          "confidence": "inferred",
          "note": "BINACK is terminated 180/390 ohm to +5V standby and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R7.4",
          "confidence": "inferred",
          "note": "BINACK is terminated 180/390 ohm to +5V standby and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V standby/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BMCL",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b20",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b20",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b20",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b20",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L7.5",
          "confidence": "inferred",
          "note": "BMCL is terminated 180/390 ohm to +5V standby and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R7.5",
          "confidence": "inferred",
          "note": "BMCL is terminated 180/390 ohm to +5V standby and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V standby/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BERROR",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b21",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b21",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b21",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b21",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L6.4",
          "confidence": "inferred",
          "note": "BERROR is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R6.4",
          "confidence": "inferred",
          "note": "BERROR is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BCRQ",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b22",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b22",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b22",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b22",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L6.5",
          "confidence": "inferred",
          "note": "BCRQ is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R6.5",
          "confidence": "inferred",
          "note": "BCRQ is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630)). The document marks BCRQ \"Not Used\" but still terminates it."
    },
    {
      "name": "BMINH",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.b23",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.b23",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.b23",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.b23",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L7.7",
          "confidence": "inferred",
          "note": "BMINH is terminated 180/390 ohm to +5V standby and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R7.7",
          "confidence": "inferred",
          "note": "BMINH is terminated 180/390 ohm to +5V standby and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V standby/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD0",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c3",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c3",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c3",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c3",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L1.2",
          "confidence": "inferred",
          "note": "BD0 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R1.2",
          "confidence": "inferred",
          "note": "BD0 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD2",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c4",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c4",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c4",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c4",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L1.4",
          "confidence": "inferred",
          "note": "BD2 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R1.4",
          "confidence": "inferred",
          "note": "BD2 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD4",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c5",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c5",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c5",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c5",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L1.6",
          "confidence": "inferred",
          "note": "BD4 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R1.6",
          "confidence": "inferred",
          "note": "BD4 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD6",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c6",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c6",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c6",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c6",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L1.8",
          "confidence": "inferred",
          "note": "BD6 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R1.8",
          "confidence": "inferred",
          "note": "BD6 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD8",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c7",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c7",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c7",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c7",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L2.2",
          "confidence": "inferred",
          "note": "BD8 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R2.2",
          "confidence": "inferred",
          "note": "BD8 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD10",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c8",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c8",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c8",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c8",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L2.4",
          "confidence": "inferred",
          "note": "BD10 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R2.4",
          "confidence": "inferred",
          "note": "BD10 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD12",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c9",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c9",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c9",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c9",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L2.6",
          "confidence": "inferred",
          "note": "BD12 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R2.6",
          "confidence": "inferred",
          "note": "BD12 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BD14",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c10",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c10",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c10",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c10",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L2.8",
          "confidence": "inferred",
          "note": "BD14 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R2.8",
          "confidence": "inferred",
          "note": "BD14 is terminated 220/330 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 220/330 ohm to +5V/GND, 3.0 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BREQ",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c12",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c12",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c12",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c12",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L4.3",
          "confidence": "inferred",
          "note": "BREQ is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R4.3",
          "confidence": "inferred",
          "note": "BREQ is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BINT11",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c15",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c15",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c15",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c15",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L4.8",
          "confidence": "inferred",
          "note": "BINT11 is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R4.8",
          "confidence": "inferred",
          "note": "BINT11 is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BINT13",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c16",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c16",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c16",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c16",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L5.3",
          "confidence": "inferred",
          "note": "BINT13 is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R5.3",
          "confidence": "inferred",
          "note": "BINT13 is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BINT15",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c17",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c17",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c17",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c17",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L5.6",
          "confidence": "inferred",
          "note": "BINT15 is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R5.6",
          "confidence": "inferred",
          "note": "BINT15 is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BDAP",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c18",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c18",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c18",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c18",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L5.9",
          "confidence": "inferred",
          "note": "BDAP is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R5.9",
          "confidence": "inferred",
          "note": "BDAP is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BIOXE",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c19",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c19",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c19",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c19",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L6.2",
          "confidence": "inferred",
          "note": "BIOXE is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R6.2",
          "confidence": "inferred",
          "note": "BIOXE is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "BMEM",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c20",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL2.c20",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL3.c20",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "J.PL4.c20",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos"
        },
        {
          "at": "RN-L7.6",
          "confidence": "inferred",
          "note": "BMEM is terminated 180/390 ohm to +5V standby and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R7.6",
          "confidence": "inferred",
          "note": "BMEM is terminated 180/390 ohm to +5V standby and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line, ND-06.016.01 Appendix F.2 (catalog/signals/nd-bus-nd100.json). bused: the same C pin joined in every slot, from the ND-100 backplane table; not traced on the 324409 photos. Termination: 180/390 ohm to +5V standby/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    },
    {
      "name": "IDENT-IN-PL1",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a22",
          "confidence": "inferred",
          "note": "INIDENT of the CPU slot: the CPU starts the chain on OUTIDENT and does not read INIDENT (inferred); left unconnected"
        }
      ],
      "note": "Start of the IDENT chain: INIDENT of slot 1, the CPU slot. No connection on this board (inferred). Evidence: ND-06.016.01 Appendix F.2: \"INIDENT originates in the OUTIDENT from controlling unit\", and the bus-extension section: the chain signals \"all are generated by the CPU module\"; the ND-120 3202D CPU in Verilog (nd-120 repository, ND3202D.v port list) has an OUTIDENT port but no INIDENT port; ND-06.016.01 names no pull-up or strap for it. What the real 324409 does with this pin is not traced: open. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "IDENT-PL1-PL2",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c22",
          "confidence": "read",
          "note": "OUTIDENT"
        },
        {
          "at": "J.PL2.a22",
          "confidence": "read",
          "note": "INIDENT"
        }
      ],
      "note": "Chain link, not bused: OUTIDENT of slot 1 to INIDENT of slot 2. Read from ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): \"INCONTR - OUTCONTR, INGRANT - OUTGRANT, and INIDENT - OUTIDENT are connected OUTxxxx to INxxxx (daisy-chain)\"; also ND-06.016.01 Appendix F.2 (\"passed on to INIDENT of the next lower priority card position\"). Not traced on the 324409 photos. An empty slot between the CPU and a card breaks the chain (ND-06.016.01 Fig V.3.1 notes 1 and 3, and section on IDENT: \"Empty slot positions break the ... search chain\"; \"Modules not using the ... search chain should strap IN to OUT\"): fill slots 2, 3, 4 in order with no gaps. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "IDENT-PL2-PL3",
      "active": "low",
      "pins": [
        {
          "at": "J.PL2.c22",
          "confidence": "read",
          "note": "OUTIDENT"
        },
        {
          "at": "J.PL3.a22",
          "confidence": "read",
          "note": "INIDENT"
        }
      ],
      "note": "Chain link, not bused: OUTIDENT of slot 2 to INIDENT of slot 3. Read from ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): \"INCONTR - OUTCONTR, INGRANT - OUTGRANT, and INIDENT - OUTIDENT are connected OUTxxxx to INxxxx (daisy-chain)\"; also ND-06.016.01 Appendix F.2 (\"passed on to INIDENT of the next lower priority card position\"). Not traced on the 324409 photos. An empty slot between the CPU and a card breaks the chain (ND-06.016.01 Fig V.3.1 notes 1 and 3, and section on IDENT: \"Empty slot positions break the ... search chain\"; \"Modules not using the ... search chain should strap IN to OUT\"): fill slots 2, 3, 4 in order with no gaps. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "IDENT-PL3-PL4",
      "active": "low",
      "pins": [
        {
          "at": "J.PL3.c22",
          "confidence": "read",
          "note": "OUTIDENT"
        },
        {
          "at": "J.PL4.a22",
          "confidence": "read",
          "note": "INIDENT"
        }
      ],
      "note": "Chain link, not bused: OUTIDENT of slot 3 to INIDENT of slot 4. Read from ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): \"INCONTR - OUTCONTR, INGRANT - OUTGRANT, and INIDENT - OUTIDENT are connected OUTxxxx to INxxxx (daisy-chain)\"; also ND-06.016.01 Appendix F.2 (\"passed on to INIDENT of the next lower priority card position\"). Not traced on the 324409 photos. An empty slot between the CPU and a card breaks the chain (ND-06.016.01 Fig V.3.1 notes 1 and 3, and section on IDENT: \"Empty slot positions break the ... search chain\"; \"Modules not using the ... search chain should strap IN to OUT\"): fill slots 2, 3, 4 in order with no gaps. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "IDENT-OUT-PL4",
      "active": "low",
      "pins": [
        {
          "at": "J.PL4.c22",
          "confidence": "inferred",
          "note": "OUTIDENT of the last slot; nothing follows it on a 4-slot board"
        }
      ],
      "note": "End of the IDENT chain: OUTIDENT of slot 4, the last slot. No connection on this board (inferred): no ND document names a load or termination for it (880630: none on the chains), and on the 12-slot board the same pin only feeds INIDENT of slot 5. A card in slot 4 that passes the chain on drives nothing, which no source says is a fault. In a crate with a bus extender, the MASTER BEX takes this place (ND-06.016.01, placement rules). Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "GRANT-IN-PL1",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a23",
          "confidence": "inferred",
          "note": "INGRANT of the CPU slot: the CPU starts the chain on OUTGRANT and does not read INGRANT (inferred); left unconnected"
        }
      ],
      "note": "Start of the GRANT chain: INGRANT of slot 1, the CPU slot. No connection on this board (inferred). Evidence: ND-06.016.01 Appendix F.2: \"INGRANT originates in the OUTGRANT from controlling unit\", and the bus-extension section: the chain signals \"all are generated by the CPU module\"; the ND-120 3202D CPU in Verilog (nd-120 repository, ND3202D.v port list) has an OUTGRANT port but no INGRANT port; ND-06.016.01 names no pull-up or strap for it. What the real 324409 does with this pin is not traced: open. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "GRANT-PL1-PL2",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c23",
          "confidence": "read",
          "note": "OUTGRANT"
        },
        {
          "at": "J.PL2.a23",
          "confidence": "read",
          "note": "INGRANT"
        }
      ],
      "note": "Chain link, not bused: OUTGRANT of slot 1 to INGRANT of slot 2. Read from ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): \"INCONTR - OUTCONTR, INGRANT - OUTGRANT, and INIDENT - OUTIDENT are connected OUTxxxx to INxxxx (daisy-chain)\"; also ND-06.016.01 Appendix F.2 (\"passed on to INGRANT of the next lower priority card position\"). Not traced on the 324409 photos. An empty slot between the CPU and a card breaks the chain (ND-06.016.01 Fig V.3.1 notes 1 and 3, and section on IDENT: \"Empty slot positions break the ... search chain\"; \"Modules not using the ... search chain should strap IN to OUT\"): fill slots 2, 3, 4 in order with no gaps. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "GRANT-PL2-PL3",
      "active": "low",
      "pins": [
        {
          "at": "J.PL2.c23",
          "confidence": "read",
          "note": "OUTGRANT"
        },
        {
          "at": "J.PL3.a23",
          "confidence": "read",
          "note": "INGRANT"
        }
      ],
      "note": "Chain link, not bused: OUTGRANT of slot 2 to INGRANT of slot 3. Read from ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): \"INCONTR - OUTCONTR, INGRANT - OUTGRANT, and INIDENT - OUTIDENT are connected OUTxxxx to INxxxx (daisy-chain)\"; also ND-06.016.01 Appendix F.2 (\"passed on to INGRANT of the next lower priority card position\"). Not traced on the 324409 photos. An empty slot between the CPU and a card breaks the chain (ND-06.016.01 Fig V.3.1 notes 1 and 3, and section on IDENT: \"Empty slot positions break the ... search chain\"; \"Modules not using the ... search chain should strap IN to OUT\"): fill slots 2, 3, 4 in order with no gaps. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "GRANT-PL3-PL4",
      "active": "low",
      "pins": [
        {
          "at": "J.PL3.c23",
          "confidence": "read",
          "note": "OUTGRANT"
        },
        {
          "at": "J.PL4.a23",
          "confidence": "read",
          "note": "INGRANT"
        }
      ],
      "note": "Chain link, not bused: OUTGRANT of slot 3 to INGRANT of slot 4. Read from ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): \"INCONTR - OUTCONTR, INGRANT - OUTGRANT, and INIDENT - OUTIDENT are connected OUTxxxx to INxxxx (daisy-chain)\"; also ND-06.016.01 Appendix F.2 (\"passed on to INGRANT of the next lower priority card position\"). Not traced on the 324409 photos. An empty slot between the CPU and a card breaks the chain (ND-06.016.01 Fig V.3.1 notes 1 and 3, and section on IDENT: \"Empty slot positions break the ... search chain\"; \"Modules not using the ... search chain should strap IN to OUT\"): fill slots 2, 3, 4 in order with no gaps. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "GRANT-OUT-PL4",
      "active": "low",
      "pins": [
        {
          "at": "J.PL4.c23",
          "confidence": "inferred",
          "note": "OUTGRANT of the last slot; nothing follows it on a 4-slot board"
        }
      ],
      "note": "End of the GRANT chain: OUTGRANT of slot 4, the last slot. No connection on this board (inferred): no ND document names a load or termination for it (880630: none on the chains), and on the 12-slot board the same pin only feeds INGRANT of slot 5. A card in slot 4 that passes the chain on drives nothing, which no source says is a fault. In a crate with a bus extender, the MASTER BEX takes this place (ND-06.016.01, placement rules). Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "CONTR-IN-PL1",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a21",
          "confidence": "inferred",
          "note": "INCONTR of the CPU slot: the CPU starts the chain on OUTCONTR and does not read INCONTR (inferred); left unconnected"
        }
      ],
      "note": "Start of the CONTR chain: INCONTR of slot 1, the CPU slot. No connection on this board (inferred). Evidence: ND-06.016.01 Appendix F.2: \"INCONTR originates in the OUTCONTR from controlling unit\", and the bus-extension section: the chain signals \"all are generated by the CPU module\"; the ND-120 3202D CPU in Verilog (nd-120 repository, ND3202D.v port list) has an OUTCONTR port but no INCONTR port; ND-06.016.01 names no pull-up or strap for it. What the real 324409 does with this pin is not traced: open. The CONTR chain is \"for future use\" (ND-06.016.01 section on bus extension) and source/used E in Appendix F.2. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "CONTR-PL1-PL2",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c21",
          "confidence": "read",
          "note": "OUTCONTR"
        },
        {
          "at": "J.PL2.a21",
          "confidence": "read",
          "note": "INCONTR"
        }
      ],
      "note": "Chain link, not bused: OUTCONTR of slot 1 to INCONTR of slot 2. Read from ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): \"INCONTR - OUTCONTR, INGRANT - OUTGRANT, and INIDENT - OUTIDENT are connected OUTxxxx to INxxxx (daisy-chain)\"; also ND-06.016.01 Appendix F.2 (\"passed on to INCONTR of the next lower priority card position\"). Not traced on the 324409 photos. An empty slot between the CPU and a card breaks the chain (ND-06.016.01 Fig V.3.1 notes 1 and 3, and section on IDENT: \"Empty slot positions break the ... search chain\"; \"Modules not using the ... search chain should strap IN to OUT\"): fill slots 2, 3, 4 in order with no gaps. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "CONTR-PL2-PL3",
      "active": "low",
      "pins": [
        {
          "at": "J.PL2.c21",
          "confidence": "read",
          "note": "OUTCONTR"
        },
        {
          "at": "J.PL3.a21",
          "confidence": "read",
          "note": "INCONTR"
        }
      ],
      "note": "Chain link, not bused: OUTCONTR of slot 2 to INCONTR of slot 3. Read from ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): \"INCONTR - OUTCONTR, INGRANT - OUTGRANT, and INIDENT - OUTIDENT are connected OUTxxxx to INxxxx (daisy-chain)\"; also ND-06.016.01 Appendix F.2 (\"passed on to INCONTR of the next lower priority card position\"). Not traced on the 324409 photos. An empty slot between the CPU and a card breaks the chain (ND-06.016.01 Fig V.3.1 notes 1 and 3, and section on IDENT: \"Empty slot positions break the ... search chain\"; \"Modules not using the ... search chain should strap IN to OUT\"): fill slots 2, 3, 4 in order with no gaps. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "CONTR-PL3-PL4",
      "active": "low",
      "pins": [
        {
          "at": "J.PL3.c21",
          "confidence": "read",
          "note": "OUTCONTR"
        },
        {
          "at": "J.PL4.a21",
          "confidence": "read",
          "note": "INCONTR"
        }
      ],
      "note": "Chain link, not bused: OUTCONTR of slot 3 to INCONTR of slot 4. Read from ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): \"INCONTR - OUTCONTR, INGRANT - OUTGRANT, and INIDENT - OUTIDENT are connected OUTxxxx to INxxxx (daisy-chain)\"; also ND-06.016.01 Appendix F.2 (\"passed on to INCONTR of the next lower priority card position\"). Not traced on the 324409 photos. An empty slot between the CPU and a card breaks the chain (ND-06.016.01 Fig V.3.1 notes 1 and 3, and section on IDENT: \"Empty slot positions break the ... search chain\"; \"Modules not using the ... search chain should strap IN to OUT\"): fill slots 2, 3, 4 in order with no gaps. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "CONTR-OUT-PL4",
      "active": "low",
      "pins": [
        {
          "at": "J.PL4.c21",
          "confidence": "inferred",
          "note": "OUTCONTR of the last slot; nothing follows it on a 4-slot board"
        }
      ],
      "note": "End of the CONTR chain: OUTCONTR of slot 4, the last slot. No connection on this board (inferred): no ND document names a load or termination for it (880630: none on the chains), and on the 12-slot board the same pin only feeds INCONTR of slot 5. A card in slot 4 that passes the chain on drives nothing, which no source says is a fault. In a crate with a bus extender, the MASTER BEX takes this place (ND-06.016.01, placement rules). Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA0-PL1",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c13",
          "confidence": "read",
          "note": "card position code pin of slot 1; value 0, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA0 of slot 1, one net per slot, not bused. Its code value is 0 (slot 1 code PA0-PA3 = 0011, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA0-PL2",
      "active": "low",
      "pins": [
        {
          "at": "J.PL2.c13",
          "confidence": "read",
          "note": "card position code pin of slot 2; value 0, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA0 of slot 2, one net per slot, not bused. Its code value is 0 (slot 2 code PA0-PA3 = 0010, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA0-PL3",
      "active": "low",
      "pins": [
        {
          "at": "J.PL3.c13",
          "confidence": "read",
          "note": "card position code pin of slot 3; value 0, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA0 of slot 3, one net per slot, not bused. Its code value is 0 (slot 3 code PA0-PA3 = 0001, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA0-PL4",
      "active": "low",
      "pins": [
        {
          "at": "J.PL4.c13",
          "confidence": "read",
          "note": "card position code pin of slot 4; value 0, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA0 of slot 4, one net per slot, not bused. Its code value is 0 (slot 4 code PA0-PA3 = 0000, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA1-PL1",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a13",
          "confidence": "read",
          "note": "card position code pin of slot 1; value 0, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA1 of slot 1, one net per slot, not bused. Its code value is 0 (slot 1 code PA0-PA3 = 0011, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA1-PL2",
      "active": "low",
      "pins": [
        {
          "at": "J.PL2.a13",
          "confidence": "read",
          "note": "card position code pin of slot 2; value 0, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA1 of slot 2, one net per slot, not bused. Its code value is 0 (slot 2 code PA0-PA3 = 0010, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA1-PL3",
      "active": "low",
      "pins": [
        {
          "at": "J.PL3.a13",
          "confidence": "read",
          "note": "card position code pin of slot 3; value 0, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA1 of slot 3, one net per slot, not bused. Its code value is 0 (slot 3 code PA0-PA3 = 0001, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA1-PL4",
      "active": "low",
      "pins": [
        {
          "at": "J.PL4.a13",
          "confidence": "read",
          "note": "card position code pin of slot 4; value 0, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA1 of slot 4, one net per slot, not bused. Its code value is 0 (slot 4 code PA0-PA3 = 0000, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA2-PL1",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.c14",
          "confidence": "read",
          "note": "card position code pin of slot 1; value 1, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA2 of slot 1, one net per slot, not bused. Its code value is 1 (slot 1 code PA0-PA3 = 0011, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA2-PL2",
      "active": "low",
      "pins": [
        {
          "at": "J.PL2.c14",
          "confidence": "read",
          "note": "card position code pin of slot 2; value 1, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA2 of slot 2, one net per slot, not bused. Its code value is 1 (slot 2 code PA0-PA3 = 0010, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA2-PL3",
      "active": "low",
      "pins": [
        {
          "at": "J.PL3.c14",
          "confidence": "read",
          "note": "card position code pin of slot 3; value 0, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA2 of slot 3, one net per slot, not bused. Its code value is 0 (slot 3 code PA0-PA3 = 0001, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA2-PL4",
      "active": "low",
      "pins": [
        {
          "at": "J.PL4.c14",
          "confidence": "read",
          "note": "card position code pin of slot 4; value 0, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA2 of slot 4, one net per slot, not bused. Its code value is 0 (slot 4 code PA0-PA3 = 0000, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA3-PL1",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a14",
          "confidence": "read",
          "note": "card position code pin of slot 1; value 1, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA3 of slot 1, one net per slot, not bused. Its code value is 1 (slot 1 code PA0-PA3 = 0011, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA3-PL2",
      "active": "low",
      "pins": [
        {
          "at": "J.PL2.a14",
          "confidence": "read",
          "note": "card position code pin of slot 2; value 0, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA3 of slot 2, one net per slot, not bused. Its code value is 0 (slot 2 code PA0-PA3 = 0010, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA3-PL3",
      "active": "low",
      "pins": [
        {
          "at": "J.PL3.a14",
          "confidence": "read",
          "note": "card position code pin of slot 3; value 1, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA3 of slot 3, one net per slot, not bused. Its code value is 1 (slot 3 code PA0-PA3 = 0001, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "PA3-PL4",
      "active": "low",
      "pins": [
        {
          "at": "J.PL4.a14",
          "confidence": "read",
          "note": "card position code pin of slot 4; value 0, tied to +5V or 0V (which one is open)"
        }
      ],
      "note": "Card position code PA3 of slot 4, one net per slot, not bused. Its code value is 0 (slot 4 code PA0-PA3 = 0000, counted from slot 4, the slot furthest from the CPU; on the 12-slot 324409 the same slot would have a different code). Source: ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): PA0-PA3 \"are connected to +5V and 0V\" per slot, binary sequence PA0 PA1 PA2 PA3 = 0000 at the position furthest from the CPU, 0001 the next, 0010 the next (PA3 is the lowest bit); \"previously used by memory cards, but are now no longer used\". ND-06.014.02 2.4.2.3 / ND-06.015.02: the code lets a 64K memory card with lower limit 88 take its address range from its slot (position furthest from the CPU = 0-64K). OPEN: which rail stands for 0 and which for 1 (the page says only \"+5V and 0V\"; the bus lines are active low, so 0 = +5V is possible), so the pin is not yet joined to GND or +5V on this sheet. Not used by ND-110 and later cards. Not terminated (ND-100-BUS termination (880630): no resistors on PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT)."
    },
    {
      "name": "SEMRQ",
      "active": "low",
      "pins": [
        {
          "at": "J.PL1.a17",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot; ND-100-BUS termination (880630) terminates a17 at both ends like every other control line, so it is one bus line, not a position code"
        },
        {
          "at": "J.PL2.a17",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot; ND-100-BUS termination (880630) terminates a17 at both ends like every other control line, so it is one bus line, not a position code"
        },
        {
          "at": "J.PL3.a17",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot; ND-100-BUS termination (880630) terminates a17 at both ends like every other control line, so it is one bus line, not a position code"
        },
        {
          "at": "J.PL4.a17",
          "confidence": "inferred",
          "note": "bused: the same C pin joined in every slot; ND-100-BUS termination (880630) terminates a17 at both ends like every other control line, so it is one bus line, not a position code"
        },
        {
          "at": "RN-L5.4",
          "confidence": "inferred",
          "note": "SEMRQ is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        },
        {
          "at": "RN-R5.4",
          "confidence": "inferred",
          "note": "SEMRQ is terminated 180/390 ohm to +5V and ground at both ends (READ, ND-100-BUS termination (880630)); this pack pin is a layout choice of this design, the real board's pin is OPEN"
        }
      ],
      "note": "ND-100 bus line a17, SEMRQ~ (semaphore request, active low): source CPU, used by memory, 180/390 ohm to +5V (ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages); drawn SEMRQ~ at C A17 on the ND-120 3202 CPU board, sheet 4 of 50, into 74F244 at 5C (owner's decision 2026-11-30, catalog/signals/nd-bus-nd100.json). Older name PANREQ in ND-06.016.01 Appendix F.2 (1980). The earlier sheet took it as a per-slot position code; the termination document makes it a bused, terminated line. Termination: 180/390 ohm to +5V/GND, 3.4 V at each end (ND-100-BUS termination (880630))."
    }
  ],
  "layout": {
    "wires": []
  },
  "connectors": [
    {
      "ref": "J.PL1",
      "catalog": "nd100-c-connector",
      "use": "slot 1: ND-100 C plug (card position PL1), the CPU slot (inferred from the 322650 note: position 1 only for the CPU card)",
      "standard": "DIN 41612",
      "rows": [
        "a",
        "b",
        "c"
      ],
      "pinsPerRow": 32
    },
    {
      "ref": "J.PL2",
      "catalog": "nd100-c-connector",
      "use": "slot 2: ND-100 C plug (card position PL2)",
      "standard": "DIN 41612",
      "rows": [
        "a",
        "b",
        "c"
      ],
      "pinsPerRow": 32
    },
    {
      "ref": "J.PL3",
      "catalog": "nd100-c-connector",
      "use": "slot 3: ND-100 C plug (card position PL3)",
      "standard": "DIN 41612",
      "rows": [
        "a",
        "b",
        "c"
      ],
      "pinsPerRow": 32
    },
    {
      "ref": "J.PL4",
      "catalog": "nd100-c-connector",
      "use": "slot 4: ND-100 C plug (card position PL4)",
      "standard": "DIN 41612",
      "rows": [
        "a",
        "b",
        "c"
      ],
      "pinsPerRow": 32
    }
  ],
  "board": {
    "number": "6036",
    "partNumber": "324409",
    "title": "ND-100 Compact backwiring",
    "group": "1I",
    "description": "The backwiring in the ND-100 Compact with 12 card positions.",
    "printVersion": "B",
    "ecoVersion": "B",
    "printVersions": [
      {
        "print": "B",
        "eco": "B"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 98,
        "heightMm": 267
      },
      "layers": 4
    },
    "releaseDate": "31. Aug. 1983",
    "connectors": [
      {
        "text": "The C connector on ND-100 cards x 12 pieces"
      },
      {
        "text": "+5V rail"
      },
      {
        "text": "+5V STDBY"
      },
      {
        "text": "+12V"
      },
      {
        "text": "Other bus signals"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read"
      }
    }
  },
  "photos": [
    {
      "file": "324409-nd-100-backwiring-4-slot-files/photos/324409-component-side-B-with-rail.jpg",
      "side": "component",
      "version": "B",
      "variant": "with rail",
      "caption": "Component side, PCB version B, with rail",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read",
        "quote": "picture nd-324409-B1.jpg on the board's page"
      }
    },
    {
      "file": "324409-nd-100-backwiring-4-slot-files/photos/324409-solder-side-B-with-rail.jpg",
      "side": "solder",
      "version": "B",
      "variant": "with rail",
      "caption": "Solder side, PCB version B, with rail",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read",
        "quote": "picture nd-324409-B2.jpg on the board's page"
      }
    },
    {
      "file": "324409-nd-100-backwiring-4-slot-files/photos/324409-component-side-B-without-rail.jpg",
      "side": "component",
      "version": "B",
      "variant": "without rail",
      "caption": "Component side, PCB version B, without rail",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read",
        "quote": "picture nd-324409-B3.jpg on the board's page"
      }
    },
    {
      "file": "324409-nd-100-backwiring-4-slot-files/photos/324409-solder-side-B-without-rail.jpg",
      "side": "solder",
      "version": "B",
      "variant": "without rail",
      "caption": "Solder side, PCB version B, without rail",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-other/nd-324409.html",
        "confidence": "read",
        "quote": "picture nd-324409-B4.jpg on the board's page"
      }
    }
  ],
  "io": {
    "summary": "ND-100 backwiring cut down to 4 slots: carries the ND-100 bus (plug C) between the card slots; no IOX of its own",
    "role": "backplane",
    "facts": [
      {
        "text": "Card positions: the real board 324409 has 12; this design has 4 (owner, 2026-11-30)",
        "source": "ND PCB catalogue 324409; owner decision",
        "confidence": "proven"
      },
      {
        "text": "Slot 1 is the CPU slot",
        "source": "322650 catalogue note (position 1 only for the CPU card), taken over for 324409",
        "confidence": "inferred"
      },
      {
        "text": "IDENT, GRANT and CONTR are chained slot to slot (OUT of slot n to IN of slot n+1), not bused",
        "source": "ND-06.026.1 ND-110 Functional Description, chapter 4.2, printed page 106 (read from the page image): \"INCONTR - OUTCONTR, INGRANT - OUTGRANT, and INIDENT - OUTIDENT are connected OUTxxxx to INxxxx (daisy-chain)\"; ND-06.016.01 Appendix F.2",
        "confidence": "proven"
      },
      {
        "text": "Chain ends: slot 1 IN pins and slot 4 OUT pins are left unconnected; the CPU starts each chain on its OUT pin and has no IN input (ND3202D Verilog port list); no ND document names a strap or load at either end",
        "source": "ND-06.016.01 Appendix F.2 and bus-extension section; nd-120 ND3202D.v",
        "confidence": "inferred"
      },
      {
        "text": "Empty slots: an empty slot between the CPU and a card breaks the IDENT and GRANT chains, so cards go in slots 2, 3, 4 with no gap; a card that does not use a chain straps IN to OUT on the card. No ND jumper card or backplane strap for an empty slot is known",
        "source": "ND-06.016.01 section on interrupt ident (notes 1 and 3), Fig V.3.1 notes 1 and 3, Note 1 under PIO interrupts",
        "confidence": "proven"
      },
      {
        "text": "Position codes PA0-PA3: each slot tied to +5V and 0V in a binary code counting up from the slot furthest from the CPU (slot 4 = 0000, slot 3 = 0001, slot 2 = 0010, slot 1 = 0011, PA3 lowest bit); which rail is 0 is not known",
        "source": "ND-06.026.1 ND-110 Functional Description, printed page 106",
        "confidence": "inferred"
      },
      {
        "text": "Termination at both ends: BD0-23 220/330 ohm to +5V/GND (3.0 V); the control lines 180/390 ohm to +5V/GND (3.4 V); BREF, BDRY, BINACK, BMCL, BMEM, BMINH 180/390 ohm to +5V standby/GND; PA0-3 and the IDENT, GRANT and CONTR chains not terminated",
        "source": "ND-100 / General Product Information, ND-100-BUS termination, dated 880630, 2 pages",
        "confidence": "proven"
      },
      {
        "text": "Which pack and pack pin carries which line on the real 324409 board; whether its BD packs are 220/330 (the photos read only 180/390)",
        "source": "photos of 324409 (red board); docs/324409-4-slot-reading.md",
        "confidence": "unknown"
      }
    ]
  }
}
