{
  "format": "nd-netlist",
  "formatVersion": 1,
  "file": {
    "revision": 1,
    "modified": "2026-11-29T19:05:14Z"
  },
  "sheet": {
    "id": "3107",
    "title": "8-TERMINAL",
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
    "number": "3107",
    "title": "8-Terminal",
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
    "summary": "Card 3105 - 8-Telex interface; Card 3107 - 8-Terminal; Card 3111 - 8-Terminal with buffer (FIFO)",
    "role": "device",
    "facts": [
      {
        "text": "card no: 3105; part no(s): 324005; pcb.json title: N-100 8-Term Telex If; ndSystem: 100; photos: 2/2; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324005.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3107; pcb.json title: not found in pcb.json (searched number 3107 in pcb-all.tsv)",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3111; part no(s): 324011; pcb.json title: N-100 8-Term If with FIFO; ndSystem: 100; photos: 2/4; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324011.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "card no: 3111; part no(s): 324119; pcb.json title: N-100 8-Term FIFO If 19.2 kBd; ndSystem: 100; photos: 2/4; sourceUrl: http://norsk-data.com/hardware/nd-100/nd-324119.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "FD D.30 (12351) 3105: same group table plus an extended range; thumbwheel value 1 selects terminals 65-128 at 140400-141377, reachable only with IOXT. PROVEN.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "FD D.32 (12557) 3107 8-Terminal. PROVEN that it exists.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "FD D.34 (12800) 3111: \"similar to 3013 and 3107\", with the extended range. OCR prints \"56-68\" for group 0, which should read 65-68 (doubtful OCR).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Ident codes for 3105/3107/3111 extended terminals: not found in the OCR text (searched FD D.30-D.34).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "FIFO lock: SINTRAN uses input control bit 2 to lock / unlock the FIFO (MP-P2-TERM-DRIV.NPL:1283-1294, XONREAD) and a 5FIFO bit in TINFO. MATCHES-SINTRAN; no manual text found for the bit; neither emulator models it (RetroCore --rxfifo/--txfifo are host buffers, EMULATOR-ONLY).",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Emulator code: none specific; terminals 65-128 not in either table.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      }
    ],
    "note": "Some research sections cover several cards; their rows are copied into each card's file. Read the row's own note to see which card it is for."
  }
}
