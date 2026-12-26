{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 7,
    "modified": "2026-12-26T00:12:00Z"
  },
  "sheet": {
    "id": "4A04",
    "title": "CALCOMP PLOTTER/500",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 119
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Types from the parts list (none is printed at these symbols): 2 pk 7408 = 1B and 6C (AND symbol, pins 1,2-3 4,5-6 9,10-8 12,13-11); 1 pk 7432 = 1C (OR symbol); 1 pk 7438 = 1A (the one gate with a pointed output, on the bus line BINT10); 1 pk 7450 = 13C (pins 1,13,9,10-8 and 2,3,4,5-6 fit the catalogue); 2 pk 7410 = 17C and 15C (three inputs, pins 1,2,13-12 3,4,5-6 9,10,11-8); 1 pk 7420 = 15B (four inputs, pins 1,2,4,5-6 9,10,12,13-8).\nsheet 1: 4C, 17B, 19C are two-input NAND symbols; the list has 2 pk 7400 and 1 pk 74132 for them. The three 4C gates are drawn with a bar past the box at the top and at the bottom edge and each stands after a capacitor or doubled inputs; 17B and 19C are plain boxes. 4C is written 74132 and 17B, 19C 7400 for that reason: worked out from the symbol and the list, not printed.\nsheet 1: The parts list on the page: 2 pk 7400, 2 pk 7410, 1 pk 7420, 1 pk 7450, 2 pk 7408, 1 pk 7432, 1 pk 7438, 1 pk 7474, 2 pk 74123, 1 pk 74132, 1 pk 74155, 1 pk 74S157, 1 pk 74175, 2 pk 8097, 2 pk 8098, 2 pk 8160, 1 pk 1K 16pins, 1 pk VP12; 6 stk 680 ohm 1/2W, 6 stk 560 ohm, 2 stk 1K, 1 stk 10K, 2 stk 27K, 1 stk 33K, 1 stk 0,47uF, 1 stk 15uF, 1 stk 470pF, 3 stk 1000pF, 6 stk 2N3904. The chips read on the page add up to this list.\nsheet 1: TR1-TR6 are the names printed at the six transistors. 2N3904 is printed under TR1 only; the type of TR2-TR6 is from the parts list (6 stk 2N3904). The drawing prints no pin numbers: pin 1 = emitter (the lead with the arrow), 2 = base, 3 = collector.\nsheet 1: R-TRn-1 is the resistor between the gate output and the base (pin 1 = gate end, pin 2 = base end); R-TRn-2 is the resistor from the collector up to the supply (pin 1 = supply end, pin 2 = collector end). Values are printed at TR1 only: 560 ohm 1/4 W at the base resistor; at the collector resistor the print is smudged, it reads 6?0 ohm 1/2 W with the middle digit lost, written 680OHM because the list has 6 stk 680 ohm 1/2W. The ten resistors at TR2-TR6 have no value printed (the list has 6 stk 680 ohm 1/2W and 6 stk 560 ohm).\nsheet 1: R-10D-1 stands alone on the page (near x 1880, y 250): a bar, 1K, and the label H. It makes the level H that every H input on the page uses. It is named after 10D, the first chip with an H input; the drawing gives it no name.\nsheet 1: 7A: the pin number at the DN7 line is a blot; the pins above and below it are 13 and 15 and the line is the A input beside B input 15, so it is written 14 (inferred). 10A: the number between 11 and 13 on the ground rail is a blot, written 12 (inferred).\nsheet 1: 10A: pin 6 (the B input beside BIOXE on pin 5) and pins 10-15 hang on one rail at the left of the chip; the rail goes down to a dot where the wire from pin 7 joins, and on to a ground symbol.\nsheet 1: DEQL: 7A pin 9 goes right to the label DEQL 1 with a 1K resistor up to a bar; a wire from the same dot runs down the page and turns in to 10A pin 9. The two comparator outputs are one wire.\nsheet 1: 8D: eight levers in a dashed box. The numbers 1-8 printed on the lines at the right side are read as the pin numbers of the block (4D beside it prints 16 down to 9 the same way). The left ends are all on a rail to a ground symbol; no numbers are printed there, so pins 16-9 are placed by the catalogue rule (lever k = pin k and pin 17-k) and are on the inferred line. Drawn closed: levers 4 (DN5) and 7 (DN8); the others open.\nsheet 1: 8D lever 7: the line from the right contact stops about 10 pixels short of the dashed edge, where the DN8 line with the printed 7 starts. Read as one line with a break in the scan; the printed pin number 7 is on the DN8 line itself.\nsheet 1: Pull-ups at the switches: one 1K resistor to a bar is drawn on the DN2 line (8D) and one on the ID0 line (4D), and the text MOTSTANDS-PAKKE (resistor pack) stands between the two blocks; the list has 1 pk 1K 16pins. No resistor, dot or stub is drawn on the other fourteen switch lines. OPEN: whether each of those lines has a pull-up from the pack, and the pack's pins. Only the two drawn resistors are written, as single parts.\nsheet 1: Bars: no bar on this page has a text. The bar ends of the 1K resistors and of the timing resistors of 14D and 10B are placed on +5V as inferred: the level H for the TTL inputs is made from such a bar through 1K, and +5 is printed only at 18-19D pins 1 and 24.\nsheet 1: 10D: pins 9, 10, 11 are short stubs with their numbers. Pins 15 and 14 are joined and go to a ground symbol.\nsheet 1: DEDEQL: DEQL goes to 6C pins 4 and 5 (joined at a dot) and from the dot at pin 4 up and over to 4C pin 1; 6C pin 6 goes to 4C pin 2 with 1000 pF to ground.\nsheet 1: 4B: pin 1 goes to a ground symbol, pin 15 to RS 0. 12D: pin 15 to a ground symbol, pin 1 to RS 0; pins 2 and 3 are short stubs; the other pins of 12D are not on the drawing.\nsheet 1: 9C first half (pins 1-6): pin 4 from 6C pin 11, pin 2 BBD0 0, pin 3 CW 0, pin 5 to the label INTEN 0, pin 6 to INTEN 1, pin 1 H. Second half: pin 13 H, 11 CW 0, 12 BBD2 0, 8 (printed Q with a bar) RFT 0, 9 (Q) RFT 1, 10 from 6C pin 3.\nsheet 1: 1D: GND is printed as a word at pin 3; pin 15 goes to a ground symbol. Pin 1 (select) hangs on the INIDENT line from circle 7 at a dot; the line goes on to 1C pin 2.\nsheet 1: 1D_4: 1D pin 4 goes to 1B pin 13 and, at a dot, up to 1B pin 12 and on up to y 91, where the line stops. The line to 4C pin 4 starts 15 pixels to the right and 6 above that end (x 1366, y 85) and runs over 1B to 4C. The corner between the two ends is not on the scan. They are written as one wire; 4C pin 4 is on the inferred line.\nsheet 1: CL: the label at the output 6C pin 8 looks like GL 0 (the first letter has a bar like a G); the inputs 6C pins 13 and 1 print CL 0 and no other GL is on the page. Written as one signal CL~; 6C pin 8 is on the inferred line.\nsheet 1: BMC2~: printed BMC2 with level 0 at circle 55 (the last sign looks like a 2, not an L). The connector catalogue names pin 55 BMCL.\nsheet 1: GRANT: circles 9 and 8 are joined by one wire with GRANT 0 printed on it; nothing else on the card is on it.\nsheet 1: The pointed gate 1A has pins 1 and 2 joined at a dot; 470 pF goes from the same wire to a ground symbol.\nsheet 1: 4D: eight levers in a dashed box; the pin numbers 15, 14, 13, 12, 11, 10, 9 are printed at the lines on the right side. The number at the top line (ID0) is smudged; it is written 16 from the row below it (inferred). The left ends are all on a rail to a ground symbol with no numbers: pins 1-8 are placed by the catalogue rule and are on the inferred line. Drawn closed: levers 1 (ID0) and 4 (ID3); the page prints 11 with a small 8 (octal 11) beside the bracket round ID0-ID7.\nsheet 1: ID6 and ID7: the lines with pin numbers 10 and 9 are joined by a bracket at their left end and do NOT reach the right contacts of levers 7 and 8 (no contact dot is drawn there; the left contacts of both levers are on the ground rail). One wire with two names; it is written ID6~ and ID7~ is the second name. Nothing else on the page uses ID6 or ID7.\nsheet 1: 4A: pins 1 and 15 are joined at a dot and go to IDR 0.\nsheet 1: 12B: outputs printed Q with a bar on pins 3, 6, 11, 14 carry C1 1, C2 1, C3 1, C4 1; outputs printed Q on pins 2, 7, 10 carry C1 0, C2 0, C3 0. Pin 15 is not on the drawing. C2 0 is a label at pin 7 only; nothing else on the page uses it.\nsheet 1: 14D first half (pins 1, 2, 3, 13, 14, 15): 0,47 uF between pins 14 and 15, 27K from pin 15 to a bar, with the text IF HIGHER SPEED ADJUST THIS and an arrow at the 27K. Second half (pins 9, 10, 11, 5, 6, 7): 15 uF between 6 and 7, 33K from 7 to a bar. The title block has the change note \"10 uF endr. t. 15 uF\" (5.11.75).\nsheet 1: 10B first half (pins 1, 2, 3, 4, 15): only a 10K resistor from pin 15 to a bar is drawn; no capacitor and no pin 14 are on the drawing. Second half (pins 9, 10, 11, 5, 6, 7): 1000 pF between 6 and 7, 27K from 7 to a bar.\nsheet 1: The capacitors print no plus sign; pin 1 of each timing capacitor is the end on the lower pin number.\nsheet 1: DS: the line from the label DS 1 at the top right runs down the page past all six driver gates (17C pin 2, 17C pin 3, 17C pin 9, 15C pin 2, 15B pin 9, and at its end 15B pin 1), each joined at a dot or T joint. It crosses the C1, C2, C3, C4 lines and the line to 15B pin 13 with no dot (the ink at every crossing was measured: a thin crossing, no blob): not joined.\nsheet 1: R-TR1-2 pin 1: the collector resistor of TR1 ends in a bare bar at the top edge of the page with no text; the five other collector resistors end in a bar with +12V printed. OPEN which supply the TR1 bar is.\nsheet 1: Output pins printed unclear: the number at the output of 17C (inputs 3, 4, 5), of 19C (inputs 4, 5) and of 17B (inputs 4, 5) reads as a 5 or a 6. Each is written 6, the output the catalogue gives for those inputs; the three pins are on the inferred line.\nsheet 1: The names at circles 95, 93, 91, 89, 87, 85 are printed in two lines with level 0: CARRIAGE RIGHT, CARRIAGE LEFT, DRUM DOWN, DRUM UP, PEN DOWN, PEN UP. Each circle below them (94, 92, 90, 88, 86, 84) has no name and goes to a ground symbol.\nsheet 1: 18-19D is printed VP 12 with the position 18/19D in the box. +5 is printed at pins 24 and 1; pins 15 and 10 each go to a ground symbol; pins 13 and 12 are joined at a dot and go to a ground symbol; pins 14 and 11 are joined at a dot at the label +12V.\nsheet 1: No supply pins of the TTL chips are drawn on this page; none are written.\nsheet 1: ID3 line: a small blob sits on the line between the 4D box and the label, with no wire leaving it; not read as a joint.\nPins drawn as unconnected stubs: 10D.10 10D.11 10D.9 12D.2 12D.3\nOPEN, pins not settled from the drawing (left out of every net): R-TR1-2.1"
  },
  "parts": [
    {
      "ref": "12B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "74155",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14D",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "7450",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "7408",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "7432",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "7408",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17C",
      "type": "7410",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "7420",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "7438",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "7410",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18-19D",
      "type": "VP12",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "7400",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "19C",
      "type": "7400",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "4C",
      "type": "74132",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "4D",
      "type": "SW-DIP-8",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "SW-DIP-8",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-10B-1",
      "type": "C",
      "value": "1000PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-14D-1",
      "type": "C",
      "value": "0.47UF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-14D-2",
      "type": "C",
      "value": "15UF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-1A-1",
      "type": "C",
      "value": "470PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-1B-1",
      "type": "C",
      "value": "1000PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-6C-1",
      "type": "C",
      "value": "1000PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10B-1",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10B-2",
      "type": "R",
      "value": "27KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10D-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-14D-1",
      "type": "R",
      "value": "27KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-14D-2",
      "type": "R",
      "value": "33KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-4D-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-7A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-8D-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-TR1-1",
      "type": "R",
      "value": "560OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-TR1-2",
      "type": "R",
      "value": "680OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-TR2-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-TR2-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-TR3-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-TR3-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-TR4-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-TR4-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-TR5-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-TR5-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-TR6-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-TR6-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "TR1",
      "type": "2N3904",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "TR2",
      "type": "2N3904",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "TR3",
      "type": "2N3904",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "TR4",
      "type": "2N3904",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "TR5",
      "type": "2N3904",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "TR6",
      "type": "2N3904",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "1B/3",
      "part": "1B",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1B/6",
      "part": "1B",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1B/11",
      "part": "1B",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "6C/3",
      "part": "6C",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6C/6",
      "part": "6C",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6C/8",
      "part": "6C",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6C/11",
      "part": "6C",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "1C/3",
      "part": "1C",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1C/6",
      "part": "1C",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1C/8",
      "part": "1C",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1A/3",
      "part": "1A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4C/3",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4C/6",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4C/8",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13C/8",
      "part": "13C",
      "kind": "and-or-invert",
      "inputs": [
        1,
        13,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13C/6",
      "part": "13C",
      "kind": "and-or-invert",
      "inputs": [
        2,
        3,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17C/12",
      "part": "17C",
      "kind": "nand",
      "inputs": [
        1,
        2,
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "17C/6",
      "part": "17C",
      "kind": "nand",
      "inputs": [
        3,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17C/8",
      "part": "17C",
      "kind": "nand",
      "inputs": [
        9,
        10,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15C/12",
      "part": "15C",
      "kind": "nand",
      "inputs": [
        1,
        2,
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "15C/8",
      "part": "15C",
      "kind": "nand",
      "inputs": [
        9,
        10,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15B/6",
      "part": "15B",
      "kind": "nand",
      "inputs": [
        1,
        2,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "15B/8",
      "part": "15B",
      "kind": "nand",
      "inputs": [
        9,
        10,
        12,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19C/3",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "19C/6",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17B/3",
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
      "id": "17B/6",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17B/8",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17B/11",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "BA2",
      "active": "low",
      "printed": "BA2~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "7A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA3",
      "active": "low",
      "printed": "BA3~",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "7A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA4",
      "active": "low",
      "printed": "BA4~",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "7A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA5",
      "active": "low",
      "printed": "BA5~",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA6",
      "active": "low",
      "printed": "BA6~",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "7A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA7",
      "active": "low",
      "printed": "BA7~",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "7A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA8",
      "active": "low",
      "printed": "BA8~",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA9",
      "active": "low",
      "printed": "BA9~",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BIOXE",
      "active": "low",
      "printed": "BIOXE~",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN2",
      "active": "low",
      "printed": "DN2~",
      "pins": [
        {
          "at": "7A.1",
          "confidence": "read"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "R-8D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN3",
      "active": "low",
      "printed": "DN3~",
      "pins": [
        {
          "at": "7A.3",
          "confidence": "read"
        },
        {
          "at": "8D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN4",
      "active": "low",
      "printed": "DN4~",
      "pins": [
        {
          "at": "7A.5",
          "confidence": "read"
        },
        {
          "at": "8D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN5",
      "active": "low",
      "printed": "DN5~",
      "pins": [
        {
          "at": "7A.10",
          "confidence": "read"
        },
        {
          "at": "8D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN6",
      "active": "low",
      "printed": "DN6~",
      "pins": [
        {
          "at": "7A.12",
          "confidence": "read"
        },
        {
          "at": "8D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN7",
      "active": "low",
      "printed": "DN7~",
      "pins": [
        {
          "at": "7A.14",
          "confidence": "inferred"
        },
        {
          "at": "8D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN8",
      "active": "low",
      "printed": "DN8~",
      "pins": [
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "8D.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN9",
      "active": "low",
      "printed": "DN9~",
      "pins": [
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "8D.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "7A.7",
          "confidence": "read"
        },
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "inferred"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        },
        {
          "at": "10A.14",
          "confidence": "read"
        },
        {
          "at": "10A.15",
          "confidence": "read"
        },
        {
          "at": "10A.7",
          "confidence": "read"
        },
        {
          "at": "8D.16",
          "confidence": "inferred"
        },
        {
          "at": "8D.15",
          "confidence": "inferred"
        },
        {
          "at": "8D.14",
          "confidence": "inferred"
        },
        {
          "at": "8D.13",
          "confidence": "inferred"
        },
        {
          "at": "8D.12",
          "confidence": "inferred"
        },
        {
          "at": "8D.11",
          "confidence": "inferred"
        },
        {
          "at": "8D.10",
          "confidence": "inferred"
        },
        {
          "at": "8D.9",
          "confidence": "inferred"
        },
        {
          "at": "10D.15",
          "confidence": "read"
        },
        {
          "at": "10D.14",
          "confidence": "read"
        },
        {
          "at": "C-6C-1.2",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "12D.15",
          "confidence": "read"
        },
        {
          "at": "C-1A-1.2",
          "confidence": "read"
        },
        {
          "at": "1D.3",
          "confidence": "read"
        },
        {
          "at": "1D.15",
          "confidence": "read"
        },
        {
          "at": "C-1B-1.2",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "inferred"
        },
        {
          "at": "4D.2",
          "confidence": "inferred"
        },
        {
          "at": "4D.3",
          "confidence": "inferred"
        },
        {
          "at": "4D.4",
          "confidence": "inferred"
        },
        {
          "at": "4D.5",
          "confidence": "inferred"
        },
        {
          "at": "4D.6",
          "confidence": "inferred"
        },
        {
          "at": "4D.7",
          "confidence": "inferred"
        },
        {
          "at": "4D.8",
          "confidence": "inferred"
        },
        {
          "at": "TR1.1",
          "confidence": "read"
        },
        {
          "at": "TR2.1",
          "confidence": "read"
        },
        {
          "at": "TR3.1",
          "confidence": "read"
        },
        {
          "at": "TR4.1",
          "confidence": "read"
        },
        {
          "at": "TR5.1",
          "confidence": "read"
        },
        {
          "at": "TR6.1",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "18-19D.15",
          "confidence": "read"
        },
        {
          "at": "18-19D.10",
          "confidence": "read"
        },
        {
          "at": "18-19D.13",
          "confidence": "read"
        },
        {
          "at": "18-19D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEQL",
      "active": "high",
      "pins": [
        {
          "at": "7A.9",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "R-7A-1.2",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "6C.5",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-7A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-8D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-10D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-4D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-14D-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-14D-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-10B-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-10B-2.2",
          "confidence": "inferred"
        },
        {
          "at": "18-19D.1",
          "confidence": "read"
        },
        {
          "at": "18-19D.24",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA1",
      "active": "low",
      "printed": "BA1~",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "10D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BBA0",
      "active": "low",
      "printed": "BBA0~",
      "pins": [
        {
          "at": "10D.13",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "1D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEDEQL",
      "active": "low",
      "printed": "DEDEQL~",
      "pins": [
        {
          "at": "10D.2",
          "confidence": "read"
        },
        {
          "at": "4C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "10D.1",
          "confidence": "read"
        },
        {
          "at": "R-10D-1.2",
          "confidence": "read"
        },
        {
          "at": "9C.1",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "7B.14",
          "confidence": "read"
        },
        {
          "at": "14D.2",
          "confidence": "read"
        },
        {
          "at": "14D.3",
          "confidence": "read"
        },
        {
          "at": "14D.10",
          "confidence": "read"
        },
        {
          "at": "14D.11",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BAINT",
      "active": "low",
      "printed": "BAINT~",
      "pins": [
        {
          "at": "10D.12",
          "confidence": "read"
        },
        {
          "at": "12D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CW",
      "active": "low",
      "printed": "CW~",
      "pins": [
        {
          "at": "10D.7",
          "confidence": "read"
        },
        {
          "at": "9C.3",
          "confidence": "read"
        },
        {
          "at": "9C.11",
          "confidence": "read"
        },
        {
          "at": "1C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RS",
      "active": "low",
      "printed": "RS~",
      "pins": [
        {
          "at": "10D.6",
          "confidence": "read"
        },
        {
          "at": "4B.15",
          "confidence": "read"
        },
        {
          "at": "12D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW",
      "active": "low",
      "printed": "DW~",
      "pins": [
        {
          "at": "10D.5",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DR",
      "active": "low",
      "printed": "DR~",
      "pins": [
        {
          "at": "10D.4",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_6",
      "active": "none",
      "pins": [
        {
          "at": "6C.6",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "C-6C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA0",
      "active": "low",
      "printed": "BA0~",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD0",
      "active": "low",
      "printed": "BD0~",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "7B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD2",
      "active": "low",
      "printed": "BD2~",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        },
        {
          "at": "7B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD4",
      "active": "low",
      "printed": "BD4~",
      "pins": [
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BBD0",
      "active": "low",
      "printed": "BBD0~",
      "pins": [
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "9C.2",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BBD2",
      "active": "low",
      "printed": "BBD2~",
      "pins": [
        {
          "at": "4B.7",
          "confidence": "read"
        },
        {
          "at": "9C.12",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BBD4",
      "active": "low",
      "printed": "BBD4~",
      "pins": [
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "1C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INTEN",
      "active": "low",
      "printed": "INTEN~",
      "pins": [
        {
          "at": "9C.5",
          "confidence": "read"
        },
        {
          "at": "4B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RFT",
      "active": "low",
      "printed": "RFT~",
      "pins": [
        {
          "at": "9C.8",
          "confidence": "read"
        },
        {
          "at": "4B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD3",
      "active": "low",
      "printed": "BD3~",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BAINT",
      "active": "high",
      "pins": [
        {
          "at": "12D.11",
          "confidence": "read"
        },
        {
          "at": "1B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDR",
      "active": "low",
      "printed": "IDR~",
      "pins": [
        {
          "at": "4C.6",
          "confidence": "read"
        },
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "4A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_11",
      "active": "none",
      "pins": [
        {
          "at": "6C.11",
          "confidence": "read"
        },
        {
          "at": "9C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INTEN",
      "active": "high",
      "pins": [
        {
          "at": "9C.6",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RFT",
      "active": "high",
      "pins": [
        {
          "at": "9C.9",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OPC",
      "active": "low",
      "printed": "OPC~",
      "pins": [
        {
          "at": "10B.4",
          "confidence": "read"
        },
        {
          "at": "6C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_3",
      "active": "none",
      "pins": [
        {
          "at": "6C.3",
          "confidence": "read"
        },
        {
          "at": "9C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_3",
      "active": "none",
      "pins": [
        {
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "1B.5",
          "confidence": "read"
        },
        {
          "at": "1A.1",
          "confidence": "read"
        },
        {
          "at": "1A.2",
          "confidence": "read"
        },
        {
          "at": "C-1A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINT10",
      "active": "low",
      "printed": "BINT10~",
      "pins": [
        {
          "at": "1A.3",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_6",
      "active": "none",
      "pins": [
        {
          "at": "1B.6",
          "confidence": "read"
        },
        {
          "at": "1D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TINT",
      "active": "high",
      "pins": [
        {
          "at": "1D.12",
          "confidence": "read"
        },
        {
          "at": "1D.2",
          "confidence": "read"
        },
        {
          "at": "1D.5",
          "confidence": "read"
        },
        {
          "at": "1D.11",
          "confidence": "read"
        },
        {
          "at": "1D.14",
          "confidence": "read"
        },
        {
          "at": "1C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INIDENT",
      "active": "low",
      "printed": "INIDENT~",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "1D.1",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OUTIDENT",
      "active": "low",
      "printed": "OUTIDENT~",
      "pins": [
        {
          "at": "1C.3",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GRANT",
      "active": "low",
      "printed": "GRANT~",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_4",
      "active": "none",
      "pins": [
        {
          "at": "1D.4",
          "confidence": "read"
        },
        {
          "at": "1B.12",
          "confidence": "read"
        },
        {
          "at": "1B.13",
          "confidence": "read"
        },
        {
          "at": "4C.4",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "1B_11",
      "active": "none",
      "pins": [
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "4C.5",
          "confidence": "read"
        },
        {
          "at": "C-1B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INPUT",
      "active": "high",
      "pins": [
        {
          "at": "1D.7",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_9",
      "active": "none",
      "pins": [
        {
          "at": "1D.9",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CON",
      "active": "low",
      "printed": "CON~",
      "pins": [
        {
          "at": "4C.8",
          "confidence": "read"
        },
        {
          "at": "7B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMC2",
      "active": "low",
      "printed": "BMC2~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "6C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_6",
      "active": "none",
      "pins": [
        {
          "at": "1C.6",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CL",
      "active": "low",
      "printed": "CL~",
      "pins": [
        {
          "at": "6C.8",
          "confidence": "inferred"
        },
        {
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID0",
      "active": "low",
      "printed": "ID0~",
      "pins": [
        {
          "at": "4D.16",
          "confidence": "inferred"
        },
        {
          "at": "R-4D-1.2",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID1",
      "active": "low",
      "printed": "ID1~",
      "pins": [
        {
          "at": "4D.15",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID2",
      "active": "low",
      "printed": "ID2~",
      "pins": [
        {
          "at": "4D.14",
          "confidence": "read"
        },
        {
          "at": "4A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID3",
      "active": "low",
      "printed": "ID3~",
      "pins": [
        {
          "at": "4D.13",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID4",
      "active": "low",
      "printed": "ID4~",
      "pins": [
        {
          "at": "4D.12",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID5",
      "active": "low",
      "printed": "ID5~",
      "pins": [
        {
          "at": "4D.11",
          "confidence": "read"
        },
        {
          "at": "4A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID6",
      "active": "low",
      "printed": "ID6~",
      "pins": [
        {
          "at": "4D.10",
          "confidence": "read"
        },
        {
          "at": "4D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD1",
      "active": "low",
      "printed": "BD1~",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD5",
      "active": "low",
      "printed": "BD5~",
      "pins": [
        {
          "at": "4A.7",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C1",
      "active": "high",
      "pins": [
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "17C.1",
          "confidence": "read"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C1",
      "active": "low",
      "printed": "C1~",
      "pins": [
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "17C.4",
          "confidence": "read"
        },
        {
          "at": "15B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C2",
      "active": "high",
      "pins": [
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "7B.4",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "13C.4",
          "confidence": "read"
        },
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "17C.13",
          "confidence": "read"
        },
        {
          "at": "17C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C2",
      "active": "low",
      "printed": "C2~",
      "pins": [
        {
          "at": "12B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C3",
      "active": "high",
      "pins": [
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "15C.1",
          "confidence": "read"
        },
        {
          "at": "15B.12",
          "confidence": "read"
        },
        {
          "at": "15B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C3",
      "active": "low",
      "printed": "C3~",
      "pins": [
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "17C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C4",
      "active": "high",
      "pins": [
        {
          "at": "12B.14",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        },
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "17C.11",
          "confidence": "read"
        },
        {
          "at": "15C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINPUT",
      "active": "low",
      "printed": "BINPUT~",
      "pins": [
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCON",
      "active": "low",
      "printed": "BCON~",
      "pins": [
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DS",
      "active": "high",
      "pins": [
        {
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "13C.13",
          "confidence": "read"
        },
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "15C.10",
          "confidence": "read"
        },
        {
          "at": "15C.11",
          "confidence": "read"
        },
        {
          "at": "17C.2",
          "confidence": "read"
        },
        {
          "at": "17C.3",
          "confidence": "read"
        },
        {
          "at": "17C.9",
          "confidence": "read"
        },
        {
          "at": "15C.2",
          "confidence": "read"
        },
        {
          "at": "15B.9",
          "confidence": "read"
        },
        {
          "at": "15B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_8",
      "active": "none",
      "pins": [
        {
          "at": "13C.8",
          "confidence": "read"
        },
        {
          "at": "14D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T2",
      "active": "high",
      "pins": [
        {
          "at": "14D.13",
          "confidence": "read"
        },
        {
          "at": "1C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T4",
      "active": "high",
      "pins": [
        {
          "at": "14D.5",
          "confidence": "read"
        },
        {
          "at": "1C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_14",
      "active": "none",
      "pins": [
        {
          "at": "14D.14",
          "confidence": "read"
        },
        {
          "at": "C-14D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_15",
      "active": "none",
      "pins": [
        {
          "at": "14D.15",
          "confidence": "read"
        },
        {
          "at": "C-14D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-14D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_8",
      "active": "none",
      "pins": [
        {
          "at": "1C.8",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_15",
      "active": "none",
      "pins": [
        {
          "at": "10B.15",
          "confidence": "read"
        },
        {
          "at": "R-10B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_6",
      "active": "none",
      "pins": [
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "C-10B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_7",
      "active": "none",
      "pins": [
        {
          "at": "10B.7",
          "confidence": "read"
        },
        {
          "at": "C-10B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-10B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_6",
      "active": "none",
      "pins": [
        {
          "at": "13C.6",
          "confidence": "read"
        },
        {
          "at": "15C.9",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        },
        {
          "at": "15B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_8",
      "active": "none",
      "pins": [
        {
          "at": "15C.8",
          "confidence": "read"
        },
        {
          "at": "14D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_6",
      "active": "none",
      "pins": [
        {
          "at": "14D.6",
          "confidence": "read"
        },
        {
          "at": "C-14D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_7",
      "active": "none",
      "pins": [
        {
          "at": "14D.7",
          "confidence": "read"
        },
        {
          "at": "C-14D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-14D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17C_12",
      "active": "none",
      "pins": [
        {
          "at": "17C.12",
          "confidence": "read"
        },
        {
          "at": "19C.1",
          "confidence": "read"
        },
        {
          "at": "19C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_3",
      "active": "none",
      "pins": [
        {
          "at": "19C.3",
          "confidence": "read"
        },
        {
          "at": "R-TR1-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-TR1-1.2",
          "confidence": "read"
        },
        {
          "at": "TR1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CARRIAGE_RIGHT",
      "active": "low",
      "printed": "CARRIAGE_RIGHT~",
      "pins": [
        {
          "at": "TR1.3",
          "confidence": "read"
        },
        {
          "at": "R-TR1-2.2",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17C_6",
      "active": "none",
      "pins": [
        {
          "at": "17C.6",
          "confidence": "inferred"
        },
        {
          "at": "17B.1",
          "confidence": "read"
        },
        {
          "at": "17B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17B_3",
      "active": "none",
      "pins": [
        {
          "at": "17B.3",
          "confidence": "read"
        },
        {
          "at": "R-TR2-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR2_2",
      "active": "none",
      "pins": [
        {
          "at": "R-TR2-1.2",
          "confidence": "read"
        },
        {
          "at": "TR2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CARRIAGE_LEFT",
      "active": "low",
      "printed": "CARRIAGE_LEFT~",
      "pins": [
        {
          "at": "TR2.3",
          "confidence": "read"
        },
        {
          "at": "R-TR2-2.2",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17C_8",
      "active": "none",
      "pins": [
        {
          "at": "17C.8",
          "confidence": "read"
        },
        {
          "at": "19C.4",
          "confidence": "read"
        },
        {
          "at": "19C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_6",
      "active": "none",
      "pins": [
        {
          "at": "19C.6",
          "confidence": "inferred"
        },
        {
          "at": "R-TR3-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR3_2",
      "active": "none",
      "pins": [
        {
          "at": "R-TR3-1.2",
          "confidence": "read"
        },
        {
          "at": "TR3.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRUM_DOWN",
      "active": "low",
      "printed": "DRUM_DOWN~",
      "pins": [
        {
          "at": "TR3.3",
          "confidence": "read"
        },
        {
          "at": "R-TR3-2.2",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_12",
      "active": "none",
      "pins": [
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "17B.12",
          "confidence": "read"
        },
        {
          "at": "17B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17B_11",
      "active": "none",
      "pins": [
        {
          "at": "17B.11",
          "confidence": "read"
        },
        {
          "at": "R-TR4-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR4_2",
      "active": "none",
      "pins": [
        {
          "at": "R-TR4-1.2",
          "confidence": "read"
        },
        {
          "at": "TR4.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRUM_UP",
      "active": "low",
      "printed": "DRUM_UP~",
      "pins": [
        {
          "at": "TR4.3",
          "confidence": "read"
        },
        {
          "at": "R-TR4-2.2",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_8",
      "active": "none",
      "pins": [
        {
          "at": "15B.8",
          "confidence": "read"
        },
        {
          "at": "17B.4",
          "confidence": "read"
        },
        {
          "at": "17B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17B_6",
      "active": "none",
      "pins": [
        {
          "at": "17B.6",
          "confidence": "inferred"
        },
        {
          "at": "R-TR5-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR5_2",
      "active": "none",
      "pins": [
        {
          "at": "R-TR5-1.2",
          "confidence": "read"
        },
        {
          "at": "TR5.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PEN_DOWN",
      "active": "low",
      "printed": "PEN_DOWN~",
      "pins": [
        {
          "at": "TR5.3",
          "confidence": "read"
        },
        {
          "at": "R-TR5-2.2",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_6",
      "active": "none",
      "pins": [
        {
          "at": "15B.6",
          "confidence": "read"
        },
        {
          "at": "17B.10",
          "confidence": "read"
        },
        {
          "at": "17B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17B_8",
      "active": "none",
      "pins": [
        {
          "at": "17B.8",
          "confidence": "read"
        },
        {
          "at": "R-TR6-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR6_2",
      "active": "none",
      "pins": [
        {
          "at": "R-TR6-1.2",
          "confidence": "read"
        },
        {
          "at": "TR6.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PEN_UP",
      "active": "low",
      "printed": "PEN_UP~",
      "pins": [
        {
          "at": "TR6.3",
          "confidence": "read"
        },
        {
          "at": "R-TR6-2.2",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+12V",
      "active": "none",
      "pins": [
        {
          "at": "R-TR2-2.1",
          "confidence": "read"
        },
        {
          "at": "R-TR3-2.1",
          "confidence": "read"
        },
        {
          "at": "R-TR4-2.1",
          "confidence": "read"
        },
        {
          "at": "R-TR5-2.1",
          "confidence": "read"
        },
        {
          "at": "R-TR6-2.1",
          "confidence": "read"
        },
        {
          "at": "18-19D.14",
          "confidence": "read"
        },
        {
          "at": "18-19D.11",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1104",
    "title": "CALCOMP PLOTTER/500",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1104-calcomp-plotter-500-files/sources/4A04-p119.png",
      "title": "4A04 CALCOMP PLOTTER/500 (book page 119)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 119,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "CALCOMP PLOTTER/500",
      "source": 1,
      "sheetNumber": "4A04"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2355,
      "y": 500,
      "width": 92,
      "height": 385,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.753
    },
    {
      "source": 1,
      "x": 337,
      "y": 603,
      "width": 93,
      "height": 532,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.415
    },
    {
      "source": 1,
      "x": 331,
      "y": 1278,
      "width": 93,
      "height": 531,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.374
    },
    {
      "source": 1,
      "x": 343,
      "y": 193,
      "width": 93,
      "height": 298,
      "kind": "chip",
      "ref": "10D",
      "by": "tool",
      "score": 0.538
    },
    {
      "source": 1,
      "x": 1197,
      "y": 111,
      "width": 95,
      "height": 356,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0.693
    },
    {
      "source": 1,
      "x": 2285,
      "y": 1702,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.388
    },
    {
      "source": 1,
      "x": 2321,
      "y": 1145,
      "width": 91,
      "height": 179,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 1809,
      "y": 1759,
      "width": 64,
      "height": 356,
      "kind": "chip",
      "ref": "12D",
      "by": "tool",
      "score": 0.499
    },
    {
      "source": 1,
      "x": 954,
      "y": 813,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "ref": "9C",
      "by": "tool",
      "score": 0.309
    },
    {
      "source": 1,
      "x": 950,
      "y": 1194,
      "width": 94,
      "height": 180,
      "kind": "chip",
      "ref": "9C",
      "by": "tool",
      "score": 0.342
    },
    {
      "source": 1,
      "x": 2900,
      "y": 1705,
      "width": 90,
      "height": 179,
      "kind": "chip",
      "ref": "14D",
      "by": "tool",
      "score": 0.381
    },
    {
      "source": 1,
      "x": 1880,
      "y": 495,
      "width": 93,
      "height": 180,
      "kind": "chip",
      "ref": "14D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 327,
      "y": 1924,
      "width": 63,
      "height": 358,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.343
    },
    {
      "source": 1,
      "x": 1819,
      "y": 759,
      "width": 64,
      "height": 358,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.423
    },
    {
      "source": 1,
      "x": 1814,
      "y": 1258,
      "width": 64,
      "height": 356,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0.864
    },
    {
      "source": 1,
      "x": 2611,
      "y": 1453,
      "width": 61,
      "height": 121,
      "kind": "gate",
      "ref": "13C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.392
    },
    {
      "source": 1,
      "x": 1701,
      "y": 582,
      "width": 63,
      "height": 120,
      "kind": "gate",
      "ref": "13C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.638
    },
    {
      "source": 1,
      "x": 2300,
      "y": 248,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "6C",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.468
    },
    {
      "source": 1,
      "x": 865,
      "y": 724,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "6C",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.46
    },
    {
      "source": 1,
      "x": 946,
      "y": 1577,
      "width": 63,
      "height": 60,
      "kind": "gate",
      "ref": "6C",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.391
    },
    {
      "source": 1,
      "x": 888,
      "y": 1428,
      "width": 64,
      "height": 63,
      "kind": "gate",
      "ref": "6C",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.469
    },
    {
      "source": 1,
      "x": 1435,
      "y": 479,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "1C",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.336
    },
    {
      "source": 1,
      "x": 2094,
      "y": 234,
      "width": 61,
      "height": 61,
      "kind": "gate",
      "ref": "1C",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.411
    },
    {
      "source": 1,
      "x": 2200,
      "y": 1231,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "ref": "1C",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.328
    },
    {
      "source": 1,
      "x": 1378,
      "y": 112,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "ref": "1B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.516
    },
    {
      "source": 1,
      "x": 779,
      "y": 519,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "ref": "1B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.444
    },
    {
      "source": 1,
      "x": 959,
      "y": 402,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "1B",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.611
    },
    {
      "source": 1,
      "x": 2856,
      "y": 117,
      "width": 32,
      "height": 91,
      "kind": "gate",
      "ref": "17C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.587
    },
    {
      "source": 1,
      "x": 2852,
      "y": 383,
      "width": 33,
      "height": 90,
      "kind": "gate",
      "ref": "17C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.686
    },
    {
      "source": 1,
      "x": 2851,
      "y": 647,
      "width": 32,
      "height": 92,
      "kind": "gate",
      "ref": "17C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.654
    },
    {
      "source": 1,
      "x": 2844,
      "y": 1469,
      "width": 33,
      "height": 108,
      "kind": "gate",
      "ref": "15B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.491
    },
    {
      "source": 1,
      "x": 2847,
      "y": 1176,
      "width": 32,
      "height": 120,
      "kind": "gate",
      "ref": "15B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.554
    },
    {
      "source": 1,
      "x": 1135,
      "y": 596,
      "width": 45,
      "height": 60,
      "kind": "gate",
      "ref": "1A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.64
    },
    {
      "source": 1,
      "x": 2726,
      "y": 1632,
      "width": 31,
      "height": 89,
      "kind": "gate",
      "ref": "15C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.535
    },
    {
      "source": 1,
      "x": 2849,
      "y": 912,
      "width": 32,
      "height": 91,
      "kind": "gate",
      "ref": "15C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.708
    },
    {
      "source": 1,
      "x": 1340,
      "y": 1229,
      "width": 181,
      "height": 93,
      "kind": "chip",
      "ref": "18-19D",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 119,
        "sheetNumber": "4A04",
        "revision": "1104",
        "title": "CALCOMP PLOTTER/500",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the NORD-10 drawings book research; no drawing of ours yet. Catalogue: not in catalogue."
  },
  "io": {
    "facts": [
      {
        "text": "Cards with stated device number / ident: Ident switch marked \"11\" (octal). BINT10 on pin 27",
        "source": "book p119, p130 (1112.D)",
        "confidence": "proven",
        "status": "ident 11 proven; level 10 inferred; agrees with Appendix B Calcomp 1 (440-443, level 10, ident 11)"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 2355,
      "y": 500,
      "width": 92,
      "height": 385,
      "kind": "chip",
      "code": "12B",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.753,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "register; the type is written in the box",
      "found": {
        "x": 2344,
        "y": 454,
        "width": 116,
        "height": 472
      }
    },
    {
      "source": 1,
      "x": 337,
      "y": 603,
      "width": 93,
      "height": 532,
      "kind": "chip",
      "code": "7A",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0.415,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "comparator; the type is written in the box",
      "found": {
        "x": 339,
        "y": 549,
        "width": 85,
        "height": 450
      }
    },
    {
      "source": 1,
      "x": 331,
      "y": 1278,
      "width": 93,
      "height": 531,
      "kind": "chip",
      "code": "10A",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "comparator; the type is written in the box",
      "found": {
        "x": 334,
        "y": 1245,
        "width": 88,
        "height": 427
      }
    },
    {
      "source": 1,
      "x": 343,
      "y": 193,
      "width": 93,
      "height": 298,
      "kind": "chip",
      "code": "10D",
      "type": "74155",
      "readBy": "a person, 2026-12-24",
      "score": 0.538,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "dual decoder; the type is written in the box",
      "found": {
        "x": 342,
        "y": 165,
        "width": 97,
        "height": 354
      }
    },
    {
      "source": 1,
      "x": 1197,
      "y": 111,
      "width": 95,
      "height": 356,
      "kind": "chip",
      "code": "1D",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.693,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "selector; the type is written in the box",
      "found": {
        "x": 1203,
        "y": 124,
        "width": 79,
        "height": 357
      }
    },
    {
      "source": 1,
      "x": 2285,
      "y": 1702,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "code": "10B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual one-shot; 123 is written in the box, the parts list says 2 pk 74123",
      "found": {
        "x": 2291,
        "y": 1637,
        "width": 85,
        "height": 282
      }
    },
    {
      "source": 1,
      "x": 2321,
      "y": 1145,
      "width": 91,
      "height": 179,
      "kind": "chip",
      "code": "10B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual one-shot; 123 is written in the box, the parts list says 2 pk 74123",
      "found": {
        "x": 2324,
        "y": 1083,
        "width": 84,
        "height": 277
      }
    },
    {
      "source": 1,
      "x": 1809,
      "y": 1759,
      "width": 64,
      "height": 356,
      "kind": "chip",
      "code": "12D",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting bus driver; the type is written in the box",
      "found": {
        "x": 1802,
        "y": 1800,
        "width": 72,
        "height": 300
      }
    },
    {
      "source": 1,
      "x": 954,
      "y": 813,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "code": "9C",
      "type": "7474",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual flip-flop; the type is written in the box",
      "found": {
        "x": 952,
        "y": 776,
        "width": 92,
        "height": 229
      }
    },
    {
      "source": 1,
      "x": 2900,
      "y": 1705,
      "width": 90,
      "height": 179,
      "kind": "chip",
      "code": "14D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.381,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual one-shot; 123 is written in the box, the parts list says 2 pk 74123",
      "found": {
        "x": 2904,
        "y": 1653,
        "width": 85,
        "height": 242
      }
    },
    {
      "source": 1,
      "x": 950,
      "y": 1194,
      "width": 94,
      "height": 180,
      "kind": "chip",
      "code": "9C",
      "type": "7474",
      "score": 0.342,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual flip-flop; the type is written in the box",
      "found": {
        "x": 952,
        "y": 1197,
        "width": 84,
        "height": 202
      }
    },
    {
      "source": 1,
      "x": 327,
      "y": 1924,
      "width": 63,
      "height": 358,
      "kind": "chip",
      "code": "4A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver; the type is written in the box",
      "found": {
        "x": 330,
        "y": 1877,
        "width": 64,
        "height": 227
      }
    },
    {
      "source": 1,
      "x": 1819,
      "y": 759,
      "width": 64,
      "height": 358,
      "kind": "chip",
      "code": "4B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver; the type is written in the box",
      "found": {
        "x": 1822,
        "y": 746,
        "width": 65,
        "height": 177
      }
    },
    {
      "source": 1,
      "x": 1814,
      "y": 1258,
      "width": 64,
      "height": 356,
      "kind": "chip",
      "code": "7B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.864,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting bus driver; the type is written in the box",
      "found": {
        "x": 1815,
        "y": 1369,
        "width": 61,
        "height": 155
      }
    },
    {
      "source": 1,
      "x": 336,
      "y": 633,
      "width": 92,
      "height": 196,
      "kind": "gate",
      "gate": "other",
      "code": "7A",
      "type": "8160",
      "readBy": "carried from chip box 2 at 7A, settled by a person",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of comparator 7A found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 947,
      "y": 1179,
      "width": 94,
      "height": 191,
      "kind": "gate",
      "gate": "other",
      "code": "9C",
      "type": "7474",
      "readBy": "carried from chip box 9 at 9C, settled by a person",
      "score": 0.486,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a half of flip-flop 9C found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 954,
      "y": 808,
      "width": 87,
      "height": 195,
      "kind": "gate",
      "gate": "other",
      "code": "9C",
      "type": "7474",
      "readBy": "carried from chip box 9 at 9C, settled by a person",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a half of flip-flop 9C found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 2611,
      "y": 1453,
      "width": 61,
      "height": 121,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "13C",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.392,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual AND-OR-INVERT gate; no type at the symbol, typed from the parts list (1 pk 7450)",
      "found": {
        "x": 2613,
        "y": 1434,
        "width": 57,
        "height": 143
      }
    },
    {
      "source": 1,
      "x": 2300,
      "y": 248,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "6C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol, typed from the parts list (2 pk 7408 for 1B and 6C)",
      "found": {
        "x": 2287,
        "y": 243,
        "width": 70,
        "height": 85
      }
    },
    {
      "source": 1,
      "x": 1701,
      "y": 582,
      "width": 63,
      "height": 120,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "13C",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.638,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual AND-OR-INVERT gate; no type at the symbol, typed from the parts list (1 pk 7450)",
      "found": {
        "x": 1701,
        "y": 602,
        "width": 49,
        "height": 96
      }
    },
    {
      "source": 1,
      "x": 1435,
      "y": 479,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "1C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol, typed from the parts list (1 pk 7432)",
      "found": {
        "x": 1438,
        "y": 481,
        "width": 63,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1816,
      "y": 1320,
      "width": 64,
      "height": 60,
      "kind": "gate",
      "gate": "buffer",
      "code": "7B",
      "type": "8098",
      "readBy": "carried from chip box 14 at 7B, settled by a person",
      "score": 0.454,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of bus driver 7B found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 865,
      "y": 724,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "6C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol, typed from the parts list (2 pk 7408 for 1B and 6C)",
      "found": {
        "x": 869,
        "y": 725,
        "width": 59,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 946,
      "y": 1577,
      "width": 63,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "code": "6C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.391,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol, typed from the parts list (2 pk 7408 for 1B and 6C)",
      "found": {
        "x": 947,
        "y": 1576,
        "width": 63,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1378,
      "y": 112,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "1B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.516,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol, typed from the parts list (2 pk 7408 for 1B and 6C)",
      "found": {
        "x": 1380,
        "y": 115,
        "width": 60,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 888,
      "y": 1428,
      "width": 64,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "6C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol, typed from the parts list (2 pk 7408 for 1B and 6C)",
      "found": {
        "x": 889,
        "y": 1433,
        "width": 59,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1618,
      "y": 99,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the three two-input NAND packs 4C, 19C and 17B and does not say which is which, type left empty",
      "found": {
        "x": 1615,
        "y": 104,
        "width": 46,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 779,
      "y": 519,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "1B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.444,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol, typed from the parts list (2 pk 7408 for 1B and 6C)",
      "found": {
        "x": 783,
        "y": 521,
        "width": 54,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1814,
      "y": 1995,
      "width": 56,
      "height": 54,
      "kind": "gate",
      "gate": "buffer",
      "code": "2D",
      "score": 0.428,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of bus driver 12D found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 1124,
      "y": 1563,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0.569,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the three two-input NAND packs 4C, 19C and 17B and does not say which is which, type left empty",
      "found": {
        "x": 1123,
        "y": 1565,
        "width": 45,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2094,
      "y": 234,
      "width": 61,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "1C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.411,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol, typed from the parts list (1 pk 7432)",
      "found": {
        "x": 2092,
        "y": 237,
        "width": 52,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 959,
      "y": 402,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "1B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.611,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol, typed from the parts list (2 pk 7408 for 1B and 6C)",
      "found": {
        "x": 964,
        "y": 406,
        "width": 52,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2200,
      "y": 1231,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "1C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol, typed from the parts list (1 pk 7432)",
      "found": {
        "x": 2198,
        "y": 1237,
        "width": 56,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1819,
      "y": 1497,
      "width": 55,
      "height": 50,
      "kind": "gate",
      "gate": "buffer",
      "code": "7B",
      "type": "8098",
      "readBy": "carried from chip box 14 at 7B, settled by a person",
      "score": 0.408,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of bus driver 7B found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 2856,
      "y": 117,
      "width": 32,
      "height": 91,
      "kind": "gate",
      "gate": "nand",
      "code": "17C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.587,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol, typed from the parts list (2 pk 7410 for 17C and 15C)",
      "found": {
        "x": 2853,
        "y": 143,
        "width": 41,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2844,
      "y": 1469,
      "width": 33,
      "height": 108,
      "kind": "gate",
      "gate": "nand",
      "code": "15B",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.491,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; no type at the symbol, typed from the parts list (1 pk 7420)",
      "found": {
        "x": 2847,
        "y": 1491,
        "width": 31,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 1135,
      "y": 596,
      "width": 45,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.64,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate drawn with a pointed output side; no type at the symbol, typed from the parts list (1 pk 7438)",
      "found": {
        "x": 1132,
        "y": 594,
        "width": 38,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2934,
      "y": 1501,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "readBy": "a person, 2026-12-24",
      "score": 0.756,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the three two-input NAND packs 4C, 19C and 17B and does not say which is which, type left empty",
      "found": {
        "x": 2933,
        "y": 1499,
        "width": 34,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2941,
      "y": 399,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "readBy": "a person, 2026-12-24",
      "score": 0.643,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the three two-input NAND packs 4C, 19C and 17B and does not say which is which, type left empty",
      "found": {
        "x": 2940,
        "y": 400,
        "width": 37,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2935,
      "y": 1207,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "readBy": "a person, 2026-12-24",
      "score": 0.762,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the three two-input NAND packs 4C, 19C and 17B and does not say which is which, type left empty",
      "found": {
        "x": 2937,
        "y": 1208,
        "width": 32,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1820,
      "y": 1573,
      "width": 52,
      "height": 36,
      "kind": "gate",
      "gate": "buffer",
      "code": "7B",
      "type": "8098",
      "readBy": "carried from chip box 14 at 7B, settled by a person",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over the type text 8098 in bus driver 7B"
    },
    {
      "source": 1,
      "x": 2937,
      "y": 928,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "readBy": "a person, 2026-12-24",
      "score": 0.805,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the three two-input NAND packs 4C, 19C and 17B and does not say which is which, type left empty",
      "found": {
        "x": 2939,
        "y": 930,
        "width": 30,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2852,
      "y": 383,
      "width": 33,
      "height": 90,
      "kind": "gate",
      "gate": "nand",
      "code": "17C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.686,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol, typed from the parts list (2 pk 7410 for 17C and 15C)",
      "found": {
        "x": 2854,
        "y": 404,
        "width": 32,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 2847,
      "y": 1176,
      "width": 32,
      "height": 120,
      "kind": "gate",
      "gate": "nand",
      "code": "15B",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; no type at the symbol, typed from the parts list (1 pk 7420)",
      "found": {
        "x": 2851,
        "y": 1209,
        "width": 30,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2944,
      "y": 135,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "readBy": "a person, 2026-12-24",
      "score": 0.758,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the three two-input NAND packs 4C, 19C and 17B and does not say which is which, type left empty",
      "found": {
        "x": 2947,
        "y": 141,
        "width": 30,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1377,
      "y": 302,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0.576,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the three two-input NAND packs 4C, 19C and 17B and does not say which is which, type left empty",
      "found": {
        "x": 1378,
        "y": 310,
        "width": 30,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 2851,
      "y": 647,
      "width": 32,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "code": "17C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol, typed from the parts list (2 pk 7410 for 17C and 15C)",
      "found": {
        "x": 2854,
        "y": 673,
        "width": 30,
        "height": 42
      }
    },
    {
      "source": 1,
      "x": 2939,
      "y": 663,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "readBy": "a person, 2026-12-24",
      "score": 0.842,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the three two-input NAND packs 4C, 19C and 17B and does not say which is which, type left empty",
      "found": {
        "x": 2944,
        "y": 672,
        "width": 28,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 2726,
      "y": 1632,
      "width": 31,
      "height": 89,
      "kind": "gate",
      "gate": "nand",
      "code": "15C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.535,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol, typed from the parts list (2 pk 7410 for 17C and 15C)",
      "found": {
        "x": 2728,
        "y": 1653,
        "width": 30,
        "height": 42
      }
    },
    {
      "source": 1,
      "x": 2849,
      "y": 912,
      "width": 32,
      "height": 91,
      "kind": "gate",
      "gate": "nand",
      "code": "15C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.708,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol, typed from the parts list (2 pk 7410 for 17C and 15C)",
      "found": {
        "x": 2853,
        "y": 937,
        "width": 26,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 1880,
      "y": 495,
      "width": 93,
      "height": 180,
      "kind": "chip",
      "code": "14D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual one-shot; 123 is written in the box, the parts list says 2 pk 74123"
    },
    {
      "source": 1,
      "x": 1340,
      "y": 1229,
      "width": 181,
      "height": 93,
      "kind": "chip",
      "code": "18-19D",
      "type": "VP12",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "voltage converter package VP 12, drawn at 18/19D"
    }
  ],
  "connectors": [
    {
      "ref": "P",
      "catalog": "nord10-io-card-backplane",
      "use": "the circled numbers: bus pins 6-55 (the names printed at them are the bus names of the catalogue file) and the card's own plotter cable pins 84-95"
    }
  ]
}
