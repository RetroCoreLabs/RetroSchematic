{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 17,
    "modified": "2027-01-02T01:16:46Z"
  },
  "sheet": {
    "id": "2A20",
    "title": "TELETYPE BUFFER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 26
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: 7A_12 is printed BA1 with level digit 0 at the flag after 7A pin 12 and at 10B pin 15, 8B pin 2 and 10E pin 1. It is the output of the buffer 7A (pin 13 to 12, 820 ohm to +5V), not the bus wire BA1~ at circle 33, so it is named after its driver and the two do not merge by name.\nsheet 1: 9A (DM8160): pin 7 to GND (wire to the top of the box); pin 10 and pin 12 joined by a wire left of the box and to GND; the wire from 10C pin 11 to 9A pin 11 crosses that wire with no dot: not joined. Pairs as drawn: 15 TTN3 / 14 BA9, 2 TTN2 / 1 BA5, 3 TTN1 / 4 BA4, 5 TTN0 / 6 BA3, 10 GND / 11 from 10C, 12 GND / 13 IOXE.\nsheet 1: 10C pins 9 and 10 are both on DEQL (one wire up from the DEQL line with a dot at pin 10 and on to pin 9). 10B pins 2 and 9 are short stubs with the number and no wire.\nsheet 1: 11A: eight levers. Levers 1-4 (drawn at the top left): left ends on a ground rail, right ends on TTN3, TTN2, TTN1, TTN0 (level digit 0). Levers 8, 7, 6, 5 (drawn at 16B): left ends on a ground rail, right ends on 16B pins 3, 4, 5, 6. 1E: six levers, left ends on a ground rail, right ends on IDENT0 to IDENT5 (level digit 1). All levers are drawn alike, lifted off the left contact.\nsheet 1: 11A and 1E: the drawing prints lever numbers only, no pin numbers of the switch block. The pins are placed by the catalogue rule (lever k = pin k and pin 2n+1-k), pin k on the left (ground) end; which end of a lever is which pin is NOT read. All switch pins are on the inferred line for that reason.\nsheet 1: 4.7k pull-ups: a full 4.7k resistor to +5V is drawn only on the line of lever 1 of 11A (TTN3), on the line of lever 1 of 1E (IDENT0) and on the line of lever 8 of 11A (16B pin 3). Each other switch line has a dot with a short stub upward (TTN2, TTN1, TTN0, IDENT1 to IDENT5) or a small U on a stub (16B pins 4, 5, 6) and no resistor drawn. OPEN: whether each stub stands for a 4.7k pull-up of its own. No part is written for them.\nsheet 1: R-16B-1: the supply end is a bare bar with the text 4,7K beside it and no supply name (the H printed to its right belongs to the wire of 16B pin 1). The same bar carries +5V at the other 4.7k resistors of the page, so it is placed on +5V as inferred.\nsheet 1: BFQ1 (text 19.2 kc/s, circle 4) and BFQ2 (text 307.2 kc/s, circle 5): no level digit printed. Each goes through a 7A buffer whose output has two 4.7k resistors side by side to one supply bar. The bar of the lower pair (7A pin 2) is printed +5V. The text at the bar of the upper pair (7A pin 4) is damaged on the scan (only a mark and V can be read): the supply ends of R-7A-2 and R-7A-3 are OPEN.\nsheet 1: Strap points at FQ: the wire from 7A pin 4 to the FQ flag carries two small rings side by side. The wire from 7A pin 2 runs right and up and ends just below them in two filled points joined by a short line. No link is drawn between the two wires. As drawn FQ is 7A pin 4 (19.2 kc/s) and the wire of 7A pin 2 (307.2 kc/s) ends open; it is written as the signal 7A_2. A third text 4,7K stands right of the lower pair beside that wire.\nsheet 1: 16B: the box prints 74161/74163 and the parts list 74161(3): the drawing leaves both types open; 74161 (the first one named) is written. Pins as drawn: 1 H, 9 RESET (level 0), 2 FQ, 3-6 the switch levers 8-5, 15 to CLK and 12D pin 9, 7 and 10 joined to H.\nsheet 1: 8C and 10D are each drawn as two boxes (the two halves of a 7474), type printed in each. 8C: 1 CLDI, 3 ICW (level 0), 2 BD0, 4 H, 5 IRFTIE; 13 CLEI, 11 ICW (level 0), 12 BD1, 10 H, 9 IERRIE. 10D: 13 CLDO, 11 OCW (level 0), 12 BD0, 10 H, 9 ORFTIE; 1 CLEO, 3 OCW (level 0), 2 BD1, 4 H, 5 OERRIE.\nsheet 1: 8D: two AND-OR symbols, each a box cut in two on the left with the crossed box on the right. Upper: pins 2, 3 and 4, 5 to output 6. Lower: pins 10, 9 and 13, 1 to output 8. The pairs fit the 7450 catalogue file (2,3 / 4,5 > 6 and 1,13 / 9,10 > 8).\nsheet 1: 8B: the wire from 8D pin 6 comes down left of the box and ends at pin 6; the wire of pin 4 starts at the same x below it and runs down to 8D pin 8; the two are separate pieces. The wires H to pin 3, DEQL to pins 10 and 12 and GND to pins 11 and 13 cross that second wire; the crossings show the small ink blob every crossing on this scan has and no joint dot: not joined. Pins 1 and 15 are joined under the box and go to a ground symbol.\nsheet 1: 7A: six buffers drawn, the text 7407 under the one at LEV12. The buffer with input pin 9 (from 8D pin 8) has an output stub with no number and no wire; the pin 8 on the nc line comes from the 7407 catalogue file (9 in, 8 out), not from a printed number.\nsheet 1: The select wires of the four 74153 run down the page as two lines left of the boxes: 10C pin 6 to pin 14 of 3D, 1D, 1C, 3C and 10C pin 3 to pin 2 of each (dots at each branch). Every input wire and GND wire of the four boxes crosses the two lines with no joint dot: not joined.\nsheet 1: 1C: OERR is printed at pin 5 and again at pin 11 (read in close-up; both begin with O).\nsheet 1: 3C pins 6, 5, 10, 11 carry the text GND. Pins 1 and 15 of each 74153 are joined under the box and carry the text GND.\nsheet 1: MOTOR_STOPPED is printed MOTOR STOPPED in two lines with level digit 1.\nsheet 1: At each of the nine bus inverters (BD0-BD7, BD15) the bus wire has a dot before the inverter and a branch down to a flag with no text: the flag of the bus name itself (BD0 with level digit 0 and so on), the end the 8098 outputs join by name.\nsheet 1: 3A: pin 1 (top) and pin 15 (bottom) are both on INEN (level 0); the wire runs round the left of the box. 3B is drawn as two boxes: the upper with pin 1 on INEN and pins 4>5, 10>9, 2>3; the lower with pin 15 on TCONNECT (level 0) and pins 12>11, 14>13. A short stub is drawn on each side between the third pair and the lower box, with no number.\nsheet 1: CONNECT (circle 23) and INPUT (circle 15): the text ends at the page border on the scan; no level digit can be read.\nsheet 1: INGRANT (circle 9) and OUTGRANT (circle 8) are the two ends of one wire with nothing else on it; the signal takes the name INGRANT. INIDENT, OUTIDENT, INGRANT, OUTGRANT: no level digit printed.\nsheet 1: H is the output pin 11 of 14B (74175, its D input pin 12 on a ground symbol): a flag with the text H at that pin. Every H on the page is joined to it by name.\nsheet 1: 8E: CLINT runs up a wire left of the four gates to pins 12, 10, 5 and 2 (dots at 12, 10 and 5, a corner at 2). The wires IERR to pin 1, IRFT to pin 4 and OERR to pin 9 cross it with no joint dot: not joined.\nsheet 1: 10E: pins 3, 6, 11 and 14 are joined by a wire left of the box, which carries the text H; the wires from 8E pin 6 to pin 5 and from 8E pin 8 to pin 10 cross it with no joint dot. Pin 1 is printed BA1 with level digit 0 (the signal 7A_12), pin 15 CL with level digit 1.\nsheet 1: 16C, 14D, 16D (7497): on each a wire runs down the left of the box from the second pin line to pin 11 and joins the pins it touches to the GND text at pin 3 (16C: also pin 10, where the GND text stands). 16C and 16D: pin 4 has its own wire to H and the bracket starts at pin 1 (pins 1, 14, 15, 2, 3, 11 on GND). 14D: the bracket starts at pin 4 and the H wire goes to pin 1 (pins 4, 14, 15, 2, 3, 11 on GND). On all three the wire H to pin 12 crosses the bracket; the crossing has no joint dot (16C) or only the small ink blob of a crossing (14D, 16D): not joined.\nsheet 1: 14C is drawn as two boxes. Left: 1 H, 3 STOP (level 0), 2 GND, 4 from 12B pin 3, 6 MOTOR (level 0), 5 MOTOR (level 1) and on to pin 12 of the right box. Right: 13 STOP (level 0), 11 SMEN, 12 MOTOR, 10 AUTOSTOP (level 1), 8 CLEN (level 0), 9 a stub.\nsheet 1: 5-6CD: the box prints (AY-5-1012) and TMS6011, position 5-6-C-D. There is no catalogue file for it, so its pins are not checked. Pins 1, 2 and 3 are not on the drawing.\nsheet 1: Q-5-6CD-1 (2N3904): CL goes to the base and through 330 ohm to the emitter; the emitter node is CLA (to pin 21 of 5-6CD and 5E pin 9) and has 4,7 nF to +5V; the collector is on +5V. Pins are written 1 = emitter, 2 = base, 3 = collector; the drawing prints no pin numbers.\nsheet 1: 12B: the gate with pins 9 and 10 (both on TDA) has an output stub with no number and no wire; the pin 8 on the nc line comes from the 7408 catalogue file.\nsheet 1: -12V: the flag at pins 10 and 15 of the converter and the plug pins 62 and 63 are joined by the name only; no wire is drawn between them.\nsheet 1: The circles written 70/71 (text +24V) and 68/69 (text GND (24V), once GND (+24V)) at the line circuits stand for the plug pin pairs 70-71 and 68-69, which the plug list at the right joins pair by pair.\nsheet 1: Diodes 1N4151 (three, the text printed at two): each is a triangle pointing up with the bar on top. D-17A-1: anode on the node of 17A pin 5, cathode on the wire of circle 90. D-18C-1: anode on the node of 18C pin 5, cathode on the wire of circle 92. D-19A-1: anode on the wire of circle 68/69 (and 19A pin 2), cathode on the node of 19A pin 1. Pin 1 = anode, pin 2 = cathode. The diode at 18C has no type text; 1N4151 is taken from the two others, so D-18C-1 is on the inferred line.\nsheet 1: TTY is printed between the circles 94 and 95 with a dashed line from each: the teletype loop between the two pins, outside the card.\nsheet 1: 18C (TIXL113): pins 1, 2 (diode), 5, 4 and 6 printed; pin 6 goes through 270 k to the 68/69 wire. 17A (TIXL113): pins 1, 2, 5, 4 printed; no pin 6 drawn. 19A (MCT2): pin 6 through 130 k to the ground symbol of pin 4. 18B (MCT2): pins 1, 2, 5, 4.\nsheet 1: Plug list: eight pairs of circles, each pair joined by a wire, with braces: 56-57 GND and 58-59 -5V; 60-61 GND and 62-63 -12V; 64-65 GND and 66-67 +12V; 68-69 GND and 70-71 +24V. The pair 68-69 is the GND (24V) of the line circuits, not the logic ground, so the text GND in this list does not settle which ground a pair is: 56-57, 60-61 and 64-65 are left as wires of their own (P_56, P_60, P_64), joined to nothing else. OPEN: what they are joined to off the page.\nsheet 1: No supply pins of the TTL chips and no +5V or GND plug pins are drawn on this page; none are written.\nsheet 1: Parts list on the page: 2 pk 7400, 1 7402, 3 7404, 1 7407, 1 7408, 3 7432, 1 7442, 1 7450, 3 pk 7474, 3 7497, 1 74132, 5 74153, 1 74157, 1 74S157, 1 74175, 2 pk 8098, 1 DM8160, 1 TMS6011, 2 MCT2, 2 TIXL113, 1 VP12, 1 74161(3); Totalt 38 pk. The drawing shows plain two-input gate boxes at THREE positions, 10C, 12E and 8E, four gates each, against 2 pk 7400 in the list; every other count fits.\nsheet 1: Gate types: only 7A has its type at a symbol (7407). The others are from the parts list and the symbol shape: inverter triangle = 7404 (5A, 5B, 12D); plain box = 7400 (10C, 12E, 8E); box with a cross = 7402 (12C); box followed by a triangle = 7408 (12B); crossed half and triangle half = 7432 (5E, 3E, 1A); plain box with a bar drawn along its top edge and on past the output side = 74132 (18D); AND-OR symbol = 7450 (8D). Each of these types is the only one in the list with that shape.\nPins drawn as unconnected stubs: 10B.2 10B.9 12B.8 14C.9 7A.8\nOPEN, pins not settled from the drawing (left out of every net): R-7A-2.1 R-7A-3.1"
  },
  "parts": [
    {
      "ref": "3C",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10E",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7442",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "7497",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "7497",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18-19E",
      "type": "VP12",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14D",
      "type": "7497",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "7407",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5E",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3E",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "74132",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12E",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8E",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "MCT2",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19A",
      "type": "MCT2",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "7450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "SW-DIP-8",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "TIXL113",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "TIXL113",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "1E",
      "type": "SW-DIP-6",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "5-6CD",
      "type": "TMS6011",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-18B-1",
      "type": "C",
      "confidence": "read",
      "value": "10NF",
      "page": "1"
    },
    {
      "ref": "C-1A-1",
      "type": "C",
      "confidence": "read",
      "value": "1200PF",
      "page": "1"
    },
    {
      "ref": "C-5-6CD-1",
      "type": "C",
      "confidence": "read",
      "value": "4.7NF",
      "page": "1"
    },
    {
      "ref": "D-17A-1",
      "type": "1N4151",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-18C-1",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-19A-1",
      "type": "1N4151",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "Q-5-6CD-1",
      "type": "2N3904",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-11A-1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-16B-1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-17A-1",
      "type": "R",
      "confidence": "read",
      "value": "120OHM",
      "page": "1"
    },
    {
      "ref": "R-17A-2",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-17A-3",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-18B-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-18C-1",
      "type": "R",
      "confidence": "read",
      "value": "120OHM",
      "page": "1"
    },
    {
      "ref": "R-18C-2",
      "type": "R",
      "confidence": "read",
      "value": "560OHM",
      "page": "1"
    },
    {
      "ref": "R-18C-3",
      "type": "R",
      "confidence": "read",
      "value": "560OHM",
      "page": "1"
    },
    {
      "ref": "R-18C-4",
      "type": "R",
      "confidence": "read",
      "value": "270KOHM",
      "page": "1"
    },
    {
      "ref": "R-19A-1",
      "type": "R",
      "confidence": "read",
      "value": "560OHM",
      "page": "1"
    },
    {
      "ref": "R-19A-2",
      "type": "R",
      "confidence": "read",
      "value": "560OHM",
      "page": "1"
    },
    {
      "ref": "R-19A-3",
      "type": "R",
      "confidence": "read",
      "value": "130KOHM",
      "page": "1"
    },
    {
      "ref": "R-19A-4",
      "type": "R",
      "confidence": "read",
      "value": "3.3KOHM",
      "page": "1"
    },
    {
      "ref": "R-1E-1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-5-6CD-1",
      "type": "R",
      "confidence": "read",
      "value": "330OHM",
      "page": "1"
    },
    {
      "ref": "R-7A-1",
      "type": "R",
      "confidence": "read",
      "value": "820OHM",
      "page": "1"
    },
    {
      "ref": "R-7A-2",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-7A-3",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-7A-4",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-7A-5",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-9A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "12B/3",
      "part": "12B",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12B/8",
      "part": "12B",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7A/6",
      "part": "7A",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5E/3",
      "part": "5E",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "5E/11",
      "part": "5E",
      "kind": "or",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "7A/12",
      "part": "7A",
      "kind": "buffer",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "5E/6",
      "part": "5E",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12B/11",
      "part": "12B",
      "kind": "and",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "7A/10",
      "part": "7A",
      "kind": "buffer",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "5E/8",
      "part": "5E",
      "kind": "or",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3E/11",
      "part": "3E",
      "kind": "or",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "1A/3",
      "part": "1A",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1A/11",
      "part": "1A",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "1A/6",
      "part": "1A",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7A/4",
      "part": "7A",
      "kind": "buffer",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "7A/2",
      "part": "7A",
      "kind": "buffer",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "3E/8",
      "part": "3E",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5B/12",
      "part": "5B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "10C/6",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10C/3",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "3E/6",
      "part": "3E",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7A/8",
      "part": "7A",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12C/10",
      "part": "12C",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10C/11",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12C/1",
      "part": "12C",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "18D/11",
      "part": "18D",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18D/6",
      "part": "18D",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18D/8",
      "part": "18D",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18D/3",
      "part": "18D",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "3E/3",
      "part": "3E",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12E/6",
      "part": "12E",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12E/3",
      "part": "12E",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8E/11",
      "part": "8E",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8E/3",
      "part": "8E",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8E/6",
      "part": "8E",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8E/8",
      "part": "8E",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10C/8",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12E/8",
      "part": "12E",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12E/11",
      "part": "12E",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "1A/8",
      "part": "1A",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5A/4",
      "part": "5A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5B/2",
      "part": "5B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "5B/6",
      "part": "5B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5A/6",
      "part": "5A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5B/4",
      "part": "5B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5B/10",
      "part": "5B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "5A/10",
      "part": "5A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "5A/8",
      "part": "5A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5A/2",
      "part": "5A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "12C/4",
      "part": "12C",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5A/12",
      "part": "5A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "12D/10",
      "part": "12D",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "12C/13",
      "part": "12C",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "12D/4",
      "part": "12D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5B/8",
      "part": "5B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12D/12",
      "part": "12D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "12D/8",
      "part": "12D",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12D/6",
      "part": "12D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8D/6",
      "part": "8D",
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
      "id": "8D/8",
      "part": "8D",
      "kind": "and-or-invert",
      "inputs": [
        10,
        9,
        13,
        1
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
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
          "at": "5B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA0",
      "active": "high",
      "pins": [
        {
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "10B.14",
          "confidence": "read"
        },
        {
          "at": "8B.14",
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
          "at": "7A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_12",
      "active": "none",
      "pins": [
        {
          "at": "7A.12",
          "confidence": "read"
        },
        {
          "at": "R-7A-1.2",
          "confidence": "read"
        },
        {
          "at": "10B.15",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "10E.1",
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
          "confidence": "read"
        },
        {
          "at": "R-11A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-9A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-7A-4.1",
          "confidence": "read"
        },
        {
          "at": "R-7A-5.1",
          "confidence": "read"
        },
        {
          "at": "R-16B-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-1E-1.1",
          "confidence": "read"
        },
        {
          "at": "Q-5-6CD-1.3",
          "confidence": "read"
        },
        {
          "at": "C-5-6CD-1.2",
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
          "at": "R-17A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-18C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-18B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-19A-4.1",
          "confidence": "read"
        }
      ]
    },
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
          "at": "10B.13",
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
          "at": "9A.6",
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
          "at": "9A.4",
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
          "at": "9A.1",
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
          "at": "9A.14",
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
          "at": "12C.3",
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
          "at": "12C.2",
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
          "at": "10C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_1",
      "active": "none",
      "pins": [
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_11",
      "active": "none",
      "pins": [
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "9A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOXE",
      "active": "low",
      "printed": "IOXE~",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "9A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "9A.7",
          "confidence": "read"
        },
        {
          "at": "9A.10",
          "confidence": "read"
        },
        {
          "at": "9A.12",
          "confidence": "read"
        },
        {
          "at": "11A.1",
          "confidence": "inferred"
        },
        {
          "at": "11A.2",
          "confidence": "inferred"
        },
        {
          "at": "11A.3",
          "confidence": "inferred"
        },
        {
          "at": "11A.4",
          "confidence": "inferred"
        },
        {
          "at": "11A.5",
          "confidence": "inferred"
        },
        {
          "at": "11A.6",
          "confidence": "inferred"
        },
        {
          "at": "11A.7",
          "confidence": "inferred"
        },
        {
          "at": "11A.8",
          "confidence": "inferred"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "8B.15",
          "confidence": "read"
        },
        {
          "at": "5E.12",
          "confidence": "read"
        },
        {
          "at": "5E.2",
          "confidence": "read"
        },
        {
          "at": "1E.1",
          "confidence": "inferred"
        },
        {
          "at": "1E.2",
          "confidence": "inferred"
        },
        {
          "at": "1E.3",
          "confidence": "inferred"
        },
        {
          "at": "1E.4",
          "confidence": "inferred"
        },
        {
          "at": "1E.5",
          "confidence": "inferred"
        },
        {
          "at": "1E.6",
          "confidence": "inferred"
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
          "at": "1D.1",
          "confidence": "read"
        },
        {
          "at": "1D.15",
          "confidence": "read"
        },
        {
          "at": "1C.1",
          "confidence": "read"
        },
        {
          "at": "1C.15",
          "confidence": "read"
        },
        {
          "at": "3C.1",
          "confidence": "read"
        },
        {
          "at": "3C.15",
          "confidence": "read"
        },
        {
          "at": "3C.6",
          "confidence": "read"
        },
        {
          "at": "3C.5",
          "confidence": "read"
        },
        {
          "at": "3C.10",
          "confidence": "read"
        },
        {
          "at": "3C.11",
          "confidence": "read"
        },
        {
          "at": "1B.10",
          "confidence": "read"
        },
        {
          "at": "1B.15",
          "confidence": "read"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "16C.14",
          "confidence": "read"
        },
        {
          "at": "16C.15",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "14D.4",
          "confidence": "read"
        },
        {
          "at": "14D.14",
          "confidence": "read"
        },
        {
          "at": "14D.15",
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
          "at": "14D.11",
          "confidence": "read"
        },
        {
          "at": "16D.1",
          "confidence": "read"
        },
        {
          "at": "16D.14",
          "confidence": "read"
        },
        {
          "at": "16D.15",
          "confidence": "read"
        },
        {
          "at": "16D.2",
          "confidence": "read"
        },
        {
          "at": "16D.3",
          "confidence": "read"
        },
        {
          "at": "16D.11",
          "confidence": "read"
        },
        {
          "at": "14C.2",
          "confidence": "read"
        },
        {
          "at": "5-6CD.4",
          "confidence": "read"
        },
        {
          "at": "5-6CD.16",
          "confidence": "read"
        },
        {
          "at": "3E.12",
          "confidence": "read"
        },
        {
          "at": "3E.10",
          "confidence": "read"
        },
        {
          "at": "5E.5",
          "confidence": "read"
        },
        {
          "at": "C-1A-1.2",
          "confidence": "read"
        },
        {
          "at": "18-19E.11",
          "confidence": "read"
        },
        {
          "at": "18-19E.14",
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
          "at": "C-18B-1.2",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        },
        {
          "at": "R-19A-3.2",
          "confidence": "read"
        },
        {
          "at": "19A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TTN3",
      "active": "low",
      "printed": "TTN3~",
      "pins": [
        {
          "at": "9A.15",
          "confidence": "read"
        },
        {
          "at": "11A.16",
          "confidence": "inferred"
        },
        {
          "at": "R-11A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TTN2",
      "active": "low",
      "printed": "TTN2~",
      "pins": [
        {
          "at": "9A.2",
          "confidence": "read"
        },
        {
          "at": "11A.15",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "TTN1",
      "active": "low",
      "printed": "TTN1~",
      "pins": [
        {
          "at": "9A.3",
          "confidence": "read"
        },
        {
          "at": "11A.14",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "TTN0",
      "active": "low",
      "printed": "TTN0~",
      "pins": [
        {
          "at": "9A.5",
          "confidence": "read"
        },
        {
          "at": "11A.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "DEQL",
      "active": "high",
      "pins": [
        {
          "at": "9A.9",
          "confidence": "read"
        },
        {
          "at": "R-9A-1.2",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "1B.13",
          "confidence": "read"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_8",
      "active": "none",
      "pins": [
        {
          "at": "10C.8",
          "confidence": "read"
        },
        {
          "at": "10B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OSR",
      "active": "low",
      "printed": "OSR~",
      "pins": [
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OCW",
      "active": "low",
      "printed": "OCW~",
      "pins": [
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "10D.11",
          "confidence": "read"
        },
        {
          "at": "10D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ODW",
      "active": "low",
      "printed": "ODW~",
      "pins": [
        {
          "at": "10B.4",
          "confidence": "read"
        },
        {
          "at": "5-6CD.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ISR",
      "active": "low",
      "printed": "ISR~",
      "pins": [
        {
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "12B.12",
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
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "5-6CD.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ICW",
      "active": "low",
      "printed": "ICW~",
      "pins": [
        {
          "at": "10B.7",
          "confidence": "read"
        },
        {
          "at": "12D.13",
          "confidence": "read"
        },
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ICW",
      "active": "high",
      "pins": [
        {
          "at": "12D.12",
          "confidence": "read"
        },
        {
          "at": "12E.1",
          "confidence": "read"
        },
        {
          "at": "5-6CD.34",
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
          "at": "7A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BFQ2",
      "active": "high",
      "pins": [
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FQ",
      "active": "high",
      "pins": [
        {
          "at": "7A.4",
          "confidence": "read"
        },
        {
          "at": "R-7A-2.2",
          "confidence": "read"
        },
        {
          "at": "R-7A-3.2",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_2",
      "active": "none",
      "pins": [
        {
          "at": "7A.2",
          "confidence": "read"
        },
        {
          "at": "R-7A-4.2",
          "confidence": "read"
        },
        {
          "at": "R-7A-5.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "16B.7",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "10D.10",
          "confidence": "read"
        },
        {
          "at": "10D.4",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "10E.3",
          "confidence": "read"
        },
        {
          "at": "10E.6",
          "confidence": "read"
        },
        {
          "at": "10E.11",
          "confidence": "read"
        },
        {
          "at": "10E.14",
          "confidence": "read"
        },
        {
          "at": "14B.11",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "14D.1",
          "confidence": "read"
        },
        {
          "at": "14D.12",
          "confidence": "read"
        },
        {
          "at": "16D.4",
          "confidence": "read"
        },
        {
          "at": "16D.12",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        },
        {
          "at": "5-6CD.39",
          "confidence": "read"
        },
        {
          "at": "18D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_3",
      "active": "none",
      "pins": [
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "11A.9",
          "confidence": "inferred"
        },
        {
          "at": "R-16B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_4",
      "active": "none",
      "pins": [
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "11A.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "16B_5",
      "active": "none",
      "pins": [
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "11A.11",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "16B_6",
      "active": "none",
      "pins": [
        {
          "at": "16B.6",
          "confidence": "read"
        },
        {
          "at": "11A.12",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "RESET",
      "active": "low",
      "printed": "RESET~",
      "pins": [
        {
          "at": "12D.8",
          "confidence": "read"
        },
        {
          "at": "16B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLK",
      "active": "high",
      "pins": [
        {
          "at": "16B.15",
          "confidence": "read"
        },
        {
          "at": "12D.9",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "12C.9",
          "confidence": "read"
        },
        {
          "at": "5E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLDI",
      "active": "low",
      "printed": "CLDI~",
      "pins": [
        {
          "at": "10E.7",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLEI",
      "active": "low",
      "printed": "CLEI~",
      "pins": [
        {
          "at": "10E.4",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLEO",
      "active": "low",
      "printed": "CLEO~",
      "pins": [
        {
          "at": "10E.9",
          "confidence": "read"
        },
        {
          "at": "10D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLDO",
      "active": "low",
      "printed": "CLDO~",
      "pins": [
        {
          "at": "10E.12",
          "confidence": "read"
        },
        {
          "at": "10D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD0",
      "active": "high",
      "pins": [
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "10D.12",
          "confidence": "read"
        },
        {
          "at": "5-6CD.26",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD1",
      "active": "high",
      "pins": [
        {
          "at": "5A.6",
          "confidence": "read"
        },
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "10D.2",
          "confidence": "read"
        },
        {
          "at": "5-6CD.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IRFTIE",
      "active": "high",
      "pins": [
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "8D.2",
          "confidence": "read"
        },
        {
          "at": "3D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IERRIE",
      "active": "high",
      "pins": [
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "8D.5",
          "confidence": "read"
        },
        {
          "at": "3D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ORFTIE",
      "active": "high",
      "pins": [
        {
          "at": "10D.9",
          "confidence": "read"
        },
        {
          "at": "8D.10",
          "confidence": "read"
        },
        {
          "at": "3D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OERRIE",
      "active": "high",
      "pins": [
        {
          "at": "10D.5",
          "confidence": "read"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "3D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IRFT",
      "active": "high",
      "pins": [
        {
          "at": "5E.3",
          "confidence": "read"
        },
        {
          "at": "8D.3",
          "confidence": "read"
        },
        {
          "at": "1D.4",
          "confidence": "read"
        },
        {
          "at": "8E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ORFT",
      "active": "high",
      "pins": [
        {
          "at": "5E.11",
          "confidence": "read"
        },
        {
          "at": "8D.9",
          "confidence": "read"
        },
        {
          "at": "1D.5",
          "confidence": "read"
        },
        {
          "at": "8E.13",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IERR",
      "active": "high",
      "pins": [
        {
          "at": "3E.6",
          "confidence": "read"
        },
        {
          "at": "8D.4",
          "confidence": "read"
        },
        {
          "at": "8E.1",
          "confidence": "read"
        },
        {
          "at": "1C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OERR",
      "active": "high",
      "pins": [
        {
          "at": "12C.4",
          "confidence": "read"
        },
        {
          "at": "8D.13",
          "confidence": "read"
        },
        {
          "at": "8E.9",
          "confidence": "read"
        },
        {
          "at": "1C.5",
          "confidence": "read"
        },
        {
          "at": "1C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_6",
      "active": "none",
      "pins": [
        {
          "at": "8D.6",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        },
        {
          "at": "8B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEV12",
      "active": "low",
      "printed": "LEV12~",
      "pins": [
        {
          "at": "7A.10",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_8",
      "active": "none",
      "pins": [
        {
          "at": "8D.8",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "read"
        },
        {
          "at": "7A.9",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEV10",
      "active": "low",
      "printed": "LEV10~",
      "pins": [
        {
          "at": "7A.6",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_7",
      "active": "none",
      "pins": [
        {
          "at": "8B.7",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT",
      "active": "high",
      "pins": [
        {
          "at": "5B.8",
          "confidence": "read"
        },
        {
          "at": "1B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DINPUT",
      "active": "high",
      "pins": [
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "1B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TBMT",
      "active": "high",
      "pins": [
        {
          "at": "5-6CD.22",
          "confidence": "read"
        },
        {
          "at": "5E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA",
      "active": "high",
      "pins": [
        {
          "at": "5-6CD.19",
          "confidence": "read"
        },
        {
          "at": "5E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_6",
      "active": "none",
      "pins": [
        {
          "at": "10C.6",
          "confidence": "read"
        },
        {
          "at": "3D.14",
          "confidence": "read"
        },
        {
          "at": "1D.14",
          "confidence": "read"
        },
        {
          "at": "1C.14",
          "confidence": "read"
        },
        {
          "at": "3C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_3",
      "active": "none",
      "pins": [
        {
          "at": "10C.3",
          "confidence": "read"
        },
        {
          "at": "3D.2",
          "confidence": "read"
        },
        {
          "at": "1D.2",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        },
        {
          "at": "3C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT0",
      "active": "high",
      "pins": [
        {
          "at": "1E.12",
          "confidence": "inferred"
        },
        {
          "at": "R-1E-1.2",
          "confidence": "read"
        },
        {
          "at": "3D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT1",
      "active": "high",
      "pins": [
        {
          "at": "1E.11",
          "confidence": "inferred"
        },
        {
          "at": "3D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT2",
      "active": "high",
      "pins": [
        {
          "at": "1E.10",
          "confidence": "inferred"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT3",
      "active": "high",
      "pins": [
        {
          "at": "1E.9",
          "confidence": "inferred"
        },
        {
          "at": "1D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT4",
      "active": "high",
      "pins": [
        {
          "at": "1E.8",
          "confidence": "inferred"
        },
        {
          "at": "1C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT5",
      "active": "high",
      "pins": [
        {
          "at": "1E.7",
          "confidence": "inferred"
        },
        {
          "at": "1C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDATA0",
      "active": "high",
      "pins": [
        {
          "at": "5-6CD.12",
          "confidence": "read"
        },
        {
          "at": "3D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDATA1",
      "active": "high",
      "pins": [
        {
          "at": "5-6CD.11",
          "confidence": "read"
        },
        {
          "at": "3D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDATA2",
      "active": "high",
      "pins": [
        {
          "at": "5-6CD.10",
          "confidence": "read"
        },
        {
          "at": "1D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDATA3",
      "active": "high",
      "pins": [
        {
          "at": "5-6CD.9",
          "confidence": "read"
        },
        {
          "at": "1D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDATA4",
      "active": "high",
      "pins": [
        {
          "at": "5-6CD.8",
          "confidence": "read"
        },
        {
          "at": "1C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDATA5",
      "active": "high",
      "pins": [
        {
          "at": "5-6CD.7",
          "confidence": "read"
        },
        {
          "at": "1C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDATA6",
      "active": "high",
      "pins": [
        {
          "at": "5-6CD.6",
          "confidence": "read"
        },
        {
          "at": "3C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDATA7",
      "active": "high",
      "pins": [
        {
          "at": "5-6CD.5",
          "confidence": "read"
        },
        {
          "at": "3C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OACTIVE",
      "active": "high",
      "pins": [
        {
          "at": "12D.6",
          "confidence": "read"
        },
        {
          "at": "1D.11",
          "confidence": "read"
        },
        {
          "at": "16D.13",
          "confidence": "read"
        },
        {
          "at": "12C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IACTIVE",
      "active": "high",
      "pins": [
        {
          "at": "14B.7",
          "confidence": "read"
        },
        {
          "at": "1D.12",
          "confidence": "read"
        },
        {
          "at": "12E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IFE",
      "active": "high",
      "pins": [
        {
          "at": "3E.8",
          "confidence": "read"
        },
        {
          "at": "3E.2",
          "confidence": "read"
        },
        {
          "at": "1C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IPE",
      "active": "high",
      "pins": [
        {
          "at": "3E.11",
          "confidence": "read"
        },
        {
          "at": "3E.1",
          "confidence": "read"
        },
        {
          "at": "3C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOR",
      "active": "high",
      "pins": [
        {
          "at": "5E.6",
          "confidence": "read"
        },
        {
          "at": "3E.5",
          "confidence": "read"
        },
        {
          "at": "3C.12",
          "confidence": "read"
        }
      ]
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
          "at": "3B.10",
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
          "at": "3A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT2",
      "active": "high",
      "pins": [
        {
          "at": "1D.9",
          "confidence": "read"
        },
        {
          "at": "3B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT3",
      "active": "high",
      "pins": [
        {
          "at": "1D.7",
          "confidence": "read"
        },
        {
          "at": "3A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT4",
      "active": "high",
      "pins": [
        {
          "at": "1C.7",
          "confidence": "read"
        },
        {
          "at": "3A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT5",
      "active": "high",
      "pins": [
        {
          "at": "1C.9",
          "confidence": "read"
        },
        {
          "at": "3A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT6",
      "active": "high",
      "pins": [
        {
          "at": "3C.7",
          "confidence": "read"
        },
        {
          "at": "3B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT7",
      "active": "high",
      "pins": [
        {
          "at": "3C.9",
          "confidence": "read"
        },
        {
          "at": "3A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INEN",
      "active": "low",
      "printed": "INEN~",
      "pins": [
        {
          "at": "1A.11",
          "confidence": "read"
        },
        {
          "at": "3A.1",
          "confidence": "read"
        },
        {
          "at": "3A.15",
          "confidence": "read"
        },
        {
          "at": "3B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MOTOR_STOPPED",
      "active": "high",
      "pins": [
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "3A.14",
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
          "at": "5B.5",
          "confidence": "read"
        },
        {
          "at": "3B.9",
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
          "at": "5A.5",
          "confidence": "read"
        },
        {
          "at": "3A.11",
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
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "3B.3",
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
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "3A.5",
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
          "at": "5A.1",
          "confidence": "read"
        },
        {
          "at": "3A.3",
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
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "3A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD6",
      "active": "low",
      "printed": "BD6~",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "5B.11",
          "confidence": "read"
        },
        {
          "at": "3B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD7",
      "active": "low",
      "printed": "BD7~",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "3A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD15",
      "active": "low",
      "printed": "BD15~",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "5A.13",
          "confidence": "read"
        },
        {
          "at": "3A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD2",
      "active": "high",
      "pins": [
        {
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "5-6CD.28",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD3",
      "active": "high",
      "pins": [
        {
          "at": "5A.4",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        },
        {
          "at": "5-6CD.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD4",
      "active": "high",
      "pins": [
        {
          "at": "5A.2",
          "confidence": "read"
        },
        {
          "at": "12E.2",
          "confidence": "read"
        },
        {
          "at": "5-6CD.30",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD5",
      "active": "high",
      "pins": [
        {
          "at": "5A.8",
          "confidence": "read"
        },
        {
          "at": "5-6CD.31",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD6",
      "active": "high",
      "pins": [
        {
          "at": "5B.10",
          "confidence": "read"
        },
        {
          "at": "5-6CD.32",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD7",
      "active": "high",
      "pins": [
        {
          "at": "5A.10",
          "confidence": "read"
        },
        {
          "at": "5-6CD.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD15",
      "active": "high",
      "pins": [
        {
          "at": "5A.12",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD11",
      "active": "low",
      "printed": "BD11~",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "5-6CD.38",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD12",
      "active": "low",
      "printed": "BD12~",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "5-6CD.37",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD13",
      "active": "low",
      "printed": "BD13~",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "5-6CD.36",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD14",
      "active": "low",
      "printed": "BD14~",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "5-6CD.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TCONNECT",
      "active": "high",
      "pins": [
        {
          "at": "1B.12",
          "confidence": "read"
        },
        {
          "at": "5B.3",
          "confidence": "read"
        },
        {
          "at": "3B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TCONNECT",
      "active": "low",
      "printed": "TCONNECT~",
      "pins": [
        {
          "at": "5B.4",
          "confidence": "read"
        },
        {
          "at": "3B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TINPUT",
      "active": "high",
      "pins": [
        {
          "at": "1B.4",
          "confidence": "read"
        },
        {
          "at": "3B.14",
          "confidence": "read"
        },
        {
          "at": "12E.9",
          "confidence": "read"
        },
        {
          "at": "12E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CONNECT",
      "active": "high",
      "pins": [
        {
          "at": "3B.11",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INPUT",
      "active": "high",
      "pins": [
        {
          "at": "3B.13",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TINT",
      "active": "high",
      "pins": [
        {
          "at": "1B.7",
          "confidence": "read"
        },
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        },
        {
          "at": "1B.14",
          "confidence": "read"
        },
        {
          "at": "1B.5",
          "confidence": "read"
        },
        {
          "at": "1A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLINT",
      "active": "high",
      "pins": [
        {
          "at": "1B.9",
          "confidence": "read"
        },
        {
          "at": "8E.2",
          "confidence": "read"
        },
        {
          "at": "8E.5",
          "confidence": "read"
        },
        {
          "at": "8E.10",
          "confidence": "read"
        },
        {
          "at": "8E.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INIDENT",
      "active": "high",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        },
        {
          "at": "1A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OUTIDENT",
      "active": "high",
      "pins": [
        {
          "at": "1A.8",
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
      "active": "high",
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
      "name": "8E_3",
      "active": "none",
      "pins": [
        {
          "at": "8E.3",
          "confidence": "read"
        },
        {
          "at": "10E.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8E_6",
      "active": "none",
      "pins": [
        {
          "at": "8E.6",
          "confidence": "read"
        },
        {
          "at": "10E.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8E_8",
      "active": "none",
      "pins": [
        {
          "at": "8E.8",
          "confidence": "read"
        },
        {
          "at": "10E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8E_11",
      "active": "none",
      "pins": [
        {
          "at": "8E.11",
          "confidence": "read"
        },
        {
          "at": "10E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MC",
      "active": "low",
      "printed": "MC~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "12E.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12E_3",
      "active": "none",
      "pins": [
        {
          "at": "12E.3",
          "confidence": "read"
        },
        {
          "at": "12E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CL",
      "active": "high",
      "pins": [
        {
          "at": "12E.6",
          "confidence": "read"
        },
        {
          "at": "12D.11",
          "confidence": "read"
        },
        {
          "at": "10E.15",
          "confidence": "read"
        },
        {
          "at": "R-5-6CD-1.1",
          "confidence": "read"
        },
        {
          "at": "Q-5-6CD-1.2",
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
          "at": "12D.10",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "low",
      "printed": "TEST~",
      "pins": [
        {
          "at": "14B.14",
          "confidence": "read"
        },
        {
          "at": "18D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "14B.15",
          "confidence": "read"
        },
        {
          "at": "18D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AUTOSTOP",
      "active": "low",
      "printed": "AUTOSTOP~",
      "pins": [
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "14D.10",
          "confidence": "read"
        },
        {
          "at": "16D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AUTOSTOP",
      "active": "high",
      "pins": [
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "14C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TP",
      "active": "high",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "14D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MOTOR",
      "active": "low",
      "printed": "MOTOR~",
      "pins": [
        {
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "14D.13",
          "confidence": "read"
        },
        {
          "at": "17A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SMEN",
      "active": "high",
      "pins": [
        {
          "at": "14D.6",
          "confidence": "read"
        },
        {
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "16D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STOP",
      "active": "low",
      "printed": "STOP~",
      "pins": [
        {
          "at": "16D.5",
          "confidence": "read"
        },
        {
          "at": "14C.3",
          "confidence": "read"
        },
        {
          "at": "14C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_3",
      "active": "none",
      "pins": [
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MOTOR",
      "active": "high",
      "pins": [
        {
          "at": "14C.5",
          "confidence": "read"
        },
        {
          "at": "14C.12",
          "confidence": "read"
        },
        {
          "at": "12C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLEN",
      "active": "low",
      "printed": "CLEN~",
      "pins": [
        {
          "at": "14C.8",
          "confidence": "read"
        },
        {
          "at": "12C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_11",
      "active": "none",
      "pins": [
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "12C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLA",
      "active": "high",
      "pins": [
        {
          "at": "Q-5-6CD-1.1",
          "confidence": "read"
        },
        {
          "at": "R-5-6CD-1.2",
          "confidence": "read"
        },
        {
          "at": "C-5-6CD-1.1",
          "confidence": "read"
        },
        {
          "at": "5-6CD.21",
          "confidence": "read"
        },
        {
          "at": "5E.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_10",
      "active": "none",
      "pins": [
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "5-6CD.40",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDATA",
      "active": "high",
      "pins": [
        {
          "at": "12E.11",
          "confidence": "read"
        },
        {
          "at": "5-6CD.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5E_8",
      "active": "none",
      "pins": [
        {
          "at": "5E.8",
          "confidence": "read"
        },
        {
          "at": "5-6CD.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5-6CD_25",
      "active": "none",
      "pins": [
        {
          "at": "5-6CD.25",
          "confidence": "read"
        },
        {
          "at": "12D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TDATA",
      "active": "low",
      "printed": "TDATA~",
      "pins": [
        {
          "at": "12D.4",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        },
        {
          "at": "18D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EOC",
      "active": "high",
      "pins": [
        {
          "at": "5-6CD.24",
          "confidence": "read"
        },
        {
          "at": "12D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE",
      "active": "high",
      "pins": [
        {
          "at": "5-6CD.13",
          "confidence": "read"
        },
        {
          "at": "3E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FE",
      "active": "high",
      "pins": [
        {
          "at": "5-6CD.14",
          "confidence": "read"
        },
        {
          "at": "3E.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OR",
      "active": "high",
      "pins": [
        {
          "at": "5-6CD.15",
          "confidence": "read"
        },
        {
          "at": "5E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3E_3",
      "active": "none",
      "pins": [
        {
          "at": "3E.3",
          "confidence": "read"
        },
        {
          "at": "3E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TDA",
      "active": "high",
      "pins": [
        {
          "at": "18D.3",
          "confidence": "read"
        },
        {
          "at": "12C.5",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12E_8",
      "active": "none",
      "pins": [
        {
          "at": "12E.8",
          "confidence": "read"
        },
        {
          "at": "1A.1",
          "confidence": "read"
        },
        {
          "at": "1A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_3",
      "active": "none",
      "pins": [
        {
          "at": "1A.3",
          "confidence": "read"
        },
        {
          "at": "1A.4",
          "confidence": "read"
        },
        {
          "at": "1A.5",
          "confidence": "read"
        },
        {
          "at": "1A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_6",
      "active": "none",
      "pins": [
        {
          "at": "1A.6",
          "confidence": "read"
        },
        {
          "at": "C-1A-1.1",
          "confidence": "read"
        },
        {
          "at": "1A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "-12V",
      "active": "none",
      "pins": [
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
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17A_1",
      "active": "none",
      "pins": [
        {
          "at": "R-17A-1.2",
          "confidence": "read"
        },
        {
          "at": "17A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+24V",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "R-17A-2.1",
          "confidence": "read"
        },
        {
          "at": "R-18C-2.1",
          "confidence": "read"
        },
        {
          "at": "R-19A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_90",
      "active": "none",
      "pins": [
        {
          "at": "R-17A-2.2",
          "confidence": "read"
        },
        {
          "at": "D-17A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17A_5",
      "active": "none",
      "pins": [
        {
          "at": "17A.5",
          "confidence": "read"
        },
        {
          "at": "D-17A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-17A-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_91",
      "active": "none",
      "pins": [
        {
          "at": "R-17A-3.2",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND_24V",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "17A.4",
          "confidence": "read"
        },
        {
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "R-18C-4.2",
          "confidence": "read"
        },
        {
          "at": "D-19A-1.1",
          "confidence": "read"
        },
        {
          "at": "19A.2",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_1",
      "active": "none",
      "pins": [
        {
          "at": "R-18C-1.2",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_5",
      "active": "none",
      "pins": [
        {
          "at": "18C.5",
          "confidence": "read"
        },
        {
          "at": "D-18C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-18C-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_92",
      "active": "none",
      "pins": [
        {
          "at": "D-18C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-18C-2.2",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_2",
      "active": "none",
      "pins": [
        {
          "at": "R-18C-3.2",
          "confidence": "read"
        },
        {
          "at": "18B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_6",
      "active": "none",
      "pins": [
        {
          "at": "18C.6",
          "confidence": "read"
        },
        {
          "at": "R-18C-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_93",
      "active": "none",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_5",
      "active": "none",
      "pins": [
        {
          "at": "18B.5",
          "confidence": "read"
        },
        {
          "at": "R-18B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-18B-1.1",
          "confidence": "read"
        },
        {
          "at": "18D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_94",
      "active": "none",
      "pins": [
        {
          "at": "R-19A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_95",
      "active": "none",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "R-19A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_1",
      "active": "none",
      "pins": [
        {
          "at": "R-19A-2.2",
          "confidence": "read"
        },
        {
          "at": "D-19A-1.2",
          "confidence": "read"
        },
        {
          "at": "19A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_6",
      "active": "none",
      "pins": [
        {
          "at": "19A.6",
          "confidence": "read"
        },
        {
          "at": "R-19A-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_5",
      "active": "none",
      "pins": [
        {
          "at": "19A.5",
          "confidence": "read"
        },
        {
          "at": "R-19A-4.2",
          "confidence": "read"
        },
        {
          "at": "18D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_11",
      "active": "none",
      "pins": [
        {
          "at": "18D.11",
          "confidence": "read"
        },
        {
          "at": "18D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_6",
      "active": "none",
      "pins": [
        {
          "at": "18D.6",
          "confidence": "read"
        },
        {
          "at": "18D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_8",
      "active": "none",
      "pins": [
        {
          "at": "18D.8",
          "confidence": "read"
        },
        {
          "at": "12E.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_56",
      "active": "none",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "-5V",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_60",
      "active": "none",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_64",
      "active": "none",
      "pins": [
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+12V",
      "active": "none",
      "pins": [
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    }
  ],
  "connectors": [
    {
      "ref": "P",
      "catalog": "nord10-io-card-backplane",
      "use": "the circled numbers: bus pins 4-55 (the names printed at them are the bus names of the catalogue file) and the card's own pins 56-71 (supply pairs) and 90-95 (teletype and motor lines)"
    }
  ],
  "board": {
    "number": "1020",
    "partNumber": "322019",
    "title": "Teletype Buffer",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Teletype interface.",
    "printVersion": "IV",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "II",
        "eco": "7"
      },
      {
        "print": "III",
        "eco": "6"
      },
      {
        "print": "IV",
        "eco": "_"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 149
      },
      "layers": 2
    },
    "straps": [
      {
        "text": "Configuration (position A13), binary value (missing entries are illegal) SW8SW7SW6SW5SW4SW3SW2SW1"
      },
      {
        "text": "Configuration (position E1), binary value (missing entries are illegal) SW6SW5SW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "TMS6011"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read"
      },
      "straps": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1020-teletype-buffer-files/sources/2A20-p26.png",
      "title": "2A20 TELETYPE BUFFER (book page 26)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 26,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "1020-teletype-buffer-files/photos/322019-component-side-II.jpg",
      "side": "component",
      "version": "II",
      "caption": "Component side, PCB version II",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read",
        "quote": "picture nd-322019-1.jpg on the board's page"
      },
      "chips": [
        {
          "x": 153,
          "y": 377,
          "width": 111,
          "height": 346,
          "code": "1?",
          "print": "SN7432N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1321,
          "y": 578,
          "width": 128,
          "height": 125,
          "code": "10?",
          "state": "rejected",
          "comment": "board and wire beside the switch block - Claude, 2026-12-23"
        },
        {
          "x": 1195,
          "y": 385,
          "width": 108,
          "height": 370,
          "code": "9?",
          "print": "DM8160N 316",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 680,
          "y": 425,
          "width": 105,
          "height": 325,
          "code": "5?",
          "print": "9N04/7404 PC F 7333",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 681,
          "y": 807,
          "width": 97,
          "height": 321,
          "code": "5?",
          "print": "9N04/7404 PC F 7333",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 936,
          "y": 427,
          "width": 131,
          "height": 326,
          "code": "7?",
          "print": "SN7407N 73",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2410,
          "y": 545,
          "width": 125,
          "height": 150,
          "code": "19?",
          "print": "MCT2E 7638",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 156,
          "y": 762,
          "width": 120,
          "height": 368,
          "code": "1?",
          "print": "SN74S157N 7344",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2093,
          "y": 807,
          "width": 100,
          "height": 354,
          "code": "16?",
          "print": "SN74161N 7335",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1318,
          "y": 812,
          "width": 112,
          "height": 358,
          "code": "10?",
          "print": "SN7442AN 7344",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1065,
          "y": 815,
          "width": 110,
          "height": 355,
          "code": "8?",
          "print": "SN74153N 7339",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1835,
          "y": 825,
          "width": 105,
          "height": 325,
          "code": "14?",
          "print": "SN74175N 7332",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1838,
          "y": 1022,
          "width": 97,
          "height": 128,
          "code": "14?",
          "state": "rejected",
          "comment": "lower half of the SN74175N, already boxed whole - Claude, 2026-12-23"
        },
        {
          "x": 1580,
          "y": 850,
          "width": 105,
          "height": 320,
          "code": "12?",
          "print": "SN7408N 7327",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2347,
          "y": 1014,
          "width": 111,
          "height": 148,
          "code": "18?",
          "print": "MCT2E 7638",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 420,
          "y": 1245,
          "width": 110,
          "height": 355,
          "code": "3?",
          "print": "SN74153N 7339",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 155,
          "y": 1245,
          "width": 115,
          "height": 355,
          "code": "1?",
          "print": "SN74153N 7339",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 155,
          "y": 1655,
          "width": 115,
          "height": 355,
          "code": "1?",
          "print": "SN74153N 7339",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 420,
          "y": 1655,
          "width": 112,
          "height": 355,
          "code": "3?",
          "print": "SN74153N 7339",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 95,
          "y": 2283,
          "width": 117,
          "height": 248,
          "code": "1?",
          "state": "rejected",
          "comment": "DIP switch block, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 418,
          "y": 2190,
          "width": 112,
          "height": 350,
          "code": "3?",
          "print": "SN7432N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 687,
          "y": 1246,
          "width": 231,
          "height": 159,
          "code": "5?",
          "state": "rejected",
          "comment": "top of the TMS6011, already boxed whole - Claude, 2026-12-23"
        },
        {
          "x": 685,
          "y": 1245,
          "width": 235,
          "height": 885,
          "code": "5?",
          "print": "TMS 6011 NC 7338",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1322,
          "y": 1655,
          "width": 113,
          "height": 345,
          "code": "10?",
          "print": "SN7474N 7336",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1585,
          "y": 2045,
          "width": 108,
          "height": 340,
          "code": "12?",
          "print": "SN7400N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1073,
          "y": 1282,
          "width": 114,
          "height": 324,
          "code": "8?",
          "print": "SN7474N 7336",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2347,
          "y": 1313,
          "width": 108,
          "height": 150,
          "code": "18?",
          "print": "TIL113 G832",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2263,
          "y": 1606,
          "width": 396,
          "height": 969,
          "code": "18?",
          "state": "rejected",
          "comment": "black connector block, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 1075,
          "y": 1662,
          "width": 97,
          "height": 332,
          "code": "8?",
          "print": "SN7450N 7340",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1075,
          "y": 2042,
          "width": 112,
          "height": 350,
          "code": "8?",
          "print": "SN7400N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1335,
          "y": 2051,
          "width": 97,
          "height": 385,
          "code": "10?",
          "print": "SN74157N 7313",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 685,
          "y": 2190,
          "width": 112,
          "height": 345,
          "code": "5?",
          "print": "SN7432N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 415,
          "y": 385,
          "width": 110,
          "height": 370,
          "print": "NS 314 DM8098N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 420,
          "y": 770,
          "width": 110,
          "height": 365,
          "print": "NS 314 DM8098N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2250,
          "y": 535,
          "width": 115,
          "height": 160,
          "print": "TIL113 T1332",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1325,
          "y": 1280,
          "width": 110,
          "height": 325,
          "print": "SN7400N 36 73",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1580,
          "y": 1280,
          "width": 108,
          "height": 325,
          "print": "SN7402N 7124",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1835,
          "y": 1270,
          "width": 105,
          "height": 330,
          "print": "SN7474N 7336",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2100,
          "y": 1235,
          "width": 105,
          "height": 365,
          "print": "SN7497N 7248",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1583,
          "y": 1655,
          "width": 107,
          "height": 335,
          "print": "9N04/7404 PC F 7333",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1835,
          "y": 1660,
          "width": 105,
          "height": 330,
          "print": "SN7497N 7119",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2100,
          "y": 1660,
          "width": 105,
          "height": 330,
          "print": "SN7497N 7119",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2340,
          "y": 1655,
          "width": 115,
          "height": 295,
          "print": "SN74132N 7320",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1020-teletype-buffer-files/photos/322019-solder-side-II.jpg",
      "side": "solder",
      "version": "II",
      "caption": "Solder side, PCB version II",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read",
        "quote": "picture nd-322019-2.jpg on the board's page"
      }
    },
    {
      "file": "1020-teletype-buffer-files/photos/322019-component-side-III.jpg",
      "side": "component",
      "version": "III",
      "caption": "Component side, PCB version III",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read",
        "quote": "picture nd-322019-3.jpg on the board's page"
      },
      "chips": [
        {
          "x": 141,
          "y": 329,
          "width": 254,
          "height": 109,
          "code": "1?",
          "state": "rejected",
          "comment": "bare board and a capacitor, no chip - Claude, 2026-12-14"
        },
        {
          "x": 396,
          "y": 240,
          "width": 954,
          "height": 199,
          "code": "6?",
          "state": "rejected",
          "comment": "tracks under the edge connector, no chip - Claude, 2026-12-14"
        },
        {
          "x": 141,
          "y": 439,
          "width": 1359,
          "height": 428,
          "code": "5?",
          "state": "rejected",
          "comment": "one box over a whole row of five chips - Claude, 2026-12-14"
        },
        {
          "x": 141,
          "y": 867,
          "width": 1594,
          "height": 1556,
          "code": "6?",
          "state": "rejected",
          "comment": "one box over half the board - Claude, 2026-12-14"
        },
        {
          "x": 2413,
          "y": 318,
          "width": 167,
          "height": 196,
          "code": "18?",
          "state": "rejected",
          "comment": "diodes and a capacitor, no chip - Claude, 2026-12-14"
        },
        {
          "x": 2291,
          "y": 593,
          "width": 118,
          "height": 185,
          "code": "17?",
          "print": "TIL113 TI332",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "box checked against the photo by Claude, 2026-12-14"
        },
        {
          "x": 2550,
          "y": 585,
          "width": 135,
          "height": 185,
          "code": "18?",
          "state": "fixed",
          "comment": "box tightened to the 6-pin chip by Claude, 2026-12-14; print not legible"
        },
        {
          "x": 2074,
          "y": 902,
          "width": 133,
          "height": 98,
          "code": "15?",
          "state": "rejected",
          "comment": "half of the 74161 at 2155,880, not a chip of its own - Claude, 2026-12-14"
        },
        {
          "x": 2091,
          "y": 1001,
          "width": 179,
          "height": 190,
          "code": "15?",
          "state": "rejected",
          "comment": "lower half of the 74161, box too small - Claude, 2026-12-14"
        },
        {
          "x": 2420,
          "y": 1080,
          "width": 120,
          "height": 150,
          "code": "18?",
          "print": "MCT2E 7638",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box tightened to the chip by Claude, 2026-12-14"
        },
        {
          "x": 2045,
          "y": 1192,
          "width": 656,
          "height": 1501,
          "code": "17?",
          "state": "rejected",
          "comment": "one box over several chips and the board edge - Claude, 2026-12-14"
        },
        {
          "x": 160,
          "y": 405,
          "width": 140,
          "height": 340,
          "print": "SN7432N 7410",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 430,
          "y": 410,
          "width": 140,
          "height": 365,
          "print": "DM8098N 349",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 705,
          "y": 455,
          "width": 125,
          "height": 340,
          "print": "SN7404N 7340",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 970,
          "y": 460,
          "width": 125,
          "height": 335,
          "print": "SN7407N 73 18",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1235,
          "y": 410,
          "width": 120,
          "height": 390,
          "print": "DM8160N 312",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 160,
          "y": 835,
          "width": 130,
          "height": 335,
          "print": "SN74S157N 7340",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 440,
          "y": 810,
          "width": 130,
          "height": 380,
          "print": "DM8098N 350",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 705,
          "y": 860,
          "width": 125,
          "height": 335,
          "print": "SN7404N 7340",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1110,
          "y": 865,
          "width": 115,
          "height": 360,
          "print": "SN74153N /342",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1370,
          "y": 880,
          "width": 120,
          "height": 335,
          "print": "SN7442AN 7349",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1630,
          "y": 905,
          "width": 110,
          "height": 330,
          "print": "SN7408N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1900,
          "y": 880,
          "width": 105,
          "height": 335,
          "print": "SN74175N 74 04",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 2155,
          "y": 880,
          "width": 115,
          "height": 330,
          "print": "SN74161N 7349",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 165,
          "y": 1300,
          "width": 135,
          "height": 375,
          "print": "SN74153N 7339",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 445,
          "y": 1300,
          "width": 115,
          "height": 375,
          "print": "SN74153N 7339",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 710,
          "y": 1300,
          "width": 265,
          "height": 905,
          "print": "TMS 6011 NC 7425",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "40-pin UART, drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1115,
          "y": 1330,
          "width": 110,
          "height": 345,
          "print": "SN7474N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1370,
          "y": 1340,
          "width": 120,
          "height": 330,
          "print": "SN7400N 05 74",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1640,
          "y": 1340,
          "width": 110,
          "height": 335,
          "print": "SN7402N 15 74",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1900,
          "y": 1340,
          "width": 105,
          "height": 340,
          "print": "SN7474N 7402",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 2160,
          "y": 1340,
          "width": 110,
          "height": 330,
          "print": "SN74197N 7305",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 2400,
          "y": 1385,
          "width": 130,
          "height": 150,
          "print": "CNY17 III",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "6-pin opto coupler, drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 170,
          "y": 1750,
          "width": 130,
          "height": 380,
          "print": "SN74153N /342",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 440,
          "y": 1750,
          "width": 135,
          "height": 375,
          "print": "SN74153N /342",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1110,
          "y": 1740,
          "width": 115,
          "height": 330,
          "print": "SN7450N 7408",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1370,
          "y": 1730,
          "width": 120,
          "height": 340,
          "print": "SN7474N 7402",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "print worn, drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1630,
          "y": 1735,
          "width": 120,
          "height": 330,
          "print": "SN7404N 7340",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1900,
          "y": 1700,
          "width": 105,
          "height": 370,
          "print": "SN74197N 7305",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 2160,
          "y": 1690,
          "width": 115,
          "height": 375,
          "print": "SN74197N 7305",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 2400,
          "y": 1690,
          "width": 130,
          "height": 335,
          "print": "SN74132N 7410",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 440,
          "y": 2270,
          "width": 135,
          "height": 350,
          "print": "SN7432N 7410",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 705,
          "y": 2265,
          "width": 140,
          "height": 345,
          "print": "SN7432N 7410",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1110,
          "y": 2140,
          "width": 115,
          "height": 330,
          "print": "SN7400N 05 74",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1370,
          "y": 2130,
          "width": 120,
          "height": 370,
          "print": "SN74157N 7344",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 1630,
          "y": 2140,
          "width": 120,
          "height": 330,
          "print": "SN7400N 05",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "drawn by Claude from the photo, 2026-12-14"
        },
        {
          "x": 2400,
          "y": 2080,
          "width": 310,
          "height": 600,
          "state": "added",
          "comment": "large chip with no legible print (28-pin or socket), drawn by Claude from the photo, 2026-12-14"
        }
      ]
    },
    {
      "file": "1020-teletype-buffer-files/photos/322019-solder-side-III.jpg",
      "side": "solder",
      "version": "III",
      "caption": "Solder side, PCB version III",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read",
        "quote": "picture nd-322019-4.jpg on the board's page"
      }
    },
    {
      "file": "1020-teletype-buffer-files/photos/322019-component-side-IV.jpg",
      "side": "component",
      "version": "IV",
      "caption": "Component side, PCB version IV",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read",
        "quote": "picture nd-322019-5.jpg on the board's page"
      },
      "chips": [
        {
          "x": 1300,
          "y": 420,
          "width": 110,
          "height": 400,
          "code": "9?",
          "print": "DM8160N 438",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 185,
          "y": 410,
          "width": 115,
          "height": 355,
          "code": "1?",
          "print": "SN7432N F7506",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2660,
          "y": 610,
          "width": 120,
          "height": 160,
          "code": "19?",
          "state": "fixed",
          "comment": "6-pin opto coupler, print not legible - Claude, 2026-12-23"
        },
        {
          "x": 465,
          "y": 410,
          "width": 120,
          "height": 400,
          "code": "3?",
          "print": "NS 509 DM8098N",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 468,
          "y": 830,
          "width": 130,
          "height": 395,
          "code": "3?",
          "print": "NS 509 DM8098N",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 750,
          "y": 465,
          "width": 115,
          "height": 350,
          "code": "5?",
          "print": "SN7404N F 7514",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 750,
          "y": 880,
          "width": 115,
          "height": 350,
          "code": "5?",
          "print": "SN7404N F 7514",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1020,
          "y": 470,
          "width": 115,
          "height": 350,
          "code": "7?",
          "print": "SN7407N 7436",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1165,
          "y": 905,
          "width": 112,
          "height": 345,
          "code": "8?",
          "print": "SN74153N 75",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2385,
          "y": 604,
          "width": 108,
          "height": 182,
          "code": "17?",
          "print": "TIL113 G-T1515",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1713,
          "y": 929,
          "width": 108,
          "height": 347,
          "code": "12?",
          "print": "SN7408N 7432",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2245,
          "y": 905,
          "width": 115,
          "height": 345,
          "code": "16?",
          "print": "S7514 N74161 B",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1160,
          "y": 2255,
          "width": 115,
          "height": 350,
          "code": "8?",
          "print": "SN7400N 7436",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1700,
          "y": 1440,
          "width": 110,
          "height": 340,
          "code": "12?",
          "print": "S7449 N7402A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1645,
          "y": 1766,
          "width": 173,
          "height": 136,
          "code": "12?",
          "state": "rejected",
          "comment": "capacitor and board between chips - Claude, 2026-12-23"
        },
        {
          "x": 1700,
          "y": 1850,
          "width": 112,
          "height": 340,
          "code": "12?",
          "print": "SN7404N F 7514",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1570,
          "y": 2196,
          "width": 247,
          "height": 189,
          "code": "12?",
          "state": "rejected",
          "comment": "capacitors and board between chips - Claude, 2026-12-23"
        },
        {
          "x": 1700,
          "y": 2255,
          "width": 112,
          "height": 345,
          "code": "12?",
          "print": "SN7400N 7436",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1975,
          "y": 1435,
          "width": 110,
          "height": 345,
          "code": "14?",
          "print": "7445",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "type print too faint - Claude, 2026-12-23"
        },
        {
          "x": 1975,
          "y": 1820,
          "width": 110,
          "height": 345,
          "code": "14?",
          "print": "SN7497N 74",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2245,
          "y": 1415,
          "width": 112,
          "height": 340,
          "code": "16?",
          "print": "SN7497N 74",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2245,
          "y": 1825,
          "width": 112,
          "height": 340,
          "code": "16?",
          "print": "SN7497N 74",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2519,
          "y": 1626,
          "width": 343,
          "height": 1152,
          "code": "18?",
          "state": "rejected",
          "comment": "black connector block and board, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 185,
          "y": 835,
          "width": 118,
          "height": 385,
          "code": "1?",
          "print": "SN74S157N 7429",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1976,
          "y": 904,
          "width": 108,
          "height": 350,
          "code": "14?",
          "print": "SN74175N 75",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2522,
          "y": 1106,
          "width": 117,
          "height": 173,
          "code": "18?",
          "state": "accepted",
          "comment": "6-pin opto coupler, print not legible - Claude, 2026-12-23"
        },
        {
          "x": 190,
          "y": 1415,
          "width": 115,
          "height": 345,
          "code": "2?",
          "print": "SN74153N 75",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 755,
          "y": 1340,
          "width": 245,
          "height": 990,
          "code": "6?",
          "print": "TMS 6011 NC 7424",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 740,
          "y": 2295,
          "width": 142,
          "height": 114,
          "code": "5?",
          "state": "rejected",
          "comment": "board above the SN7432N - Claude, 2026-12-23"
        },
        {
          "x": 750,
          "y": 2400,
          "width": 115,
          "height": 355,
          "code": "5?",
          "print": "SN7432N F7506",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1160,
          "y": 1430,
          "width": 115,
          "height": 350,
          "code": "8?",
          "print": "SN7474N 7445",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 158,
          "y": 2534,
          "width": 198,
          "height": 226,
          "code": "1?",
          "state": "rejected",
          "comment": "resistors below the switch block - Claude, 2026-12-23"
        },
        {
          "x": 1435,
          "y": 905,
          "width": 110,
          "height": 345,
          "print": "SN7442AN 75",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 475,
          "y": 1415,
          "width": 115,
          "height": 345,
          "print": "SN74153N 75",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1435,
          "y": 1435,
          "width": 110,
          "height": 345,
          "print": "SN7400N 7436",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2520,
          "y": 1480,
          "width": 115,
          "height": 160,
          "print": "TIL113 G-T1515",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 190,
          "y": 1825,
          "width": 115,
          "height": 350,
          "print": "SN74153N 75",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 475,
          "y": 1825,
          "width": 115,
          "height": 345,
          "print": "SN74153N 75",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1165,
          "y": 1850,
          "width": 112,
          "height": 340,
          "print": "SN7450N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1435,
          "y": 1845,
          "width": 110,
          "height": 345,
          "print": "7445",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "type print too faint - Claude, 2026-12-23"
        },
        {
          "x": 2520,
          "y": 1795,
          "width": 112,
          "height": 350,
          "print": "SN74132N F 7514",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 465,
          "y": 2405,
          "width": 120,
          "height": 350,
          "print": "SN7432N F7506",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1435,
          "y": 2275,
          "width": 112,
          "height": 350,
          "print": "SN74157N F7501",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1020-teletype-buffer-files/photos/322019-solder-side-IV.jpg",
      "side": "solder",
      "version": "IV",
      "caption": "Solder side, PCB version IV",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "confidence": "read",
        "quote": "picture nd-322019-6.jpg on the board's page"
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "TELETYPE BUFFER",
      "source": 1,
      "sheetNumber": "2A20"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2707,
      "y": 1790,
      "width": 90,
      "height": 298,
      "kind": "chip",
      "ref": "3C",
      "by": "tool",
      "score": 0.762
    },
    {
      "source": 1,
      "x": 1650,
      "y": 1343,
      "width": 87,
      "height": 354,
      "kind": "chip",
      "ref": "10E",
      "by": "tool",
      "score": 0.95
    },
    {
      "source": 1,
      "x": 945,
      "y": 392,
      "width": 92,
      "height": 322,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.65
    },
    {
      "source": 1,
      "x": 652,
      "y": 290,
      "width": 90,
      "height": 545,
      "kind": "chip",
      "ref": "9A",
      "by": "tool",
      "score": 0.46
    },
    {
      "source": 1,
      "x": 1973,
      "y": 1343,
      "width": 88,
      "height": 354,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.852
    },
    {
      "source": 1,
      "x": 1122,
      "y": 810,
      "width": 88,
      "height": 351,
      "kind": "chip",
      "ref": "1B",
      "by": "tool",
      "score": 0.791
    },
    {
      "source": 1,
      "x": 2325,
      "y": 1462,
      "width": 87,
      "height": 353,
      "kind": "chip",
      "ref": "16D",
      "by": "tool",
      "score": 0.742
    },
    {
      "source": 1,
      "x": 2331,
      "y": 643,
      "width": 89,
      "height": 352,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.577
    },
    {
      "source": 1,
      "x": 679,
      "y": 895,
      "width": 90,
      "height": 176,
      "kind": "chip",
      "ref": "18-19E",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 2328,
      "y": 1052,
      "width": 89,
      "height": 351,
      "kind": "chip",
      "ref": "14D",
      "by": "tool",
      "score": 0.659
    },
    {
      "source": 1,
      "x": 2390,
      "y": 140,
      "width": 89,
      "height": 355,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.631
    },
    {
      "source": 1,
      "x": 2951,
      "y": 140,
      "width": 59,
      "height": 355,
      "kind": "chip",
      "ref": "3A",
      "by": "tool",
      "score": 0.518
    },
    {
      "source": 1,
      "x": 2710,
      "y": 967,
      "width": 90,
      "height": 291,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0.435
    },
    {
      "source": 1,
      "x": 2039,
      "y": 462,
      "width": 88,
      "height": 295,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.777
    },
    {
      "source": 1,
      "x": 2715,
      "y": 553,
      "width": 88,
      "height": 294,
      "kind": "chip",
      "ref": "3D",
      "by": "tool",
      "score": 0.494
    },
    {
      "source": 1,
      "x": 2709,
      "y": 1377,
      "width": 90,
      "height": 291,
      "kind": "chip",
      "ref": "1C",
      "by": "tool",
      "score": 0.463
    },
    {
      "source": 1,
      "x": 3215,
      "y": 704,
      "width": 92,
      "height": 177,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.399
    },
    {
      "source": 1,
      "x": 3009,
      "y": 702,
      "width": 89,
      "height": 178,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.383
    },
    {
      "source": 1,
      "x": 1693,
      "y": 400,
      "width": 77,
      "height": 190,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.304
    },
    {
      "source": 1,
      "x": 1693,
      "y": 148,
      "width": 77,
      "height": 176,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3246,
      "y": 141,
      "width": 60,
      "height": 232,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0.791
    },
    {
      "source": 1,
      "x": 3250,
      "y": 378,
      "width": 58,
      "height": 118,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2917,
      "y": 905,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.557
    },
    {
      "source": 1,
      "x": 2255,
      "y": 1918,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.384
    },
    {
      "source": 1,
      "x": 3069,
      "y": 570,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "ref": "12B",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.306
    },
    {
      "source": 1,
      "x": 2035,
      "y": 830,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "ref": "7A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 949,
      "y": 162,
      "width": 60,
      "height": 60,
      "kind": "gate",
      "ref": "7A",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.476
    },
    {
      "source": 1,
      "x": 2037,
      "y": 302,
      "width": 61,
      "height": 60,
      "kind": "gate",
      "ref": "7A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.495
    },
    {
      "source": 1,
      "x": 1332,
      "y": 162,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "ref": "7A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.54
    },
    {
      "source": 1,
      "x": 1332,
      "y": 309,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "ref": "7A",
      "gate": 5,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.463
    },
    {
      "source": 1,
      "x": 2035,
      "y": 930,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "ref": "7A",
      "gate": 6,
      "gateKind": "or",
      "by": "tool",
      "score": 0.513
    },
    {
      "source": 1,
      "x": 1359,
      "y": 575,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "ref": "5E",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.387
    },
    {
      "source": 1,
      "x": 1359,
      "y": 457,
      "width": 61,
      "height": 61,
      "kind": "gate",
      "ref": "5E",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.344
    },
    {
      "source": 1,
      "x": 970,
      "y": 1779,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "ref": "5E",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.452
    },
    {
      "source": 1,
      "x": 263,
      "y": 1567,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "ref": "5E",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.407
    },
    {
      "source": 1,
      "x": 971,
      "y": 1543,
      "width": 61,
      "height": 60,
      "kind": "gate",
      "ref": "3E",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.422
    },
    {
      "source": 1,
      "x": 971,
      "y": 1657,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "ref": "3E",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.366
    },
    {
      "source": 1,
      "x": 1205,
      "y": 1720,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "ref": "3E",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.44
    },
    {
      "source": 1,
      "x": 1088,
      "y": 1603,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "ref": "3E",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.452
    },
    {
      "source": 1,
      "x": 1263,
      "y": 2200,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "ref": "1A",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.358
    },
    {
      "source": 1,
      "x": 1528,
      "y": 2217,
      "width": 59,
      "height": 60,
      "kind": "gate",
      "ref": "1A",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.438
    },
    {
      "source": 1,
      "x": 1380,
      "y": 2201,
      "width": 60,
      "height": 62,
      "kind": "gate",
      "ref": "1A",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.424
    },
    {
      "source": 1,
      "x": 1295,
      "y": 1161,
      "width": 63,
      "height": 60,
      "kind": "gate",
      "ref": "1A",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.497
    },
    {
      "source": 1,
      "x": 947,
      "y": 252,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "ref": "5B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 1297,
      "y": 1001,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "ref": "5B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.483
    },
    {
      "source": 1,
      "x": 761,
      "y": 2213,
      "width": 33,
      "height": 59,
      "kind": "gate",
      "ref": "5B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.467
    },
    {
      "source": 1,
      "x": 319,
      "y": 2213,
      "width": 36,
      "height": 57,
      "kind": "gate",
      "ref": "5B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.578
    },
    {
      "source": 1,
      "x": 320,
      "y": 2032,
      "width": 35,
      "height": 58,
      "kind": "gate",
      "ref": "5B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.508
    },
    {
      "source": 1,
      "x": 2213,
      "y": 510,
      "width": 32,
      "height": 57,
      "kind": "gate",
      "ref": "5B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.586
    },
    {
      "source": 1,
      "x": 2685,
      "y": 197,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.306
    },
    {
      "source": 1,
      "x": 443,
      "y": 661,
      "width": 31,
      "height": 59,
      "kind": "gate",
      "ref": "10C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.493
    },
    {
      "source": 1,
      "x": 2685,
      "y": 286,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "ref": "10C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 829,
      "y": 647,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "ref": "10C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.308
    },
    {
      "source": 1,
      "x": 265,
      "y": 1359,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "12C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.355
    },
    {
      "source": 1,
      "x": 327,
      "y": 602,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "ref": "12C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.311
    },
    {
      "source": 1,
      "x": 1205,
      "y": 1898,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "12C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.611
    },
    {
      "source": 1,
      "x": 3247,
      "y": 584,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "ref": "12C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.566
    },
    {
      "source": 1,
      "x": 2322,
      "y": 2180,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "ref": "18D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 1,
      "x": 2350,
      "y": 2297,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "ref": "18D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.329
    },
    {
      "source": 1,
      "x": 2438,
      "y": 2195,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "ref": "18D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.38
    },
    {
      "source": 1,
      "x": 2170,
      "y": 1827,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "ref": "18D",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.495
    },
    {
      "source": 1,
      "x": 1944,
      "y": 1136,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "ref": "12E",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.429
    },
    {
      "source": 1,
      "x": 1145,
      "y": 2201,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "ref": "12E",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 1826,
      "y": 1194,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "ref": "12E",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.43
    },
    {
      "source": 1,
      "x": 2558,
      "y": 2212,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "ref": "12E",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.401
    },
    {
      "source": 1,
      "x": 1532,
      "y": 1634,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "ref": "8E",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.313
    },
    {
      "source": 1,
      "x": 1532,
      "y": 1341,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "ref": "8E",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.329
    },
    {
      "source": 1,
      "x": 1532,
      "y": 1428,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "ref": "8E",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.348
    },
    {
      "source": 1,
      "x": 1532,
      "y": 1546,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "ref": "8E",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.382
    },
    {
      "source": 1,
      "x": 317,
      "y": 2300,
      "width": 36,
      "height": 56,
      "kind": "gate",
      "ref": "5A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.425
    },
    {
      "source": 1,
      "x": 761,
      "y": 2301,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "ref": "5A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.568
    },
    {
      "source": 1,
      "x": 1205,
      "y": 2020,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "5A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.508
    },
    {
      "source": 1,
      "x": 762,
      "y": 2127,
      "width": 33,
      "height": 54,
      "kind": "gate",
      "ref": "5A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.569
    },
    {
      "source": 1,
      "x": 320,
      "y": 2123,
      "width": 35,
      "height": 55,
      "kind": "gate",
      "ref": "5A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.576
    },
    {
      "source": 1,
      "x": 762,
      "y": 2035,
      "width": 32,
      "height": 55,
      "kind": "gate",
      "ref": "5A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.503
    },
    {
      "source": 1,
      "x": 2033,
      "y": 1195,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "ref": "12D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.558
    },
    {
      "source": 1,
      "x": 678,
      "y": 1305,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "ref": "12D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.571
    },
    {
      "source": 1,
      "x": 1182,
      "y": 693,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "ref": "12D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.625
    },
    {
      "source": 1,
      "x": 2537,
      "y": 437,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "ref": "12D",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.598
    },
    {
      "source": 1,
      "x": 1002,
      "y": 1426,
      "width": 34,
      "height": 57,
      "kind": "gate",
      "ref": "12D",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.628
    },
    {
      "source": 1,
      "x": 1683,
      "y": 690,
      "width": 90,
      "height": 153,
      "kind": "chip",
      "ref": "10D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1680,
      "y": 932,
      "width": 90,
      "height": 175,
      "kind": "chip",
      "ref": "10D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1962,
      "y": 1903,
      "width": 149,
      "height": 94,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2115,
      "y": 2253,
      "width": 132,
      "height": 62,
      "kind": "chip",
      "ref": "19A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1890,
      "y": 270,
      "width": 60,
      "height": 119,
      "kind": "gate",
      "ref": "8D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1888,
      "y": 800,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "ref": "8D",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 26,
        "sheetNumber": "2A20",
        "revision": "1020/IV",
        "title": "TELETYPE BUFFER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322019-1.jpg",
        "catalogueFile": "322019/322019-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322019-2.jpg",
        "catalogueFile": "322019/322019-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322019-3.jpg",
        "catalogueFile": "322019/322019-Component Side - PCB Version III.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322019-4.jpg",
        "catalogueFile": "322019/322019-Solder Side - PCB Version III.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322019-5.jpg",
        "catalogueFile": "322019/322019-Component Side - PCB Version IV.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322019-6.jpg",
        "catalogueFile": "322019/322019-Solder Side - PCB Version IV.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322019.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      },
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the NORD-10 drawings book research; no drawing of ours yet."
  },
  "io": {
    "facts": [
      {
        "text": "Cards with only interrupt signal names (level inferred from the name): the drawing shows LEV12 pin 35, LEV10 pin 27; the catalogue says -",
        "source": "NORD-10 drawings book",
        "confidence": "inferred",
        "status": "level inferred from the interrupt signal name"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 443,
      "y": 1069,
      "width": 148,
      "height": 918,
      "kind": "chip",
      "code": "5-6CD",
      "readBy": "a person, 2026-12-24",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "position written 5-6-C-D on the drawing; written TMS6011 (AY-5-1012), the serial transmitter and receiver (1 pk in the parts list); TMS6011 has no catalogue file, type left empty",
      "found": {
        "x": 439,
        "y": 1457,
        "width": 143,
        "height": 594
      }
    },
    {
      "source": 1,
      "x": 2707,
      "y": 1790,
      "width": 90,
      "height": 298,
      "kind": "chip",
      "code": "3C",
      "type": "74153",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.762,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153 (5 pk in the parts list: 8B, 3D, 1D, 1C, 3C)",
      "found": {
        "x": 2698,
        "y": 1749,
        "width": 104,
        "height": 387
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1650,
      "y": 1343,
      "width": 87,
      "height": 354,
      "kind": "chip",
      "code": "10E",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.95,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157 (1 pk in the parts list)",
      "found": {
        "x": 1647,
        "y": 1318,
        "width": 92,
        "height": 424
      }
    },
    {
      "source": 1,
      "x": 945,
      "y": 392,
      "width": 92,
      "height": 322,
      "kind": "chip",
      "code": "10B",
      "type": "7442",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.65,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7442 (1 pk in the parts list)",
      "found": {
        "x": 943,
        "y": 337,
        "width": 102,
        "height": 371
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 652,
      "y": 290,
      "width": 90,
      "height": 545,
      "kind": "chip",
      "code": "9A",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM8160 (1 pk in the parts list)",
      "found": {
        "x": 652,
        "y": 397,
        "width": 84,
        "height": 434
      }
    },
    {
      "source": 1,
      "x": 1973,
      "y": 1343,
      "width": 88,
      "height": 354,
      "kind": "chip",
      "code": "14B",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.852,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74175 (1 pk in the parts list)",
      "found": {
        "x": 1974,
        "y": 1331,
        "width": 87,
        "height": 407
      }
    },
    {
      "source": 1,
      "x": 1122,
      "y": 810,
      "width": 88,
      "height": 351,
      "kind": "chip",
      "code": "1B",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.791,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S157 (1 pk in the parts list)",
      "found": {
        "x": 1119,
        "y": 822,
        "width": 95,
        "height": 330
      }
    },
    {
      "source": 1,
      "x": 2325,
      "y": 1462,
      "width": 87,
      "height": 353,
      "kind": "chip",
      "code": "16D",
      "type": "7497",
      "readBy": "a person, 2026-12-24",
      "score": 0.742,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7497 (3 pk in the parts list: 16C, 14D, 16D)",
      "found": {
        "x": 2325,
        "y": 1463,
        "width": 83,
        "height": 373
      }
    },
    {
      "source": 1,
      "x": 2331,
      "y": 643,
      "width": 89,
      "height": 352,
      "kind": "chip",
      "code": "16C",
      "type": "7497",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.577,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7497 (3 pk in the parts list: 16C, 14D, 16D)",
      "found": {
        "x": 2330,
        "y": 651,
        "width": 88,
        "height": 350
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 679,
      "y": 895,
      "width": 90,
      "height": 176,
      "kind": "chip",
      "code": "18-19E",
      "type": "VP12",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "position written 18-19-E on the drawing; written VP12, the -12 V converter (1 pk in the parts list)",
      "found": {
        "x": 672,
        "y": 840,
        "width": 101,
        "height": 300
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2328,
      "y": 1052,
      "width": 89,
      "height": 351,
      "kind": "chip",
      "code": "14D",
      "type": "7497",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.659,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7497 (3 pk in the parts list: 16C, 14D, 16D)",
      "found": {
        "x": 2327,
        "y": 1065,
        "width": 87,
        "height": 346
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2390,
      "y": 140,
      "width": 89,
      "height": 355,
      "kind": "chip",
      "code": "16B",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74161/74163 in the box and 74161(3) in the parts list (1 pk): either type fits; coded 74161, the first one named",
      "found": {
        "x": 2391,
        "y": 164,
        "width": 87,
        "height": 332
      }
    },
    {
      "source": 1,
      "x": 2951,
      "y": 140,
      "width": 59,
      "height": 355,
      "kind": "chip",
      "code": "3A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.518,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8098 (2 pk in the parts list: 3A, 3B)",
      "found": {
        "x": 2936,
        "y": 152,
        "width": 93,
        "height": 309
      }
    },
    {
      "source": 1,
      "x": 2710,
      "y": 967,
      "width": 90,
      "height": 291,
      "kind": "chip",
      "code": "1D",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.435,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153 (5 pk in the parts list: 8B, 3D, 1D, 1C, 3C)",
      "found": {
        "x": 2709,
        "y": 969,
        "width": 92,
        "height": 290
      }
    },
    {
      "source": 1,
      "x": 2039,
      "y": 462,
      "width": 88,
      "height": 295,
      "kind": "chip",
      "code": "8B",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153 (5 pk in the parts list: 8B, 3D, 1D, 1C, 3C)",
      "found": {
        "x": 2038,
        "y": 481,
        "width": 86,
        "height": 283
      }
    },
    {
      "source": 1,
      "x": 2715,
      "y": 553,
      "width": 88,
      "height": 294,
      "kind": "chip",
      "code": "3D",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153 (5 pk in the parts list: 8B, 3D, 1D, 1C, 3C)",
      "found": {
        "x": 2713,
        "y": 587,
        "width": 83,
        "height": 246
      }
    },
    {
      "source": 1,
      "x": 2709,
      "y": 1377,
      "width": 90,
      "height": 291,
      "kind": "chip",
      "code": "1C",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.463,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153 (5 pk in the parts list: 8B, 3D, 1D, 1C, 3C)",
      "found": {
        "x": 2711,
        "y": 1415,
        "width": 86,
        "height": 222
      }
    },
    {
      "source": 1,
      "x": 3215,
      "y": 704,
      "width": 92,
      "height": 177,
      "kind": "chip",
      "code": "14C",
      "type": "7474",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.399,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, written 7474 (3 pk in the parts list: 8C, 10D, 14C)",
      "found": {
        "x": 3221,
        "y": 701,
        "width": 89,
        "height": 202
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3009,
      "y": 702,
      "width": 89,
      "height": 178,
      "kind": "chip",
      "code": "14C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.383,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, written 7474 (3 pk in the parts list: 8C, 10D, 14C)",
      "found": {
        "x": 3013,
        "y": 697,
        "width": 82,
        "height": 210
      }
    },
    {
      "source": 1,
      "x": 1693,
      "y": 400,
      "width": 77,
      "height": 190,
      "kind": "chip",
      "code": "8C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, written 7474 (3 pk in the parts list: 8C, 10D, 14C)",
      "found": {
        "x": 1690,
        "y": 399,
        "width": 81,
        "height": 205
      }
    },
    {
      "source": 1,
      "x": 3246,
      "y": 141,
      "width": 60,
      "height": 232,
      "kind": "chip",
      "code": "3B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.791,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8098 at the lower part; the upper part of 3B (pins 4, 10, 2, enable pin 1) (2 pk in the parts list: 3A, 3B)",
      "found": {
        "x": 3246,
        "y": 183,
        "width": 62,
        "height": 165
      }
    },
    {
      "source": 1,
      "x": 2711,
      "y": 618,
      "width": 93,
      "height": 217,
      "kind": "gate",
      "gate": "other",
      "code": "3D",
      "type": "74153",
      "readBy": "carried from chip box 16 at 3D, settled by a person",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the body of chip 3D found as a gate; 3D has its own chip box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2708,
      "y": 1332,
      "width": 84,
      "height": 148,
      "kind": "gate",
      "gate": "other",
      "code": "1C",
      "type": "74153",
      "readBy": "carried from chip box 17 at 1C, settled by a person",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the top of chip 1C found as a gate; 1C has its own chip box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2379,
      "y": 22,
      "width": 92,
      "height": 57,
      "kind": "gate",
      "gate": "buffer",
      "type": "7407",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the page border above 16B, no symbol here",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3248,
      "y": 430,
      "width": 67,
      "height": 78,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the lower part of 3B (8098) found as a gate; it has its own chip box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2917,
      "y": 905,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "12B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box followed by the inverter triangle: 7408 AND (1 pk in the parts list: 12B)",
      "found": {
        "x": 2917,
        "y": 905,
        "width": 64,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2255,
      "y": 1918,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "12B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.384,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box followed by the inverter triangle: 7408 AND (1 pk in the parts list: 12B)",
      "found": {
        "x": 2254,
        "y": 1917,
        "width": 64,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2948,
      "y": 374,
      "width": 66,
      "height": 63,
      "kind": "gate",
      "gate": "buffer",
      "code": "3A",
      "type": "7407",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.347,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "inside the body of chip 3A (8098), no gate here",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2035,
      "y": 830,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "7A",
      "type": "7407",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle and a second bar: 7407 open-collector buffer (1 pk in the parts list: 7A)",
      "found": {
        "x": 2050,
        "y": 830,
        "width": 62,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1359,
      "y": 575,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "5E",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.387,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "cross half and triangle half: 7432 OR (3 pk in the parts list: 5E, 3E, 1A)",
      "found": {
        "x": 1359,
        "y": 575,
        "width": 62,
        "height": 63
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1359,
      "y": 457,
      "width": 61,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "5E",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "cross half and triangle half: 7432 OR (3 pk in the parts list: 5E, 3E, 1A)",
      "found": {
        "x": 1359,
        "y": 454,
        "width": 61,
        "height": 64
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 949,
      "y": 162,
      "width": 60,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "7A",
      "type": "7407",
      "readBy": "a person, 2026-12-24",
      "score": 0.476,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle and a second bar: 7407 open-collector buffer (1 pk in the parts list: 7A)",
      "found": {
        "x": 948,
        "y": 163,
        "width": 60,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 970,
      "y": 1779,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "5E",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "cross half and triangle half: 7432 OR (3 pk in the parts list: 5E, 3E, 1A)",
      "found": {
        "x": 972,
        "y": 1778,
        "width": 60,
        "height": 63
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3069,
      "y": 570,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "12B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box followed by the inverter triangle: 7408 AND (1 pk in the parts list: 12B)",
      "found": {
        "x": 3054,
        "y": 576,
        "width": 63,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2037,
      "y": 302,
      "width": 61,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "type": "7407",
      "readBy": "a person, 2026-12-24",
      "score": 0.495,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle and a second bar: 7407 open-collector buffer (1 pk in the parts list: 7A)",
      "found": {
        "x": 2036,
        "y": 304,
        "width": 60,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 263,
      "y": 1567,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "5E",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "cross half and triangle half: 7432 OR (3 pk in the parts list: 5E, 3E, 1A)",
      "found": {
        "x": 263,
        "y": 1568,
        "width": 61,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 971,
      "y": 1543,
      "width": 61,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "3E",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.422,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "cross half and triangle half: 7432 OR (3 pk in the parts list: 5E, 3E, 1A)",
      "found": {
        "x": 971,
        "y": 1544,
        "width": 62,
        "height": 59
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1263,
      "y": 2200,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "1A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "cross half and triangle half: 7432 OR (3 pk in the parts list: 5E, 3E, 1A)",
      "found": {
        "x": 1264,
        "y": 2200,
        "width": 60,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1528,
      "y": 2217,
      "width": 59,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "1A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "cross half and triangle half: 7432 OR (3 pk in the parts list: 5E, 3E, 1A)",
      "found": {
        "x": 1528,
        "y": 2217,
        "width": 59,
        "height": 59
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1332,
      "y": 162,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "type": "7407",
      "readBy": "a person, 2026-12-24",
      "score": 0.54,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle and a second bar: 7407 open-collector buffer (1 pk in the parts list: 7A)",
      "found": {
        "x": 1332,
        "y": 169,
        "width": 60,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1380,
      "y": 2201,
      "width": 60,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "1A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.424,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "cross half and triangle half: 7432 OR (3 pk in the parts list: 5E, 3E, 1A)",
      "found": {
        "x": 1381,
        "y": 2205,
        "width": 60,
        "height": 58
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3253,
      "y": 380,
      "width": 57,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the lower part of 3B (8098) found as a gate; it has its own chip box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1332,
      "y": 309,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "7A",
      "type": "7407",
      "readBy": "a person, 2026-12-24",
      "score": 0.463,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle and a second bar: 7407 open-collector buffer (1 pk in the parts list: 7A)",
      "found": {
        "x": 1336,
        "y": 304,
        "width": 51,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 971,
      "y": 1657,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "3E",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "cross half and triangle half: 7432 OR (3 pk in the parts list: 5E, 3E, 1A)",
      "found": {
        "x": 974,
        "y": 1657,
        "width": 56,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 947,
      "y": 252,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 942,
        "y": 221,
        "width": 40,
        "height": 82
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2685,
      "y": 197,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; the parts list names 2 pk 7400 where the drawing shows three positions (10C, 8E, 12E)",
      "found": {
        "x": 2670,
        "y": 170,
        "width": 49,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1205,
      "y": 1720,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "3E",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.44,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "cross half and triangle half: 7432 OR (3 pk in the parts list: 5E, 3E, 1A)",
      "found": {
        "x": 1204,
        "y": 1719,
        "width": 50,
        "height": 63
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2949,
      "y": 439,
      "width": 59,
      "height": 52,
      "kind": "gate",
      "gate": "buffer",
      "code": "13B",
      "type": "7407",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "inside the body of chip 3A (8098), no gate here",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2035,
      "y": 930,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "7A",
      "type": "7407",
      "readBy": "a person, 2026-12-24",
      "score": 0.513,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle and a second bar: 7407 open-collector buffer (1 pk in the parts list: 7A)",
      "found": {
        "x": 2039,
        "y": 929,
        "width": 52,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 265,
      "y": 1359,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "12C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 12C)",
      "found": {
        "x": 247,
        "y": 1354,
        "width": 47,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 443,
      "y": 661,
      "width": 31,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.493,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; the parts list names 2 pk 7400 where the drawing shows three positions (10C, 8E, 12E)",
      "found": {
        "x": 434,
        "y": 663,
        "width": 48,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 327,
      "y": 602,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "gate": "nor",
      "code": "12C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 12C)",
      "found": {
        "x": 308,
        "y": 593,
        "width": 44,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2322,
      "y": 2180,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with the Schmitt edges, 2 inputs: 74132 (1 pk in the parts list: 18D)",
      "found": {
        "x": 2315,
        "y": 2148,
        "width": 38,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 2350,
      "y": 2297,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with the Schmitt edges, 2 inputs: 74132 (1 pk in the parts list: 18D)",
      "found": {
        "x": 2347,
        "y": 2294,
        "width": 38,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2685,
      "y": 286,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; the parts list names 2 pk 7400 where the drawing shows three positions (10C, 8E, 12E)",
      "found": {
        "x": 2672,
        "y": 263,
        "width": 45,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2438,
      "y": 2195,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.38,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with the Schmitt edges, 2 inputs: 74132 (1 pk in the parts list: 18D)",
      "found": {
        "x": 2436,
        "y": 2191,
        "width": 36,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1088,
      "y": 1603,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "3E",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "cross half and triangle half: 7432 OR (3 pk in the parts list: 5E, 3E, 1A)",
      "found": {
        "x": 1087,
        "y": 1607,
        "width": 46,
        "height": 53
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1944,
      "y": 1136,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "12E",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.429,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; the parts list names 2 pk 7400 where the drawing shows three positions (10C, 8E, 12E)",
      "found": {
        "x": 1946,
        "y": 1144,
        "width": 39,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1532,
      "y": 1634,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "8E",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; the parts list names 2 pk 7400 where the drawing shows three positions (10C, 8E, 12E)",
      "found": {
        "x": 1521,
        "y": 1618,
        "width": 41,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 829,
      "y": 647,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; the parts list names 2 pk 7400 where the drawing shows three positions (10C, 8E, 12E)",
      "found": {
        "x": 820,
        "y": 628,
        "width": 38,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1145,
      "y": 2201,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "12E",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; the parts list names 2 pk 7400 where the drawing shows three positions (10C, 8E, 12E)",
      "found": {
        "x": 1137,
        "y": 2206,
        "width": 36,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1295,
      "y": 1161,
      "width": 63,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "1A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.497,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "cross half and triangle half: 7432 OR (3 pk in the parts list: 5E, 3E, 1A)",
      "found": {
        "x": 1295,
        "y": 1165,
        "width": 45,
        "height": 50
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 317,
      "y": 2300,
      "width": 36,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 315,
        "y": 2299,
        "width": 40,
        "height": 56
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1297,
      "y": 1001,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.483,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 1296,
        "y": 1001,
        "width": 37,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 761,
      "y": 2213,
      "width": 33,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.467,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 760,
        "y": 2213,
        "width": 37,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2170,
      "y": 1827,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.495,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with the Schmitt edges, 2 inputs: 74132 (1 pk in the parts list: 18D)",
      "found": {
        "x": 2169,
        "y": 1824,
        "width": 33,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1816,
      "y": 1173,
      "width": 44,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the pin numbers and upper edge of the 12E gate that already has its box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1532,
      "y": 1341,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "8E",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; the parts list names 2 pk 7400 where the drawing shows three positions (10C, 8E, 12E)",
      "found": {
        "x": 1532,
        "y": 1342,
        "width": 34,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 319,
      "y": 2213,
      "width": 36,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.578,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 319,
        "y": 2213,
        "width": 38,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1205,
      "y": 1898,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "12C",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.611,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 12C)",
      "found": {
        "x": 1205,
        "y": 1898,
        "width": 33,
        "height": 64
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2033,
      "y": 1195,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "12D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 2034,
        "y": 1195,
        "width": 34,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 3247,
      "y": 584,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "12C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.566,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 12C)",
      "found": {
        "x": 3246,
        "y": 583,
        "width": 33,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1532,
      "y": 1428,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "8E",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; the parts list names 2 pk 7400 where the drawing shows three positions (10C, 8E, 12E)",
      "found": {
        "x": 1529,
        "y": 1431,
        "width": 34,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 320,
      "y": 2032,
      "width": 35,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 320,
        "y": 2034,
        "width": 37,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 761,
      "y": 2301,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 760,
        "y": 2302,
        "width": 37,
        "height": 56
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1826,
      "y": 1194,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "12E",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.43,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; the parts list names 2 pk 7400 where the drawing shows three positions (10C, 8E, 12E)",
      "found": {
        "x": 1826,
        "y": 1203,
        "width": 39,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1205,
      "y": 2020,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 1205,
        "y": 2021,
        "width": 35,
        "height": 59
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 678,
      "y": 1305,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "12D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 678,
        "y": 1305,
        "width": 34,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2213,
      "y": 510,
      "width": 32,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 2214,
        "y": 512,
        "width": 39,
        "height": 52
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 762,
      "y": 2127,
      "width": 33,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.569,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 762,
        "y": 2128,
        "width": 38,
        "height": 52
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1182,
      "y": 693,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "12D",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.625,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 1182,
        "y": 693,
        "width": 34,
        "height": 58
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 320,
      "y": 2123,
      "width": 35,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.576,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 319,
        "y": 2124,
        "width": 37,
        "height": 53
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2537,
      "y": 437,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "12D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.598,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 2537,
        "y": 438,
        "width": 35,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1002,
      "y": 1426,
      "width": 34,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "12D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.628,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 1002,
        "y": 1428,
        "width": 35,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1532,
      "y": 1546,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "8E",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.382,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; the parts list names 2 pk 7400 where the drawing shows three positions (10C, 8E, 12E)",
      "found": {
        "x": 1529,
        "y": 1551,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 762,
      "y": 2035,
      "width": 32,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.503,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 5B, 5A, 12D)",
      "found": {
        "x": 761,
        "y": 2036,
        "width": 34,
        "height": 53
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2558,
      "y": 2212,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "12E",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.401,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; the parts list names 2 pk 7400 where the drawing shows three positions (10C, 8E, 12E)",
      "found": {
        "x": 2557,
        "y": 2215,
        "width": 33,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1693,
      "y": 148,
      "width": 77,
      "height": 176,
      "kind": "chip",
      "code": "8C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, written 7474 (3 pk in the parts list: 8C, 10D, 14C)"
    },
    {
      "source": 1,
      "x": 1683,
      "y": 690,
      "width": 90,
      "height": 153,
      "kind": "chip",
      "code": "10D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, written 7474 (3 pk in the parts list: 8C, 10D, 14C)"
    },
    {
      "source": 1,
      "x": 1680,
      "y": 932,
      "width": 90,
      "height": 175,
      "kind": "chip",
      "code": "10D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, written 7474 (3 pk in the parts list: 8C, 10D, 14C)"
    },
    {
      "source": 1,
      "x": 3250,
      "y": 378,
      "width": 58,
      "height": 118,
      "kind": "chip",
      "code": "3B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "written 8098; the lower part of 3B (pins 12, 14, enable pin 15) (2 pk in the parts list: 3A, 3B)"
    },
    {
      "source": 1,
      "x": 3012,
      "y": 1172,
      "width": 150,
      "height": 90,
      "kind": "chip",
      "code": "17A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "optocoupler, written TIXL113 (2 pk in the parts list: 17A, 18C); TIXL113 has no catalogue file, type left empty"
    },
    {
      "source": 1,
      "x": 1547,
      "y": 1963,
      "width": 148,
      "height": 90,
      "kind": "chip",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "optocoupler, written TIXL113 (2 pk in the parts list: 17A, 18C); TIXL113 has no catalogue file, type left empty"
    },
    {
      "source": 1,
      "x": 1962,
      "y": 1903,
      "width": 149,
      "height": 94,
      "kind": "chip",
      "code": "18B",
      "type": "MCT2",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "optocoupler, written MCT2 (2 pk in the parts list: 18B, 19A)"
    },
    {
      "source": 1,
      "x": 2115,
      "y": 2253,
      "width": 132,
      "height": 62,
      "kind": "chip",
      "code": "19A",
      "type": "MCT2",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "optocoupler, written MCT2 (2 pk in the parts list: 18B, 19A)"
    },
    {
      "source": 1,
      "x": 150,
      "y": 165,
      "width": 95,
      "height": 118,
      "kind": "chip",
      "code": "11A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "switch block 11A, levers 1 to 4 (TTN3 to TTN0); not a chip, no type"
    },
    {
      "source": 1,
      "x": 2243,
      "y": 150,
      "width": 95,
      "height": 205,
      "kind": "chip",
      "code": "11A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "switch block 11A, levers 5 to 8 (inputs of 16B); not a chip, no type"
    },
    {
      "source": 1,
      "x": 145,
      "y": 828,
      "width": 125,
      "height": 150,
      "kind": "chip",
      "code": "1E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "switch block 1E, levers 1 to 6 (IDENT0 to IDENT5); not a chip, no type"
    },
    {
      "source": 1,
      "x": 1890,
      "y": 270,
      "width": 60,
      "height": 119,
      "kind": "gate",
      "code": "8D",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: and-or-invert; AND-OR gate, two 2-input AND parts: 7450 (1 pk in the parts list: 8D)"
    },
    {
      "source": 1,
      "x": 1888,
      "y": 800,
      "width": 60,
      "height": 117,
      "kind": "gate",
      "code": "8D",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: and-or-invert; AND-OR gate, two 2-input AND parts: 7450 (1 pk in the parts list: 8D)"
    }
  ]
}
