{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 13,
    "modified": "2027-01-02T01:17:22Z"
  },
  "sheet": {
    "id": "4A09",
    "title": "PARALLEL BYTE OUTPUT",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 126
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: TYPES NOT ON THE DRAWING: 13C, 13D, 15D, 16E, 18B, 15B, 3D, 3C, 5E, 3E, 9C, 19C, 1D, 16C, 18D, 19E, 11C carry no type on the page and the page has no parts list. Their types are taken from the chip prints already stored with the old component-side photo in the card file (read there by an AI reader, not by this reading), placed by board position: the 36 photo chips sort into the rows A-E and columns 1-19 and every one of the 36 positions is a position code on this drawing. Every pin number printed at these symbols fits the catalogue file of the type (7486 1,2-3 4,5-6 9,10-8 12,13-11; 7425 1,2,4,5 with strobe 3 to 6 and 9,10,12,13 with strobe 11 to 8; 7404/7414 1-2 3-4 5-6 9-8 11-10 13-12; 74132/7408/7432/7438 1,2-3 4,5-6 9,10-8 12,13-11; 7410 1,2,13-12 and 3,4,5-6; 7451 1,13,9,10-8 and 2,3,4,5-6; 7474 and 74123 as printed in the boxes). The symbol shapes agree: 15B and 16E carry the extra bar under the symbol (7414 and 74132 have hysteresis inputs), 9C is the pointed double-line symbol. The photo was not looked at again in this reading.\nsheet 1: 5B: the type text in the box reads 809 and a smudged last digit (the card file says the same and types it 8098). Written 8098.\nsheet 1: 2A, 3B, 13A, 17A are each drawn in two places, 19E and 1D each as two halves in two places; no box is given on their part lines.\nsheet 1: Connector: catalog/connectors/nord10-io-card-backplane.json is used. No supply pin of the plug (0-3, 96-99) is drawn on this page, so nothing on the page disagrees with that file; every bus circle drawn is in 6-55 and every cable circle in 56-95.\nsheet 1: THE U SIGN: a small U standing on a dot of a line, and the same sign upside down hanging under a dot. At circle 75 the U carries a plus sign and the text 560 ohm, and the upside-down sign ends in a ground symbol with the text 680 ohm: so the U is a resistor up to plus and the upside-down sign a resistor down. Each sign is written as one resistor. Type R = no value is printed at that sign.\nsheet 1: Resistors with no value printed (type R): R-7B-2 to R-7B-7 (only the first U of that column carries 1K), R-1B-1 (a drawn resistor box to a supply bar, no text) and R-1B-2 to R-1B-8 (U signs), R-12B-1 to R-12B-6 (the U and upside-down signs at circles 59, 60, 61), R-15B-3 and R-15B-4 (at circle 95, with a plus sign and a ground symbol but no values).\nsheet 1: C-13C-1 and C-11D-1: the page prints 4700 at each with no unit. The value is not settled by the drawing, so the type is C (a capacitor with no value). OPEN: the unit of 4700.\nsheet 1: Pin 1 of every resistor is the end written first below (the supply or driver end is said per part), pin 2 the other; the drawing prints no resistor or capacitor pin numbers. Capacitors: pin 1 the signal end, pin 2 the ground end (C-1D-1: pin 1 at 1D pin 14; C-1D-2: pin 1 at 1D pin 6). No capacitor has a polarity mark.\nsheet 1: Gate kinds: 13C, 5E, 3E, 11C are the box with a middle line and an equals-like mark (exclusive OR), written other because the format has no exclusive-OR kind. 13D is the crossed box with four inputs and a fifth wire into the bottom (the strobe, pins 3 and 11), written other. 8A and 10B are each drawn as one block with a diagonal, six numbered pairs. No gate lines are written for the three-state drivers 8097 and 8098 (blocks 17A, 13A, 6A, 15A, 4A, 3B, 5B, 2A).\nsheet 1: 18B/3 (inputs 2 and 1, output 3, in IDENT CONTROL): the code printed in this symbol reads 16 B, with the same 6 as in the three 16 E symbols and unlike the 8 in the three other 18 B symbols. The photo chip list in the card file has no chip at position 16B, and 18B (7408) has exactly this gate free (the other three symbols use 4,5-6, 13,12-11 and 10,9-8). It is written as a gate of 18B and its three pins are on the inferred line. OPEN: whether the drawing means 16B.\nsheet 1: 7D: eight levers numbered 1-8 at their right ends. Left ends all on one rail that goes down to a ground symbol and to 7C pin 7. Right end of lever 1 = 7C pin 2, 2 = pin 4, 3 = pin 6, 4 = pin 11, 5 = pin 13, 6 = pin 15, 7 = 13C pin 1, 8 = 13C pin 13. All eight levers are drawn open.\nsheet 1: 7D, 1B and 7B: the drawing prints lever numbers only (7B: SS1-SS7), no pin numbers of the switch blocks. The pins are placed by the catalogue rule (lever k = pin k and pin 2n+1-k), pin k on the left end; which end of a lever is which pin is NOT read. All switch pins are on the inferred line for that reason.\nsheet 1: The names DV2 to DV9 (level digit 0) are printed at the left end of the eight switch lines of 7D, where each line leaves the ground rail. They cannot name the rail (eight names on one wire); whether each names the line from the lever to the comparator is not settled by the drawing, so those lines are named after their pins (7C_2 ... 13C_13). OPEN.\nsheet 1: 1k pull-ups at 7D: a full 1K resistor to a supply bar is drawn only on the line of 7C pin 2. Each of the other seven switch lines (7C pins 4, 6, 11, 13, 15 and 13C pins 1, 13) has a dot with a short stub upward at the same x, and no resistor drawn. OPEN: whether each stub stands for a 1K pull-up of its own. No part is written for them.\nsheet 1: The lead of R-7C-1 crosses the BA2 line (7C pin 1) with no dot: not joined. The BA lines cross the switch box and the ground rail with no dot.\nsheet 1: Supply bars: the top ends of R-7C-1, R-7C-2, R-15B-1, R-1B-1 and the far ends of R-1D-1 and R-1D-2 are bare bars with no text; no bar on this page carries a text. They are written on +5V as inferred: each of these resistors pulls a logic line up (7C pin 9 is an open-collector output in the catalogue; switch lines to ground; the timing resistor of a 74123), and +5V is the only positive supply this plug has in the connector file. The U signs with a plus sign (circles 75 and 95) and the U signs with no mark are written on +5V the same way, also inferred.\nsheet 1: 13D pin 3 (strobe of the first half) and 19A pin 1 carry the letter H. All wire ends marked H on the page are one net H; nothing on the page shows what holds H high. OPEN.\nsheet 1: 19A: the outputs 2Y0, 2Y1, 2Y2 are short stubs with the names printed in the box and no pin numbers; the pins 9, 10, 11 on the nc line come from those names and the 74155 catalogue file.\nsheet 1: DEQL: 13D pin 6 goes to 16E pin 5 direct and through 100 ohm to 16E pin 4, with 470 pF from pin 4 to ground (50-80ns printed under it).\nsheet 1: INGRANT (circle 9) and OUTGRANT (circle 8), both with level digit 0, are joined by one wire with nothing else on it. The net is named INGRANT~, the name at the end the grant comes in.\nsheet 1: 17A pin 15 goes to a ground symbol; 19A pin 15 carries the text GND.\nsheet 1: Every BD input line (circles 10-30) has a dot just before the inverter with a small hook going up and to the right that ends open. It is not a part and joins nothing; what it stands for is not known. OPEN.\nsheet 1: 1E: only pins 1, 9, 13, 12, 14, 15 are printed. Four more stubs are drawn on each side with no numbers and nothing on them; the pins 3, 4, 6, 11 (inputs) and 2, 5, 7, 10 (outputs) on the nc line are the ones left over in the 74174 catalogue file. Which stub is which pin is not read.\nsheet 1: The second inputs of all eight exclusive-OR gates (5E pins 10, 5, 2, 13 and 3E pins 13, 10, 5, 2) are on one rail from 3D pin 8; 3D pin 9 ends at the name DOP with level digit 0.\nsheet 1: The wires from 5D and 1E to the first inputs of the exclusive-OR gates cross that rail with no dot.\nsheet 1: 5C: one stub on each side at the top with no number and nothing on it; the pins 4 (input) and 5 (output) on the nc line are the ones left over in the 74174 catalogue file.\nsheet 1: 7B: seven levers named SS1-SS7. Left ends all on one rail that ends at the text GND. Right end of SS1 = the line 10B pin 8 - 6A pin 2 (HAS), SS2 = 10B pin 12 - 6A pin 4 (SOP), SS3 = 10B pin 4 - 6A pin 6 (DOP), SS4 = 10B pin 10 - 6A pin 10 (ROP), SS5 = 10B pin 2 - 6A pin 12 (FOP), SS6 = 10B pin 6 - 6A pin 14 (I1P), SS7 = the line SXB, which has a U sign and no other driver on the page. All seven levers are drawn open.\nsheet 1: Each of the six lines from 10B has a U sign on a dot at the 10B end (R-7B-1 to R-7B-6; 1K is printed at the first only) and a net-label diamond below the dot with the name under it: HAS (level digit 1), SOP, DOP, ROP, FOP, I1P (level digit 0). SXB has the U sign R-7B-7.\nsheet 1: I1P is written as printed: a letter I, the digit 1 and a P, both at 10B pin 6 and at 13C pin 9.\nsheet 1: SR (level 0) goes to 13A pin 15, to 5B pins 1 and 15 and on down to 6A pins 1 and 15.\nsheet 1: 9D: the name INT (level digit 1) is printed on the wire into pin 14, which goes on by dots to pins 2 and 5 and round the corner to pin 11, and again at the diamond on the output pin 9: one net, the selector holds itself. The ground wire to pin 13 and the wires to pins 3 and 6 cross that rail with no dot.\nsheet 1: 9D pin 1 = INIDENT (circle 7), pin 15 to a ground symbol; the INIDENT wire crosses the pin 15 wire with no dot and goes on to 19C pin 5.\nsheet 1: OUT IDENT is printed with a gap at circle 6; written OUTIDENT~. The text at circle 23 is read BCON with level digit 0, the text at circle 15 BIN with level digit 0.\nsheet 1: 9D pin 12 goes to 16E pin 12 direct and through 100 ohm to 16E pin 13 with 680 pF to ground (70-100ns); 9D pin 7 goes to 9C pin 1 direct and through 100 ohm to 9C pin 2 with 1 nF to ground (70-100ns).\nsheet 1: 1B: eight levers numbered 1-8 at their right ends. Left ends all on one rail that goes down to a ground symbol. Right end of lever 1 = 2A pin 2, 2 = pin 4, 3 = pin 6, 4 = pin 10, 5 = 3B pin 2, 6 = pin 4, 7 = pin 6, 8 = pin 10. All eight levers are drawn open.\nsheet 1: The names ID0 to ID7 (level digit 1) are printed at the left end of the eight switch lines of 1B, at the ground rail, the same way as DV2-DV9 at 7D. The lines are named after their pins. OPEN, as at 7D.\nsheet 1: Pull-ups at 1B: lever 1's line has a drawn resistor up to a supply bar (R-1B-1, no value); each of the other seven lines has a U sign on a dot (R-1B-2 to R-1B-8).\nsheet 1: 1D first half (80-120 us printed in the box): A = pin 1 from 18B pin 6 (the same wire carries the diamond CLEAR, level 0); B = pin 2 on H, and the H wire goes on round the box to pin 3 at the bottom. 10 nF between pins 14 and 15, 33K from pin 15 to a supply bar. Q-bar pin 4 = INIT level 0, Q pin 13 = INIT level 1.\nsheet 1: TEST: 15B pin 6 through 100 ohm to 15B pin 9, with 1 uF from pin 9 to ground (50-70 us printed). The TEST wire (level 1) has a dot: up to 16C pin 5 and on to 15D pin 13.\nsheet 1: XBUSY: each of the circles 59 (XB2), 60 (XB1), 61 (XB0), level digit 1, has a dot with a U sign above (R-12B-1, -2, -3) and an upside-down sign below (R-12B-4, -5, -6), then a diamond. The far ends of these six signs carry no plus sign, no ground symbol and no value, so they are on the open line.\nsheet 1: GND TERMINALS is printed as a list, 94-92-90-88-86-84-82-80-78-76-74-72-70-68-66-64-62, with no circles and no wires; the seventeen pins are written on GND from that list.\nsheet 1: Circle 95 = RDY level 1, with a U sign with a plus sign above (R-15B-3) and an upside-down sign to a ground symbol below (R-15B-4), no values. Circle 75 = STS level 0, with U, plus sign and 560 ohm (R-15B-5) and the upside-down sign to a ground symbol with 680 ohm (R-15B-6).\nsheet 1: Names at the circles: STR, DA7-DA0, FUN1-FUN3 with level digit 1; MODA, MODB, INI with level digit 0.\nsheet 1: 17A pin 1, 15A pins 1 and 15 are on one wire to a ground symbol; 2A pin 15 and 13A pin 1 each go to a ground symbol.\nsheet 1: 18D: two three-input gates cross-coupled: 18D pin 12 to pin 3, pin 6 to pin 2. The page prints, with an arrow at pin 12: This signal is not always = RFT1.\nsheet 1: The wire from 18D pin 6 has dots to 15D pin 11, to 19C pin 10 and down to the diamond RFT level 0 (STATUS3). The wire from 19E pin 6 (INTEN level 0, STATUS0) goes up to 19C pin 9; it crosses the RFT wire with no dot and does not meet the wire up to 15D pin 11 (checked in close-up).\nsheet 1: DMA BUSY is printed with a gap at circle 56 (level digit 0); written DMA_BUSY~.\nsheet 1: 19E first half: PR pin 4 on H, D pin 2, CK pin 3, CLR pin 1, Q-bar pin 6. Its Q output has the letter Q in the box and no wire or number.\nsheet 1: 19E second half: PR pin 10 from 16C pin 8, D pin 12 to a ground symbol, CK pin 11 = ACTEND level 0, CLR pin 13 from 13D pin 8. Q pin 9 has a dot: up to 15D pin 9 and down and across to 1D pin 10. Q-bar pin 8 = ACT level 0; its wire crosses the pin 9 wire with no dot (checked in close-up), then a dot: up and across through 100 ohm to 11D pin 15 with 4700 to ground (300-500ns).\nsheet 1: 1D second half (8-12 us printed in the box): A = pin 9 = HAS, B = pin 10, pin 11 on H; 1 nF between pins 6 and 7, 33K from pin 7 to a supply bar; Q-bar pin 12 = ACTEND level 0. Its Q output has the letter Q in the box and no wire or number.\nsheet 1: 13D second half: pin 9 = READY level 0; pins 10, 12, 13 joined on INIT level 1; the strobe pin 11 comes up from a dot on the HAS wire.\nsheet 1: 11D: only the half 2G (pin 14, to a ground symbol), 2C (pin 15), 2Y0-2Y3 (pins 9, 10, 11, 12) and the selects B (pin 3) and A (pin 13) are printed. The other half is two stubs on the left and four on the right with no numbers and nothing on them; the pins 1, 2 and 4, 5, 6, 7 on the nc line are the ones left over in the 74155 catalogue file.\nsheet 1: FOP level 0 runs up a rail to 11C pins 10, 5 and 12; the wires from 11D pins 11 and 12 cross that rail with no dot.\nsheet 1: STROBE level 1 at 11C pin 3 has a second name under it in brackets: (FUNC0 level 1). ACTIVE has (STATUS 2) under it.\nsheet 1: 12B: 1G pin 1 to a ground symbol, 2G pin 15 = SXB level 0; pins 12 and 13 joined on XB2.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 11D.1 11D.2 11D.4 11D.5 11D.6 11D.7 19A.10 19A.11 19A.9 1E.10 1E.11 1E.2 1E.3 1E.4 1E.5 1E.6 1E.7 5C.4 5C.5\nOPEN, pins not settled from the drawing (left out of every net): R-12B-1.1 R-12B-2.1 R-12B-3.1 R-12B-4.2 R-12B-5.2 R-12B-6.2"
  },
  "parts": [
    {
      "ref": "10A",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1E",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19A",
      "type": "74155",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7404",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7416",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "8097",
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
      "ref": "11D",
      "type": "74155",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "7414",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "7451",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16E",
      "type": "74132",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19E",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "SW-DIP-8",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3E",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5E",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "SW-DIP-7",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "7D",
      "type": "SW-DIP-8",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-11D-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-13C-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-15B-1",
      "type": "C",
      "confidence": "read",
      "value": "1UF",
      "page": "1"
    },
    {
      "ref": "C-16E-1",
      "type": "C",
      "confidence": "read",
      "value": "470PF",
      "page": "1"
    },
    {
      "ref": "C-16E-2",
      "type": "C",
      "confidence": "read",
      "value": "680PF",
      "page": "1"
    },
    {
      "ref": "C-1D-1",
      "type": "C",
      "confidence": "read",
      "value": "10NF",
      "page": "1"
    },
    {
      "ref": "C-1D-2",
      "type": "C",
      "confidence": "read",
      "value": "1NF",
      "page": "1"
    },
    {
      "ref": "C-9C-1",
      "type": "C",
      "confidence": "read",
      "value": "1NF",
      "page": "1"
    },
    {
      "ref": "R-11D-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-12B-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12B-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12B-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12B-4",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12B-5",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12B-6",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-13C-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-15B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-15B-2",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-15B-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-15B-4",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-15B-5",
      "type": "R",
      "confidence": "read",
      "value": "560OHM",
      "page": "1"
    },
    {
      "ref": "R-15B-6",
      "type": "R",
      "confidence": "read",
      "value": "680OHM",
      "page": "1"
    },
    {
      "ref": "R-16E-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-16E-2",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-1B-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-1B-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-1B-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-1B-4",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-1B-5",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-1B-6",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-1B-7",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-1B-8",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-1D-1",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-1D-2",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-7B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-7B-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-7B-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-7B-4",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-7B-5",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-7B-6",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-7B-7",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-7C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-7C-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-9C-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "13C/3",
      "part": "13C",
      "kind": "other",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "13C/11",
      "part": "13C",
      "kind": "other",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "13C/8",
      "part": "13C",
      "kind": "other",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13C/6",
      "part": "13C",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13D/6",
      "part": "13D",
      "kind": "other",
      "inputs": [
        2,
        4,
        1,
        5,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13D/8",
      "part": "13D",
      "kind": "other",
      "inputs": [
        9,
        10,
        12,
        13,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15D/2",
      "part": "15D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "15D/4",
      "part": "15D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "15D/10",
      "part": "15D",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "15D/6",
      "part": "15D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "15D/8",
      "part": "15D",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15D/12",
      "part": "15D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "16E/6",
      "part": "16E",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16E/11",
      "part": "16E",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16E/3",
      "part": "16E",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "18B/11",
      "part": "18B",
      "kind": "and",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18B/3",
      "part": "18B",
      "kind": "and",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "18B/6",
      "part": "18B",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18B/8",
      "part": "18B",
      "kind": "and",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15B/2",
      "part": "15B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "15B/12",
      "part": "15B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "15B/6",
      "part": "15B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "15B/8",
      "part": "15B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15B/4",
      "part": "15B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "15B/10",
      "part": "15B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "3D/2",
      "part": "3D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "3D/4",
      "part": "3D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "3D/6",
      "part": "3D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3D/12",
      "part": "3D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "3D/8",
      "part": "3D",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3D/10",
      "part": "3D",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "3C/6",
      "part": "3C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3C/4",
      "part": "3C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "3C/2",
      "part": "3C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "3C/12",
      "part": "3C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "3C/10",
      "part": "3C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "3C/8",
      "part": "3C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5E/8",
      "part": "5E",
      "kind": "other",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5E/6",
      "part": "5E",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5E/3",
      "part": "5E",
      "kind": "other",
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
      "kind": "other",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "3E/11",
      "part": "3E",
      "kind": "other",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "3E/8",
      "part": "3E",
      "kind": "other",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3E/6",
      "part": "3E",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3E/3",
      "part": "3E",
      "kind": "other",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "9C/6",
      "part": "9C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "9C/3",
      "part": "9C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "9C/11",
      "part": "9C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "19C/6",
      "part": "19C",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "19C/3",
      "part": "19C",
      "kind": "or",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "19C/8",
      "part": "19C",
      "kind": "or",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18D/12",
      "part": "18D",
      "kind": "nand",
      "inputs": [
        1,
        13,
        2
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "18D/6",
      "part": "18D",
      "kind": "nand",
      "inputs": [
        3,
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16C/8",
      "part": "16C",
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
      "id": "16C/6",
      "part": "16C",
      "kind": "and-or-invert",
      "inputs": [
        4,
        5,
        3,
        2
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11C/3",
      "part": "11C",
      "kind": "other",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11C/11",
      "part": "11C",
      "kind": "other",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "11C/6",
      "part": "11C",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11C/8",
      "part": "11C",
      "kind": "other",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/2",
      "part": "8A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "8A/10",
      "part": "8A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8A/4",
      "part": "8A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/12",
      "part": "8A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "10B/8",
      "part": "10B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10B/12",
      "part": "10B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "10B/4",
      "part": "10B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10B/10",
      "part": "10B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10B/2",
      "part": "10B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "10B/6",
      "part": "10B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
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
          "at": "7C.1",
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
          "at": "7C.3",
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
          "at": "7C.5",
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
          "at": "7C.10",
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
          "at": "7C.12",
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
          "at": "7C.14",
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
          "at": "13C.2",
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
          "at": "13C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_2",
      "active": "none",
      "pins": [
        {
          "at": "7C.2",
          "confidence": "read"
        },
        {
          "at": "7D.16",
          "confidence": "inferred"
        },
        {
          "at": "R-7C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_4",
      "active": "none",
      "pins": [
        {
          "at": "7C.4",
          "confidence": "read"
        },
        {
          "at": "7D.15",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "7C_6",
      "active": "none",
      "pins": [
        {
          "at": "7C.6",
          "confidence": "read"
        },
        {
          "at": "7D.14",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "7C_11",
      "active": "none",
      "pins": [
        {
          "at": "7C.11",
          "confidence": "read"
        },
        {
          "at": "7D.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "7C_13",
      "active": "none",
      "pins": [
        {
          "at": "7C.13",
          "confidence": "read"
        },
        {
          "at": "7D.12",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "7C_15",
      "active": "none",
      "pins": [
        {
          "at": "7C.15",
          "confidence": "read"
        },
        {
          "at": "7D.11",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "13C_1",
      "active": "none",
      "pins": [
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "7D.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "13C_13",
      "active": "none",
      "pins": [
        {
          "at": "13C.13",
          "confidence": "read"
        },
        {
          "at": "7D.9",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "7D.1",
          "confidence": "inferred"
        },
        {
          "at": "7D.2",
          "confidence": "inferred"
        },
        {
          "at": "7D.3",
          "confidence": "inferred"
        },
        {
          "at": "7D.4",
          "confidence": "inferred"
        },
        {
          "at": "7D.5",
          "confidence": "inferred"
        },
        {
          "at": "7D.6",
          "confidence": "inferred"
        },
        {
          "at": "7D.7",
          "confidence": "inferred"
        },
        {
          "at": "7D.8",
          "confidence": "inferred"
        },
        {
          "at": "7C.7",
          "confidence": "read"
        },
        {
          "at": "C-16E-1.2",
          "confidence": "read"
        },
        {
          "at": "17A.15",
          "confidence": "read"
        },
        {
          "at": "19A.15",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "inferred"
        },
        {
          "at": "7B.2",
          "confidence": "inferred"
        },
        {
          "at": "7B.3",
          "confidence": "inferred"
        },
        {
          "at": "7B.4",
          "confidence": "inferred"
        },
        {
          "at": "7B.5",
          "confidence": "inferred"
        },
        {
          "at": "7B.6",
          "confidence": "inferred"
        },
        {
          "at": "7B.7",
          "confidence": "inferred"
        },
        {
          "at": "9D.13",
          "confidence": "read"
        },
        {
          "at": "9D.15",
          "confidence": "read"
        },
        {
          "at": "C-16E-2.2",
          "confidence": "read"
        },
        {
          "at": "C-9C-1.2",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "inferred"
        },
        {
          "at": "1B.2",
          "confidence": "inferred"
        },
        {
          "at": "1B.3",
          "confidence": "inferred"
        },
        {
          "at": "1B.4",
          "confidence": "inferred"
        },
        {
          "at": "1B.5",
          "confidence": "inferred"
        },
        {
          "at": "1B.6",
          "confidence": "inferred"
        },
        {
          "at": "1B.7",
          "confidence": "inferred"
        },
        {
          "at": "1B.8",
          "confidence": "inferred"
        },
        {
          "at": "C-15B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-13C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-15B-4.2",
          "confidence": "read"
        },
        {
          "at": "R-15B-6.2",
          "confidence": "read"
        },
        {
          "at": "17A.1",
          "confidence": "read"
        },
        {
          "at": "15A.1",
          "confidence": "read"
        },
        {
          "at": "15A.15",
          "confidence": "read"
        },
        {
          "at": "2A.15",
          "confidence": "read"
        },
        {
          "at": "13A.1",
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
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "19E.12",
          "confidence": "read"
        },
        {
          "at": "11D.14",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "C-11D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-7C-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-7C-2.1",
          "confidence": "inferred"
        },
        {
          "at": "R-15B-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-7B-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-7B-2.1",
          "confidence": "inferred"
        },
        {
          "at": "R-7B-3.1",
          "confidence": "inferred"
        },
        {
          "at": "R-7B-4.1",
          "confidence": "inferred"
        },
        {
          "at": "R-7B-5.1",
          "confidence": "inferred"
        },
        {
          "at": "R-7B-6.1",
          "confidence": "inferred"
        },
        {
          "at": "R-7B-7.1",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-2.1",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-3.1",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-4.1",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-5.1",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-6.1",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-7.1",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-8.1",
          "confidence": "inferred"
        },
        {
          "at": "R-1D-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-15B-3.1",
          "confidence": "inferred"
        },
        {
          "at": "R-15B-5.1",
          "confidence": "inferred"
        },
        {
          "at": "R-1D-2.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "MATCH",
      "active": "high",
      "pins": [
        {
          "at": "7C.9",
          "confidence": "read"
        },
        {
          "at": "R-7C-2.2",
          "confidence": "read"
        },
        {
          "at": "15D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_2",
      "active": "none",
      "pins": [
        {
          "at": "15D.2",
          "confidence": "read"
        },
        {
          "at": "13D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_3",
      "active": "none",
      "pins": [
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "13D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_11",
      "active": "none",
      "pins": [
        {
          "at": "13C.11",
          "confidence": "read"
        },
        {
          "at": "13D.4",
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
          "at": "13D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "13D.3",
          "confidence": "read"
        },
        {
          "at": "19A.1",
          "confidence": "read"
        },
        {
          "at": "1D.2",
          "confidence": "read"
        },
        {
          "at": "1D.3",
          "confidence": "read"
        },
        {
          "at": "19E.4",
          "confidence": "read"
        },
        {
          "at": "1D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEQL",
      "active": "high",
      "pins": [
        {
          "at": "13D.6",
          "confidence": "read"
        },
        {
          "at": "16E.5",
          "confidence": "read"
        },
        {
          "at": "R-16E-1.1",
          "confidence": "read"
        },
        {
          "at": "18B.2",
          "confidence": "inferred"
        },
        {
          "at": "9D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16E_4",
      "active": "none",
      "pins": [
        {
          "at": "R-16E-1.2",
          "confidence": "read"
        },
        {
          "at": "16E.4",
          "confidence": "read"
        },
        {
          "at": "C-16E-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16E_6",
      "active": "none",
      "pins": [
        {
          "at": "16E.6",
          "confidence": "read"
        },
        {
          "at": "19A.2",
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
          "at": "19A.3",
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
          "at": "17A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A0",
      "active": "low",
      "printed": "A0~",
      "pins": [
        {
          "at": "17A.13",
          "confidence": "read"
        },
        {
          "at": "19A.13",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "INT10",
      "active": "low",
      "printed": "INT10~",
      "pins": [
        {
          "at": "19A.14",
          "confidence": "read"
        },
        {
          "at": "19C.8",
          "confidence": "read"
        },
        {
          "at": "15D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RQIDENT",
      "active": "low",
      "printed": "RQIDENT~",
      "pins": [
        {
          "at": "19A.12",
          "confidence": "read"
        },
        {
          "at": "15D.3",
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
          "at": "19A.7",
          "confidence": "read"
        },
        {
          "at": "15B.13",
          "confidence": "read"
        },
        {
          "at": "19E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR",
      "active": "low",
      "printed": "SR~",
      "pins": [
        {
          "at": "19A.6",
          "confidence": "read"
        },
        {
          "at": "13A.15",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "5B.15",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "6A.15",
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
          "at": "18B.13",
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
          "at": "19A.4",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "4A.15",
          "confidence": "read"
        },
        {
          "at": "3B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMACT",
      "active": "low",
      "printed": "DMACT~",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "R-15B-1.2",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        },
        {
          "at": "15B.1",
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
          "at": "18B.11",
          "confidence": "read"
        },
        {
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "1E.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMACT",
      "active": "high",
      "pins": [
        {
          "at": "15B.2",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CW",
      "active": "high",
      "pins": [
        {
          "at": "15B.12",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "16E.2",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INGRANT",
      "active": "low",
      "printed": "INGRANT~",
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
      "name": "BD0",
      "active": "low",
      "printed": "BD0~",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "3D.1",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "read"
        },
        {
          "at": "2A.3",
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
          "at": "3D.3",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "2A.5",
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
          "at": "3D.5",
          "confidence": "read"
        },
        {
          "at": "4A.7",
          "confidence": "read"
        },
        {
          "at": "5B.3",
          "confidence": "read"
        },
        {
          "at": "2A.7",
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
          "at": "3D.13",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "13A.13",
          "confidence": "read"
        },
        {
          "at": "2A.9",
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
          "at": "3C.5",
          "confidence": "read"
        },
        {
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "3B.3",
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
          "at": "3C.3",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        },
        {
          "at": "5B.5",
          "confidence": "read"
        },
        {
          "at": "3B.5",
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
          "at": "3C.1",
          "confidence": "read"
        },
        {
          "at": "3B.11",
          "confidence": "read"
        },
        {
          "at": "5B.7",
          "confidence": "read"
        },
        {
          "at": "3B.7",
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
          "at": "3C.13",
          "confidence": "read"
        },
        {
          "at": "3B.13",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "3B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD8",
      "active": "low",
      "printed": "BD8~",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "3C.11",
          "confidence": "read"
        },
        {
          "at": "5B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD9",
      "active": "low",
      "printed": "BD9~",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "3C.9",
          "confidence": "read"
        },
        {
          "at": "5B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D0",
      "active": "high",
      "pins": [
        {
          "at": "3D.2",
          "confidence": "read"
        },
        {
          "at": "5D.3",
          "confidence": "read"
        },
        {
          "at": "19E.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D1",
      "active": "high",
      "pins": [
        {
          "at": "3D.4",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D2",
      "active": "high",
      "pins": [
        {
          "at": "3D.6",
          "confidence": "read"
        },
        {
          "at": "5D.6",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D3",
      "active": "high",
      "pins": [
        {
          "at": "3D.12",
          "confidence": "read"
        },
        {
          "at": "5D.14",
          "confidence": "read"
        },
        {
          "at": "5C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D4",
      "active": "high",
      "pins": [
        {
          "at": "3C.6",
          "confidence": "read"
        },
        {
          "at": "5D.11",
          "confidence": "read"
        },
        {
          "at": "16E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D5",
      "active": "high",
      "pins": [
        {
          "at": "3C.4",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D6",
      "active": "high",
      "pins": [
        {
          "at": "3C.2",
          "confidence": "read"
        },
        {
          "at": "1E.13",
          "confidence": "read"
        },
        {
          "at": "5C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D7",
      "active": "high",
      "pins": [
        {
          "at": "3C.12",
          "confidence": "read"
        },
        {
          "at": "1E.14",
          "confidence": "read"
        },
        {
          "at": "5C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D8",
      "active": "high",
      "pins": [
        {
          "at": "3C.10",
          "confidence": "read"
        },
        {
          "at": "5C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D9",
      "active": "high",
      "pins": [
        {
          "at": "3C.8",
          "confidence": "read"
        },
        {
          "at": "5C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLEAR",
      "active": "low",
      "printed": "CLEAR~",
      "pins": [
        {
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "1E.1",
          "confidence": "read"
        },
        {
          "at": "5C.1",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "18B.6",
          "confidence": "read"
        },
        {
          "at": "1D.1",
          "confidence": "read"
        },
        {
          "at": "18B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_2",
      "active": "none",
      "pins": [
        {
          "at": "5D.2",
          "confidence": "read"
        },
        {
          "at": "5E.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_5",
      "active": "none",
      "pins": [
        {
          "at": "5D.5",
          "confidence": "read"
        },
        {
          "at": "5E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_7",
      "active": "none",
      "pins": [
        {
          "at": "5D.7",
          "confidence": "read"
        },
        {
          "at": "5E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_15",
      "active": "none",
      "pins": [
        {
          "at": "5D.15",
          "confidence": "read"
        },
        {
          "at": "3E.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_10",
      "active": "none",
      "pins": [
        {
          "at": "5D.10",
          "confidence": "read"
        },
        {
          "at": "5E.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_12",
      "active": "none",
      "pins": [
        {
          "at": "5D.12",
          "confidence": "read"
        },
        {
          "at": "3E.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1E_12",
      "active": "none",
      "pins": [
        {
          "at": "1E.12",
          "confidence": "read"
        },
        {
          "at": "3E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1E_15",
      "active": "none",
      "pins": [
        {
          "at": "1E.15",
          "confidence": "read"
        },
        {
          "at": "3E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3D_8",
      "active": "none",
      "pins": [
        {
          "at": "3D.8",
          "confidence": "read"
        },
        {
          "at": "5E.10",
          "confidence": "read"
        },
        {
          "at": "5E.5",
          "confidence": "read"
        },
        {
          "at": "5E.2",
          "confidence": "read"
        },
        {
          "at": "3E.13",
          "confidence": "read"
        },
        {
          "at": "5E.13",
          "confidence": "read"
        },
        {
          "at": "3E.10",
          "confidence": "read"
        },
        {
          "at": "3E.5",
          "confidence": "read"
        },
        {
          "at": "3E.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DOP",
      "active": "low",
      "printed": "DOP~",
      "pins": [
        {
          "at": "3D.9",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        },
        {
          "at": "R-7B-3.2",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "inferred"
        },
        {
          "at": "6A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT0",
      "active": "high",
      "pins": [
        {
          "at": "5E.8",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "15A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT1",
      "active": "high",
      "pins": [
        {
          "at": "5E.6",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT2",
      "active": "high",
      "pins": [
        {
          "at": "5E.3",
          "confidence": "read"
        },
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "15A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT3",
      "active": "high",
      "pins": [
        {
          "at": "3E.11",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "15A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT4",
      "active": "high",
      "pins": [
        {
          "at": "5E.11",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "15A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT5",
      "active": "high",
      "pins": [
        {
          "at": "3E.8",
          "confidence": "read"
        },
        {
          "at": "4A.14",
          "confidence": "read"
        },
        {
          "at": "15A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT6",
      "active": "high",
      "pins": [
        {
          "at": "3E.6",
          "confidence": "read"
        },
        {
          "at": "3B.12",
          "confidence": "read"
        },
        {
          "at": "17A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DAT7",
      "active": "high",
      "pins": [
        {
          "at": "3E.3",
          "confidence": "read"
        },
        {
          "at": "3B.14",
          "confidence": "read"
        },
        {
          "at": "17A.4",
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
          "at": "13A.12",
          "confidence": "read"
        },
        {
          "at": "19E.6",
          "confidence": "read"
        },
        {
          "at": "19C.9",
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
          "at": "13A.14",
          "confidence": "read"
        },
        {
          "at": "18D.6",
          "confidence": "read"
        },
        {
          "at": "18D.2",
          "confidence": "read"
        },
        {
          "at": "15D.11",
          "confidence": "read"
        },
        {
          "at": "19C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "5C.10",
          "confidence": "read"
        },
        {
          "at": "16C.5",
          "confidence": "read"
        },
        {
          "at": "15D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODEA",
      "active": "high",
      "pins": [
        {
          "at": "5C.2",
          "confidence": "read"
        },
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODEB",
      "active": "high",
      "pins": [
        {
          "at": "5C.15",
          "confidence": "read"
        },
        {
          "at": "5B.10",
          "confidence": "read"
        },
        {
          "at": "2A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FUNCA",
      "active": "high",
      "pins": [
        {
          "at": "5C.12",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "12B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FUNCB",
      "active": "high",
      "pins": [
        {
          "at": "5C.7",
          "confidence": "read"
        },
        {
          "at": "5B.14",
          "confidence": "read"
        },
        {
          "at": "11D.3",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACTIVE",
      "active": "high",
      "pins": [
        {
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "12B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS",
      "active": "high",
      "pins": [
        {
          "at": "5B.4",
          "confidence": "read"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD10",
      "active": "low",
      "printed": "BD10~",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "6A.3",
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
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "6A.5",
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
          "at": "8A.5",
          "confidence": "read"
        },
        {
          "at": "6A.7",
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
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "6A.9",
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
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "6A.11",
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
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_2",
      "active": "none",
      "pins": [
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "10A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_10",
      "active": "none",
      "pins": [
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_6",
      "active": "none",
      "pins": [
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_4",
      "active": "none",
      "pins": [
        {
          "at": "8A.4",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_8",
      "active": "none",
      "pins": [
        {
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "10A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_12",
      "active": "none",
      "pins": [
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_15",
      "active": "none",
      "pins": [
        {
          "at": "10A.15",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_10",
      "active": "none",
      "pins": [
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_5",
      "active": "none",
      "pins": [
        {
          "at": "10A.5",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_12",
      "active": "none",
      "pins": [
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_7",
      "active": "none",
      "pins": [
        {
          "at": "10A.7",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_2",
      "active": "none",
      "pins": [
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "10B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HAS",
      "active": "high",
      "pins": [
        {
          "at": "10B.8",
          "confidence": "read"
        },
        {
          "at": "R-7B-1.2",
          "confidence": "read"
        },
        {
          "at": "7B.14",
          "confidence": "inferred"
        },
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "13D.11",
          "confidence": "read"
        },
        {
          "at": "1D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SOP",
      "active": "low",
      "printed": "SOP~",
      "pins": [
        {
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "R-7B-2.2",
          "confidence": "read"
        },
        {
          "at": "7B.13",
          "confidence": "inferred"
        },
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROP",
      "active": "low",
      "printed": "ROP~",
      "pins": [
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "R-7B-4.2",
          "confidence": "read"
        },
        {
          "at": "7B.11",
          "confidence": "inferred"
        },
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "13C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FOP",
      "active": "low",
      "printed": "FOP~",
      "pins": [
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "R-7B-5.2",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "inferred"
        },
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "11C.12",
          "confidence": "read"
        },
        {
          "at": "11C.5",
          "confidence": "read"
        },
        {
          "at": "11C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "I1P",
      "active": "low",
      "printed": "I1P~",
      "pins": [
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "R-7B-6.2",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "inferred"
        },
        {
          "at": "6A.14",
          "confidence": "read"
        },
        {
          "at": "13C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SXB",
      "active": "low",
      "printed": "SXB~",
      "pins": [
        {
          "at": "7B.8",
          "confidence": "inferred"
        },
        {
          "at": "R-7B-7.2",
          "confidence": "read"
        },
        {
          "at": "12B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT",
      "active": "high",
      "pins": [
        {
          "at": "9D.14",
          "confidence": "read"
        },
        {
          "at": "9D.2",
          "confidence": "read"
        },
        {
          "at": "9D.5",
          "confidence": "read"
        },
        {
          "at": "9D.11",
          "confidence": "read"
        },
        {
          "at": "9D.9",
          "confidence": "read"
        },
        {
          "at": "19C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_3",
      "active": "none",
      "pins": [
        {
          "at": "18B.3",
          "confidence": "inferred"
        },
        {
          "at": "9D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_4",
      "active": "none",
      "pins": [
        {
          "at": "15D.4",
          "confidence": "read"
        },
        {
          "at": "9D.10",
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
          "at": "9D.1",
          "confidence": "read"
        },
        {
          "at": "19C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_12",
      "active": "none",
      "pins": [
        {
          "at": "9D.12",
          "confidence": "read"
        },
        {
          "at": "16E.12",
          "confidence": "read"
        },
        {
          "at": "R-16E-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16E_13",
      "active": "none",
      "pins": [
        {
          "at": "R-16E-2.2",
          "confidence": "read"
        },
        {
          "at": "16E.13",
          "confidence": "read"
        },
        {
          "at": "C-16E-2.1",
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
          "at": "16E.11",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "3B.1",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_4",
      "active": "none",
      "pins": [
        {
          "at": "9D.4",
          "confidence": "read"
        },
        {
          "at": "9C.5",
          "confidence": "read"
        },
        {
          "at": "9C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BIN",
      "active": "low",
      "printed": "BIN~",
      "pins": [
        {
          "at": "9C.6",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_7",
      "active": "none",
      "pins": [
        {
          "at": "9D.7",
          "confidence": "read"
        },
        {
          "at": "9C.1",
          "confidence": "read"
        },
        {
          "at": "R-9C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9C_2",
      "active": "none",
      "pins": [
        {
          "at": "R-9C-1.2",
          "confidence": "read"
        },
        {
          "at": "9C.2",
          "confidence": "read"
        },
        {
          "at": "C-9C-1.1",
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
          "at": "9C.3",
          "confidence": "read"
        },
        {
          "at": "P.23",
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
          "at": "19C.6",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_2",
      "active": "none",
      "pins": [
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "1B.16",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_4",
      "active": "none",
      "pins": [
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "1B.15",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_6",
      "active": "none",
      "pins": [
        {
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "1B.14",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-3.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_10",
      "active": "none",
      "pins": [
        {
          "at": "2A.10",
          "confidence": "read"
        },
        {
          "at": "1B.13",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-4.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_2",
      "active": "none",
      "pins": [
        {
          "at": "3B.2",
          "confidence": "read"
        },
        {
          "at": "1B.12",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-5.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_4",
      "active": "none",
      "pins": [
        {
          "at": "3B.4",
          "confidence": "read"
        },
        {
          "at": "1B.11",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-6.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_6",
      "active": "none",
      "pins": [
        {
          "at": "3B.6",
          "confidence": "read"
        },
        {
          "at": "1B.10",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-7.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_10",
      "active": "none",
      "pins": [
        {
          "at": "3B.10",
          "confidence": "read"
        },
        {
          "at": "1B.9",
          "confidence": "inferred"
        },
        {
          "at": "R-1B-8.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMCL",
      "active": "low",
      "printed": "BMCL~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16E_3",
      "active": "none",
      "pins": [
        {
          "at": "16E.3",
          "confidence": "read"
        },
        {
          "at": "18B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_14",
      "active": "none",
      "pins": [
        {
          "at": "1D.14",
          "confidence": "read"
        },
        {
          "at": "C-1D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_15",
      "active": "none",
      "pins": [
        {
          "at": "1D.15",
          "confidence": "read"
        },
        {
          "at": "C-1D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-1D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INIT",
      "active": "low",
      "printed": "INIT~",
      "pins": [
        {
          "at": "1D.4",
          "confidence": "read"
        },
        {
          "at": "18D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INIT",
      "active": "high",
      "pins": [
        {
          "at": "1D.13",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        },
        {
          "at": "3D.11",
          "confidence": "read"
        },
        {
          "at": "13D.10",
          "confidence": "read"
        },
        {
          "at": "13D.12",
          "confidence": "read"
        },
        {
          "at": "13D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INIP",
      "active": "low",
      "printed": "INIP~",
      "pins": [
        {
          "at": "13C.8",
          "confidence": "read"
        },
        {
          "at": "13A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMAINIT",
      "active": "low",
      "printed": "DMAINIT~",
      "pins": [
        {
          "at": "3D.10",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RACT",
      "active": "low",
      "printed": "RACT~",
      "pins": [
        {
          "at": "15B.5",
          "confidence": "read"
        },
        {
          "at": "18D.5",
          "confidence": "read"
        },
        {
          "at": "15D.8",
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
          "at": "R-15B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_9",
      "active": "none",
      "pins": [
        {
          "at": "R-15B-2.2",
          "confidence": "read"
        },
        {
          "at": "C-15B-1.1",
          "confidence": "read"
        },
        {
          "at": "15B.9",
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
          "at": "16C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_12",
      "active": "none",
      "pins": [
        {
          "at": "15D.12",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDY",
      "active": "low",
      "printed": "RDY~",
      "pins": [
        {
          "at": "19C.2",
          "confidence": "read"
        },
        {
          "at": "15B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XRDY",
      "active": "low",
      "printed": "XRDY~",
      "pins": [
        {
          "at": "19C.1",
          "confidence": "read"
        },
        {
          "at": "12B.9",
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
          "at": "R-13C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_4",
      "active": "none",
      "pins": [
        {
          "at": "R-13C-1.2",
          "confidence": "read"
        },
        {
          "at": "C-13C-1.1",
          "confidence": "read"
        },
        {
          "at": "13C.4",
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
          "at": "16C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READY",
      "active": "low",
      "printed": "READY~",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "18D.13",
          "confidence": "read"
        },
        {
          "at": "18D.1",
          "confidence": "read"
        },
        {
          "at": "13D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XB2",
      "active": "high",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "R-12B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-12B-4.1",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XB1",
      "active": "high",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "R-12B-2.2",
          "confidence": "read"
        },
        {
          "at": "R-12B-5.1",
          "confidence": "read"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XB0",
      "active": "high",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "R-12B-3.2",
          "confidence": "read"
        },
        {
          "at": "R-12B-6.1",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDY",
      "active": "high",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "R-15B-3.2",
          "confidence": "read"
        },
        {
          "at": "R-15B-4.1",
          "confidence": "read"
        },
        {
          "at": "15B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STS",
      "active": "low",
      "printed": "STS~",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "R-15B-5.2",
          "confidence": "read"
        },
        {
          "at": "R-15B-6.1",
          "confidence": "read"
        },
        {
          "at": "15B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STROBE",
      "active": "high",
      "pins": [
        {
          "at": "17A.6",
          "confidence": "read"
        },
        {
          "at": "11C.3",
          "confidence": "read"
        },
        {
          "at": "12B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STR",
      "active": "high",
      "pins": [
        {
          "at": "17A.7",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA7",
      "active": "high",
      "pins": [
        {
          "at": "17A.5",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA6",
      "active": "high",
      "pins": [
        {
          "at": "17A.3",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA5",
      "active": "high",
      "pins": [
        {
          "at": "15A.3",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA4",
      "active": "high",
      "pins": [
        {
          "at": "15A.11",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA3",
      "active": "high",
      "pins": [
        {
          "at": "15A.9",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA2",
      "active": "high",
      "pins": [
        {
          "at": "15A.7",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA1",
      "active": "high",
      "pins": [
        {
          "at": "15A.5",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA0",
      "active": "high",
      "pins": [
        {
          "at": "15A.13",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODA",
      "active": "low",
      "printed": "MODA~",
      "pins": [
        {
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODB",
      "active": "low",
      "printed": "MODB~",
      "pins": [
        {
          "at": "2A.13",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INI",
      "active": "low",
      "printed": "INI~",
      "pins": [
        {
          "at": "13A.9",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FUNC1",
      "active": "high",
      "pins": [
        {
          "at": "13A.6",
          "confidence": "read"
        },
        {
          "at": "11C.11",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FUN1",
      "active": "high",
      "pins": [
        {
          "at": "13A.7",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FUNC2",
      "active": "high",
      "pins": [
        {
          "at": "13A.4",
          "confidence": "read"
        },
        {
          "at": "11C.6",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FUN2",
      "active": "high",
      "pins": [
        {
          "at": "13A.5",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FUNC3",
      "active": "high",
      "pins": [
        {
          "at": "13A.2",
          "confidence": "read"
        },
        {
          "at": "11C.8",
          "confidence": "read"
        },
        {
          "at": "12B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FUN3",
      "active": "high",
      "pins": [
        {
          "at": "13A.3",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_12",
      "active": "none",
      "pins": [
        {
          "at": "18D.12",
          "confidence": "read"
        },
        {
          "at": "18D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMA_BUSY",
      "active": "low",
      "printed": "DMA_BUSY~",
      "pins": [
        {
          "at": "15D.10",
          "confidence": "read"
        },
        {
          "at": "P.56",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_6",
      "active": "none",
      "pins": [
        {
          "at": "15D.6",
          "confidence": "read"
        },
        {
          "at": "9C.12",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BI10",
      "active": "low",
      "printed": "BI10~",
      "pins": [
        {
          "at": "9C.11",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_8",
      "active": "none",
      "pins": [
        {
          "at": "18B.8",
          "confidence": "read"
        },
        {
          "at": "19E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_8",
      "active": "none",
      "pins": [
        {
          "at": "16C.8",
          "confidence": "read"
        },
        {
          "at": "19E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACTEND",
      "active": "low",
      "printed": "ACTEND~",
      "pins": [
        {
          "at": "19E.11",
          "confidence": "read"
        },
        {
          "at": "1D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_8",
      "active": "none",
      "pins": [
        {
          "at": "13D.8",
          "confidence": "read"
        },
        {
          "at": "19E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19E_9",
      "active": "none",
      "pins": [
        {
          "at": "19E.9",
          "confidence": "read"
        },
        {
          "at": "15D.9",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACT",
      "active": "low",
      "printed": "ACT~",
      "pins": [
        {
          "at": "19E.8",
          "confidence": "read"
        },
        {
          "at": "R-11D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_15",
      "active": "none",
      "pins": [
        {
          "at": "R-11D-1.2",
          "confidence": "read"
        },
        {
          "at": "C-11D-1.1",
          "confidence": "read"
        },
        {
          "at": "11D.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_6",
      "active": "none",
      "pins": [
        {
          "at": "1D.6",
          "confidence": "read"
        },
        {
          "at": "C-1D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_7",
      "active": "none",
      "pins": [
        {
          "at": "1D.7",
          "confidence": "read"
        },
        {
          "at": "C-1D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-1D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_9",
      "active": "none",
      "pins": [
        {
          "at": "11D.9",
          "confidence": "read"
        },
        {
          "at": "11C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_10",
      "active": "none",
      "pins": [
        {
          "at": "11D.10",
          "confidence": "read"
        },
        {
          "at": "11C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_11",
      "active": "none",
      "pins": [
        {
          "at": "11D.11",
          "confidence": "read"
        },
        {
          "at": "11C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_12",
      "active": "none",
      "pins": [
        {
          "at": "11D.12",
          "confidence": "read"
        },
        {
          "at": "11C.9",
          "confidence": "read"
        }
      ]
    }
  ],
  "connectors": [
    {
      "ref": "P",
      "catalog": "nord10-io-card-backplane",
      "use": "the circled numbers: bus pins 6-55 and the card's own cable pins 56-95 (DEVICE CONNECTION, XBUSY, DMA lines, GND TERMINALS)"
    }
  ],
  "board": {
    "number": "1109",
    "partNumber": "322366",
    "title": "Parallel Byte Output",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Parallel byte output. Using interrupt level 10. Upto two interface cards can be installed. PARALLEL BYTE OUTPUT",
    "printVersion": "C",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "C",
        "eco": "0"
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
        "text": "IDENT (position B1), binary inverted value (missing entries are illegal) InterfaceIDENTSW8SW7SW6SW5SW4SW3SW2SW1"
      },
      {
        "text": "Functions (position B7), binary value ValueSW8SW7SW6SW5SW4SW3SW2SW1Comment"
      },
      {
        "text": "First device number (position E7), binary value * 4 (missing entries are illegal) InterfaceDEVNOSW8SW7SW6SW5SW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1109-parallel-byte-output-files/sources/4A09-p126.png",
      "title": "4A09 PARALLEL BYTE OUTPUT (book page 126)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 126,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "1109-parallel-byte-output-files/photos/322366-component-side-C-old.jpg",
      "side": "component",
      "version": "C",
      "variant": "old",
      "caption": "Component side, PCB version C, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read",
        "quote": "picture nd-322366-1.jpg on the board's page"
      },
      "chips": [
        {
          "x": 307,
          "y": 444,
          "width": 117,
          "height": 381,
          "code": "2?",
          "print": "DM74368N DM8098N 7613",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2312,
          "y": 444,
          "width": 109,
          "height": 378,
          "code": "17?",
          "print": "DM74367N DM8097N 613",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2450,
          "y": 889,
          "width": 100,
          "height": 329,
          "code": "18?",
          "print": "DM7408N 549",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2045,
          "y": 447,
          "width": 109,
          "height": 378,
          "code": "15?",
          "print": "DM74367N DM8097N 613",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 845,
          "y": 480,
          "width": 120,
          "height": 325,
          "code": "6?",
          "print": "P246 DM74367N DM8097N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box covered half the chip - Claude, 2026-12-23"
        },
        {
          "x": 445,
          "y": 900,
          "width": 115,
          "height": 385,
          "code": "3?",
          "print": "DM74368N DM8098N 7612",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 717,
          "y": 898,
          "width": 114,
          "height": 375,
          "code": "5?",
          "print": "DM74368N DM8098N 7613",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1650,
          "y": 1005,
          "width": 105,
          "height": 335,
          "code": "12?",
          "print": "SN74153N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box covered part of the chip - Claude, 2026-12-23"
        },
        {
          "x": 1385,
          "y": 980,
          "width": 110,
          "height": 335,
          "code": "10?",
          "print": "SN7416N F 7536",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box covered part of the chip - Claude, 2026-12-23"
        },
        {
          "x": 2585,
          "y": 1334,
          "width": 100,
          "height": 321,
          "code": "19?",
          "print": "DM7432N 548",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2585,
          "y": 2209,
          "width": 109,
          "height": 344,
          "code": "19?",
          "print": "SN7474N 7449",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 580,
          "y": 445,
          "width": 115,
          "height": 385,
          "print": "DM74368N DM8098N 7612",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1115,
          "y": 450,
          "width": 110,
          "height": 340,
          "print": "DM7404N 425",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1380,
          "y": 450,
          "width": 110,
          "height": 380,
          "print": "DM74174N 604",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1775,
          "y": 455,
          "width": 115,
          "height": 375,
          "print": "DM74367N DM8097N 613",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 2570,
          "y": 445,
          "width": 120,
          "height": 380,
          "print": "DM74155N 432",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 2040,
          "y": 895,
          "width": 115,
          "height": 335,
          "print": "SN7414N F 7602",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 440,
          "y": 1340,
          "width": 120,
          "height": 335,
          "print": "DM7404N 425",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 715,
          "y": 1335,
          "width": 120,
          "height": 380,
          "print": "DM74174N 604",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 985,
          "y": 1510,
          "width": 115,
          "height": 380,
          "print": "DM8160N 609",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1255,
          "y": 1510,
          "width": 110,
          "height": 335,
          "print": "SN7438N F 7610",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1520,
          "y": 1510,
          "width": 110,
          "height": 340,
          "print": "S 7513 N7486A",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1785,
          "y": 1510,
          "width": 115,
          "height": 340,
          "print": "S 7513 N7486A",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 2175,
          "y": 1335,
          "width": 120,
          "height": 335,
          "print": "DM7451N 311",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 160,
          "y": 1800,
          "width": 130,
          "height": 345,
          "print": "PORTUGAL 8001X SN74123N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 440,
          "y": 1800,
          "width": 125,
          "height": 325,
          "print": "DM7404N 425",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 715,
          "y": 1800,
          "width": 120,
          "height": 380,
          "print": "DM74174N 604",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1240,
          "y": 2070,
          "width": 120,
          "height": 335,
          "print": "74S157N 5A 8217",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 2045,
          "y": 1775,
          "width": 115,
          "height": 335,
          "print": "DM7404N 425",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 2440,
          "y": 1770,
          "width": 115,
          "height": 340,
          "print": "SN7410N F 7527",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 160,
          "y": 2230,
          "width": 130,
          "height": 400,
          "print": "DM74174N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, print faint - Claude, 2026-12-23"
        },
        {
          "x": 440,
          "y": 2225,
          "width": 120,
          "height": 330,
          "print": "S 7520 N7486A",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 715,
          "y": 2215,
          "width": 120,
          "height": 375,
          "print": "S 7520 N7486A",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1505,
          "y": 2040,
          "width": 125,
          "height": 390,
          "print": "DM74153N 432",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, print faint - Claude, 2026-12-23"
        },
        {
          "x": 1785,
          "y": 2040,
          "width": 115,
          "height": 340,
          "print": "SN7425N F 7606",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 2180,
          "y": 2215,
          "width": 120,
          "height": 345,
          "print": "SN74132N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, print faint - Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1109-parallel-byte-output-files/photos/322366-solder-side-C-old.jpg",
      "side": "solder",
      "version": "C",
      "variant": "old",
      "caption": "Solder side, PCB version C, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read",
        "quote": "picture nd-322366-2.jpg on the board's page"
      }
    },
    {
      "file": "1109-parallel-byte-output-files/photos/322366-component-side-C-new.jpg",
      "side": "component",
      "version": "C",
      "variant": "new",
      "caption": "Component side, PCB version C, new",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read",
        "quote": "picture nd-322366-3.jpg on the board's page"
      },
      "chips": [
        {
          "x": 230,
          "y": 301,
          "width": 142,
          "height": 119,
          "code": "2?",
          "state": "rejected",
          "comment": "capacitor and resistors, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 270,
          "y": 435,
          "width": 120,
          "height": 380,
          "code": "3?",
          "print": "DM74368N DM8098N",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "print worn - Claude, 2026-12-23"
        },
        {
          "x": 645,
          "y": 437,
          "width": 562,
          "height": 372,
          "code": "7?",
          "state": "rejected",
          "comment": "one box over three chips - Claude, 2026-12-23"
        },
        {
          "x": 405,
          "y": 885,
          "width": 120,
          "height": 385,
          "code": "4?",
          "print": "DM74368N DM8098N",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "print worn - Claude, 2026-12-23"
        },
        {
          "x": 258,
          "y": 1264,
          "width": 397,
          "height": 380,
          "code": "3?",
          "state": "rejected",
          "comment": "box over a resistor pack and part of a chip - Claude, 2026-12-23"
        },
        {
          "x": 258,
          "y": 1645,
          "width": 218,
          "height": 108,
          "code": "2?",
          "state": "rejected",
          "comment": "resistors, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 115,
          "y": 1800,
          "width": 125,
          "height": 340,
          "code": "1?",
          "print": "P209 DM74123N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 400,
          "y": 1775,
          "width": 120,
          "height": 330,
          "code": "3?",
          "print": "MALAYSIA SN7404N 227B",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 105,
          "y": 2220,
          "width": 135,
          "height": 400,
          "code": "1?",
          "print": "047P DM74174N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1850,
          "y": 295,
          "width": 559,
          "height": 122,
          "code": "16?",
          "state": "rejected",
          "comment": "resistors and edge fingers, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 2410,
          "y": 295,
          "width": 210,
          "height": 122,
          "code": "19?",
          "state": "rejected",
          "comment": "capacitor, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 1700,
          "y": 470,
          "width": 120,
          "height": 330,
          "code": "13?",
          "print": "P209 DM74367N DM8097N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1960,
          "y": 475,
          "width": 125,
          "height": 335,
          "code": "15?",
          "print": "P209 DM74367N DM8097N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1975,
          "y": 900,
          "width": 115,
          "height": 330,
          "code": "15?",
          "print": "023P DM7414N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2240,
          "y": 470,
          "width": 115,
          "height": 335,
          "code": "16?",
          "print": "P209 DM74367N DM8097N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2319,
          "y": 471,
          "width": 170,
          "height": 568,
          "code": "18?",
          "state": "rejected",
          "comment": "bare board between two chips - Claude, 2026-12-23"
        },
        {
          "x": 2370,
          "y": 900,
          "width": 115,
          "height": 330,
          "code": "18?",
          "print": "MALAYSIA SN7408N 227A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 125,
          "y": 480,
          "width": 147,
          "height": 383,
          "code": "1?",
          "state": "rejected",
          "comment": "resistors and bare board, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 1446,
          "y": 517,
          "width": 122,
          "height": 190,
          "code": "11?",
          "state": "rejected",
          "comment": "bare board, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 670,
          "y": 900,
          "width": 125,
          "height": 375,
          "code": "6?",
          "print": "047P DM74368N DM8098N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1335,
          "y": 985,
          "width": 105,
          "height": 335,
          "code": "10?",
          "print": "SN7416N 8105 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 920,
          "y": 1510,
          "width": 125,
          "height": 380,
          "code": "8?",
          "print": "DM8160N",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "print faint - Claude, 2026-12-23"
        },
        {
          "x": 1595,
          "y": 1005,
          "width": 105,
          "height": 335,
          "code": "12?",
          "print": "P212 DM74153N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2505,
          "y": 1340,
          "width": 115,
          "height": 335,
          "code": "19?",
          "print": "EL SALVADOR 8010X SN7432N",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2105,
          "y": 1340,
          "width": 115,
          "height": 330,
          "code": "16?",
          "print": "SN7451N 8101 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2114,
          "y": 1529,
          "width": 153,
          "height": 136,
          "code": "16?",
          "state": "rejected",
          "comment": "half-chip box, the same chip as box 25 - Claude, 2026-12-23"
        },
        {
          "x": 1190,
          "y": 1510,
          "width": 115,
          "height": 335,
          "code": "9?",
          "print": "EL SALVADOR 227A SN7438N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1449,
          "y": 1492,
          "width": 403,
          "height": 375,
          "code": "12?",
          "state": "rejected",
          "comment": "one box over two chips - Claude, 2026-12-23"
        },
        {
          "x": 1950,
          "y": 1753,
          "width": 562,
          "height": 355,
          "code": "16?",
          "state": "rejected",
          "comment": "one box over two chips - Claude, 2026-12-23"
        },
        {
          "x": 2105,
          "y": 2220,
          "width": 120,
          "height": 345,
          "code": "16?",
          "print": "F 74132PC 8212 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1185,
          "y": 2060,
          "width": 115,
          "height": 340,
          "code": "9?",
          "print": "EL SALVADOR 231C SN74S157N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1574,
          "y": 2066,
          "width": 284,
          "height": 324,
          "code": "13?",
          "state": "rejected",
          "comment": "box over parts of two chips - Claude, 2026-12-23"
        },
        {
          "x": 2510,
          "y": 2230,
          "width": 115,
          "height": 340,
          "code": "19?",
          "print": "7474N 5A 8224",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 390,
          "y": 2220,
          "width": 115,
          "height": 340,
          "code": "3?",
          "print": "F 7486PC 7948 SINGAPORE",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 540,
          "y": 440,
          "width": 115,
          "height": 380,
          "print": "DM74368N DM8098N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder, print worn - Claude, 2026-12-23"
        },
        {
          "x": 805,
          "y": 465,
          "width": 115,
          "height": 335,
          "print": "P209 DM74367N DM8097N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1070,
          "y": 445,
          "width": 115,
          "height": 340,
          "print": "MALAYSIA SN7404N 227B",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1335,
          "y": 440,
          "width": 110,
          "height": 390,
          "print": "047P DM74174N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 2505,
          "y": 445,
          "width": 115,
          "height": 385,
          "print": "B8150 DM74155N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 405,
          "y": 1335,
          "width": 115,
          "height": 330,
          "print": "MALAYSIA SN7404N 227B",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 670,
          "y": 1335,
          "width": 120,
          "height": 360,
          "print": "047P DM74174N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1460,
          "y": 1510,
          "width": 115,
          "height": 340,
          "print": "SN7486N ENGLAND",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1720,
          "y": 1510,
          "width": 110,
          "height": 340,
          "print": "SN7486N ENGLAND",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1985,
          "y": 1780,
          "width": 120,
          "height": 330,
          "print": "MALAYSIA SN7404N 227B",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 2370,
          "y": 1780,
          "width": 115,
          "height": 340,
          "print": "SN7410N 8048 ENGLAND",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 665,
          "y": 1775,
          "width": 120,
          "height": 400,
          "print": "047P DM74174N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1455,
          "y": 2040,
          "width": 120,
          "height": 340,
          "print": "B8150 DM74155N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 1720,
          "y": 2040,
          "width": 110,
          "height": 340,
          "print": "EL SALVADOR 227X SN7425N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        },
        {
          "x": 660,
          "y": 2220,
          "width": 120,
          "height": 345,
          "print": "SN7486N ENGLAND",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "missed by the finder - Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1109-parallel-byte-output-files/photos/322366-solder-side-C-new.jpg",
      "side": "solder",
      "version": "C",
      "variant": "new",
      "caption": "Solder side, PCB version C, new",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
        "confidence": "read",
        "quote": "picture nd-322366-4.jpg on the board's page"
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "PARALLEL BYTE OUTPUT",
      "source": 1,
      "sheetNumber": "4A09"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2694,
      "y": 734,
      "width": 94,
      "height": 355,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.385
    },
    {
      "source": 1,
      "x": 411,
      "y": 1296,
      "width": 90,
      "height": 357,
      "kind": "chip",
      "ref": "9D",
      "by": "tool",
      "score": 0.74
    },
    {
      "source": 1,
      "x": 1817,
      "y": 205,
      "width": 94,
      "height": 358,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0.609
    },
    {
      "source": 1,
      "x": 525,
      "y": 208,
      "width": 92,
      "height": 535,
      "kind": "chip",
      "ref": "7C",
      "by": "tool",
      "score": 0.417
    },
    {
      "source": 1,
      "x": 2829,
      "y": 321,
      "width": 92,
      "height": 357,
      "kind": "chip",
      "ref": "5C",
      "by": "tool",
      "score": 0.648
    },
    {
      "source": 1,
      "x": 1819,
      "y": 734,
      "width": 91,
      "height": 357,
      "kind": "chip",
      "ref": "1E",
      "by": "tool",
      "score": 0.356
    },
    {
      "source": 1,
      "x": 994,
      "y": 724,
      "width": 91,
      "height": 296,
      "kind": "chip",
      "ref": "19A",
      "by": "tool",
      "score": 0.657
    },
    {
      "source": 1,
      "x": 2562,
      "y": 734,
      "width": 63,
      "height": 355,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 1,
      "x": 2354,
      "y": 203,
      "width": 62,
      "height": 362,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.363
    },
    {
      "source": 1,
      "x": 1260,
      "y": 1237,
      "width": 63,
      "height": 238,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.34
    },
    {
      "source": 1,
      "x": 2770,
      "y": 1555,
      "width": 63,
      "height": 122,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3183,
      "y": 732,
      "width": 64,
      "height": 355,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.352
    },
    {
      "source": 1,
      "x": 3157,
      "y": 1557,
      "width": 60,
      "height": 351,
      "kind": "chip",
      "ref": "15A",
      "by": "tool",
      "score": 0.306
    },
    {
      "source": 1,
      "x": 2297,
      "y": 1895,
      "width": 92,
      "height": 297,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.341
    },
    {
      "source": 1,
      "x": 2858,
      "y": 733,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.37
    },
    {
      "source": 1,
      "x": 3184,
      "y": 319,
      "width": 62,
      "height": 358,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0.657
    },
    {
      "source": 1,
      "x": 2770,
      "y": 1673,
      "width": 63,
      "height": 236,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0.411
    },
    {
      "source": 1,
      "x": 3036,
      "y": 143,
      "width": 62,
      "height": 122,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3156,
      "y": 1319,
      "width": 62,
      "height": 179,
      "kind": "chip",
      "ref": "17A",
      "by": "tool",
      "score": 0.591
    },
    {
      "source": 1,
      "x": 964,
      "y": 546,
      "width": 63,
      "height": 62,
      "kind": "chip",
      "ref": "17A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1259,
      "y": 1530,
      "width": 64,
      "height": 239,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0.796
    },
    {
      "source": 1,
      "x": 2087,
      "y": 941,
      "width": 62,
      "height": 121,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1674,
      "y": 1910,
      "width": 91,
      "height": 297,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 126,
        "sheetNumber": "4A09",
        "revision": "1109.C",
        "title": "PARALLEL BYTE OUTPUT",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "Tab 03 Logic Diagrams.pdf (kept outside the repository)",
        "pdfPage": 36,
        "sheetNumber": "4A09",
        "revision": "PARALLEL BYTE OUTPUT 1109.C",
        "confidence": "proven",
        "note": "a copy of the drawing in another document"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322366-1.jpg",
        "catalogueFile": "322366/322366-Component Side - PCB Version C old.jpg",
        "side": "component",
        "version": "C",
        "variant": "old",
        "caption": "Component side, PCB version C, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322366-2.jpg",
        "catalogueFile": "322366/322366-Solder Side - PCB Version C old.jpg",
        "side": "solder",
        "version": "C",
        "variant": "old",
        "caption": "Solder side, PCB version C, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322366-3.jpg",
        "catalogueFile": "322366/322366-Component Side - PCB Version C new.jpg",
        "side": "component",
        "version": "C",
        "variant": "new",
        "caption": "Component side, PCB version C, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322366-4.jpg",
        "catalogueFile": "322366/322366-Solder Side - PCB Version C new.jpg",
        "side": "solder",
        "version": "C",
        "variant": "new",
        "caption": "Solder side, PCB version C, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322366.html",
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
        "text": "Cards with only interrupt signal names (level inferred from the name): the drawing shows INT10 -> BI10 pin 27; DMA BUSY / DMACT signals; the catalogue says level 10",
        "source": "NORD-10 drawings book",
        "confidence": "inferred",
        "status": "level inferred from the interrupt signal name"
      },
      {
        "text": "DMA (proven from drawing notes): 1109 PARALLEL BYTE OUTPUT shows DMA BUSY / DMACT (proven names; how it does DMA unknown).",
        "source": "NORD-10 drawings book or ND-06.012.01, as the text says",
        "confidence": "proven"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 2694,
      "y": 734,
      "width": 94,
      "height": 355,
      "kind": "chip",
      "code": "10A",
      "type": "74174",
      "readBy": "a person, 2026-12-24",
      "score": 0.385,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "register; the type is written in the box",
      "found": {
        "x": 2696,
        "y": 708,
        "width": 92,
        "height": 403
      }
    },
    {
      "source": 1,
      "x": 411,
      "y": 1296,
      "width": 90,
      "height": 357,
      "kind": "chip",
      "code": "9D",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.74,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "selector; the type is written in the box",
      "found": {
        "x": 409,
        "y": 1269,
        "width": 91,
        "height": 402
      }
    },
    {
      "source": 1,
      "x": 1817,
      "y": 205,
      "width": 94,
      "height": 358,
      "kind": "chip",
      "code": "5D",
      "type": "74174",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.609,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "register; the type is written in the box",
      "found": {
        "x": 1820,
        "y": 193,
        "width": 93,
        "height": 387
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 525,
      "y": 208,
      "width": 92,
      "height": 535,
      "kind": "chip",
      "code": "7C",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0.417,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "comparator; the type is written in the box",
      "found": {
        "x": 530,
        "y": 245,
        "width": 80,
        "height": 441
      }
    },
    {
      "source": 1,
      "x": 2829,
      "y": 321,
      "width": 92,
      "height": 357,
      "kind": "chip",
      "code": "5C",
      "type": "74174",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.648,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "register; the type is written in the box",
      "found": {
        "x": 2829,
        "y": 308,
        "width": 90,
        "height": 380
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1819,
      "y": 734,
      "width": 91,
      "height": 357,
      "kind": "chip",
      "code": "1E",
      "type": "74174",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "register; the type is written in the box",
      "found": {
        "x": 1822,
        "y": 726,
        "width": 89,
        "height": 368
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 972,
      "y": 1273,
      "width": 85,
      "height": 363,
      "kind": "chip",
      "type": "3101",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over the signal names ID0 to ID5 beside the switch block 1B, no symbol there",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 994,
      "y": 724,
      "width": 91,
      "height": 296,
      "kind": "chip",
      "code": "19A",
      "type": "74155",
      "readBy": "a person, 2026-12-24",
      "score": 0.657,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "decoder, both halves drawn in one box; the type is written in the box",
      "found": {
        "x": 993,
        "y": 735,
        "width": 97,
        "height": 296
      }
    },
    {
      "source": 1,
      "x": 1170,
      "y": 2002,
      "width": 90,
      "height": 176,
      "kind": "chip",
      "code": "19E",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.441,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "flip-flop half with PR, D, CK and CLR; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1172,
        "y": 1905,
        "width": 83,
        "height": 331
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2562,
      "y": 734,
      "width": 63,
      "height": 355,
      "kind": "chip",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the six inverters of the pack drawn as one block with a diagonal; the type is written in the box",
      "found": {
        "x": 2558,
        "y": 736,
        "width": 71,
        "height": 331
      }
    },
    {
      "source": 1,
      "x": 2354,
      "y": 203,
      "width": 62,
      "height": 362,
      "kind": "chip",
      "code": "4A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "part of the inverting bus driver, drawn as one block; the type is written in the box",
      "found": {
        "x": 2349,
        "y": 226,
        "width": 80,
        "height": 263
      }
    },
    {
      "source": 1,
      "x": 1260,
      "y": 1237,
      "width": 63,
      "height": 238,
      "kind": "chip",
      "code": "2A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "part of the inverting bus driver, drawn as one block; the type is written in the box",
      "found": {
        "x": 1253,
        "y": 1200,
        "width": 73,
        "height": 282
      }
    },
    {
      "source": 1,
      "x": 3183,
      "y": 732,
      "width": 64,
      "height": 355,
      "kind": "chip",
      "code": "6A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.352,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "part of the bus driver, drawn as one block; the type is written in the box",
      "found": {
        "x": 3180,
        "y": 756,
        "width": 67,
        "height": 299
      }
    },
    {
      "source": 1,
      "x": 3157,
      "y": 1557,
      "width": 60,
      "height": 351,
      "kind": "chip",
      "code": "15A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "part of the bus driver, drawn as one block; the type is written in the box",
      "found": {
        "x": 3155,
        "y": 1532,
        "width": 62,
        "height": 275
      }
    },
    {
      "source": 1,
      "x": 2297,
      "y": 1895,
      "width": 92,
      "height": 297,
      "kind": "chip",
      "code": "12B",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "selector, both halves drawn in one box; the type is written in the box",
      "found": {
        "x": 2301,
        "y": 1938,
        "width": 83,
        "height": 193
      }
    },
    {
      "source": 1,
      "x": 2858,
      "y": 733,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "code": "10B",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the six inverting drivers of the pack drawn as one block with a diagonal; the type is written in the box",
      "found": {
        "x": 2860,
        "y": 782,
        "width": 58,
        "height": 241
      }
    },
    {
      "source": 1,
      "x": 3184,
      "y": 319,
      "width": 62,
      "height": 358,
      "kind": "chip",
      "code": "5B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.657,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the inverting bus driver, drawn as one block; the type text in the box reads 809 and a smudged last digit; it is typed 8098 because the block inverts (ACTIVE1 and STS1 go in, BD2-0 and BD5-0 come out, like 4A which is clearly marked 8098)",
      "found": {
        "x": 3179,
        "y": 418,
        "width": 68,
        "height": 176
      }
    },
    {
      "source": 1,
      "x": 2770,
      "y": 1673,
      "width": 63,
      "height": 236,
      "kind": "chip",
      "code": "13A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.411,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "part of the bus driver, drawn as one block; the type is written in the box",
      "found": {
        "x": 2770,
        "y": 1654,
        "width": 65,
        "height": 184
      }
    },
    {
      "source": 1,
      "x": 3156,
      "y": 1319,
      "width": 62,
      "height": 179,
      "kind": "chip",
      "code": "17A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.591,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "part of the bus driver, drawn as one block; the type is written in the box",
      "found": {
        "x": 3160,
        "y": 1304,
        "width": 58,
        "height": 181
      }
    },
    {
      "source": 1,
      "x": 1259,
      "y": 1530,
      "width": 64,
      "height": 239,
      "kind": "chip",
      "code": "3B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.796,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "part of the inverting bus driver, drawn as one block; the type is written in the box",
      "found": {
        "x": 1262,
        "y": 1576,
        "width": 56,
        "height": 155
      }
    },
    {
      "source": 1,
      "x": 385,
      "y": 2107,
      "width": 89,
      "height": 189,
      "kind": "gate",
      "gate": "other",
      "code": "19E",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.391,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "flip-flop half 19E found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1113,
      "y": 1858,
      "width": 59,
      "height": 116,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "16C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual AND-OR-INVERT gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1110,
        "y": 1838,
        "width": 63,
        "height": 135
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2561,
      "y": 965,
      "width": 65,
      "height": 72,
      "kind": "gate",
      "gate": "buffer",
      "code": "8A",
      "type": "7404",
      "readBy": "carried from chip box 10 at 8A, settled by a person",
      "score": 0.384,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the block 8A found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2485,
      "y": 1574,
      "width": 63,
      "height": 123,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual AND-OR-INVERT gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2484,
        "y": 1589,
        "width": 44,
        "height": 104
      }
    },
    {
      "source": 1,
      "x": 704,
      "y": 1472,
      "width": 44,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.721,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate drawn pointed with a double line; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 697,
        "y": 1461,
        "width": 50,
        "height": 83
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 704,
      "y": 1380,
      "width": 41,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.663,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate drawn pointed with a double line; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 698,
        "y": 1369,
        "width": 46,
        "height": 90
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 367,
      "y": 580,
      "width": 55,
      "height": 75,
      "kind": "gate",
      "gate": "not",
      "code": "4E",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a switch of the switch block 7D, not a gate",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2854,
      "y": 852,
      "width": 71,
      "height": 58,
      "kind": "gate",
      "gate": "buffer",
      "code": "19B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the block 10B found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2355,
      "y": 438,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "gate": "buffer",
      "code": "4A",
      "type": "8098",
      "readBy": "carried from chip box 11 at 4A, settled by a person",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the block 4A found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2857,
      "y": 967,
      "width": 64,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "19B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the block 10B found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3182,
      "y": 437,
      "width": 69,
      "height": 57,
      "kind": "gate",
      "gate": "buffer",
      "code": "5B",
      "type": "8098",
      "readBy": "carried from chip box 17 at 5B, settled by a person",
      "score": 0.616,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the block 5B found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 965,
      "y": 543,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "17A",
      "type": "8097",
      "readBy": "carried from chip box 19 at 17A, settled by a person",
      "score": 0.575,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the part of bus driver 17A found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2561,
      "y": 854,
      "width": 67,
      "height": 56,
      "kind": "gate",
      "gate": "buffer",
      "code": "8A",
      "type": "7404",
      "readBy": "carried from chip box 10 at 8A, settled by a person",
      "score": 0.534,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the block 8A found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3185,
      "y": 380,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "gate": "buffer",
      "code": "5B",
      "type": "8098",
      "readBy": "carried from chip box 17 at 5B, settled by a person",
      "score": 0.446,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the block 5B found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2084,
      "y": 1707,
      "width": 63,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "19C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2089,
        "y": 1706,
        "width": 58,
        "height": 64
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3189,
      "y": 554,
      "width": 56,
      "height": 64,
      "kind": "gate",
      "gate": "buffer",
      "code": "5B",
      "type": "8098",
      "readBy": "carried from chip box 17 at 5B, settled by a person",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the block 5B found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3165,
      "y": 1789,
      "width": 55,
      "height": 65,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the block 15A found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 1728,
      "y": 1383,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "18B",
      "readBy": "a person, 2026-12-24",
      "score": 0.432,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1731,
        "y": 1382,
        "width": 55,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 557,
      "y": 1987,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "19C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.433,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 558,
        "y": 1993,
        "width": 57,
        "height": 59
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 792,
      "y": 2002,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.626,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate drawn pointed with a double line; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 789,
        "y": 1992,
        "width": 43,
        "height": 76
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2086,
      "y": 589,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "gate": "other",
      "code": "3E",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.79,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2092,
        "y": 587,
        "width": 51,
        "height": 63
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1141,
      "y": 1031,
      "width": 61,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "18B",
      "readBy": "a person, 2026-12-24",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1141,
        "y": 1039,
        "width": 59,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2107,
      "y": 996,
      "width": 46,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "8098",
      "readBy": "carried from chip box 20 at 3B, settled by a person",
      "score": 0.47,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the block 3B found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3190,
      "y": 619,
      "width": 57,
      "height": 54,
      "kind": "gate",
      "gate": "buffer",
      "code": "11B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the block 5B found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2086,
      "y": 679,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "gate": "other",
      "code": "3E",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.794,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2094,
        "y": 676,
        "width": 49,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 261,
      "y": 1414,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "18B",
      "readBy": "a person, 2026-12-24",
      "score": 0.682,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 269,
        "y": 1417,
        "width": 50,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2086,
      "y": 765,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "other",
      "code": "3E",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.801,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2094,
        "y": 765,
        "width": 48,
        "height": 59
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 261,
      "y": 2294,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "18B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.628,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 268,
        "y": 2299,
        "width": 52,
        "height": 53
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2485,
      "y": 1753,
      "width": 63,
      "height": 58,
      "kind": "gate",
      "gate": "other",
      "code": "13C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.642,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2490,
        "y": 1755,
        "width": 50,
        "height": 55
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2779,
      "y": 1564,
      "width": 52,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "8098",
      "readBy": "carried from chip box 12 at 2A, settled by a person",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the block 2A found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2095,
      "y": 945,
      "width": 45,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "8098",
      "readBy": "carried from chip box 20 at 3B, settled by a person",
      "score": 0.535,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the block 3B found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1140,
      "y": 2205,
      "width": 32,
      "height": 119,
      "kind": "gate",
      "gate": "nor",
      "code": "13D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate with a strobe input; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1142,
        "y": 2229,
        "width": 32,
        "height": 82
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2085,
      "y": 235,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "gate": "other",
      "code": "5E",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.68,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2095,
        "y": 234,
        "width": 46,
        "height": 57
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2086,
      "y": 500,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "other",
      "code": "5E",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.763,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2093,
        "y": 505,
        "width": 51,
        "height": 51
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 556,
      "y": 1648,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "19C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 559,
        "y": 1654,
        "width": 46,
        "height": 55
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1910,
      "y": 1984,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "other",
      "code": "11C",
      "readBy": "a person, 2026-12-24",
      "score": 0.821,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1916,
        "y": 1990,
        "width": 50,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 2085,
      "y": 412,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "gate": "other",
      "code": "3E",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.781,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2094,
        "y": 417,
        "width": 48,
        "height": 51
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 702,
      "y": 901,
      "width": 33,
      "height": 120,
      "kind": "gate",
      "gate": "nor",
      "code": "13D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.442,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate with a strobe input; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 701,
        "y": 930,
        "width": 34,
        "height": 72
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 526,
      "y": 827,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "other",
      "code": "13C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.803,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 533,
        "y": 834,
        "width": 48,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 527,
      "y": 915,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "other",
      "code": "13C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.822,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 536,
        "y": 916,
        "width": 44,
        "height": 52
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1910,
      "y": 1894,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "other",
      "code": "11C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.76,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1917,
        "y": 1904,
        "width": 49,
        "height": 45
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1604,
      "y": 1562,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1607,
        "y": 1565,
        "width": 38,
        "height": 57
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1555,
      "y": 914,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.593,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1558,
        "y": 915,
        "width": 34,
        "height": 63
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2085,
      "y": 323,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "other",
      "code": "5E",
      "readBy": "a person, 2026-12-24",
      "score": 0.76,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2095,
        "y": 330,
        "width": 45,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1905,
      "y": 1647,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "15D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.658,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1908,
        "y": 1651,
        "width": 35,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1569,
      "y": 738,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.545,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1572,
        "y": 741,
        "width": 36,
        "height": 58
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1314,
      "y": 1913,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "15D",
      "readBy": "a person, 2026-12-24",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1317,
        "y": 1915,
        "width": 34,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 583,
      "y": 1659,
      "width": 45,
      "height": 46,
      "kind": "gate",
      "gate": "and",
      "code": "19C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of OR gate 19C; the whole symbol has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1552,
      "y": 236,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.724,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1555,
        "y": 242,
        "width": 37,
        "height": 55
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1555,
      "y": 1001,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.667,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1558,
        "y": 1004,
        "width": 34,
        "height": 59
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1909,
      "y": 2159,
      "width": 64,
      "height": 62,
      "kind": "gate",
      "gate": "other",
      "code": "11C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.786,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1919,
        "y": 2168,
        "width": 45,
        "height": 44
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1553,
      "y": 325,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.759,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1554,
        "y": 331,
        "width": 38,
        "height": 52
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2798,
      "y": 1614,
      "width": 40,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "8098",
      "readBy": "carried from chip box 12 at 2A, settled by a person",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the block 2A found as a gate; the chip has its own box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1552,
      "y": 149,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.742,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1555,
        "y": 155,
        "width": 36,
        "height": 54
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1553,
      "y": 414,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "readBy": "a person, 2026-12-24",
      "score": 0.702,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1556,
        "y": 419,
        "width": 36,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1169,
      "y": 1106,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "readBy": "a person, 2026-12-24",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1172,
        "y": 1111,
        "width": 35,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1527,
      "y": 796,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.64,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1531,
        "y": 802,
        "width": 33,
        "height": 56
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1819,
      "y": 1558,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.581,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1822,
        "y": 1563,
        "width": 33,
        "height": 54
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 526,
      "y": 1003,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "15D",
      "readBy": "a person, 2026-12-24",
      "score": 0.712,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 529,
        "y": 1008,
        "width": 34,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2826,
      "y": 1411,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.617,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2829,
        "y": 1417,
        "width": 34,
        "height": 52
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 290,
      "y": 1590,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "15D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 294,
        "y": 1596,
        "width": 33,
        "height": 53
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 994,
      "y": 414,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.722,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 997,
        "y": 420,
        "width": 34,
        "height": 51
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1554,
      "y": 591,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.832,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1556,
        "y": 598,
        "width": 36,
        "height": 48
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1910,
      "y": 2073,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "gate": "other",
      "code": "11C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.757,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1920,
        "y": 2082,
        "width": 43,
        "height": 40
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1997,
      "y": 855,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.735,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2001,
        "y": 861,
        "width": 34,
        "height": 50
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 703,
      "y": 1986,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "15D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.714,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 706,
        "y": 1996,
        "width": 38,
        "height": 44
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1553,
      "y": 502,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.747,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1557,
        "y": 510,
        "width": 34,
        "height": 49
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2085,
      "y": 1384,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "3D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.71,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2089,
        "y": 1390,
        "width": 34,
        "height": 49
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 557,
      "y": 1886,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "15D",
      "readBy": "a person, 2026-12-24",
      "score": 0.609,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 560,
        "y": 1893,
        "width": 34,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 3184,
      "y": 1231,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.663,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 3188,
        "y": 1239,
        "width": 35,
        "height": 47
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1612,
      "y": 1397,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "16E",
      "readBy": "a person, 2026-12-24",
      "score": 0.872,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 1614,
        "y": 1403,
        "width": 31,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 380,
      "y": 1961,
      "width": 30,
      "height": 87,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.433,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 377,
        "y": 1977,
        "width": 32,
        "height": 50
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 380,
      "y": 1843,
      "width": 30,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "readBy": "a person, 2026-12-24",
      "score": 0.644,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 378,
        "y": 1861,
        "width": 31,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2085,
      "y": 146,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "other",
      "code": "5E",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.77,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2098,
        "y": 159,
        "width": 38,
        "height": 39
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 891,
      "y": 928,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "16E",
      "readBy": "a person, 2026-12-24",
      "score": 0.706,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 895,
        "y": 936,
        "width": 29,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2084,
      "y": 1296,
      "width": 64,
      "height": 61,
      "kind": "gate",
      "gate": "other",
      "code": "13C",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 2096,
        "y": 1309,
        "width": 42,
        "height": 35
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 703,
      "y": 1297,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "16E",
      "readBy": "a person, 2026-12-24",
      "score": 0.569,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol and no parts list on the drawing, type left empty",
      "found": {
        "x": 708,
        "y": 1301,
        "width": 29,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1674,
      "y": 1910,
      "width": 91,
      "height": 297,
      "kind": "chip",
      "code": "11D",
      "type": "74155",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "decoder, both halves drawn in one box; the type is written in the box"
    },
    {
      "source": 1,
      "x": 964,
      "y": 546,
      "width": 63,
      "height": 62,
      "kind": "chip",
      "code": "17A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "part of the bus driver, drawn as one block; the type is written in the box"
    },
    {
      "source": 1,
      "x": 3036,
      "y": 143,
      "width": 62,
      "height": 122,
      "kind": "chip",
      "code": "13A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "part of the bus driver, drawn as one block; the type is written in the box"
    },
    {
      "source": 1,
      "x": 2087,
      "y": 941,
      "width": 62,
      "height": 121,
      "kind": "chip",
      "code": "3B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "part of the inverting bus driver, drawn as one block; the type is written in the box"
    },
    {
      "source": 1,
      "x": 2770,
      "y": 1555,
      "width": 63,
      "height": 122,
      "kind": "chip",
      "code": "2A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "part of the inverting bus driver, drawn as one block; the type is written in the box"
    },
    {
      "source": 1,
      "x": 381,
      "y": 2114,
      "width": 90,
      "height": 184,
      "kind": "chip",
      "code": "19E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "flip-flop half with PR, D, CK and CLR; no type at the symbol and no parts list on the drawing, type left empty"
    },
    {
      "source": 1,
      "x": 1878,
      "y": 1265,
      "width": 91,
      "height": 180,
      "kind": "chip",
      "code": "1D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one-shot half with the inputs A and B; no type at the symbol and no parts list on the drawing, type left empty; 80-120 us is written in the box"
    },
    {
      "source": 1,
      "x": 1434,
      "y": 2058,
      "width": 92,
      "height": 179,
      "kind": "chip",
      "code": "1D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one-shot half with the inputs A and B; no type at the symbol and no parts list on the drawing, type left empty; 8-12 us is written in the box"
    }
  ]
}
