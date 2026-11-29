{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 4,
    "modified": "2026-11-29T22:43:23Z"
  },
  "sheet": {
    "id": "2A50",
    "title": "SYNCHRONOUS MODEM BUFFER 1050",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "drawn": "1973-11-06",
    "updated": "1973-11-28",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 64,
      "image": "docs/sources/nord-10/2A50-sync-modem-buffer-1050.png"
    },
    "note": "Parts, gates and wires read pin by pin from the scan on 2026-11-23. Switch blocks, resistors, capacitors and straps are passive parts (added 2026-11-23, docs/2A50-passives-and-pins.md). Pins of a 74153/74157 drawn as a stack of small boxes are read with the rule that a pin number sits above its wire. Register-level reading: docs/2A50-reading.md; catalogue map: docs/2A50-catalogue-map.md."
  },
  "parts": [
    {
      "ref": "7-8C-D",
      "type": "COM2601",
      "function": "USRT, synchronous receiver/transmitter",
      "confidence": "read",
      "note": "pin use matched against the SMC COM2601 datasheet",
      "page": "1"
    },
    {
      "ref": "13E",
      "type": "DM8160",
      "function": "address comparator against the modem number switches 15E",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "7442",
      "function": "register decoder",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "7404",
      "function": "inverters for BA0, BA1",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "7402",
      "function": "sync register strobes ISCW, OSCW",
      "confidence": "read",
      "note": "type proved by pin numbers 2,3>1 5,6>4 8,9>10 and the parts-list count",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "74153",
      "function": "status multiplexer",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "3E",
      "type": "74153",
      "function": "status multiplexer",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "5E",
      "type": "74153",
      "function": "status multiplexer",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "74153",
      "function": "status multiplexer",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "74157",
      "function": "clears the interrupt enable that answered IDENT",
      "confidence": "read",
      "note": "corrected 2026-11-23: the box is printed 74157 (earlier entry said 74153); pins 14,13>12 11,10>9 2,3>4 5,6>7, select 1 = BA1, strobe 15 = CL",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "74153",
      "function": "bus answer multiplexer: INT (pins 6,5,4,3 > 7, LEV10/LEV12 selected by BA0/BA1) and DINPUT (pins 10,11,12,13 > 9, from DEQL)",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "8098",
      "function": "status buffer",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "8098",
      "function": "status buffer, bits 10-15",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "7E",
      "type": "8097",
      "function": "chip status buffer",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "7474",
      "function": "character interrupt enables IRFTIE, ORFTIE",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "7474",
      "function": "error interrupt enables IERRIE, OERRIE",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "7474",
      "function": "CDSTL and PRQTS",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "74174",
      "function": "input control latch",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "74157",
      "function": "test mode: swaps modem clocks and data for internal clock and loop-back",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "17D",
      "type": "74221",
      "function": "one-shot for the receiver reset, and the timeout oscillator",
      "confidence": "read",
      "note": "Pins 4 (2A) and 5 (2B) are unused: not drawn on the sheet (drawing page 64). Timing parts: R-17D-1..3 and C-17D-1..3.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "7497",
      "function": "timeout counter",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "7451",
      "function": "level 12 request (gate 1, pins 9,10,13,1>8) and level 10 request (gate 2, pins 3,2,5,4>6)",
      "confidence": "read",
      "note": "one 7451 holds both AND-OR-INVERT gates; the parts list has 1 x 7451. Gate 1 output pin 8 goes only to inverter 7B pin 11 (net N_3B_8); 7B pin 10 is LEV12_1. Read again at 1200 dpi 2026-11-23: inputs 9 IRFTIE, 10 IRFT, 13 IERR, 1 IERRIE; 3 ORFTIE, 2 ORFT, 5 OERR, 4 OERRIE. The pairs (1,13)(9,10)(2,3)(4,5) are the AND pairs of the 7450/7451 pinout, so each enable is ANDed with its own condition.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "7438",
      "function": "open-collector NAND buffers driving LEV12, LEV10, INPUT and CONNECT onto the bus",
      "confidence": "read",
      "note": "corrected 2026-11-23: drawn as a pointed box with a bar (7438 shape), pins 9,10>8 1,2>3 4,5>6 12,13>11; the earlier entry said 7451. The parts list has one 7451 and one 7438.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "7404",
      "function": "bus receivers (inverters) for BD2, BD8, BD9, BD13, BD15 and the TINPUT enable",
      "confidence": "read",
      "note": "box-with-triangle inverter shape; all six gates read: 1>2 3>4 5>6 9>8 11>10 13>12",
      "page": "1"
    },
    {
      "ref": "11E",
      "type": "7400",
      "function": "NAND gates: BA7/BA8 decode, OSR/IDR and ISR/IDR status enables, IERR",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "7400",
      "function": "NAND gates: TRQTS (half duplex), OACTIVE path, test-mode clock selects",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "7400",
      "function": "NAND gates: clear (ICW and BD4, master clear MC), OACTIVE from RFS",
      "confidence": "read",
      "note": "gate 4 not found on the sheet",
      "page": "1"
    },
    {
      "ref": "17C",
      "type": "7400",
      "function": "NAND gates: CL, timeout clear, timeout counter clear, CDSTL clear",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "7400",
      "function": "NAND gates: feed the IDENT clear multiplexer 1C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "9E",
      "type": "7402",
      "function": "NOR gates: address decode (BA6), receiver reset strobe, IERR",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "7402",
      "function": "NOR gates: interrupt level combine, constant H1, OUTIDENT",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "7404",
      "function": "bus receivers (inverters) for BD3-BD7 and the level 12 path",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "7408",
      "function": "AND gates: CARRERR, ISYNERR, SR (status read)",
      "confidence": "read",
      "note": "gate 3 not found on the sheet",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "74S157",
      "function": "IDENT answer multiplexer: CLINT, TINPUT, TCONNECT, TINT",
      "confidence": "read",
      "note": "printed 74S157 in the box; the parts list has 1 x 745157 = 74S157",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "8098",
      "function": "bus drivers for status bits 0, 1, 2, 6 (pins 2,4,6,10 > 3,5,7,9) and bus receivers BD0, BD1 (pins 12,14 > 11,13)",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "75154",
      "function": "line receivers: CALLING INDICATOR, TRANSMITTER TIMING, RECEIVER TIMING, CARR",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "75154",
      "function": "line receivers: RECEIVED DATA, READY FOR SENDING, DATA SET READY, SIGNAL DETECTOR",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "75150",
      "function": "line drivers: CONNECT TO LINE, REQUEST TO SEND",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "19A",
      "type": "75150",
      "function": "line drivers: modem pin 93 and TRANSMITTED DATA",
      "confidence": "inferred",
      "note": "position code read as 19A; the 9 could also be a 3, but 13A already holds four 75154 receivers, so it cannot be 13A",
      "page": "1"
    },
    {
      "ref": "18-19E",
      "type": "VP12/12",
      "function": "voltage converter: +5 V in, +12 V and -12 V out (for the COM 2601 and the line drivers)",
      "confidence": "read",
      "note": "pins: 1,24 = +5V; 2,11,12,13,14,23 = GND; 3,22 = +12V; 10,15 = -12V",
      "page": "1"
    },
    {
      "ref": "15E",
      "type": "SW-DIP-4",
      "confidence": "read",
      "note": "Switch block 15E, 4 levers (drawing 2A50, NORD-10 drawing book PDF page 64); each lever joins its line to a common ground rail (read). Which DIP pins are the line side and which the rail side follows the usual DIP layout (pins 1-4 lines, 5-8 rail): inferred. The switches section says what each lever means.",
      "page": "1"
    },
    {
      "ref": "R-15E-1",
      "type": "R",
      "confidence": "read",
      "note": "No name on the drawing; the name is made from the chip it serves. Pull-up from +5V to SMN3 at lever 1 of 15E (drawing 2A50, NORD-10 drawing book PDF page 64). No value written on the drawing and none readable on the photo: value open. One resistor is drawn solid to line 1, lines 2-4 have dashed stubs; four separate resistors (read on the photo; inferred from the logic too, since one shared resistor would join the lines).",
      "serves": "15E",
      "page": "1"
    },
    {
      "ref": "R-15E-2",
      "type": "R",
      "confidence": "read",
      "note": "No name on the drawing; the name is made from the chip it serves. Pull-up from +5V to SMN2 at lever 2 of 15E (drawing 2A50, NORD-10 drawing book PDF page 64). No value written on the drawing and none readable on the photo: value open. One resistor is drawn solid to line 1, lines 2-4 have dashed stubs; four separate resistors (read on the photo; inferred from the logic too, since one shared resistor would join the lines).",
      "serves": "15E",
      "page": "1"
    },
    {
      "ref": "R-15E-3",
      "type": "R",
      "confidence": "read",
      "note": "No name on the drawing; the name is made from the chip it serves. Pull-up from +5V to SMN1 at lever 3 of 15E (drawing 2A50, NORD-10 drawing book PDF page 64). No value written on the drawing and none readable on the photo: value open. One resistor is drawn solid to line 1, lines 2-4 have dashed stubs; four separate resistors (read on the photo; inferred from the logic too, since one shared resistor would join the lines).",
      "serves": "15E",
      "page": "1"
    },
    {
      "ref": "R-15E-4",
      "type": "R",
      "confidence": "read",
      "note": "No name on the drawing; the name is made from the chip it serves. Pull-up from +5V to SMN0 at lever 4 of 15E (drawing 2A50, NORD-10 drawing book PDF page 64). No value written on the drawing and none readable on the photo: value open. One resistor is drawn solid to line 1, lines 2-4 have dashed stubs; four separate resistors (read on the photo; inferred from the logic too, since one shared resistor would join the lines).",
      "serves": "15E",
      "page": "1"
    },
    {
      "ref": "1E",
      "type": "SW-DIP-4",
      "confidence": "read",
      "note": "Switch block 1E, 4 levers (drawing 2A50, NORD-10 drawing book PDF page 64); each lever joins its line to a common ground rail (read). Which DIP pins are the line side and which the rail side follows the usual DIP layout (pins 1-4 lines, 5-8 rail): inferred. The switches section says what each lever means.",
      "page": "1"
    },
    {
      "ref": "R-1E-1",
      "type": "R",
      "confidence": "read",
      "note": "No name on the drawing; the name is made from the chip it serves. Pull-up from +5V to IDENT2 at lever 1 of 1E (drawing 2A50, NORD-10 drawing book PDF page 64). No value written on the drawing and none readable on the photo: value open. One resistor is drawn solid to line 1, lines 2-4 have dashed stubs; four separate resistors (read on the photo; inferred from the logic too, since one shared resistor would join the lines).",
      "serves": "1E",
      "page": "1"
    },
    {
      "ref": "R-1E-2",
      "type": "R",
      "confidence": "read",
      "note": "No name on the drawing; the name is made from the chip it serves. Pull-up from +5V to IDENT3 at lever 2 of 1E (drawing 2A50, NORD-10 drawing book PDF page 64). No value written on the drawing and none readable on the photo: value open. One resistor is drawn solid to line 1, lines 2-4 have dashed stubs; four separate resistors (read on the photo; inferred from the logic too, since one shared resistor would join the lines).",
      "serves": "1E",
      "page": "1"
    },
    {
      "ref": "R-1E-3",
      "type": "R",
      "confidence": "read",
      "note": "No name on the drawing; the name is made from the chip it serves. Pull-up from +5V to IDENT4 at lever 3 of 1E (drawing 2A50, NORD-10 drawing book PDF page 64). No value written on the drawing and none readable on the photo: value open. One resistor is drawn solid to line 1, lines 2-4 have dashed stubs; four separate resistors (read on the photo; inferred from the logic too, since one shared resistor would join the lines).",
      "serves": "1E",
      "page": "1"
    },
    {
      "ref": "R-1E-4",
      "type": "R",
      "confidence": "read",
      "note": "No name on the drawing; the name is made from the chip it serves. Pull-up from +5V to IDENT5 at lever 4 of 1E (drawing 2A50, NORD-10 drawing book PDF page 64). No value written on the drawing and none readable on the photo: value open. One resistor is drawn solid to line 1, lines 2-4 have dashed stubs; four separate resistors (read on the photo; inferred from the logic too, since one shared resistor would join the lines).",
      "serves": "1E",
      "page": "1"
    },
    {
      "ref": "R-13E-1",
      "type": "R",
      "confidence": "inferred",
      "note": "No name on the drawing; the name is made from the chip it serves. Pull-up on DEQL, \"1k\" written (drawing 2A50, NORD-10 drawing book PDF page 64).",
      "value": "1k",
      "serves": "13E",
      "page": "1"
    },
    {
      "ref": "R-17D-1",
      "type": "R",
      "confidence": "inferred",
      "note": "No name on the drawing; the name is made from the chip it serves. \"47k\" from +5V (labelled \"+5V\") to 17D pin 7 (drawing 2A50, NORD-10 drawing book PDF page 64).",
      "value": "47k",
      "serves": "17D",
      "page": "1"
    },
    {
      "ref": "C-17D-1",
      "type": "C",
      "confidence": "inferred",
      "note": "No name on the drawing; the name is made from the chip it serves. \"10µF\" between 17D pins 6 and 7 (drawing 2A50, NORD-10 drawing book PDF page 64). Drawn as a plain capacitor, no polarity marked.",
      "value": "10µF",
      "serves": "17D",
      "page": "1"
    },
    {
      "ref": "R-17D-2",
      "type": "R",
      "confidence": "inferred",
      "note": "No name on the drawing; the name is made from the chip it serves. \"10k\" from 17D pin 15 to a bare supply bar, taken as +5V (drawing 2A50, NORD-10 drawing book PDF page 64).",
      "value": "10k",
      "serves": "17D",
      "page": "1"
    },
    {
      "ref": "C-17D-2",
      "type": "C",
      "confidence": "inferred",
      "note": "No name on the drawing; the name is made from the chip it serves. \"220pF\" between 17D pins 14 and 15 (drawing 2A50, NORD-10 drawing book PDF page 64). The photo shows a red \"220pF +-5%\" beside the 74221 (inferred to be this one).",
      "value": "220pF",
      "serves": "17D",
      "page": "1"
    },
    {
      "ref": "R-17D-3",
      "type": "R",
      "confidence": "inferred",
      "note": "No name on the drawing; the name is made from the chip it serves. \"220Ω\" from OSC (17D pin 12) to OSCD (17D pin 10) (drawing 2A50, NORD-10 drawing book PDF page 64).",
      "value": "220Ω",
      "serves": "17D",
      "page": "1"
    },
    {
      "ref": "C-17D-3",
      "type": "C",
      "confidence": "inferred",
      "note": "No name on the drawing; the name is made from the chip it serves. \"10µF\" from OSCD to ground (drawing 2A50, NORD-10 drawing book PDF page 64). Drawn as a plain capacitor, no polarity marked.",
      "value": "10µF",
      "serves": "17D",
      "page": "1"
    },
    {
      "ref": "C-9B-1",
      "type": "C",
      "confidence": "inferred",
      "note": "No name on the drawing; the name is made from the chip it serves. \"1000 pF\" from the bus driver enable 9B.2 = 5C.1 = 5B.1 to ground (drawing 2A50, NORD-10 drawing book PDF page 64). The old board photo shows two red \"2200pF +-5%\" where the drawing has one 2200 pF and two 1000 pF: mismatch, open (docs/2A50-passives-and-pins.md).",
      "value": "1000 pF",
      "serves": "9B",
      "page": "1"
    },
    {
      "ref": "C-11A-1",
      "type": "C",
      "confidence": "inferred",
      "note": "No name on the drawing; the name is made from the chip it serves. \"1000 pF\" from SR (11A.11 = 7A.1 = 7A.15) to ground (drawing 2A50, NORD-10 drawing book PDF page 64). The old board photo shows two red \"2200pF +-5%\" where the drawing has one 2200 pF and two 1000 pF: mismatch, open (docs/2A50-passives-and-pins.md).",
      "value": "1000 pF",
      "serves": "11A",
      "page": "1"
    },
    {
      "ref": "C-19A-1",
      "type": "C",
      "confidence": "inferred",
      "note": "No name on the drawing; the name is made from the chip it serves. \"2200 pF\" from line 95, TRANSM DATA (19A.12) to ground (drawing 2A50, NORD-10 drawing book PDF page 64). The old board photo shows two red \"2200pF +-5%\" where the drawing has one 2200 pF and two 1000 pF: mismatch, open (docs/2A50-passives-and-pins.md).",
      "value": "2200 pF",
      "serves": "19A",
      "page": "1"
    },
    {
      "ref": "W-3D-1",
      "type": "STRAP",
      "confidence": "read",
      "note": "No name on the drawing; the name is made from the chip it serves. Marked \"(STRAP)(GND)\" at 3D.10 (drawing 2A50, NORD-10 drawing book PDF page 64); fitted as drawn (read), so ident bits 0 and 1 are 0.",
      "serves": "3D",
      "page": "1"
    },
    {
      "ref": "W-3D-2",
      "type": "STRAP",
      "confidence": "read",
      "note": "No name on the drawing; the name is made from the chip it serves. Marked \"(STRAP)(GND)\" at 3D.6 (drawing 2A50, NORD-10 drawing book PDF page 64); fitted as drawn (read), so ident bits 0 and 1 are 0.",
      "serves": "3D",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "11D/1",
      "part": "11D",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "11D/2",
      "part": "11D",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "11D/3",
      "part": "11D",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "11D/4",
      "part": "11D",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read",
      "note": "ODW strobe to COM 2601 pin 20"
    },
    {
      "id": "11E/1",
      "part": "11E",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11E/2",
      "part": "11E",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11E/3",
      "part": "11E",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11E/4",
      "part": "11E",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "13B/1",
      "part": "13B",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "13B/2",
      "part": "13B",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13B/3",
      "part": "13B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13B/4",
      "part": "13B",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "17B/1",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "17B/2",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17B/3",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17C/1",
      "part": "17C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "17C/2",
      "part": "17C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17C/3",
      "part": "17C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17C/4",
      "part": "17C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "1B/1",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1B/2",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1B/3",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1B/4",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "9E/1",
      "part": "9E",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "9E/2",
      "part": "9E",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "9E/3",
      "part": "9E",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "9E/4",
      "part": "9E",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "3A/1",
      "part": "3A",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "3A/2",
      "part": "3A",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "3A/3",
      "part": "3A",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "3A/4",
      "part": "3A",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "11C/1",
      "part": "11C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "11C/2",
      "part": "11C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "11C/3",
      "part": "11C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11C/4",
      "part": "11C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11C/6",
      "part": "11C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "7B/1",
      "part": "7B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "7B/2",
      "part": "7B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "7B/3",
      "part": "7B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7B/4",
      "part": "7B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7B/5",
      "part": "7B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "7B/6",
      "part": "7B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "9B/1",
      "part": "9B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "9B/2",
      "part": "9B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "9B/3",
      "part": "9B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "9B/4",
      "part": "9B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9B/5",
      "part": "9B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "9B/6",
      "part": "9B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "11A/1",
      "part": "11A",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11A/2",
      "part": "11A",
      "kind": "and",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11A/4",
      "part": "11A",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5A/1",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read",
      "note": "open collector"
    },
    {
      "id": "5A/2",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read",
      "note": "open collector"
    },
    {
      "id": "5A/3",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read",
      "note": "open collector"
    },
    {
      "id": "5A/4",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read",
      "note": "open collector"
    },
    {
      "id": "3B/1",
      "part": "3B",
      "kind": "and-or-invert",
      "inputs": [
        9,
        10,
        13,
        1
      ],
      "output": 8,
      "confidence": "read",
      "note": "AND-OR-INVERT: NOT((9 AND 10) OR (13 AND 1)), level 12"
    },
    {
      "id": "3B/2",
      "part": "3B",
      "kind": "and-or-invert",
      "inputs": [
        3,
        2,
        5,
        4
      ],
      "output": 6,
      "confidence": "read",
      "note": "AND-OR-INVERT: NOT((3 AND 2) OR (5 AND 4)), level 10"
    },
    {
      "id": "13A/1",
      "part": "13A",
      "kind": "not",
      "inputs": [
        4
      ],
      "output": 13,
      "confidence": "read",
      "note": "line receiver"
    },
    {
      "id": "13A/2",
      "part": "13A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 12,
      "confidence": "read",
      "note": "line receiver"
    },
    {
      "id": "13A/3",
      "part": "13A",
      "kind": "not",
      "inputs": [
        6
      ],
      "output": 11,
      "confidence": "read",
      "note": "line receiver"
    },
    {
      "id": "13A/4",
      "part": "13A",
      "kind": "not",
      "inputs": [
        7
      ],
      "output": 10,
      "confidence": "read",
      "note": "line receiver"
    },
    {
      "id": "15A/1",
      "part": "15A",
      "kind": "not",
      "inputs": [
        4
      ],
      "output": 13,
      "confidence": "read",
      "note": "line receiver"
    },
    {
      "id": "15A/2",
      "part": "15A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 12,
      "confidence": "read",
      "note": "line receiver"
    },
    {
      "id": "15A/3",
      "part": "15A",
      "kind": "not",
      "inputs": [
        6
      ],
      "output": 11,
      "confidence": "read",
      "note": "line receiver"
    },
    {
      "id": "15A/4",
      "part": "15A",
      "kind": "not",
      "inputs": [
        7
      ],
      "output": 10,
      "confidence": "read",
      "note": "line receiver"
    },
    {
      "id": "17A/1",
      "part": "17A",
      "kind": "nand",
      "inputs": [
        2,
        3
      ],
      "output": 12,
      "confidence": "read",
      "note": "line driver, pin 2 = common strobe S"
    },
    {
      "id": "17A/2",
      "part": "17A",
      "kind": "nand",
      "inputs": [
        2,
        4
      ],
      "output": 11,
      "confidence": "read",
      "note": "line driver, pin 2 = common strobe S"
    },
    {
      "id": "19A/1",
      "part": "19A",
      "kind": "nand",
      "inputs": [
        2,
        3
      ],
      "output": 12,
      "confidence": "inferred",
      "note": "line driver, pin 2 = common strobe S"
    },
    {
      "id": "19A/2",
      "part": "19A",
      "kind": "nand",
      "inputs": [
        2,
        4
      ],
      "output": 11,
      "confidence": "inferred",
      "note": "line driver, pin 2 = common strobe S"
    }
  ],
  "nets": [
    {
      "name": "SMN3",
      "active": "low",
      "pins": [
        {
          "at": "13E.4",
          "confidence": "read"
        },
        {
          "at": "15E.1",
          "confidence": "inferred",
          "note": "lever 1 of switch block 15E; pin number from the usual DIP layout"
        },
        {
          "at": "R-15E-1.2",
          "confidence": "read"
        }
      ],
      "note": "switch 15E lever 1, pulled up by R-15E-1"
    },
    {
      "name": "SMN2",
      "active": "low",
      "pins": [
        {
          "at": "13E.13",
          "confidence": "read"
        },
        {
          "at": "15E.2",
          "confidence": "inferred",
          "note": "lever 2 of switch block 15E; pin number from the usual DIP layout"
        },
        {
          "at": "R-15E-2.2",
          "confidence": "read"
        }
      ],
      "note": "switch 15E lever 2, pulled up by R-15E-2"
    },
    {
      "name": "SMN1",
      "active": "low",
      "pins": [
        {
          "at": "13E.10",
          "confidence": "read"
        },
        {
          "at": "15E.3",
          "confidence": "inferred",
          "note": "lever 3 of switch block 15E; pin number from the usual DIP layout"
        },
        {
          "at": "R-15E-3.2",
          "confidence": "read"
        }
      ],
      "note": "switch 15E lever 3, pulled up by R-15E-3"
    },
    {
      "name": "SMN0",
      "active": "low",
      "pins": [
        {
          "at": "13E.6",
          "confidence": "read"
        },
        {
          "at": "15E.4",
          "confidence": "inferred",
          "note": "lever 4 of switch block 15E; pin number from the usual DIP layout"
        },
        {
          "at": "R-15E-4.2",
          "confidence": "read"
        }
      ],
      "note": "switch 15E lever 4, pulled up by R-15E-4"
    },
    {
      "name": "BA9",
      "active": "low",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "13E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA5",
      "active": "low",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "13E.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA4",
      "active": "low",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "13E.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA3",
      "active": "low",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "13E.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA6",
      "active": "low",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "9E.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA7",
      "active": "low",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "11E.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA8",
      "active": "low",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "11E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_11E_3",
      "active": "none",
      "pins": [
        {
          "at": "11E.3",
          "confidence": "read"
        },
        {
          "at": "9E.11",
          "confidence": "read"
        }
      ],
      "note": "automatic name: NAND of BA7 and BA8"
    },
    {
      "name": "N_9E_13",
      "active": "none",
      "pins": [
        {
          "at": "9E.13",
          "confidence": "read"
        },
        {
          "at": "13E.2",
          "confidence": "read"
        }
      ],
      "note": "automatic name"
    },
    {
      "name": "IOXE",
      "active": "low",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "13E.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEQL",
      "active": "high",
      "pins": [
        {
          "at": "13E.9",
          "confidence": "read"
        },
        {
          "at": "11C.9",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        },
        {
          "at": "1A.3",
          "confidence": "read"
        },
        {
          "at": "R-13E-1.2",
          "confidence": "read"
        }
      ],
      "note": "pulled up by R-13E-1 (1k)"
    },
    {
      "name": "N_11C_8",
      "active": "none",
      "pins": [
        {
          "at": "11C.8",
          "confidence": "read"
        },
        {
          "at": "13D.12",
          "confidence": "read"
        }
      ],
      "note": "automatic name: inverted DEQL enables the 7442"
    },
    {
      "name": "BA0",
      "active": "low",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "11C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA0",
      "active": "high",
      "pins": [
        {
          "at": "11C.4",
          "confidence": "read"
        },
        {
          "at": "13D.15",
          "confidence": "read"
        },
        {
          "at": "13C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA1",
      "active": "low",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA1",
      "active": "high",
      "pins": [
        {
          "at": "11C.2",
          "confidence": "read"
        },
        {
          "at": "13D.14",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        },
        {
          "at": "1C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA2",
      "active": "low",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "13D.13",
          "confidence": "read"
        }
      ],
      "note": "no inverter: the decoder sees address bit 2 upside down"
    },
    {
      "name": "ODW",
      "active": "low",
      "pins": [
        {
          "at": "13D.2",
          "confidence": "read"
        },
        {
          "at": "11D.11",
          "confidence": "read",
          "note": "corrected 2026-11-23: was on the H net; at 1200 dpi the mark above this wire is the pin number 11, and the ODW_0 wire's junction loops round the 12 box into the gate, so both inputs are ODW_0 (same pattern as IDR at 11D pins 8 and 9). Drawing PDF page 64."
        },
        {
          "at": "11D.12",
          "confidence": "read"
        }
      ],
      "description": "Register select, offset 5 (ODW): write the character to send.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Register decode (7442 at 13D)",
        "confidence": "inferred"
      }
    },
    {
      "name": "OSR",
      "active": "low",
      "pins": [
        {
          "at": "13D.3",
          "confidence": "read"
        },
        {
          "at": "11E.9",
          "confidence": "read"
        },
        {
          "at": "11A.13",
          "confidence": "read"
        }
      ],
      "description": "Register select, offset 6 (OSR): read the output status.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Register decode (7442 at 13D)",
        "confidence": "inferred"
      }
    },
    {
      "name": "OCW",
      "active": "low",
      "pins": [
        {
          "at": "13D.4",
          "confidence": "read"
        },
        {
          "at": "3C.3",
          "confidence": "read"
        },
        {
          "at": "1D.3",
          "confidence": "read"
        },
        {
          "at": "15C.3",
          "confidence": "read"
        }
      ],
      "description": "Register select, offset 7 (OCW): write the output control word.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Register decode (7442 at 13D)",
        "confidence": "inferred"
      }
    },
    {
      "name": "IDR",
      "active": "low",
      "pins": [
        {
          "at": "13D.5",
          "confidence": "read"
        },
        {
          "at": "11E.10",
          "confidence": "read"
        },
        {
          "at": "11E.13",
          "confidence": "read"
        },
        {
          "at": "11D.8",
          "confidence": "read"
        },
        {
          "at": "11D.9",
          "confidence": "read"
        }
      ],
      "description": "Register select, offset 0 (IDR): read the received character.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Register decode (7442 at 13D)",
        "confidence": "inferred"
      }
    },
    {
      "name": "SCW",
      "active": "low",
      "pins": [
        {
          "at": "13D.6",
          "confidence": "read"
        },
        {
          "at": "11D.3",
          "confidence": "read"
        },
        {
          "at": "11D.5",
          "confidence": "read"
        }
      ],
      "description": "Register select, offset 1 (SCW): write the sync register.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Register decode (7442 at 13D)",
        "confidence": "inferred"
      }
    },
    {
      "name": "ISR",
      "active": "low",
      "pins": [
        {
          "at": "13D.7",
          "confidence": "read"
        },
        {
          "at": "11E.12",
          "confidence": "read"
        },
        {
          "at": "5B.15",
          "confidence": "read"
        },
        {
          "at": "11A.12",
          "confidence": "read"
        }
      ],
      "description": "Register select, offset 2 (ISR): read the input status.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Register decode (7442 at 13D)",
        "confidence": "inferred"
      }
    },
    {
      "name": "ICW",
      "active": "low",
      "pins": [
        {
          "at": "13D.9",
          "confidence": "read"
        },
        {
          "at": "9E.2",
          "confidence": "read"
        },
        {
          "at": "11C.13",
          "confidence": "read"
        },
        {
          "at": "15C.11",
          "confidence": "read"
        },
        {
          "at": "3C.11",
          "confidence": "read",
          "note": "corrected 2026-11-23: the label at this clock pin is ICW with subscript 0 (the same dot as CLDI and as ICW at 15C pin 11), and the drawn wire comes from that label, not from inverter 11C pin 12. The enables therefore load at the END of the ICW strobe (rising edge of ICW_0). OCW_0 clocks the other half the same way."
        },
        {
          "at": "1D.11",
          "confidence": "read",
          "note": "corrected 2026-11-23: the label at this clock pin is ICW with subscript 0 (the same dot as CLDI and as ICW at 15C pin 11), and the drawn wire comes from that label, not from inverter 11C pin 12. The enables therefore load at the END of the ICW strobe (rising edge of ICW_0). OCW_0 clocks the other half the same way."
        }
      ],
      "description": "Register select, offset 3 (ICW): write the input control word.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Register decode (7442 at 13D)",
        "confidence": "inferred"
      }
    },
    {
      "name": "ICW",
      "active": "high",
      "pins": [
        {
          "at": "11C.12",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.39",
          "confidence": "read"
        },
        {
          "at": "17B.5",
          "confidence": "read"
        },
        {
          "at": "11B.9",
          "confidence": "read"
        }
      ],
      "description": "Register select, offset 3 (ICW): write the input control word.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Register decode (7442 at 13D)",
        "confidence": "inferred"
      }
    },
    {
      "name": "IDR",
      "active": "high",
      "pins": [
        {
          "at": "11D.10",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.24",
          "confidence": "read"
        }
      ],
      "description": "Register select, offset 0 (IDR): read the received character.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Register decode (7442 at 13D)",
        "confidence": "inferred"
      }
    },
    {
      "name": "ISCW",
      "active": "high",
      "pins": [
        {
          "at": "11D.1",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.21",
          "confidence": "read"
        }
      ],
      "description": "Strobe that loads the COM 2601's receiver sync character (chip pin 21): SCW selected and data bit 8 = 0.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "SCW, offset 1: sync character write",
        "confidence": "inferred"
      }
    },
    {
      "name": "OSCW",
      "active": "high",
      "pins": [
        {
          "at": "11D.4",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.18",
          "confidence": "read"
        }
      ],
      "description": "Strobe that loads the COM 2601's transmitter fill character (chip pin 18): SCW selected and data bit 9 = 0.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "SCW, offset 1: sync character write",
        "confidence": "read"
      }
    },
    {
      "name": "N_11D_13",
      "active": "none",
      "pins": [
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.20",
          "confidence": "read"
        }
      ],
      "note": "automatic name: ODW strobe to COM 2601 pin 20"
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "13E.1",
          "confidence": "read"
        },
        {
          "at": "19C.4",
          "confidence": "read"
        },
        {
          "at": "19C.12",
          "confidence": "read"
        },
        {
          "at": "17D.3",
          "confidence": "read"
        },
        {
          "at": "17D.11",
          "confidence": "read"
        },
        {
          "at": "15C.4",
          "confidence": "read"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.25",
          "confidence": "read"
        },
        {
          "at": "17A.2",
          "confidence": "read"
        },
        {
          "at": "19A.2",
          "confidence": "read"
        },
        {
          "at": "15A.9",
          "confidence": "inferred",
          "note": "the drawing labels the H supply \"15A9\" = chip 15A pin 9; the 75154 has a resistor inside to +5V on that pin (TI 1974 data book page 4-81)"
        }
      ],
      "note": "pulled high by the resistor inside 15A (75154) on pin 9, labelled \"15A9\" on the drawing; pins marked H on the drawing"
    },
    {
      "name": "H1",
      "active": "high",
      "pins": [
        {
          "at": "3A.10",
          "confidence": "read"
        },
        {
          "at": "3C.10",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        },
        {
          "at": "3C.4",
          "confidence": "read"
        },
        {
          "at": "1D.4",
          "confidence": "read"
        },
        {
          "at": "1C.14",
          "confidence": "read"
        },
        {
          "at": "1C.11",
          "confidence": "read"
        },
        {
          "at": "1C.3",
          "confidence": "read"
        },
        {
          "at": "1C.6",
          "confidence": "read"
        }
      ],
      "note": "7402 3A pins 8 and 9 grounded, so pin 10 is a constant 1"
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "13E.15",
          "confidence": "read"
        },
        {
          "at": "13E.7",
          "confidence": "read"
        },
        {
          "at": "3D.1",
          "confidence": "read"
        },
        {
          "at": "3D.15",
          "confidence": "read"
        },
        {
          "at": "3E.1",
          "confidence": "read"
        },
        {
          "at": "3E.15",
          "confidence": "read"
        },
        {
          "at": "5E.1",
          "confidence": "read"
        },
        {
          "at": "5E.15",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "5D.15",
          "confidence": "read"
        },
        {
          "at": "5D.6",
          "confidence": "read"
        },
        {
          "at": "5D.5",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        },
        {
          "at": "5D.11",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "13C.15",
          "confidence": "read"
        },
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "13C.11",
          "confidence": "read"
        },
        {
          "at": "13C.13",
          "confidence": "read"
        },
        {
          "at": "19C.1",
          "confidence": "read"
        },
        {
          "at": "19C.14",
          "confidence": "read"
        },
        {
          "at": "19C.15",
          "confidence": "read"
        },
        {
          "at": "19C.2",
          "confidence": "read"
        },
        {
          "at": "19C.3",
          "confidence": "read"
        },
        {
          "at": "5C.15",
          "confidence": "read"
        },
        {
          "at": "3A.8",
          "confidence": "read"
        },
        {
          "at": "3A.9",
          "confidence": "read"
        },
        {
          "at": "15B.15",
          "confidence": "read"
        },
        {
          "at": "1A.6",
          "confidence": "read"
        },
        {
          "at": "1A.15",
          "confidence": "read"
        },
        {
          "at": "7E.15",
          "confidence": "read"
        },
        {
          "at": "7E.1",
          "confidence": "read"
        },
        {
          "at": "18-19E.23",
          "confidence": "read"
        },
        {
          "at": "18-19E.2",
          "confidence": "read"
        },
        {
          "at": "18-19E.11",
          "confidence": "read"
        },
        {
          "at": "18-19E.12",
          "confidence": "read"
        },
        {
          "at": "18-19E.13",
          "confidence": "read"
        },
        {
          "at": "18-19E.14",
          "confidence": "read"
        },
        {
          "at": "19A.4",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.4",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read",
          "note": "circled pin to ground: cable-side ground (inferred)"
        },
        {
          "at": "P.82",
          "confidence": "read",
          "note": "circled pin to ground: cable-side ground (inferred)"
        },
        {
          "at": "P.84",
          "confidence": "read",
          "note": "circled pin to ground: cable-side ground (inferred)"
        },
        {
          "at": "P.86",
          "confidence": "read",
          "note": "circled pin to ground: cable-side ground (inferred)"
        },
        {
          "at": "P.94",
          "confidence": "read",
          "note": "circled pin to ground: cable-side ground (inferred)"
        },
        {
          "at": "15E.8",
          "confidence": "inferred",
          "note": "common ground rail of switch block 15E (rail read, pin number from the usual DIP layout)"
        },
        {
          "at": "15E.7",
          "confidence": "inferred",
          "note": "common ground rail of switch block 15E (rail read, pin number from the usual DIP layout)"
        },
        {
          "at": "15E.6",
          "confidence": "inferred",
          "note": "common ground rail of switch block 15E (rail read, pin number from the usual DIP layout)"
        },
        {
          "at": "15E.5",
          "confidence": "inferred",
          "note": "common ground rail of switch block 15E (rail read, pin number from the usual DIP layout)"
        },
        {
          "at": "1E.8",
          "confidence": "inferred",
          "note": "common ground rail of switch block 1E (rail read, pin number from the usual DIP layout)"
        },
        {
          "at": "1E.7",
          "confidence": "inferred",
          "note": "common ground rail of switch block 1E (rail read, pin number from the usual DIP layout)"
        },
        {
          "at": "1E.6",
          "confidence": "inferred",
          "note": "common ground rail of switch block 1E (rail read, pin number from the usual DIP layout)"
        },
        {
          "at": "1E.5",
          "confidence": "inferred",
          "note": "common ground rail of switch block 1E (rail read, pin number from the usual DIP layout)"
        },
        {
          "at": "C-17D-3.2",
          "confidence": "read"
        },
        {
          "at": "C-9B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-11A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-19A-1.2",
          "confidence": "read"
        },
        {
          "at": "W-3D-1.2",
          "confidence": "read"
        },
        {
          "at": "W-3D-2.2",
          "confidence": "read"
        }
      ],
      "note": "3D pins 10 and 6 are marked (STRAP)(GND): ident bits 0-1. 13C pins 5, 3, 11, 13 read by the rule that a pin number sits above its wire. COM 2601 pin 4 is printed in its box as GND"
    },
    {
      "name": "BD0",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "5C.7",
          "confidence": "read"
        },
        {
          "at": "5C.12",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD1",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "read"
        },
        {
          "at": "5C.14",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD2",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "5C.3",
          "confidence": "read"
        },
        {
          "at": "9B.9",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD3",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "5B.7",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD4",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "5B.5",
          "confidence": "read"
        },
        {
          "at": "7B.3",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD5",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "5B.3",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD6",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        },
        {
          "at": "7B.13",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD7",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD8",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "5B.11",
          "confidence": "read"
        },
        {
          "at": "9B.11",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD9",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "5B.13",
          "confidence": "read"
        },
        {
          "at": "9B.13",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD10",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "7A.7",
          "confidence": "read"
        },
        {
          "at": "9E.3",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD11",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.38",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD12",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "7A.3",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.36",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD13",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        },
        {
          "at": "9B.3",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD14",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "7A.13",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.37",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD15",
      "active": "low",
      "drive": "three-state",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "7A.9",
          "confidence": "read"
        },
        {
          "at": "9B.5",
          "confidence": "read"
        }
      ],
      "note": "bus line; driven by an 8098 when the card is read"
    },
    {
      "name": "BD0",
      "active": "high",
      "pins": [
        {
          "at": "5C.11",
          "confidence": "read"
        },
        {
          "at": "3C.12",
          "confidence": "read"
        },
        {
          "at": "3C.2",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD1",
      "active": "high",
      "pins": [
        {
          "at": "5C.13",
          "confidence": "read"
        },
        {
          "at": "1D.12",
          "confidence": "read"
        },
        {
          "at": "1D.2",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD2",
      "active": "high",
      "pins": [
        {
          "at": "9B.8",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.9",
          "confidence": "read"
        },
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "15C.2",
          "confidence": "read"
        },
        {
          "at": "11B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD3",
      "active": "high",
      "pins": [
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.10",
          "confidence": "read"
        },
        {
          "at": "11B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD4",
      "active": "high",
      "pins": [
        {
          "at": "7B.4",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.11",
          "confidence": "read"
        },
        {
          "at": "17B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD5",
      "active": "high",
      "pins": [
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD6",
      "active": "high",
      "pins": [
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD7",
      "active": "high",
      "pins": [
        {
          "at": "7B.8",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.14",
          "confidence": "read"
        },
        {
          "at": "11B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD8",
      "active": "high",
      "pins": [
        {
          "at": "9B.10",
          "confidence": "read"
        },
        {
          "at": "11B.4",
          "confidence": "read"
        },
        {
          "at": "11D.2",
          "confidence": "inferred",
          "note": "label looks like \"BD5\" on the scan; only bit 8 decodes the SINTRAN sync values (docs/2A50-reading.md)"
        }
      ]
    },
    {
      "name": "BD9",
      "active": "high",
      "pins": [
        {
          "at": "9B.12",
          "confidence": "read"
        },
        {
          "at": "11B.3",
          "confidence": "read"
        },
        {
          "at": "11D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD15",
      "active": "high",
      "pins": [
        {
          "at": "9B.6",
          "confidence": "read"
        },
        {
          "at": "11B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_9B_4",
      "active": "none",
      "pins": [
        {
          "at": "9B.4",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.40",
          "confidence": "read"
        }
      ],
      "note": "automatic name: BD13 inverted to COM 2601 pin 40"
    },
    {
      "name": "CLDI",
      "active": "low",
      "pins": [
        {
          "at": "1C.12",
          "confidence": "read"
        },
        {
          "at": "3C.13",
          "confidence": "read"
        }
      ],
      "description": "One of the four lines (CLDI, CLEI, CLDO, CLEO) by which multiplexer 1C clears the interrupt enable that caused an answered IDENT: the data enable if the data condition was set, else the error enable.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Interrupts",
        "confidence": "inferred"
      }
    },
    {
      "name": "CLEI",
      "active": "low",
      "pins": [
        {
          "at": "1C.9",
          "confidence": "read"
        },
        {
          "at": "1D.13",
          "confidence": "read"
        }
      ],
      "description": "One of the four lines (CLDI, CLEI, CLDO, CLEO) by which multiplexer 1C clears the interrupt enable that caused an answered IDENT: the data enable if the data condition was set, else the error enable.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Interrupts",
        "confidence": "inferred"
      }
    },
    {
      "name": "CLDO",
      "active": "low",
      "pins": [
        {
          "at": "1C.4",
          "confidence": "read"
        },
        {
          "at": "3C.1",
          "confidence": "read"
        }
      ],
      "description": "One of the four lines (CLDI, CLEI, CLDO, CLEO) by which multiplexer 1C clears the interrupt enable that caused an answered IDENT: the data enable if the data condition was set, else the error enable.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Interrupts",
        "confidence": "inferred"
      }
    },
    {
      "name": "CLEO",
      "active": "low",
      "pins": [
        {
          "at": "1C.7",
          "confidence": "read"
        },
        {
          "at": "1D.1",
          "confidence": "read"
        }
      ],
      "description": "One of the four lines (CLDI, CLEI, CLDO, CLEO) by which multiplexer 1C clears the interrupt enable that caused an answered IDENT: the data enable if the data condition was set, else the error enable.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Interrupts",
        "confidence": "inferred"
      }
    },
    {
      "name": "IRFTIE",
      "active": "high",
      "pins": [
        {
          "at": "3C.9",
          "confidence": "read"
        },
        {
          "at": "3B.9",
          "confidence": "read"
        },
        {
          "at": "3D.12",
          "confidence": "read"
        }
      ],
      "description": "Input control bit 0: enables the level-12 interrupt on 'character received' (7474 3C).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "ICW, offset 3: input control",
        "confidence": "read"
      }
    },
    {
      "name": "IERRIE",
      "active": "high",
      "pins": [
        {
          "at": "1D.9",
          "confidence": "read"
        },
        {
          "at": "3B.1",
          "confidence": "read"
        },
        {
          "at": "3D.4",
          "confidence": "read"
        }
      ],
      "description": "Input control bit 1: enables the level-12 interrupt on an input error (7474 1D).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "ICW, offset 3: input control",
        "confidence": "read"
      }
    },
    {
      "name": "ORFTIE",
      "active": "high",
      "pins": [
        {
          "at": "3C.5",
          "confidence": "read"
        },
        {
          "at": "3B.3",
          "confidence": "read"
        },
        {
          "at": "3D.11",
          "confidence": "read"
        }
      ],
      "description": "Output control bit 0: enables the level-10 interrupt on 'ready for next character' (3C).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "OCW, offset 7: output control",
        "confidence": "read"
      }
    },
    {
      "name": "OERRIE",
      "active": "high",
      "pins": [
        {
          "at": "1D.5",
          "confidence": "read"
        },
        {
          "at": "3B.4",
          "confidence": "read"
        },
        {
          "at": "3D.5",
          "confidence": "read"
        }
      ],
      "description": "Output control bit 1: enables the level-10 interrupt on an output error (1D).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "OCW, offset 7: output control",
        "confidence": "read"
      }
    },
    {
      "name": "IRFT",
      "active": "high",
      "pins": [
        {
          "at": "7E.11",
          "confidence": "read"
        },
        {
          "at": "3B.10",
          "confidence": "read"
        },
        {
          "at": "1B.10",
          "confidence": "read"
        },
        {
          "at": "3E.12",
          "confidence": "read"
        }
      ],
      "description": "Character ready (the chip's DA); input status bit 3.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Status words",
        "confidence": "read"
      }
    },
    {
      "name": "IERR",
      "active": "high",
      "pins": [
        {
          "at": "11E.6",
          "confidence": "read"
        },
        {
          "at": "3B.13",
          "confidence": "read"
        },
        {
          "at": "1B.13",
          "confidence": "read"
        },
        {
          "at": "5E.4",
          "confidence": "read"
        }
      ],
      "description": "Any input error: IPE or IOR or ISYNERR or CARRERR (11E, 9E); input status bit 4.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Status words",
        "confidence": "read"
      }
    },
    {
      "name": "ORFT",
      "active": "high",
      "pins": [
        {
          "at": "7E.9",
          "confidence": "read"
        },
        {
          "at": "3B.2",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        },
        {
          "at": "3E.11",
          "confidence": "read"
        }
      ],
      "description": "Transmit buffer empty (the chip's TBMT); output status bit 3.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Status words",
        "confidence": "read"
      }
    },
    {
      "name": "OERR",
      "active": "high",
      "pins": [
        {
          "at": "7E.7",
          "confidence": "read"
        },
        {
          "at": "3B.5",
          "confidence": "read"
        },
        {
          "at": "1B.4",
          "confidence": "read"
        },
        {
          "at": "5E.5",
          "confidence": "read"
        },
        {
          "at": "5E.11",
          "confidence": "read"
        }
      ],
      "description": "Output error, from the chip's SCT pin (the transmitter ran empty and sent fill); output status bits 4 and 5. That it means underrun is inferred.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Status words",
        "confidence": "inferred"
      }
    },
    {
      "name": "N_3B_8",
      "active": "none",
      "pins": [
        {
          "at": "3B.8",
          "confidence": "read"
        },
        {
          "at": "7B.11",
          "confidence": "read"
        }
      ],
      "note": "automatic name: level 12 AND-OR-INVERT term"
    },
    {
      "name": "LEV12",
      "active": "high",
      "pins": [
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "5A.10",
          "confidence": "read"
        },
        {
          "at": "13C.4",
          "confidence": "read"
        }
      ],
      "description": "Level-12 interrupt = (IRFTIE and IRFT) or (IERRIE and IERR) (7451 3B, 5A).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Interrupts",
        "confidence": "read"
      }
    },
    {
      "name": "LEV12",
      "active": "low",
      "drive": "open-collector",
      "driveConfidence": "inferred",
      "pullUp": "open",
      "pins": [
        {
          "at": "5A.8",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ],
      "description": "Level-12 interrupt = (IRFTIE and IRFT) or (IERRIE and IERR) (7451 3B, 5A).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Interrupts",
        "confidence": "read"
      }
    },
    {
      "name": "N_3B_6",
      "active": "none",
      "pins": [
        {
          "at": "3B.6",
          "confidence": "read"
        },
        {
          "at": "3A.12",
          "confidence": "read"
        },
        {
          "at": "3A.11",
          "confidence": "read"
        }
      ],
      "note": "automatic name: level 10 AND-OR-INVERT term"
    },
    {
      "name": "LEV10",
      "active": "high",
      "pins": [
        {
          "at": "3A.13",
          "confidence": "read"
        },
        {
          "at": "5A.1",
          "confidence": "read"
        },
        {
          "at": "5A.2",
          "confidence": "read"
        },
        {
          "at": "13C.6",
          "confidence": "read"
        }
      ],
      "description": "Level-10 interrupt = (ORFTIE and ORFT) or (OERRIE and OERR).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Interrupts",
        "confidence": "read"
      }
    },
    {
      "name": "LEV10",
      "active": "low",
      "drive": "open-collector",
      "driveConfidence": "inferred",
      "pullUp": "open",
      "pins": [
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ],
      "description": "Level-10 interrupt = (ORFTIE and ORFT) or (OERRIE and OERR).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Interrupts",
        "confidence": "read"
      }
    },
    {
      "name": "CLINT",
      "active": "high",
      "pins": [
        {
          "at": "1A.7",
          "confidence": "read"
        },
        {
          "at": "1B.9",
          "confidence": "read"
        },
        {
          "at": "1B.12",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        },
        {
          "at": "1B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_1B_8",
      "active": "none",
      "pins": [
        {
          "at": "1B.8",
          "confidence": "read"
        },
        {
          "at": "1C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_1B_11",
      "active": "none",
      "pins": [
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "1C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_1B_3",
      "active": "none",
      "pins": [
        {
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_1B_6",
      "active": "none",
      "pins": [
        {
          "at": "1B.6",
          "confidence": "read"
        },
        {
          "at": "1C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT",
      "active": "high",
      "pins": [
        {
          "at": "13C.7",
          "confidence": "read"
        },
        {
          "at": "1A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DINPUT",
      "active": "high",
      "pins": [
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "1A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TINT",
      "active": "high",
      "pins": [
        {
          "at": "1A.9",
          "confidence": "read"
        },
        {
          "at": "1A.5",
          "confidence": "read"
        },
        {
          "at": "1A.14",
          "confidence": "read"
        },
        {
          "at": "1A.2",
          "confidence": "read"
        },
        {
          "at": "1A.11",
          "confidence": "read"
        },
        {
          "at": "3A.3",
          "confidence": "read"
        }
      ],
      "note": "1A output 9 is fed back to its own inputs"
    },
    {
      "name": "TINPUT",
      "active": "high",
      "pins": [
        {
          "at": "1A.12",
          "confidence": "read"
        },
        {
          "at": "9B.1",
          "confidence": "read"
        },
        {
          "at": "5A.4",
          "confidence": "read"
        },
        {
          "at": "5A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TCONNECT",
      "active": "high",
      "pins": [
        {
          "at": "1A.4",
          "confidence": "read"
        },
        {
          "at": "5A.12",
          "confidence": "read"
        },
        {
          "at": "5A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INPUT",
      "active": "low",
      "drive": "open-collector",
      "driveConfidence": "inferred",
      "pullUp": "open",
      "pins": [
        {
          "at": "5A.6",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CONNECT",
      "active": "low",
      "drive": "open-collector",
      "driveConfidence": "inferred",
      "pullUp": "open",
      "pins": [
        {
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INIDENT",
      "active": "low",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "1A.1",
          "confidence": "read"
        },
        {
          "at": "3A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_3A_1",
      "active": "none",
      "pins": [
        {
          "at": "3A.1",
          "confidence": "read"
        },
        {
          "at": "3A.6",
          "confidence": "read"
        },
        {
          "at": "3A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OUTIDENT",
      "active": "low",
      "pins": [
        {
          "at": "3A.4",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INGRANT",
      "active": "low",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        }
      ],
      "note": "wired straight through to OUTGRANT (pin 8)"
    },
    {
      "name": "N_11E_8",
      "active": "none",
      "pins": [
        {
          "at": "11E.8",
          "confidence": "read"
        },
        {
          "at": "3D.14",
          "confidence": "read"
        },
        {
          "at": "3E.14",
          "confidence": "read",
          "note": "followed on the scan 2026-11-23: the two select lines run down past 3D to pins 2 and 14 of 3E, 5E and 5D with a junction dot at each (11E pin 11 to pin 2, 11E pin 8 to pin 14)"
        },
        {
          "at": "5E.14",
          "confidence": "read",
          "note": "followed on the scan 2026-11-23: the two select lines run down past 3D to pins 2 and 14 of 3E, 5E and 5D with a junction dot at each (11E pin 11 to pin 2, 11E pin 8 to pin 14)"
        },
        {
          "at": "5D.14",
          "confidence": "read",
          "note": "followed on the scan 2026-11-23: the two select lines run down past 3D to pins 2 and 14 of 3E, 5E and 5D with a junction dot at each (11E pin 11 to pin 2, 11E pin 8 to pin 14)"
        }
      ],
      "note": "automatic name: 74153 select A"
    },
    {
      "name": "N_11E_11",
      "active": "none",
      "pins": [
        {
          "at": "11E.11",
          "confidence": "read"
        },
        {
          "at": "3D.2",
          "confidence": "read"
        },
        {
          "at": "3E.2",
          "confidence": "read",
          "note": "followed on the scan 2026-11-23: the two select lines run down past 3D to pins 2 and 14 of 3E, 5E and 5D with a junction dot at each (11E pin 11 to pin 2, 11E pin 8 to pin 14)"
        },
        {
          "at": "5E.2",
          "confidence": "read",
          "note": "followed on the scan 2026-11-23: the two select lines run down past 3D to pins 2 and 14 of 3E, 5E and 5D with a junction dot at each (11E pin 11 to pin 2, 11E pin 8 to pin 14)"
        },
        {
          "at": "5D.2",
          "confidence": "read",
          "note": "followed on the scan 2026-11-23: the two select lines run down past 3D to pins 2 and 14 of 3E, 5E and 5D with a junction dot at each (11E pin 11 to pin 2, 11E pin 8 to pin 14)"
        }
      ],
      "note": "automatic name: 74153 select B"
    },
    {
      "name": "DAT0",
      "active": "high",
      "pins": [
        {
          "at": "3D.9",
          "confidence": "read"
        },
        {
          "at": "5C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT1",
      "active": "high",
      "pins": [
        {
          "at": "3D.7",
          "confidence": "read"
        },
        {
          "at": "5C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT2",
      "active": "high",
      "pins": [
        {
          "at": "3E.7",
          "confidence": "read"
        },
        {
          "at": "5C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT3",
      "active": "high",
      "pins": [
        {
          "at": "3E.9",
          "confidence": "read"
        },
        {
          "at": "5B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT4",
      "active": "high",
      "pins": [
        {
          "at": "5E.7",
          "confidence": "read"
        },
        {
          "at": "5B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT5",
      "active": "high",
      "pins": [
        {
          "at": "5E.9",
          "confidence": "read"
        },
        {
          "at": "5B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT6",
      "active": "high",
      "pins": [
        {
          "at": "5D.7",
          "confidence": "read"
        },
        {
          "at": "5C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT7",
      "active": "high",
      "pins": [
        {
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "5B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_9B_2",
      "active": "none",
      "pins": [
        {
          "at": "9B.2",
          "confidence": "read"
        },
        {
          "at": "5C.1",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "C-9B-1.1",
          "confidence": "read"
        }
      ],
      "note": "automatic name: bus driver enable, C-9B-1 (1000 pF) to ground"
    },
    {
      "name": "SR",
      "active": "low",
      "pins": [
        {
          "at": "11A.11",
          "confidence": "read"
        },
        {
          "at": "7A.15",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        },
        {
          "at": "C-11A-1.1",
          "confidence": "read"
        }
      ],
      "note": "1000 pF to ground"
    },
    {
      "name": "IDATA0",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.35",
          "confidence": "read"
        },
        {
          "at": "3D.13",
          "confidence": "read"
        }
      ],
      "description": "Received character bit 0 from the COM 2601 (RD pins 28-35), read through IDR.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "The COM 2601",
        "confidence": "read"
      }
    },
    {
      "name": "IDATA1",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.34",
          "confidence": "read"
        },
        {
          "at": "3D.3",
          "confidence": "read"
        }
      ],
      "description": "Received character bit 1 from the COM 2601 (RD pins 28-35), read through IDR.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "The COM 2601",
        "confidence": "read"
      }
    },
    {
      "name": "IDATA2",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.33",
          "confidence": "read"
        },
        {
          "at": "3E.3",
          "confidence": "read"
        }
      ],
      "description": "Received character bit 2 from the COM 2601 (RD pins 28-35), read through IDR.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "The COM 2601",
        "confidence": "read"
      }
    },
    {
      "name": "IDATA3",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.32",
          "confidence": "read"
        },
        {
          "at": "3E.13",
          "confidence": "read"
        }
      ],
      "description": "Received character bit 3 from the COM 2601 (RD pins 28-35), read through IDR.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "The COM 2601",
        "confidence": "read"
      }
    },
    {
      "name": "IDATA4",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.31",
          "confidence": "read"
        },
        {
          "at": "5E.3",
          "confidence": "read"
        }
      ],
      "description": "Received character bit 4 from the COM 2601 (RD pins 28-35), read through IDR.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "The COM 2601",
        "confidence": "read"
      }
    },
    {
      "name": "IDATA5",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.30",
          "confidence": "read"
        },
        {
          "at": "5E.13",
          "confidence": "read"
        }
      ],
      "description": "Received character bit 5 from the COM 2601 (RD pins 28-35), read through IDR.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "The COM 2601",
        "confidence": "read"
      }
    },
    {
      "name": "IDATA6",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.29",
          "confidence": "read"
        },
        {
          "at": "5D.3",
          "confidence": "read"
        }
      ],
      "description": "Received character bit 6 from the COM 2601 (RD pins 28-35), read through IDR.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "The COM 2601",
        "confidence": "read"
      }
    },
    {
      "name": "IDATA7",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.28",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "read"
        }
      ],
      "description": "Received character bit 7 from the COM 2601 (RD pins 28-35), read through IDR.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "The COM 2601",
        "confidence": "read"
      }
    },
    {
      "name": "IDENT2",
      "active": "high",
      "pins": [
        {
          "at": "3E.6",
          "confidence": "read"
        },
        {
          "at": "1E.1",
          "confidence": "inferred",
          "note": "lever 1 of switch block 1E; pin number from the usual DIP layout"
        },
        {
          "at": "R-1E-1.2",
          "confidence": "read"
        }
      ],
      "note": "switch 1E lever 1, pulled up by R-1E-1",
      "description": "Ident switch 1E line, put on data bit 2 when the CPU asks for an ident (bits 0 and 1 are strapped to ground).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Address and ident",
        "confidence": "read"
      }
    },
    {
      "name": "IDENT3",
      "active": "high",
      "pins": [
        {
          "at": "3E.10",
          "confidence": "read"
        },
        {
          "at": "1E.2",
          "confidence": "inferred",
          "note": "lever 2 of switch block 1E; pin number from the usual DIP layout"
        },
        {
          "at": "R-1E-2.2",
          "confidence": "read"
        }
      ],
      "note": "switch 1E lever 2, pulled up by R-1E-2",
      "description": "Ident switch 1E line, put on data bit 3 when the CPU asks for an ident (bits 0 and 1 are strapped to ground).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Address and ident",
        "confidence": "read"
      }
    },
    {
      "name": "IDENT4",
      "active": "high",
      "pins": [
        {
          "at": "5E.6",
          "confidence": "read"
        },
        {
          "at": "1E.3",
          "confidence": "inferred",
          "note": "lever 3 of switch block 1E; pin number from the usual DIP layout"
        },
        {
          "at": "R-1E-3.2",
          "confidence": "read"
        }
      ],
      "note": "switch 1E lever 3, pulled up by R-1E-3",
      "description": "Ident switch 1E line, put on data bit 4 when the CPU asks for an ident (bits 0 and 1 are strapped to ground).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Address and ident",
        "confidence": "read"
      }
    },
    {
      "name": "IDENT5",
      "active": "high",
      "pins": [
        {
          "at": "5E.10",
          "confidence": "read"
        },
        {
          "at": "1E.4",
          "confidence": "inferred",
          "note": "lever 4 of switch block 1E; pin number from the usual DIP layout"
        },
        {
          "at": "R-1E-4.2",
          "confidence": "read"
        }
      ],
      "note": "switch 1E lever 4, pulled up by R-1E-4",
      "description": "Ident switch 1E line, put on data bit 5 when the CPU asks for an ident (bits 0 and 1 are strapped to ground).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Address and ident",
        "confidence": "read"
      }
    },
    {
      "name": "OACTIVE",
      "active": "high",
      "pins": [
        {
          "at": "17B.3",
          "confidence": "read"
        },
        {
          "at": "13B.5",
          "confidence": "read"
        },
        {
          "at": "3E.5",
          "confidence": "read"
        }
      ],
      "description": "Output active (= ready for sending from the modem); output status bit 2.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Status words",
        "confidence": "read"
      }
    },
    {
      "name": "IACTIVE",
      "active": "high",
      "pins": [
        {
          "at": "11B.15",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        },
        {
          "at": "3E.4",
          "confidence": "read"
        }
      ],
      "description": "Input control bit 2: input active (74174 11B).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "ICW, offset 3: input control",
        "confidence": "read"
      }
    },
    {
      "name": "IPE",
      "active": "high",
      "pins": [
        {
          "at": "7E.3",
          "confidence": "read"
        },
        {
          "at": "9E.9",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        }
      ],
      "description": "Received parity error; input status bit 6.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Status words",
        "confidence": "read"
      }
    },
    {
      "name": "IOR",
      "active": "high",
      "pins": [
        {
          "at": "7E.13",
          "confidence": "read"
        },
        {
          "at": "9E.5",
          "confidence": "read"
        },
        {
          "at": "5D.12",
          "confidence": "read"
        }
      ],
      "description": "Receiver overrun; input status bit 7.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Status words",
        "confidence": "read"
      }
    },
    {
      "name": "ISYNERR",
      "active": "high",
      "pins": [
        {
          "at": "11A.6",
          "confidence": "read"
        },
        {
          "at": "9E.6",
          "confidence": "read"
        },
        {
          "at": "5E.12",
          "confidence": "read"
        }
      ],
      "description": "Input error 'sync character received', enabled by SCEE; input status bit 5.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Status words",
        "confidence": "read"
      }
    },
    {
      "name": "N_9E_10",
      "active": "none",
      "pins": [
        {
          "at": "9E.10",
          "confidence": "read"
        },
        {
          "at": "11E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_9E_4",
      "active": "none",
      "pins": [
        {
          "at": "9E.4",
          "confidence": "read"
        },
        {
          "at": "11E.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CARRERR",
      "active": "high",
      "pins": [
        {
          "at": "11A.3",
          "confidence": "read"
        },
        {
          "at": "9E.8",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        }
      ],
      "description": "Input error 'carrier missing', enabled by CARREN; input status bit 8.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Status words",
        "confidence": "read"
      }
    },
    {
      "name": "CARREN",
      "active": "high",
      "pins": [
        {
          "at": "11B.2",
          "confidence": "read"
        },
        {
          "at": "11A.1",
          "confidence": "read"
        },
        {
          "at": "5B.14",
          "confidence": "read"
        }
      ],
      "description": "Input control bit 9: enables 'carrier missing' as an input error (CARRERR).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "ICW, offset 3: input control",
        "confidence": "read"
      }
    },
    {
      "name": "SCEE",
      "active": "high",
      "pins": [
        {
          "at": "11B.5",
          "confidence": "read"
        },
        {
          "at": "11A.5",
          "confidence": "read"
        }
      ],
      "description": "Input control bit 8: enables 'sync character received' as an input error (ISYNERR).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "ICW, offset 3: input control",
        "confidence": "read"
      }
    },
    {
      "name": "SCR",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.17",
          "confidence": "read"
        },
        {
          "at": "11A.4",
          "confidence": "read"
        }
      ],
      "description": "The COM 2601's SCR: set when a received character equals the receiver sync register.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "The COM 2601",
        "confidence": "read"
      }
    },
    {
      "name": "TDATA",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.3",
          "confidence": "read"
        },
        {
          "at": "7E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TBMT",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.2",
          "confidence": "read"
        },
        {
          "at": "7E.10",
          "confidence": "read"
        }
      ],
      "description": "The COM 2601's TBMT: high when the data buffer may be loaded, low after ODW is written, high again when the character moves into the shift register.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "The COM 2601",
        "confidence": "read"
      }
    },
    {
      "name": "DA",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.26",
          "confidence": "read"
        },
        {
          "at": "7E.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.16",
          "confidence": "read"
        },
        {
          "at": "7E.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OR",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.27",
          "confidence": "read"
        },
        {
          "at": "7E.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SCT",
      "active": "high",
      "pins": [
        {
          "at": "7-8C-D.5",
          "confidence": "read"
        },
        {
          "at": "7E.6",
          "confidence": "read"
        }
      ],
      "description": "The COM 2601's SCT: high when the transmitter had no new character in time and sent the fill (sync) character instead.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "The COM 2601",
        "confidence": "read"
      }
    },
    {
      "name": "RR",
      "active": "high",
      "pins": [
        {
          "at": "17D.13",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.15",
          "confidence": "read"
        }
      ],
      "note": "74221 one-shot pulse",
      "description": "Receiver reset pulse to the COM 2601 (one-shot 74221 17D to chip pin 15), from input control bit 10.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "ICW, offset 3: input control",
        "confidence": "read"
      }
    },
    {
      "name": "TCLOCK",
      "active": "high",
      "pins": [
        {
          "at": "15B.7",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCLOCK",
      "active": "high",
      "pins": [
        {
          "at": "15B.4",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDATA",
      "active": "high",
      "pins": [
        {
          "at": "15B.12",
          "confidence": "read"
        },
        {
          "at": "7-8C-D.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "7-8C-D.1",
          "confidence": "read"
        },
        {
          "at": "18-19E.1",
          "confidence": "read"
        },
        {
          "at": "18-19E.24",
          "confidence": "read"
        },
        {
          "at": "R-15E-1.1",
          "confidence": "inferred",
          "note": "bare supply bar on the drawing, taken as +5V"
        },
        {
          "at": "R-15E-2.1",
          "confidence": "inferred",
          "note": "bare supply bar on the drawing, taken as +5V"
        },
        {
          "at": "R-15E-3.1",
          "confidence": "inferred",
          "note": "bare supply bar on the drawing, taken as +5V"
        },
        {
          "at": "R-15E-4.1",
          "confidence": "inferred",
          "note": "bare supply bar on the drawing, taken as +5V"
        },
        {
          "at": "R-1E-1.1",
          "confidence": "inferred",
          "note": "bare supply bar on the drawing, taken as +5V"
        },
        {
          "at": "R-1E-2.1",
          "confidence": "inferred",
          "note": "bare supply bar on the drawing, taken as +5V"
        },
        {
          "at": "R-1E-3.1",
          "confidence": "inferred",
          "note": "bare supply bar on the drawing, taken as +5V"
        },
        {
          "at": "R-1E-4.1",
          "confidence": "inferred",
          "note": "bare supply bar on the drawing, taken as +5V"
        },
        {
          "at": "R-13E-1.1",
          "confidence": "inferred",
          "note": "bare supply bar on the drawing, taken as +5V"
        },
        {
          "at": "R-17D-1.1",
          "confidence": "read",
          "note": "\"+5V\" written at the resistor"
        },
        {
          "at": "R-17D-2.1",
          "confidence": "inferred",
          "note": "bare supply bar on the drawing, taken as +5V"
        }
      ],
      "note": "COM 2601 supply pins are printed in its box: +5V 1, -12V 6, GND 4"
    },
    {
      "name": "-12V",
      "active": "none",
      "pins": [
        {
          "at": "7-8C-D.6",
          "confidence": "read"
        },
        {
          "at": "18-19E.10",
          "confidence": "read"
        },
        {
          "at": "18-19E.15",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "inferred",
          "note": "circled 62/63 on the drawing; output of the card's own VP12/12 converter 18-19E (wiring read, direction inferred)"
        },
        {
          "at": "P.63",
          "confidence": "inferred",
          "note": "circled 62/63 on the drawing; output of the card's own VP12/12 converter 18-19E (wiring read, direction inferred)"
        }
      ]
    },
    {
      "name": "+12V",
      "active": "none",
      "pins": [
        {
          "at": "18-19E.3",
          "confidence": "read"
        },
        {
          "at": "18-19E.22",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "inferred",
          "note": "circled 66/67 on the drawing; output of the card's own VP12/12 converter 18-19E (wiring read, direction inferred)"
        },
        {
          "at": "P.67",
          "confidence": "inferred",
          "note": "circled 66/67 on the drawing; output of the card's own VP12/12 converter 18-19E (wiring read, direction inferred)"
        }
      ]
    },
    {
      "name": "MC",
      "active": "low",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "17B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_17B_6",
      "active": "none",
      "pins": [
        {
          "at": "17B.6",
          "confidence": "read"
        },
        {
          "at": "17B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CL",
      "active": "high",
      "pins": [
        {
          "at": "17B.8",
          "confidence": "read"
        },
        {
          "at": "11C.5",
          "confidence": "read"
        },
        {
          "at": "17C.9",
          "confidence": "read"
        },
        {
          "at": "17C.10",
          "confidence": "read"
        },
        {
          "at": "1C.15",
          "confidence": "read"
        }
      ],
      "description": "Clears the card: input control bit 4 with ICW (17B), the same line as master clear MC.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "ICW, offset 3: input control",
        "confidence": "read"
      }
    },
    {
      "name": "CL1",
      "active": "low",
      "pins": [
        {
          "at": "11C.6",
          "confidence": "read"
        },
        {
          "at": "11B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CL",
      "active": "low",
      "pins": [
        {
          "at": "17C.8",
          "confidence": "read"
        },
        {
          "at": "17C.4",
          "confidence": "read"
        },
        {
          "at": "17D.2",
          "confidence": "read"
        }
      ],
      "description": "Clears the card: input control bit 4 with ICW (17B), the same line as master clear MC.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "ICW, offset 3: input control",
        "confidence": "read"
      }
    },
    {
      "name": "TIMEOUT",
      "active": "low",
      "pins": [
        {
          "at": "19C.5",
          "confidence": "read"
        },
        {
          "at": "17C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_17C_6",
      "active": "none",
      "pins": [
        {
          "at": "17C.6",
          "confidence": "read"
        },
        {
          "at": "17C.1",
          "confidence": "read"
        },
        {
          "at": "17C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_17C_3",
      "active": "none",
      "pins": [
        {
          "at": "17C.3",
          "confidence": "read"
        },
        {
          "at": "15C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CDSTL",
      "active": "high",
      "pins": [
        {
          "at": "15C.9",
          "confidence": "read"
        },
        {
          "at": "15C.1",
          "confidence": "read"
        },
        {
          "at": "17C.12",
          "confidence": "read"
        }
      ],
      "description": "Input control bit 2: connect data set to line (DTR, line driver to pin 20 of the modem plug). A timeout clears it.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "ICW, offset 3: input control",
        "confidence": "read"
      }
    },
    {
      "name": "CDSTL",
      "active": "low",
      "pins": [
        {
          "at": "15C.8",
          "confidence": "read"
        },
        {
          "at": "7A.2",
          "confidence": "read"
        },
        {
          "at": "17A.4",
          "confidence": "read"
        }
      ],
      "description": "Input control bit 2: connect data set to line (DTR, line driver to pin 20 of the modem plug). A timeout clears it.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "ICW, offset 3: input control",
        "confidence": "read"
      }
    },
    {
      "name": "CARR",
      "active": "low",
      "pins": [
        {
          "at": "15A.12",
          "confidence": "read"
        },
        {
          "at": "17C.13",
          "confidence": "read"
        },
        {
          "at": "11A.2",
          "confidence": "read"
        },
        {
          "at": "7A.4",
          "confidence": "read"
        },
        {
          "at": "13A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CARR",
      "active": "high",
      "pins": [
        {
          "at": "13A.13",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_17C_11",
      "active": "none",
      "pins": [
        {
          "at": "17C.11",
          "confidence": "read"
        },
        {
          "at": "19C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PRQTS",
      "active": "high",
      "pins": [
        {
          "at": "15C.5",
          "confidence": "read"
        },
        {
          "at": "13B.9",
          "confidence": "read"
        },
        {
          "at": "19C.11",
          "confidence": "read"
        }
      ],
      "description": "Output control bit 2: request to send (15C).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "OCW, offset 7: output control",
        "confidence": "read"
      }
    },
    {
      "name": "TIMEOUTEN",
      "active": "low",
      "pins": [
        {
          "at": "11B.10",
          "confidence": "read"
        },
        {
          "at": "19C.10",
          "confidence": "read"
        }
      ],
      "description": "Input control bit 7: enables the timeout counter (7497 19C); a timeout clears CDSTL.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "ICW, offset 3: input control",
        "confidence": "read"
      }
    },
    {
      "name": "OSC",
      "active": "high",
      "pins": [
        {
          "at": "17D.12",
          "confidence": "read"
        },
        {
          "at": "19C.9",
          "confidence": "read"
        },
        {
          "at": "R-17D-3.1",
          "confidence": "read"
        }
      ],
      "note": "through R-17D-3 (220Ω) to OSCD"
    },
    {
      "name": "OSCD",
      "active": "high",
      "pins": [
        {
          "at": "17D.10",
          "confidence": "read"
        },
        {
          "at": "R-17D-3.2",
          "confidence": "read"
        },
        {
          "at": "C-17D-3.1",
          "confidence": "read"
        }
      ],
      "note": "OSC through R-17D-3 (220Ω); C-17D-3 (10µF) to ground"
    },
    {
      "name": "TTM",
      "active": "low",
      "pins": [
        {
          "at": "13A.11",
          "confidence": "read"
        },
        {
          "at": "17D.9",
          "confidence": "read"
        },
        {
          "at": "13B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_9E_1",
      "active": "none",
      "pins": [
        {
          "at": "9E.1",
          "confidence": "read"
        },
        {
          "at": "17D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_13B_11",
      "active": "none",
      "pins": [
        {
          "at": "13B.11",
          "confidence": "read"
        },
        {
          "at": "13B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRQTS",
      "active": "low",
      "pins": [
        {
          "at": "13B.8",
          "confidence": "read"
        },
        {
          "at": "15B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HALF",
      "active": "high",
      "pins": [
        {
          "at": "11B.7",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        },
        {
          "at": "7A.10",
          "confidence": "read"
        }
      ],
      "description": "Input control bit 15: half duplex. Request to send is blocked while the carrier is present (13B).",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "ICW, offset 3: input control",
        "confidence": "read"
      }
    },
    {
      "name": "RFS",
      "active": "low",
      "pins": [
        {
          "at": "15A.11",
          "confidence": "read"
        },
        {
          "at": "17B.1",
          "confidence": "read"
        },
        {
          "at": "17B.2",
          "confidence": "read"
        },
        {
          "at": "7A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_13B_6",
      "active": "none",
      "pins": [
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "15B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RTM",
      "active": "low",
      "pins": [
        {
          "at": "13A.12",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "N_13B_3",
      "active": "none",
      "pins": [
        {
          "at": "13B.3",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BFQ1",
      "active": "high",
      "pins": [
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "15B.3",
          "confidence": "read"
        },
        {
          "at": "15B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDA",
      "active": "high",
      "pins": [
        {
          "at": "15A.13",
          "confidence": "read"
        },
        {
          "at": "15B.14",
          "confidence": "read"
        }
      ],
      "description": "The COM 2601's RDA: high when a whole received character is in the buffer; reading IDR resets it.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "The COM 2601",
        "confidence": "read"
      }
    },
    {
      "name": "TDA",
      "active": "high",
      "pins": [
        {
          "at": "7E.5",
          "confidence": "read"
        },
        {
          "at": "15B.13",
          "confidence": "read"
        },
        {
          "at": "19A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "11B.12",
          "confidence": "read"
        },
        {
          "at": "15B.1",
          "confidence": "read"
        }
      ],
      "description": "Input control bit 3: test mode. 74157 15B swaps the modem clocks and received data for an internal oscillator and a loop-back of the sent data.",
      "descriptionSource": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "ICW, offset 3: input control",
        "confidence": "read"
      }
    },
    {
      "name": "RQTS",
      "active": "low",
      "pins": [
        {
          "at": "15B.9",
          "confidence": "read"
        },
        {
          "at": "7A.6",
          "confidence": "read"
        },
        {
          "at": "17A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DSR",
      "active": "low",
      "pins": [
        {
          "at": "15A.10",
          "confidence": "read"
        },
        {
          "at": "7A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CAL",
      "active": "low",
      "pins": [
        {
          "at": "13A.10",
          "confidence": "read"
        },
        {
          "at": "15C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RECEIVED DATA",
      "active": "none",
      "pins": [
        {
          "at": "P.87",
          "confidence": "inferred",
          "note": "circled number with a modem signal name: a pin of the 0-99 connector, cable side (56-99)"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        }
      ],
      "note": "V.24 pin 3"
    },
    {
      "name": "READY FOR SENDING",
      "active": "none",
      "pins": [
        {
          "at": "P.89",
          "confidence": "inferred",
          "note": "circled number with a modem signal name: a pin of the 0-99 connector, cable side (56-99)"
        },
        {
          "at": "15A.6",
          "confidence": "read"
        }
      ],
      "note": "V.24 pin 5"
    },
    {
      "name": "DATA SET READY",
      "active": "none",
      "pins": [
        {
          "at": "P.90",
          "confidence": "inferred",
          "note": "circled number with a modem signal name: a pin of the 0-99 connector, cable side (56-99)"
        },
        {
          "at": "15A.7",
          "confidence": "read"
        }
      ],
      "note": "V.24 pin 6"
    },
    {
      "name": "SIGNAL DETECTOR",
      "active": "none",
      "pins": [
        {
          "at": "P.88",
          "confidence": "inferred",
          "note": "circled number with a modem signal name: a pin of the 0-99 connector, cable side (56-99)"
        },
        {
          "at": "15A.5",
          "confidence": "read"
        }
      ],
      "note": "V.24 pin 8"
    },
    {
      "name": "CALLING INDICATOR",
      "active": "none",
      "pins": [
        {
          "at": "P.85",
          "confidence": "inferred",
          "note": "circled number with a modem signal name: a pin of the 0-99 connector, cable side (56-99)"
        },
        {
          "at": "13A.7",
          "confidence": "read"
        }
      ],
      "note": "V.24 pin 22"
    },
    {
      "name": "TRANSMITTER TIMING",
      "active": "none",
      "pins": [
        {
          "at": "P.83",
          "confidence": "inferred",
          "note": "circled number with a modem signal name: a pin of the 0-99 connector, cable side (56-99)"
        },
        {
          "at": "13A.6",
          "confidence": "read"
        }
      ],
      "note": "V.24 pin 15"
    },
    {
      "name": "RECEIVER TIMING",
      "active": "none",
      "pins": [
        {
          "at": "P.81",
          "confidence": "inferred",
          "note": "circled number with a modem signal name: a pin of the 0-99 connector, cable side (56-99)"
        },
        {
          "at": "13A.5",
          "confidence": "read"
        }
      ],
      "note": "V.24 pin 17"
    },
    {
      "name": "CONNECT TO LINE",
      "active": "none",
      "pins": [
        {
          "at": "17A.11",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "inferred",
          "note": "circled number with a modem signal name: a pin of the 0-99 connector, cable side (56-99)"
        }
      ],
      "note": "V.24 pin 20"
    },
    {
      "name": "REQUEST TO SEND",
      "active": "none",
      "pins": [
        {
          "at": "17A.12",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "inferred",
          "note": "circled number with a modem signal name: a pin of the 0-99 connector, cable side (56-99)"
        }
      ],
      "note": "V.24 pin 4"
    },
    {
      "name": "V24_23",
      "active": "none",
      "pins": [
        {
          "at": "19A.11",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "inferred",
          "note": "circled number with a modem signal name: a pin of the 0-99 connector, cable side (56-99)"
        }
      ],
      "note": "V.24 pin 23; no signal name printed. 19A pin 2 = H, pin 4 = GND"
    },
    {
      "name": "TRANSM DATA",
      "active": "none",
      "pins": [
        {
          "at": "19A.12",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "inferred",
          "note": "circled number with a modem signal name: a pin of the 0-99 connector, cable side (56-99)"
        },
        {
          "at": "C-19A-1.1",
          "confidence": "read"
        }
      ],
      "note": "V.24 pin 2; C-19A-1 (2200 pF) to ground"
    },
    {
      "name": "N_17D_7",
      "active": "none",
      "pins": [
        {
          "at": "17D.7",
          "confidence": "read"
        },
        {
          "at": "R-17D-1.2",
          "confidence": "read"
        },
        {
          "at": "C-17D-1.2",
          "confidence": "read"
        }
      ],
      "note": "automatic name: 74221 second half, 2Rext/Cext"
    },
    {
      "name": "N_17D_6",
      "active": "none",
      "pins": [
        {
          "at": "17D.6",
          "confidence": "read"
        },
        {
          "at": "C-17D-1.1",
          "confidence": "read"
        }
      ],
      "note": "automatic name: 74221 second half, 2Cext"
    },
    {
      "name": "N_17D_15",
      "active": "none",
      "pins": [
        {
          "at": "17D.15",
          "confidence": "read"
        },
        {
          "at": "R-17D-2.2",
          "confidence": "read"
        },
        {
          "at": "C-17D-2.2",
          "confidence": "read"
        }
      ],
      "note": "automatic name: 74221 first half, 1Rext/Cext"
    },
    {
      "name": "N_17D_14",
      "active": "none",
      "pins": [
        {
          "at": "17D.14",
          "confidence": "read"
        },
        {
          "at": "C-17D-2.1",
          "confidence": "read"
        }
      ],
      "note": "automatic name: 74221 first half, 1Cext"
    },
    {
      "name": "N_3D_10",
      "active": "none",
      "pins": [
        {
          "at": "3D.10",
          "confidence": "read"
        },
        {
          "at": "W-3D-1.1",
          "confidence": "read"
        }
      ],
      "note": "automatic name: strapped to ground"
    },
    {
      "name": "N_3D_6",
      "active": "none",
      "pins": [
        {
          "at": "3D.6",
          "confidence": "read"
        },
        {
          "at": "W-3D-2.1",
          "confidence": "read"
        }
      ],
      "note": "automatic name: strapped to ground"
    }
  ],
  "layout": {
    "wires": [],
    "buses": [
      {
        "name": "BD_0",
        "path": [
          {
            "x": 122,
            "y": 55
          },
          {
            "x": 122,
            "y": 220
          }
        ],
        "members": [
          {
            "net": "BD0",
            "active": "low"
          },
          {
            "net": "BD1",
            "active": "low"
          },
          {
            "net": "BD2",
            "active": "low"
          },
          {
            "net": "BD3",
            "active": "low"
          },
          {
            "net": "BD4",
            "active": "low"
          },
          {
            "net": "BD5",
            "active": "low"
          },
          {
            "net": "BD6",
            "active": "low"
          },
          {
            "net": "BD7",
            "active": "low"
          },
          {
            "net": "BD8",
            "active": "low"
          },
          {
            "net": "BD9",
            "active": "low"
          },
          {
            "net": "BD10",
            "active": "low"
          },
          {
            "net": "BD11",
            "active": "low"
          },
          {
            "net": "BD12",
            "active": "low"
          },
          {
            "net": "BD13",
            "active": "low"
          },
          {
            "net": "BD14",
            "active": "low"
          },
          {
            "net": "BD15",
            "active": "low"
          }
        ]
      },
      {
        "name": "BD_1",
        "path": [
          {
            "x": 204,
            "y": 60
          },
          {
            "x": 204,
            "y": 242
          }
        ],
        "members": [
          {
            "net": "BD0",
            "active": "high"
          },
          {
            "net": "BD1",
            "active": "high"
          },
          {
            "net": "BD2",
            "active": "high"
          },
          {
            "net": "BD3",
            "active": "high"
          },
          {
            "net": "BD4",
            "active": "high"
          },
          {
            "net": "BD5",
            "active": "high"
          },
          {
            "net": "BD6",
            "active": "high"
          },
          {
            "net": "BD7",
            "active": "high"
          },
          {
            "net": "BD8",
            "active": "high"
          },
          {
            "net": "BD9",
            "active": "high"
          },
          {
            "net": "BD15",
            "active": "high"
          }
        ]
      }
    ]
  },
  "connectors": [
    {
      "ref": "P",
      "catalog": "nord10-io-card-backplane",
      "note": "The one backplane connector of a NORD-10 I/O card position; no document names it, so its letter stays unknown.",
      "use": "the NORD-10 I/O bus (pins 6-55: address, data, IOX and interrupt lines) and the cable side (56-99: the modem V.24 lines, the +-12V made on the card, grounds)",
      "pins": "0-99",
      "boxes": [
        {
          "name": "modem",
          "pins": "81-95",
          "title": "P modem (V.24)",
          "side": "right",
          "note": "The circled modem pins 81-95 stand on the right edge of ND's drawing, apart from the bus pins; drawn here in a box of their own on the right (owner, 2026-11-29)."
        }
      ]
    }
  ],
  "board": {
    "number": "1050",
    "partNumber": "322049",
    "title": "Synchronous Modem Buffer",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Synchronous modem buffer. Uses the VP12-12 to generate the required +12V. Using interrupt level 10 and 12. Upto 8 interface cards can be installed. SYNCHRONOUS MODEM",
    "printVersion": "I",
    "ecoVersion": "3",
    "printVersions": [
      {
        "print": "I",
        "eco": "3"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 149
      },
      "layers": 2
    },
    "switches": [
      {
        "text": "IDENT (position E1), binary inverted value * 4 (missing entries are illegal) InterfaceIDENTSW4SW3SW2SW1"
      },
      {
        "text": "First device number (position E15), binary value * 8 (missing entries are illegal) InterfaceDEVNOSW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "COM2601",
        "description": "USRT",
        "url": "http://sintran.com/library/libother/extern/COM2601.pdf"
      },
      {
        "name": "VP12-12",
        "description": "DC-DC converter",
        "url": "http://sintran.com/library/libother/extern/VP12-12.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read"
      }
    },
    "note": "Values given by the owner (2026-11-23). The component-side photo shows the title \"SYNCHRONOUS MODEM BUFFER 1050\" etched on the board; the board number 322049 and print version I are from the photo file names. Imported from the ND PCB catalogue on 2026-11-23 (factSources): the catalogue gives the same part number, print version I, ECO 3, 156 x 149 mm and 2 layers."
  },
  "pcb": {
    "template": "nord10-card",
    "rows": [
      {
        "name": "A",
        "fromMm": 12,
        "toMm": 41.5
      },
      {
        "name": "B",
        "fromMm": 41.5,
        "toMm": 65.5
      },
      {
        "name": "C",
        "fromMm": 65.5,
        "toMm": 93.5
      },
      {
        "name": "D",
        "fromMm": 93.5,
        "toMm": 120
      },
      {
        "name": "E",
        "fromMm": 120,
        "toMm": 149
      }
    ],
    "rowsSource": {
      "kind": "inferred",
      "document": "component-side photo 322049-component-side-I-old.jpg",
      "place": "chip bodies measured in mm from the board edges",
      "confidence": "inferred"
    },
    "note": "Rows measured 2026-11-23 from the chip bodies on the old component-side photo (board outline 156 x 149 mm, fingers included): tops near 18, 42, 66, 95 and 119 mm, bottoms near 40, 63, 88, 117 and 141 mm. Each boundary is the middle of the gap between two rows. Matched to the letters by the parts list: 1C 74157, 1D 7474, 3D/3E and 5D/5E 74153, the switch blocks 1E and 15E in the bottom row."
  },
  "sources": [
    {
      "file": "1050-sync-modem-buffer-files/sources/2A50-sync-modem-buffer-1050-p64.png",
      "title": "2A50 Synchronous modem buffer 1050",
      "note": "The only drawing page for card 1050: PDF pages 63 and 65 are sheets 2A49 and 2A51.",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 64,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "1050-sync-modem-buffer-files/photos/322049-component-side-I-old.jpg",
      "side": "component",
      "version": "I",
      "variant": "old",
      "caption": "Component side, PCB version I, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read",
        "quote": "picture nd-322049-3.jpg on the board's page"
      },
      "note": "Board 322049, print version I (an old card). Title on the board: SYNCHRONOUS MODEM BUFFER 1050. Two 4-lever switch blocks at the bottom edge: left one beside the 74153 status multiplexers, middle one beside the DM8160 comparator. COM 2601 in the middle."
    },
    {
      "file": "1050-sync-modem-buffer-files/photos/322049-solder-side-I-old.jpg",
      "side": "solder",
      "version": "I",
      "variant": "old",
      "caption": "Solder side, PCB version I, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read",
        "quote": "picture nd-322049-4.jpg on the board's page"
      },
      "note": "Board 322049, print version I, solder side."
    },
    {
      "file": "1050-sync-modem-buffer-files/photos/322049-component-side-I-new.jpg",
      "side": "component",
      "version": "I",
      "variant": "new",
      "caption": "Component side, PCB version I, new",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read",
        "quote": "picture nd-322049-1.jpg on the board's page"
      }
    },
    {
      "file": "1050-sync-modem-buffer-files/photos/322049-solder-side-I-new.jpg",
      "side": "solder",
      "version": "I",
      "variant": "new",
      "caption": "Solder side, PCB version I, new",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "confidence": "read",
        "quote": "picture nd-322049-2.jpg on the board's page"
      }
    }
  ],
  "switches": [
    {
      "ref": "15E",
      "function": "device address: which of the 16 modem positions the card answers (IOX 100-177 or 1100-1177 octal, eight registers each)",
      "leverCount": 4,
      "onMeans": "1",
      "onMeansConfidence": "inferred",
      "typical": "Modem 1 (IOX 100-107 octal): every lever at 0, so off. Inferred from the 16-modem table quoted in docs/2A50-reading.md and the on-means reading.",
      "levers": [
        {
          "number": 1,
          "signal": "SMN3",
          "bit": "BA9",
          "confidence": "read",
          "setting": "open",
          "note": "Into DM8160 13E pin 4 (B2), compared with BA9 on pin 3 (A2): adds 1000 octal to the address."
        },
        {
          "number": 2,
          "signal": "SMN2",
          "bit": "BA5",
          "confidence": "read",
          "setting": "open",
          "note": "Into 13E pin 13 (A5), compared with BA5 on pin 12 (B5): adds 40 octal."
        },
        {
          "number": 3,
          "signal": "SMN1",
          "bit": "BA4",
          "confidence": "read",
          "setting": "open",
          "note": "Into 13E pin 10 (B4), compared with BA4 on pin 11 (A4): adds 20 octal."
        },
        {
          "number": 4,
          "signal": "SMN0",
          "bit": "BA3",
          "confidence": "read",
          "setting": "open",
          "note": "Into 13E pin 6 (B3), compared with BA3 on pin 5 (A3): adds 10 octal."
        }
      ],
      "source": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Address and ident",
        "confidence": "read"
      },
      "moreSources": [
        {
          "kind": "catalogue",
          "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
          "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
          "confidence": "read",
          "quote": "First device number (position E15), binary value * 8 (missing entries are illegal) InterfaceDEVNOSW4SW3SW2SW1",
          "note": "The catalogue writes the position row letter first: its E15 is our 15E."
        }
      ],
      "note": "Lever-to-signal from the net notes (\"switch 15E position 1\" = SMN3 ... position 4 = SMN0); lever-to-bit from the DM8160 pairs (A1/B1 .. A6/B6, National 1976 TTL Databook 3-17). The comparator gives a match when each SMN line has the same level as its BA line. SMN and BA are both active low (subscript 0). On means 1 is INFERRED: a lever that is on closes the line to ground against its pull-up (the parts 15E and R-15E-1..4), so the line is low, which matches an active-low BA line carrying a 1. The other comparator pairs: BA6 through 9E (must be 1), IOXE against ground. Which block on the photo is 15E is inferred: the middle block sits beside the DM8160. Lever positions on the photo cannot be read (open)."
    },
    {
      "ref": "1E",
      "function": "ident code bits 2-5 (bits 0 and 1 are strapped to ground, so every ident code is a multiple of 4)",
      "leverCount": 4,
      "onMeans": "0",
      "onMeansConfidence": "inferred",
      "typical": "Modem 1 answers ident 4 (bit 2 = 1): lever 1 off, levers 2-4 on. Inferred from the 16-modem table quoted in docs/2A50-reading.md and the on-means reading.",
      "levers": [
        {
          "number": 1,
          "signal": "IDENT2",
          "bit": "ident bit 2",
          "confidence": "read",
          "setting": "open",
          "note": "Into status multiplexer 3E pin 6."
        },
        {
          "number": 2,
          "signal": "IDENT3",
          "bit": "ident bit 3",
          "confidence": "read",
          "setting": "open",
          "note": "Into 3E pin 10."
        },
        {
          "number": 3,
          "signal": "IDENT4",
          "bit": "ident bit 4",
          "confidence": "read",
          "setting": "open",
          "note": "Into 5E pin 6."
        },
        {
          "number": 4,
          "signal": "IDENT5",
          "bit": "ident bit 5",
          "confidence": "read",
          "setting": "open",
          "note": "Into 5E pin 10."
        }
      ],
      "source": {
        "kind": "reading",
        "document": "docs/2A50-reading.md",
        "place": "Address and ident",
        "confidence": "read"
      },
      "moreSources": [
        {
          "kind": "catalogue",
          "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
          "place": "http://norsk-data.com/hardware/nd-10/nd-322049.html",
          "confidence": "read",
          "quote": "IDENT (position E1), binary inverted value * 4 (missing entries are illegal) InterfaceIDENTSW4SW3SW2SW1",
          "note": "The catalogue writes the position row letter first: its E1 is our 1E. Its words binary inverted value * 4 agree with the inferred on means 0 here (a lever that is on gives a 0 bit) and with bits 0-1 strapped to ground; they do not say which lever is which bit."
        }
      ],
      "note": "Lever-to-signal from the net notes (\"ident switch 1E position 1\" = IDENT2 ... position 4 = IDENT5). Bits 0-1: 3D pins 10 and 6 are marked (STRAP)(GND) on the drawing (read). The same ident answers on both interrupt levels (read). On means 0 is INFERRED: each IDENT line has a pull-up and is active high, so a lever that is on pulls it low, a 0; that the bus drivers after the multiplexers keep that sense is assumed. Which block on the photo is 1E is inferred: the bottom-left block sits beside the 74153 multiplexers. Lever positions on the photo cannot be read (open)."
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "SYNCHRONOUS MODEM BUFFER 1050",
      "source": 1,
      "sheetNumber": "2A50"
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 64,
        "sheetNumber": "2A50",
        "revision": "1050",
        "title": "SYNCHRONOUS MODEM BUFFER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "Tab 03 Logic Diagrams.pdf (kept outside the repository)",
        "pdfPage": 34,
        "sheetNumber": "2A50",
        "revision": "SYNCHRONOUS MODEM BUFFER 1050",
        "confidence": "proven",
        "note": "a copy of the drawing in another document; \"Oppdat. iflg ECO 10-630, 19/03/81\" - updated after the book"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the NORD-10 drawings book research; no drawing of ours yet."
  },
  "io": {
    "summary": "Card 1050 - Synchronous Modem Buffer (NORD-10 card)",
    "addresses": [
      {
        "range": "100-107",
        "ident": "4",
        "levels": "12 in, 10 out",
        "source": "FD 10231; S4 7789 IOX 100 (input), S4 7801 IOX 104 (output), S4 63534 ITB12+3/IDMO1, S4 63438 ITB10+3/UDMO1",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "110-117",
        "ident": "14",
        "levels": "10/12",
        "source": "FD 10232; S4 7812, 7824",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "120, 130, 140, 150",
        "ident": "20, 24, 30, 34",
        "levels": "10/12",
        "source": "FD 10233-10236",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "160-167",
        "ident": "40",
        "levels": "10/12",
        "source": "FD 10237; ND-830005.3 line 2579",
        "confidence": "proven",
        "status": "PROVEN (TPE lists it as overlapping line printer 3/4)",
        "note": "Addressing"
      },
      {
        "range": "170-177",
        "ident": "10",
        "levels": "10/12",
        "source": "FD 10238; ND-830005.3 line 2582",
        "confidence": "proven",
        "status": "PROVEN",
        "note": "Addressing"
      },
      {
        "range": "1100-1170",
        "ident": "70, 44, 50, 54, 60, 64, 74, (75 refused)",
        "levels": "10/12",
        "source": "RC :205-222 from NDInsight Installation\\Communication\\IBM-Mainframe\\HOW-SINTRAN-TALKED-TO-IBM.md 2.1b (its line 188: \"NOT CONFIRMED\")",
        "confidence": "unknown",
        "status": "CONFLICT: FD 10337-10344 gives 1100-1177 to Terminals 37-44. The address decoder reading (comparator 13E) allows 1100-1170 on the card; no ND manual lists sync modems there",
        "note": "Addressing"
      }
    ],
    "registers": [
      {
        "offset": "0",
        "iox": "100",
        "access": "read",
        "name": "IDR",
        "meaning": "received character, clears data-ready",
        "source": "RC: :368; SINTRAN: MP-P2-HASP-ETC.NPL:42 HDEV+DDR on input half",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (address)",
        "note": "Registers (offset from the modem's device number; modem 1 = 100)"
      },
      {
        "offset": "1",
        "iox": "101",
        "access": "write",
        "name": "SCW",
        "meaning": "sync characters; bit 8 = 0 loads receive sync, bit 9 = 0 loads transmit fill",
        "source": "RC: :404, enum :981-992; SINTRAN: RP-P2-1.NPL:1035 HDEV-3 on output half \"UPDATE HARDWARE SYNCREGISTERS\"; values 777, 1026, 1062 (RP-P2-1.NPL:1028-1032)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN (address; bit split fits)",
        "note": "Registers (offset from the modem's device number; modem 1 = 100)"
      },
      {
        "offset": "2",
        "iox": "102",
        "access": "read",
        "name": "ISR",
        "meaning": "input status",
        "source": "RC: :375; SINTRAN: not read by SINTRAN",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY (drawing reading) + ND-830005.3 bits",
        "note": "Registers (offset from the modem's device number; modem 1 = 100)"
      },
      {
        "offset": "3",
        "iox": "103",
        "access": "write",
        "name": "ICW",
        "meaning": "input control",
        "source": "RC: :408; SINTRAN: MP-P2-HASP-ETC.NPL:60, 63 (2204), :318 (205)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Registers (offset from the modem's device number; modem 1 = 100)"
      },
      {
        "offset": "4",
        "iox": "104",
        "access": "unknown",
        "name": "none",
        "meaning": "no decoder output; RC throws",
        "source": "RC: :386, :426; SINTRAN: (104 is SINTRAN's output-half HDEV base, never used as a register)",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY",
        "note": "Registers (offset from the modem's device number; modem 1 = 100)"
      },
      {
        "offset": "5",
        "iox": "105",
        "access": "write",
        "name": "ODW",
        "meaning": "character to send",
        "source": "RC: :417; SINTRAN: MP-P2-HASP-ETC.NPL:325 HDEV+DDW on output half",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Registers (offset from the modem's device number; modem 1 = 100)"
      },
      {
        "offset": "6",
        "iox": "106",
        "access": "read",
        "name": "OSR",
        "meaning": "output status",
        "source": "RC: :380; SINTRAN: not read",
        "confidence": "emulator-only",
        "status": "EMULATOR-ONLY",
        "note": "Registers (offset from the modem's device number; modem 1 = 100)"
      },
      {
        "offset": "7",
        "iox": "107",
        "access": "write",
        "name": "OCW",
        "meaning": "output control",
        "source": "RC: :421; SINTRAN: MP-P2-HASP-ETC.NPL:328 HDEV+DCONT (5 = start, 0 = stop)",
        "confidence": "inferred",
        "status": "MATCHES-SINTRAN",
        "note": "Registers (offset from the modem's device number; modem 1 = 100)"
      }
    ],
    "facts": [
      {
        "text": "Cards with stated device number / ident: LEV12 pin 35, LEV10 pin 27; IDENT2-5 switches at 1E; SMN0-3 switches at 15E (inferred: sync-modem number)",
        "source": "book p64",
        "confidence": "inferred",
        "status": "levels inferred; catalogue also says 10 and 12. Appendix B sync modem 1-6: 100-157 (card link inferred)"
      },
      {
        "text": "Identity: card number: 1050; ND part number: 322049; pcb.json title: Synchronous Modem Buffer; ndSystem: 10; photos: 4/4; sourceUrl: http://norsk-data.com/hardware/nd-10/nd-322049.html",
        "source": "the row itself names its sources",
        "confidence": "unknown"
      },
      {
        "text": "Identity: 1050 is a NORD-10 card number (pcb.json ndSystem 10). No ND-100 3xxx synchronous modem card found in",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Identity: pcb.json (searched \"sync\", \"modem\": only 1046 Asynchronous Modem Buffer and 1050, both NORD-10). ND-830005.3",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Identity: chapter 17 (line 7993-7995) still calls the card used with the ND-100/110 test program \"the 1050 buffer",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Identity: card\" (switch 15E = device number, 1E = ident) - PROVEN that the 1050 card name is used for the ND-100 test.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Emulator code: RetroCore: NDBusSyncModem, RC\\NDBusSyncModem.cs (device numbers 205-209, ident codes 218-222, ctor",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: 236-262, read 363-395, write 397-437, IDENT 477-512, bit enums 843-1150). Wired:",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: ND100Machine.cs:525-554 (SYNCMODEM or 1050, parameter 0-15). Built from the NORD-10 drawing",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: 2A50 (1973); reading notes RetroCore\\DOCS\\ND_SyncModem_1050_Schematic_Reading_2026-11-22.md; the sheet",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: is in this repository: src\\sheets\\nord-10\\1050-sync-modem-buffer.rsc.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Emulator code: nd100x: none (searched src for syncmodem, sync_modem, com2601, \"modem buffer\": no hits).",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: Device number set by switches 15E, ident by switches 1E (ND-830005.3 line 7993-7995) - PROVEN. RC: ident",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Addressing: switches reach bits 2-5 only, so ident must be a multiple of 4 (RC :245-251) - from the drawing reading,",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Addressing: not checked here against the drawing.",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Bits: ICW (write, +3): 0 ready IE (level 12), 1 error IE, 2 connect data set to line (DTR) + \"active\", 3 test",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Bits: mode (loop back at 19200 bit/s), 4 clear card (action), 7 timeout disable, 8 sync-character error enable,",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Bits: 9 carrier error enable, 10 receiver reset (action), 11-12 character length, 13 even parity, 14 parity",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Bits: enable, 15 half duplex. RC :860-946. SINTRAN writes 2204 (bits 2, 7, 10), 2205 (+ bit 0), 205 (bits 0, 2, 7):",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Bits: those bits MATCHES-SINTRAN (fit only); bits 1, 3, 4, 8, 9, 11-15 EMULATOR-ONLY (drawing). Test mode at",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Bits: 19200 bit/s: PROVEN (ND-830005.3 chapter 17, quoted in RC :26-29).",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Bits: OCW (write, +7): 0 ready IE (level 10), 1 error IE, 2 program request to send. RC :949-976. SINTRAN 5 = bits 0, 2:",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Bits: MATCHES-SINTRAN (fit); bit 1 EMULATOR-ONLY.",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Bits: ISR (read, +2): 0 ready IE on, 1 error IE on, 2 active, 3 character ready, 4 any error, 5 sync error, 6",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Bits: parity error, 7 overrun, 8 carrier error, 9 carrier error enabled; 10-15 modem bits. RC :998-1066. Bit 7",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Bits: overrun and bit 11 carrier missing: PROVEN by ND-830005.3 chapter 17 (status 004200 = \"CARRIER MISSING\" +",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Bits: \"OVERRUN\", quoted RC :26-29). Others EMULATOR-ONLY (drawing).",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      },
      {
        "text": "Bits: OSR (read, +6): 0 ready IE on, 1 error IE on, 2 active, 3 ready for a character, 4 error, 5 sync",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Bits: transmitted (PROVEN, ND-830005.3 via RC :27). RC :1070-1113.",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Bits: Modem bits 10-15 of both status words: 10 RTS off, 11 carrier missing (PROVEN), 12 DTR off, 13 DSR off,",
        "source": "research notes (see the text)",
        "confidence": "proven"
      },
      {
        "text": "Bits: 14 ready-for-sending off, 15 half duplex. RC :1117-1150. EMULATOR-ONLY except bit 11.",
        "source": "research notes (see the text)",
        "confidence": "emulator-only"
      },
      {
        "text": "Bits: IDENT clears the interrupt enable whose condition is present (RC :477-512, drawing 1B/1C) - fits SINTRAN",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Bits: rewriting 205 / 5 after every character: MATCHES-SINTRAN (behaviour fits).",
        "source": "research notes (see the text)",
        "confidence": "inferred"
      },
      {
        "text": "Differences / documents: 10231-10238; ND-830005.3 chapter 17 (lines 7897-8070) and device table (2579-2582); SINTRAN MP-P2-HASP-ETC.NPL",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Differences / documents: (MODIN/MODUT), RP-P2-1.NPL (MOSTI/MOSTO). No dedicated ND manual for the card found in NDInsight",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      },
      {
        "text": "Differences / documents: (searched Reference-Manuals for \"synchronous modem\", \"1050\").",
        "source": "research notes (see the text)",
        "confidence": "unknown"
      }
    ],
    "conflicts": [
      {
        "what": "address 1100-1170",
        "sides": [
          {
            "text": "CONFLICT: FD 10337-10344 gives 1100-1177 to Terminals 37-44. The address decoder reading (comparator 13E) allows 1100-1170 on the card; no ND manual lists sync modems there; RC :205-222 from NDInsight Installation\\Communication\\IBM-Mainframe\\HOW-SINTRAN-TALKED-TO-IBM.md 2.1b (its line 188: \"NOT CONFIRMED\")",
            "source": "RC :205-222 from NDInsight Installation\\Communication\\IBM-Mainframe\\HOW-SINTRAN-TALKED-TO-IBM.md 2.1b (its line 188: \"NOT CONFIRMED\")",
            "confidence": "unknown"
          }
        ]
      }
    ],
    "documents": [
      "Only RetroCore emulates it. Open items RC lists itself: register 4, timeout counter, sync search with parity (RC :43).",
      "Documents: NORD-10 drawing 2A50 \"SYNCHRONOUS MODEM BUFFER 1050\" (in this repo, see above); FD device table"
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 2219,
      "y": 1081,
      "width": 92,
      "height": 418,
      "kind": "chip",
      "code": "15B",
      "type": "74157",
      "score": 0.909,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1331,
      "y": 1681,
      "width": 95,
      "height": 386,
      "kind": "chip",
      "code": "1A",
      "score": 0.895,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2163,
      "y": 1550,
      "width": 86,
      "height": 417,
      "kind": "chip",
      "code": "11B",
      "type": "7474",
      "score": 0.939,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 584,
      "y": 203,
      "width": 84,
      "height": 414,
      "kind": "chip",
      "code": "13E",
      "score": 0.789,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2635,
      "y": 1449,
      "width": 94,
      "height": 364,
      "kind": "chip",
      "code": "5D",
      "type": "74153",
      "score": 0.807,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 888,
      "y": 218,
      "width": 84,
      "height": 393,
      "kind": "chip",
      "code": "13D",
      "type": "7442",
      "score": 0.891,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2254,
      "y": 256,
      "width": 88,
      "height": 356,
      "kind": "chip",
      "code": "19C",
      "score": 0.799,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1345,
      "y": 704,
      "width": 73,
      "height": 419,
      "kind": "chip",
      "code": "3C",
      "type": "7474",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2635,
      "y": 650,
      "width": 93,
      "height": 321,
      "kind": "chip",
      "code": "3E",
      "type": "74153",
      "score": 0.749,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1333,
      "y": 1238,
      "width": 89,
      "height": 321,
      "kind": "chip",
      "code": "1C",
      "score": 0.841,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2635,
      "y": 253,
      "width": 93,
      "height": 298,
      "kind": "chip",
      "code": "3D",
      "type": "74153",
      "score": 0.704,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 945,
      "y": 704,
      "width": 81,
      "height": 332,
      "kind": "chip",
      "code": "13C",
      "type": "74153",
      "score": 0.698,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3025,
      "y": 1303,
      "width": 65,
      "height": 374,
      "kind": "chip",
      "code": "7A",
      "type": "74151",
      "score": 0.905,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 574,
      "y": 1868,
      "width": 65,
      "height": 358,
      "kind": "chip",
      "code": "7E",
      "score": 0.825,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3029,
      "y": 351,
      "width": 66,
      "height": 326,
      "kind": "chip",
      "code": "5C",
      "score": 0.921,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2638,
      "y": 1102,
      "width": 87,
      "height": 240,
      "kind": "chip",
      "code": "5E",
      "score": 0.562,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3028,
      "y": 711,
      "width": 66,
      "height": 246,
      "kind": "chip",
      "code": "5B",
      "score": 0.689,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1338,
      "y": 164,
      "width": 81,
      "height": 187,
      "kind": "chip",
      "code": "3C",
      "type": "7474",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3028,
      "y": 1093,
      "width": 57,
      "height": 80,
      "kind": "chip",
      "code": "5B",
      "score": 0.399,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3024,
      "y": 1530,
      "width": 67,
      "height": 73,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.475,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1572,
      "y": 302,
      "width": 43,
      "height": 102,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2968,
      "y": 1710,
      "width": 59,
      "height": 71,
      "kind": "gate",
      "gate": "and",
      "score": 0.464,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 785,
      "y": 1718,
      "width": 66,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 782,
      "y": 1808,
      "width": 65,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "score": 0.385,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1570,
      "y": 839,
      "width": 41,
      "height": 94,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3044,
      "y": 201,
      "width": 50,
      "height": 75,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3040,
      "y": 1122,
      "width": 51,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "score": 0.507,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1718,
      "y": 1809,
      "width": 63,
      "height": 58,
      "kind": "gate",
      "gate": "and",
      "code": "5A",
      "score": 0.385,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3025,
      "y": 1363,
      "width": 64,
      "height": 55,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.408,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3029,
      "y": 1072,
      "width": 58,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "score": 0.495,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 3032,
      "y": 150,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 168,
      "y": 2271,
      "width": 52,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "11D",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1211,
      "y": 1296,
      "width": 37,
      "height": 83,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1599,
      "y": 842,
      "width": 38,
      "height": 80,
      "kind": "gate",
      "gate": "nor",
      "code": "3A",
      "score": 0.335,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 922,
      "y": 1727,
      "width": 49,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "9E",
      "score": 0.412,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1567,
      "y": 2220,
      "width": 55,
      "height": 54,
      "kind": "gate",
      "gate": "buffer",
      "code": "5B",
      "score": 0.496,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1210,
      "y": 1475,
      "width": 38,
      "height": 78,
      "kind": "gate",
      "gate": "nand",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1679,
      "y": 1129,
      "width": 40,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "code": "17A",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1712,
      "y": 1890,
      "width": 44,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "score": 0.601,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1972,
      "y": 1063,
      "width": 46,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1213,
      "y": 1209,
      "width": 34,
      "height": 81,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1019,
      "y": 1752,
      "width": 40,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "11E",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1803,
      "y": 1169,
      "width": 46,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1837,
      "y": 330,
      "width": 41,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "score": 0.751,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1599,
      "y": 311,
      "width": 38,
      "height": 70,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 340,
      "y": 535,
      "width": 44,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1835,
      "y": 863,
      "width": 39,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "score": 0.691,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1779,
      "y": 176,
      "width": 36,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "score": 0.61,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1212,
      "y": 1396,
      "width": 36,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "score": 0.421,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1981,
      "y": 204,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "score": 0.375,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 187,
      "y": 2101,
      "width": 37,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "11D",
      "score": 0.537,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 191,
      "y": 2193,
      "width": 37,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "1D",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 193,
      "y": 1225,
      "width": 40,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "score": 0.593,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 341,
      "y": 1485,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "score": 0.454,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2071,
      "y": 2190,
      "width": 53,
      "height": 43,
      "kind": "gate",
      "gate": "buffer",
      "code": "3B",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2066,
      "y": 2100,
      "width": 48,
      "height": 47,
      "kind": "gate",
      "gate": "nor",
      "code": "3D",
      "score": 0.411,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1154,
      "y": 1125,
      "width": 39,
      "height": 57,
      "kind": "gate",
      "gate": "nor",
      "code": "3A",
      "score": 0.369,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1512,
      "y": 2029,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "3A",
      "score": 0.59,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2067,
      "y": 2280,
      "width": 48,
      "height": 46,
      "kind": "gate",
      "gate": "nor",
      "code": "3B",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 193,
      "y": 958,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "score": 0.681,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2044,
      "y": 743,
      "width": 30,
      "height": 71,
      "kind": "gate",
      "gate": "nand",
      "code": "13B",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1722,
      "y": 852,
      "width": 31,
      "height": 68,
      "kind": "gate",
      "gate": "nor",
      "code": "3A",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 939,
      "y": 1820,
      "width": 35,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "9E",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2521,
      "y": 183,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "1D",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 194,
      "y": 1135,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "score": 0.572,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 342,
      "y": 1575,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "score": 0.507,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 195,
      "y": 1051,
      "width": 37,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "score": 0.532,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2521,
      "y": 95,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1066,
      "y": 127,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "score": 0.587,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 194,
      "y": 871,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 194,
      "y": 1311,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "score": 0.585,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2390,
      "y": 2014,
      "width": 47,
      "height": 41,
      "kind": "gate",
      "gate": "nor",
      "score": 0.506,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1989,
      "y": 111,
      "width": 35,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "score": 0.623,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1723,
      "y": 321,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "score": 0.564,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 823,
      "y": 132,
      "width": 37,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "score": 0.606,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 763,
      "y": 521,
      "width": 37,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "score": 0.538,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2075,
      "y": 2017,
      "width": 51,
      "height": 37,
      "kind": "gate",
      "gate": "buffer",
      "code": "13D",
      "score": 0.401,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 194,
      "y": 787,
      "width": 39,
      "height": 48,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "score": 0.707,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 431,
      "y": 515,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "9E",
      "score": 0.539,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 314,
      "y": 576,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "score": 0.746,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1900,
      "y": 165,
      "width": 28,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "score": 0.736,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2134,
      "y": 999,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "9E",
      "score": 0.646,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 194,
      "y": 699,
      "width": 38,
      "height": 48,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2105,
      "y": 1099,
      "width": 26,
      "height": 70,
      "kind": "gate",
      "gate": "nand",
      "code": "13A",
      "score": 0.64,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 432,
      "y": 1106,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "score": 0.585,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2194,
      "y": 185,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "17A",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2969,
      "y": 649,
      "width": 34,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2390,
      "y": 2188,
      "width": 40,
      "height": 43,
      "kind": "gate",
      "gate": "nand",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 194,
      "y": 1401,
      "width": 33,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "score": 0.62,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1632,
      "y": 2031,
      "width": 28,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "3A",
      "score": 0.625,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2104,
      "y": 1188,
      "width": 28,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "13A",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 2164,
      "y": 695,
      "width": 26,
      "height": 47,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "score": 0.604,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    },
    {
      "source": 1,
      "x": 1096,
      "y": 2238,
      "width": 37,
      "height": 26,
      "kind": "gate",
      "gate": "buffer",
      "code": "5A",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "not-checked"
    }
  ]
}
