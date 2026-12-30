//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// How sure a reading of the drawing is. See docs/FORMAT.md.
    /// </summary>
    public enum Confidence
    {
        /// <summary>
        /// Read off the drawing.
        /// </summary>
        Read,

        /// <summary>
        /// Worked out from the drawing plus something else; the note says what.
        /// </summary>
        Inferred,

        /// <summary>
        /// Not known.
        /// </summary>
        Open,
    }

    /// <summary>
    /// Which level of a signal is its active state (ND subscript 1 = high, 0 = low).
    /// </summary>
    public enum ActiveLevel
    {
        /// <summary>
        /// Subscript 1: active when high.
        /// </summary>
        High,

        /// <summary>
        /// Subscript 0: active when low.
        /// </summary>
        Low,

        /// <summary>
        /// No subscript (supply, serial data).
        /// </summary>
        None,
    }

    /// <summary>
    /// What kind of output drives a signal line.
    /// </summary>
    public enum LineDrive
    {
        /// <summary>
        /// Normal TTL output: drives both high and low. Two on one line is a fault.
        /// </summary>
        TotemPole,

        /// <summary>
        /// Open collector: can only pull low. Several may share the line; it needs a pull-up and
        /// reads as the AND of all of them (low if any pulls low).
        /// </summary>
        OpenCollector,

        /// <summary>
        /// Open collector rated for a pull-up above 5 V (7406/7407 up to 30 V, 7416/7417 up to
        /// 15 V). Same logic as <see cref="OpenCollector"/>; the pull-up voltage is in PullUp.
        /// </summary>
        OpenCollectorHighVoltage,

        /// <summary>
        /// Three-state bus driver: high, low or switched off.
        /// </summary>
        ThreeState,

        /// <summary>
        /// No output on the sheet drives it (supply, or an input from outside the sheet).
        /// </summary>
        None,
    }

    /// <summary>
    /// The logic function of one gate.
    /// </summary>
    public enum GateKind
    {
        /// <summary>
        /// NAND.
        /// </summary>
        Nand,

        /// <summary>
        /// NOR.
        /// </summary>
        Nor,

        /// <summary>
        /// Inverter.
        /// </summary>
        Not,

        /// <summary>
        /// AND.
        /// </summary>
        And,

        /// <summary>
        /// OR.
        /// </summary>
        Or,

        /// <summary>
        /// Non-inverting buffer.
        /// </summary>
        Buffer,

        /// <summary>
        /// AND-OR-INVERT (7450, 7451): the inputs are taken in pairs, in the order listed, each
        /// pair is ANDed and the output is the NOR of the pairs. Written "and-or-invert".
        /// </summary>
        AndOrInvert,

        /// <summary>
        /// Anything else; drawn as a labelled box.
        /// </summary>
        Other,
    }

    /// <summary>
    /// One sheet of an ND card drawing: format version 1 (docs/FORMAT.md).
    /// </summary>
    public sealed class Netlist
    {
        /// <summary>
        /// Always "nd-netlist".
        /// </summary>
        public string Format { get; set; } = "";

        /// <summary>
        /// The format version; a reader refuses one it does not know.
        /// </summary>
        public int FormatVersion { get; set; }

        /// <summary>
        /// When the file was last saved and how many times: the revision goes up by one on every
        /// save (<see cref="FileStamp"/>). Null in a file written before 2026-11-28; the first
        /// save adds it.
        /// </summary>
        public FileStamp? File { get; set; }

        /// <summary>
        /// The drawing this file describes.
        /// </summary>
        public Sheet Sheet { get; set; } = new();

        /// <summary>
        /// The chips on the sheet.
        /// </summary>
        public List<Part> Parts { get; set; } = new();

        /// <summary>
        /// Gates inside the chips.
        /// </summary>
        public List<Gate> Gates { get; set; } = new();

        /// <summary>
        /// Signal lines and the pins they join.
        /// </summary>
        public List<Net> Nets { get; set; } = new();

        /// <summary>
        /// How the sheet is laid out beyond the chip positions, or null: wire paths fixed by hand.
        /// Drawing only - it never changes what is connected to what.
        /// </summary>
        public SheetLayoutSection? Layout { get; set; }

        /// <summary>
        /// The name of the layout shown, or null for a sheet with one layout and no names
        /// (docs/FORMAT.md, "Several layouts"). Set exactly when <see cref="Layouts"/> is.
        /// </summary>
        public string? LayoutName { get; set; }

        /// <summary>
        /// Every named layout of the sheet in order, or null for a sheet with one layout. The
        /// entry named <see cref="LayoutName"/> holds only its name and note: its places are the
        /// sheet's own fields. The others hold their places (see <see cref="NamedLayout"/>).
        /// </summary>
        public List<NamedLayout>? Layouts { get; set; }

        /// <summary>
        /// Which catalogue entry describes each of the card's connectors (P, F, P.A ...), or
        /// null. A connector with no entry is still drawn, with its pins and signal names.
        /// </summary>
        public List<ConnectorUse>? Connectors { get; set; }

        /// <summary>
        /// What the printed circuit board is (machine, board number, versions, size), or null.
        /// </summary>
        public BoardSection? Board { get; set; }

        /// <summary>
        /// The chip grid of the board photos: board type, this board's rows, hand-set chip
        /// boxes; or null.
        /// </summary>
        public PcbLayout? Pcb { get; set; }

        /// <summary>
        /// The original schematic pages the sheet was read from, or null.
        /// </summary>
        public List<SourcePage>? Sources { get; set; }

        /// <summary>
        /// Photos of the board's component and solder sides, or null.
        /// </summary>
        public List<BoardPhoto>? Photos { get; set; }

        /// <summary>
        /// The switch blocks on the card and what each lever sets, or null.
        /// </summary>
        public List<SwitchBlock>? Switches { get; set; }

        /// <summary>
        /// How this sheet likes to be shown, or null: each value overrides the viewer's own
        /// default for this sheet only. Display only - it never changes what is connected.
        /// </summary>
        public SheetDisplay? Display { get; set; }

        /// <summary>
        /// Block definitions (format version 2), or null for none. Each is a Verilog module.
        /// </summary>
        public List<BlockDefinition>? Blocks { get; set; }

        /// <summary>
        /// Instances of blocks on this level (format version 2), or null for none.
        /// </summary>
        public List<BlockInstance>? Instances { get; set; }

        /// <summary>
        /// The card's schematic pages (format version 3), or null for a file with one page and no
        /// list. Every top-level part, connector box and instance names the page it is on; the
        /// signals, the board, the photos and the switches belong to the whole card.
        /// </summary>
        public List<CardPage>? Pages { get; set; }

        /// <summary>
        /// How the redrawn drawing is cut into pages (format version 3): one drawn page per
        /// original page (the default, also when null), or split automatically when a page is
        /// too crowded. Drawing only - it never changes what is connected.
        /// </summary>
        public PageLayoutMode? PageLayout { get; set; }

        /// <summary>
        /// Where the read symbols are drawn on the original pages (format version 3), or null:
        /// boxes in page pixels tying a part, a gate, a circled pin or a label to the drawing.
        /// They never change what is connected. See <see cref="SymbolBox"/>.
        /// </summary>
        public List<SymbolBox>? SymbolBoxes { get; set; }

        /// <summary>
        /// The card library facts (original pages, photo links, web pages), or null. See
        /// <see cref="CardSection"/> and docs/CARD-LIBRARY.md.
        /// </summary>
        public CardSection? Card { get; set; }

        /// <summary>
        /// The card's I/O description (IOX registers, bits, levels, ident, DMA), or null. See
        /// <see cref="IoSection"/>.
        /// </summary>
        public IoSection? Io { get; set; }

        /// <summary>
        /// The boxes the chip finder marked on the original pages, each with what a person said
        /// about it (not checked, accepted, rejected, fixed, and a comment), or null. See
        /// <see cref="ReviewBox"/> and docs/CARD-LIBRARY.md.
        /// </summary>
        public List<ReviewBox>? ReviewBoxes { get; set; }
    }

    /// <summary>
    /// How the redrawn drawing of a card with pages is cut into drawn pages.
    /// </summary>
    public enum PageLayoutMode
    {
        /// <summary>
        /// One drawn page per original page, holding the parts read from it. Written "as-original".
        /// </summary>
        AsOriginal,

        /// <summary>
        /// A crowded page is split into several drawn pages by grouping the parts that share the
        /// most signals, with off-page markers between them. Written "split".
        /// </summary>
        Split,
    }

    /// <summary>
    /// One schematic page of a card (format version 3).
    /// </summary>
    public sealed class CardPage
    {
        /// <summary>
        /// The page's id, unique in the file, such as "1". Parts name their page by it.
        /// </summary>
        public string Id { get; set; } = "";

        /// <summary>
        /// The page's title, as in its title block or in words.
        /// </summary>
        public string? Title { get; set; }

        /// <summary>
        /// The original page it was read from: its place in the card's <c>sources</c> list, 1 =
        /// first; null when not known.
        /// </summary>
        public int? Source { get; set; }

        /// <summary>
        /// The sheet number written in the page's title block, such as "2A50" or "3 of 24"; null
        /// when not read.
        /// </summary>
        public string? SheetNumber { get; set; }

        /// <summary>
        /// Free text.
        /// </summary>
        public string? Note { get; set; }
    }

    /// <summary>
    /// Which way a block port carries its signal, seen from inside the block.
    /// </summary>
    public enum PortDirection
    {
        /// <summary>
        /// Into the block.
        /// </summary>
        Input,

        /// <summary>
        /// Out of the block.
        /// </summary>
        Output,

        /// <summary>
        /// Both ways (a bus line, or a line driven both inside and outside).
        /// </summary>
        Inout,
    }

    /// <summary>
    /// The edge of an instance box a port pin is drawn on.
    /// </summary>
    public enum PortSide
    {
        /// <summary>
        /// The left edge.
        /// </summary>
        Left,

        /// <summary>
        /// The right edge.
        /// </summary>
        Right,

        /// <summary>
        /// The top edge.
        /// </summary>
        Top,

        /// <summary>
        /// The bottom edge.
        /// </summary>
        Bottom,
    }

    /// <summary>
    /// A signal named on one level: its name and, when two signals share it, its level.
    /// </summary>
    public sealed class SignalRef
    {
        /// <summary>
        /// The signal's name.
        /// </summary>
        public string Net { get; set; } = "";

        /// <summary>
        /// Its level; null matches the first signal of that name.
        /// </summary>
        public ActiveLevel? Active { get; set; }
    }

    /// <summary>
    /// A block definition (a Verilog module): its ports and its inside, used by name from any
    /// number of instances.
    /// </summary>
    public sealed class BlockDefinition
    {
        /// <summary>
        /// The block's name, unique in the file.
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// The connections to the level above, in order.
        /// </summary>
        public List<BlockPort> Ports { get; set; } = new();

        /// <summary>
        /// The chips inside.
        /// </summary>
        public List<Part> Parts { get; set; } = new();

        /// <summary>
        /// The gates of those chips.
        /// </summary>
        public List<Gate> Gates { get; set; } = new();

        /// <summary>
        /// The signals inside, including those the ports carry.
        /// </summary>
        public List<Net> Nets { get; set; } = new();

        /// <summary>
        /// Drawing of the inside, or null.
        /// </summary>
        public SheetLayoutSection? Layout { get; set; }

        /// <summary>
        /// Instances of other blocks inside this one, or null.
        /// </summary>
        public List<BlockInstance>? Instances { get; set; }

        /// <summary>
        /// The original pages that draw this block's inside (format version 3), in order, or
        /// null. Same fields as the card's own pages; ids are unique within the block. On a
        /// computer-drawn ND card one box is drawn in full on its own sheets (card 3207: block
        /// FLOPPY on sheet 5, its part F_ND_INT on sheets 6-9), and this is where that is kept.
        /// Which page each part inside the block is on is not recorded yet.
        /// </summary>
        public List<CardPage>? Pages { get; set; }

        /// <summary>
        /// Free text about the block: where its name was read, what is known of it.
        /// </summary>
        public string? Note { get; set; }
    }

    /// <summary>
    /// One port of a block: one signal (a single port, a Verilog wire) or several (a bus port,
    /// a Verilog vector, entry 0 the lowest bit).
    /// </summary>
    public sealed class BlockPort
    {
        /// <summary>
        /// The port name, unique in the block.
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// Into, out of, or both ways, seen from inside.
        /// </summary>
        public PortDirection Direction { get; set; }

        /// <summary>
        /// How sure <see cref="Direction"/> is, or null when not said (older files: a direction
        /// chosen when the block was made). On a block read from a drawing whose boxes do not
        /// state the direction of each pin, the direction is worked out (inferred) or not known
        /// (open), and <see cref="Note"/> says why.
        /// </summary>
        public Confidence? DirectionConfidence { get; set; }

        /// <summary>
        /// Free text: where the port was read, and how its direction was worked out.
        /// </summary>
        public string? Note { get; set; }

        /// <summary>
        /// The signals inside the block this port carries.
        /// </summary>
        public List<SignalRef> Signals { get; set; } = new();

        /// <summary>
        /// The edge of the instance box it is drawn on, or null for the default.
        /// </summary>
        public PortSide? Side { get; set; }

        /// <summary>
        /// Its place along that edge (0 first, from the top or left), or null for port order.
        /// </summary>
        public int? Order { get; set; }
    }

    /// <summary>
    /// One use of a block on a level (a Verilog instantiation with named port connections).
    /// </summary>
    public sealed class BlockInstance
    {
        /// <summary>
        /// The instance name, unique on its level (U1).
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// The block it is an instance of.
        /// </summary>
        public string Block { get; set; } = "";

        /// <summary>
        /// Top left of the instance box in mm, or null to place it automatically. Drawing only.
        /// </summary>
        public Point? Position { get; set; }

        /// <summary>
        /// One per connected port: the signals on this level it joins, bit for bit.
        /// </summary>
        public List<PortConnection>? Connections { get; set; }

        /// <summary>
        /// The card page the instance box is drawn on (format version 3, top level only), or
        /// null for the first page.
        /// </summary>
        public string? Page { get; set; }
    }

    /// <summary>
    /// How one port of an instance is connected on the instance's level.
    /// </summary>
    public sealed class PortConnection
    {
        /// <summary>
        /// The port name.
        /// </summary>
        public string Port { get; set; } = "";

        /// <summary>
        /// The signals on this level, as many as the port is wide, in the port's bit order.
        /// </summary>
        public List<SignalRef> Nets { get; set; } = new();
    }

    /// <summary>
    /// The optional layout section (added within version 1, docs/FORMAT.md).
    /// </summary>
    public sealed class SheetLayoutSection
    {
        /// <summary>
        /// Wire paths fixed by hand, one entry per signal.
        /// </summary>
        public List<WirePath> Wires { get; set; } = new();

        /// <summary>
        /// Virtual buses: named thick lines that a group of signals join, or null for none.
        /// Drawing only - a bus never changes what is connected to what.
        /// </summary>
        public List<BusLine>? Buses { get; set; }

        /// <summary>
        /// Where a block's frame stands on the whole-card plane, one entry per block placed by
        /// hand, or null for none. Top level only; drawing only (docs/FORMAT.md).
        /// </summary>
        public List<BlockOffset>? Blocks { get; set; }

        /// <summary>
        /// Name labels placed by hand, one entry per pin whose label was moved, or null for none.
        /// Drawing only (docs/FORMAT.md, <c>layout.labels</c>).
        /// </summary>
        public List<LabelPlace>? Labels { get; set; }
    }

    /// <summary>
    /// Where a signal's name label at one pin is drawn, as placed by hand: the point where the
    /// label starts (the end of the short line from the pin), in whole mm from the top left. The
    /// line from the pin runs level to the label's X, then upright to its Y. A label whose pin
    /// end is that point is drawn in the usual place.
    /// </summary>
    public sealed class LabelPlace
    {
        /// <summary>
        /// The signal's name.
        /// </summary>
        public string Net { get; set; } = "";

        /// <summary>
        /// The signal's active level, when two signals share the name; null matches the first
        /// signal of that name.
        /// </summary>
        public ActiveLevel? Active { get; set; }

        /// <summary>
        /// The pin whose label this is, such as 11D.3 or P.12.
        /// </summary>
        public string Pin { get; set; } = "";

        /// <summary>
        /// Where the label starts, X, in whole mm.
        /// </summary>
        public double X { get; set; }

        /// <summary>
        /// Where the label starts, Y, in whole mm.
        /// </summary>
        public double Y { get; set; }
    }

    /// <summary>
    /// The place of one block's frame on the whole-card plane: its top left corner, in drawing
    /// units (mm) from the plane's top left. A block without an entry is packed in with the rest.
    /// </summary>
    public sealed class BlockOffset
    {
        /// <summary>
        /// The block's name (a block definition with chips).
        /// </summary>
        public string Block { get; set; } = "";

        /// <summary>
        /// The frame's left edge, 0 or more.
        /// </summary>
        public double X { get; set; }

        /// <summary>
        /// The frame's top edge, 0 or more.
        /// </summary>
        public double Y { get; set; }
    }

    /// <summary>
    /// One named layout of the sheet (docs/FORMAT.md, "Several layouts"): every place the
    /// drawing keeps (chip and gate places, instance and connector boxes, port places, wire
    /// paths, label places, buses and frame places), stored apart from the connections. The
    /// layout being shown lives in the sheet's own fields; its entry in
    /// <see cref="Netlist.Layouts"/> holds only its name and note. Drawing only.
    /// </summary>
    public sealed class NamedLayout
    {
        /// <summary>
        /// The layout's name, unique in the file (not counting upper and lower case).
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// Free text: what the layout is for, such as "as on the original page".
        /// </summary>
        public string? Note { get; set; }

        /// <summary>
        /// The top level's chip places (<see cref="Part.Position"/>), or null for none.
        /// </summary>
        public List<PartPlace>? Parts { get; set; }

        /// <summary>
        /// The top level's gate places (<see cref="Gate.Position"/> and <see cref="Gate.Place"/>),
        /// or null for none.
        /// </summary>
        public List<GatePlace>? Gates { get; set; }

        /// <summary>
        /// The top level's instance boxes (<see cref="BlockInstance.Position"/>), or null for none.
        /// </summary>
        public List<InstancePlace>? Instances { get; set; }

        /// <summary>
        /// The connector boxes placed by hand (<see cref="ConnectorUse.Position"/> and
        /// <see cref="ConnectorUse.PinSide"/>), or null for none.
        /// </summary>
        public List<ConnectorPlace>? Connectors { get; set; }

        /// <summary>
        /// The port places on instance boxes (<see cref="BlockPort.Side"/> and
        /// <see cref="BlockPort.Order"/>), or null for none.
        /// </summary>
        public List<PortPlace>? Ports { get; set; }

        /// <summary>
        /// The top-level chips turned round by hand in this layout (<see cref="Part.Turned"/>),
        /// or null for none.
        /// </summary>
        public List<PartTurn>? Turns { get; set; }

        /// <summary>
        /// The top level's layout section (wire paths, buses, labels, frame places), or null.
        /// </summary>
        public SheetLayoutSection? Layout { get; set; }

        /// <summary>
        /// The places inside each block, or null for none.
        /// </summary>
        public List<BlockLayout>? Blocks { get; set; }
    }

    /// <summary>
    /// A chip's hand choice of turning in a stored layout (<see cref="Part.Turned"/>).
    /// </summary>
    public sealed class PartTurn
    {
        /// <summary>
        /// The part's board position (13D).
        /// </summary>
        public string Ref { get; set; } = "";

        /// <summary>
        /// True: drawn turned round. False: never turned.
        /// </summary>
        public bool Turned { get; set; }
    }

    /// <summary>
    /// Where a chip's frame stands in a stored layout: its top left corner in mm.
    /// </summary>
    public sealed class PartPlace
    {
        /// <summary>
        /// The part's board position (13D).
        /// </summary>
        public string Ref { get; set; } = "";

        /// <summary>
        /// From the left, in mm.
        /// </summary>
        public double X { get; set; }

        /// <summary>
        /// From the top, in mm.
        /// </summary>
        public double Y { get; set; }
    }

    /// <summary>
    /// Where a gate is drawn in a stored layout: its measured place (<see cref="Gate.Position"/>,
    /// which moves with its chip when every gate of the chip has one) and its place of its own
    /// away from the chip's frame (<see cref="Gate.Place"/>).
    /// </summary>
    public sealed class GatePlace
    {
        /// <summary>
        /// The gate's id (11D/1).
        /// </summary>
        public string Id { get; set; } = "";

        /// <summary>
        /// The gate's <see cref="Gate.Position"/> in this layout, or null.
        /// </summary>
        public Point? Position { get; set; }

        /// <summary>
        /// The gate's <see cref="Gate.Place"/> in this layout, or null.
        /// </summary>
        public Point? Place { get; set; }
    }

    /// <summary>
    /// Where an instance box stands in a stored layout: its top left corner in mm.
    /// </summary>
    public sealed class InstancePlace
    {
        /// <summary>
        /// The instance's name (U1).
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// From the left, in mm.
        /// </summary>
        public double X { get; set; }

        /// <summary>
        /// From the top, in mm.
        /// </summary>
        public double Y { get; set; }
    }

    /// <summary>
    /// Where a connector box stands in a stored layout, and which side its pins are on.
    /// </summary>
    public sealed class ConnectorPlace
    {
        /// <summary>
        /// The connector (P, F, P.A).
        /// </summary>
        public string Ref { get; set; } = "";

        /// <summary>
        /// The box's top left corner in mm, or null to place it automatically.
        /// </summary>
        public Point? Position { get; set; }

        /// <summary>
        /// The side the pins are on (as <see cref="ConnectorUse.PinSide"/>), or null.
        /// </summary>
        public string? PinSide { get; set; }
    }

    /// <summary>
    /// Where a block's port is drawn on its instance boxes in a stored layout.
    /// </summary>
    public sealed class PortPlace
    {
        /// <summary>
        /// The block's name.
        /// </summary>
        public string Block { get; set; } = "";

        /// <summary>
        /// The port's name.
        /// </summary>
        public string Port { get; set; } = "";

        /// <summary>
        /// The edge, or null for the default.
        /// </summary>
        public PortSide? Side { get; set; }

        /// <summary>
        /// The place along the edge (0 first), or null for port order.
        /// </summary>
        public int? Order { get; set; }
    }

    /// <summary>
    /// The places inside one block in a stored layout: the same kinds as the top level's.
    /// </summary>
    public sealed class BlockLayout
    {
        /// <summary>
        /// The block's name.
        /// </summary>
        public string Block { get; set; } = "";

        /// <summary>
        /// Chip places inside the block, or null for none.
        /// </summary>
        public List<PartPlace>? Parts { get; set; }

        /// <summary>
        /// Gates drawn on their own inside the block, or null for none.
        /// </summary>
        public List<GatePlace>? Gates { get; set; }

        /// <summary>
        /// Instance boxes inside the block, or null for none.
        /// </summary>
        public List<InstancePlace>? Instances { get; set; }

        /// <summary>
        /// The chips in the block turned round by hand in this layout, or null for none.
        /// </summary>
        public List<PartTurn>? Turns { get; set; }

        /// <summary>
        /// The block's layout section (wire paths, buses, labels), or null.
        /// </summary>
        public SheetLayoutSection? Layout { get; set; }
    }

    /// <summary>
    /// A virtual bus: a named thick line on the sheet. Each member signal leaves its pins with a
    /// short wire that joins the bus at a 45-degree entry, named with the signal's name and its
    /// 0/1 subscript. Drawing only: the signals stay exactly as they are in the nets list.
    /// </summary>
    public sealed class BusLine
    {
        /// <summary>
        /// The bus name, such as BD_0.
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// The bend points in whole mm from the top left, every piece level or upright. Empty
        /// when no path is set yet; the bus is then not drawn and its signals are drawn as usual.
        /// </summary>
        public List<Point> Path { get; set; } = new();

        /// <summary>
        /// The signals that join the bus.
        /// </summary>
        public List<BusMember> Members { get; set; } = new();

        /// <summary>
        /// The card page the bus path is drawn on (format version 3), or null for the first page.
        /// </summary>
        public string? Page { get; set; }
    }

    /// <summary>
    /// One signal on a bus: its name and, when two signals share the name, its level.
    /// </summary>
    public sealed class BusMember
    {
        /// <summary>
        /// The signal's name.
        /// </summary>
        public string Net { get; set; } = "";

        /// <summary>
        /// The signal's active level; null matches the first signal of that name.
        /// </summary>
        public ActiveLevel? Active { get; set; }
    }

    /// <summary>
    /// A signal's wire as fixed by hand: its branches, each a list of bend points. The first
    /// branch joins two pins; each later one runs from a pin to the wire before it. A program
    /// that finds the path crossing a chip (because a chip moved) routes the signal afresh.
    /// </summary>
    public sealed class WirePath
    {
        /// <summary>
        /// The signal's name.
        /// </summary>
        public string Net { get; set; } = "";

        /// <summary>
        /// The signal's active level, which tells apart two signals of the same name (BD15 with
        /// subscript 0 and with 1). Null matches the first signal of that name.
        /// </summary>
        public ActiveLevel? Active { get; set; }

        /// <summary>
        /// The branches; every point in whole mm from the top left, each piece level or upright.
        /// </summary>
        public List<List<Point>> Branches { get; set; } = new();

        /// <summary>
        /// The card page the path is drawn on (format version 3), or null for the first page. A
        /// signal on several pages may have one path per page.
        /// </summary>
        public string? Page { get; set; }

        /// <summary>
        /// Pins of the signal the stored branches do not reach, which the layout routes onto the
        /// kept wire when the level is drawn (a new block port after Make block split the path at
        /// the block's edge). Null when the branches reach every pin.
        /// </summary>
        public List<string>? Join { get; set; }
    }

    /// <summary>
    /// The machine bus a card is for. Written in the file as nord-10, nd-100, nd-500 or unknown.
    /// </summary>
    public enum MachineBus
    {
        /// <summary>
        /// Not said yet; no bus catalogue is used and the sheet shows a warning.
        /// </summary>
        [System.Text.Json.Serialization.JsonStringEnumMemberName("unknown")]
        Unknown,

        /// <summary>
        /// The NORD-10 I/O bus: one backplane connector per card, pins 0-99.
        /// </summary>
        [System.Text.Json.Serialization.JsonStringEnumMemberName("nord-10")]
        Nord10,

        /// <summary>
        /// The NORD-100 / ND-100 bus: module plugs A, B and C (rows a, b, c).
        /// </summary>
        [System.Text.Json.Serialization.JsonStringEnumMemberName("nd-100")]
        Nd100,

        /// <summary>
        /// The ND-500 CPU crate: module plugs A, B, C and D (rows a, b, c). Added last, so the
        /// numbers of the older values stay what they were.
        /// </summary>
        [System.Text.Json.Serialization.JsonStringEnumMemberName("nd-500")]
        Nd500,
    }

    /// <summary>
    /// The file's save stamp: how many times it was saved and when last.
    /// </summary>
    public sealed class FileStamp
    {
        /// <summary>
        /// The file's revision: 1 on the first save that stamps it, one more on every save after.
        /// It counts saves of the file, not ND's drawing revisions (those are on the board).
        /// </summary>
        public int Revision { get; set; }

        /// <summary>
        /// When the file was last saved, UTC, as yyyy-MM-ddTHH:mm:ssZ.
        /// </summary>
        public string Modified { get; set; } = "";

        /// <summary>
        /// Raises the revision by one and sets the time to now. Every program that writes a sheet
        /// file calls this just before writing.
        /// </summary>
        /// <param name="netlist">
        /// The sheet about to be written.
        /// </param>
        public static void Bump(Netlist netlist)
        {
            netlist.File ??= new FileStamp();
            netlist.File.Revision++;
            netlist.File.Modified = System.DateTime.UtcNow.ToString("yyyy-MM-ddTHH:mm:ssZ", System.Globalization.CultureInfo.InvariantCulture);
        }

        /// <summary>
        /// Reads the revision of a sheet file as it is on disk now, without checking the rest of
        /// the file. Used to see whether another program saved the file since it was opened.
        /// </summary>
        /// <param name="path">
        /// The sheet file (.rsc, .rsx or an old .json).
        /// </param>
        /// <returns>
        /// The revision, 0 when the file has no stamp.
        /// </returns>
        /// <exception cref="System.IO.IOException">
        /// The file cannot be read.
        /// </exception>
        /// <exception cref="System.Text.Json.JsonException">
        /// The file is not JSON.
        /// </exception>
        public static int RevisionOnDisk(string path)
        {
            using System.Text.Json.JsonDocument d = System.Text.Json.JsonDocument.Parse(SheetFile.ReadText(path));
            if (d.RootElement.ValueKind == System.Text.Json.JsonValueKind.Object
                && d.RootElement.TryGetProperty("file", out System.Text.Json.JsonElement f)
                && f.ValueKind == System.Text.Json.JsonValueKind.Object
                && f.TryGetProperty("revision", out System.Text.Json.JsonElement r)
                && r.TryGetInt32(out int revision))
                return revision;
            return 0;
        }
    }

    /// <summary>
    /// The title block of the drawing.
    /// </summary>
    public sealed class Sheet
    {
        /// <summary>
        /// Sheet number, e.g. 2A50.
        /// </summary>
        public string Id { get; set; } = "";

        /// <summary>
        /// Title as printed.
        /// </summary>
        public string Title { get; set; } = "";

        /// <summary>
        /// Machine, e.g. NORD-10.
        /// </summary>
        public string? Machine { get; set; }

        /// <summary>
        /// Which machine bus the card is for. It picks the bus-signal and connector catalogues:
        /// a NORD-10 sheet never looks in the ND-100 ones, and the other way round. Missing in
        /// older files, which reads as <see cref="MachineBus.Unknown"/> (shown as a warning).
        /// </summary>
        public MachineBus? Bus { get; set; }

        /// <summary>
        /// Company in the title block.
        /// </summary>
        public string? Company { get; set; }

        /// <summary>
        /// Date drawn.
        /// </summary>
        public string? Drawn { get; set; }

        /// <summary>
        /// Date of the last update.
        /// </summary>
        public string? Updated { get; set; }

        /// <summary>
        /// Where the scan is.
        /// </summary>
        public SourceReference Source { get; set; } = new();

        /// <summary>
        /// Free text.
        /// </summary>
        public string? Note { get; set; }
    }

    /// <summary>
    /// A scanned document and a page in it.
    /// </summary>
    public sealed class SourceReference
    {
        /// <summary>
        /// Path relative to src/.
        /// </summary>
        public string Document { get; set; } = "";

        /// <summary>
        /// 1-based PDF page.
        /// </summary>
        public int? PdfPage { get; set; }

        /// <summary>
        /// Rendered page image, relative to src/.
        /// </summary>
        public string? Image { get; set; }
    }

    /// <summary>
    /// One chip.
    /// </summary>
    public sealed class Part
    {
        /// <summary>
        /// Board position as printed on the drawing (13D, 7-8C-D).
        /// </summary>
        public string Ref { get; set; } = "";

        /// <summary>
        /// Part type (7442, COM2601).
        /// </summary>
        public string Type { get; set; } = "";

        /// <summary>
        /// What it does on this card.
        /// </summary>
        public string? Function { get; set; }

        /// <summary>
        /// How sure.
        /// </summary>
        public Confidence Confidence { get; set; }

        /// <summary>
        /// Free text.
        /// </summary>
        public string? Note { get; set; }

        /// <summary>
        /// Where the top left corner of the chip's frame is drawn (mm from top left), or null when
        /// not placed by hand. The editor writes it when a chip is placed or moved.
        /// </summary>
        public Point? Position { get; set; }

        /// <summary>
        /// Turned round by hand: true draws the chip mirrored left to right (its pins and
        /// symbols on the other side), false never turns it, null lets the layout decide (it
        /// turns a chip whose line pins face away from their connector box). The hand choice
        /// wins over the layout's.
        /// </summary>
        public bool? Turned { get; set; }

        /// <summary>
        /// For a passive part (resistor, capacitor, see <see cref="PassiveParts"/>): the value as
        /// written on the drawing, such as <c>1k</c> or <c>470p</c>; null when the drawing gives
        /// none. Never filled in from anything but the drawing.
        /// </summary>
        public string? Value { get; set; }

        /// <summary>
        /// For a passive part: the tolerance as written on the drawing, such as <c>5%</c>, or null.
        /// </summary>
        public string? Tolerance { get; set; }

        /// <summary>
        /// How sure <see cref="Value"/> and <see cref="Tolerance"/> are; null means the same as the
        /// part's own <see cref="Confidence"/>.
        /// </summary>
        public Confidence? ValueConfidence { get; set; }

        /// <summary>
        /// For a part the drawing gives no name (a pull-up drawn without a reference): the board
        /// position of the chip it serves, such as <c>13D</c>. Its automatic name is made from it
        /// (<see cref="PassiveParts.AutoName"/>). Null for a part the drawing names.
        /// </summary>
        public string? Serves { get; set; }

        /// <summary>
        /// The id of the card page the part is on (format version 3); null in older files and
        /// inside a block.
        /// </summary>
        public string? Page { get; set; }
    }

    /// <summary>
    /// One gate inside a part.
    /// </summary>
    public sealed class Gate
    {
        /// <summary>
        /// Unique id, e.g. 11D/1.
        /// </summary>
        public string Id { get; set; } = "";

        /// <summary>
        /// The part ref it is in.
        /// </summary>
        public string Part { get; set; } = "";

        /// <summary>
        /// Logic function.
        /// </summary>
        public GateKind Kind { get; set; }

        /// <summary>
        /// Input pin numbers.
        /// </summary>
        public List<int> Inputs { get; set; } = new();

        /// <summary>
        /// Output pin number.
        /// </summary>
        public int Output { get; set; }

        /// <summary>
        /// Where it is drawn on the scan (mm from top left), or null when not measured.
        /// </summary>
        public Point? Position { get; set; }

        /// <summary>
        /// Where the gate is drawn on its own, moved by hand away from its chip's frame: the top
        /// left of its symbol in mm from the drawing's top left, or null when it is drawn inside
        /// the frame. Drawing only. A chip keeps at least one gate in its frame.
        /// </summary>
        public Point? Place { get; set; }

        /// <summary>
        /// How sure.
        /// </summary>
        public Confidence Confidence { get; set; }

        /// <summary>
        /// Free text.
        /// </summary>
        public string? Note { get; set; }
    }

    /// <summary>
    /// A position in millimetres.
    /// </summary>
    public sealed class Point
    {
        /// <summary>
        /// From the left.
        /// </summary>
        public double X { get; set; }

        /// <summary>
        /// From the top.
        /// </summary>
        public double Y { get; set; }
    }

    /// <summary>
    /// One signal line.
    /// </summary>
    public sealed class Net
    {
        /// <summary>
        /// Name as on the drawing, without subscript.
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// The subscript.
        /// </summary>
        public ActiveLevel Active { get; set; }

        /// <summary>
        /// The label exactly as printed on the drawing, when it is written differently from
        /// <see cref="Name"/> plus <see cref="Active"/>. ND's computer-drawn sheets mark active
        /// low with a tilde inside the name: card 3207 prints <c>BD~00</c>, stored as name BD00,
        /// active low, printed "BD~00". Kept so a search for the printed spelling finds the net
        /// and a reviewer can compare the file with the page word for word (owner ruling
        /// 2026-11-27). Null when the drawing writes the name the usual way.
        /// </summary>
        public string? Printed { get; set; }

        /// <summary>
        /// What drives the line, or null when not read yet.
        /// </summary>
        public LineDrive? Drive { get; set; }

        /// <summary>
        /// How sure <see cref="Drive"/> is.
        /// </summary>
        public Confidence? DriveConfidence { get; set; }

        /// <summary>
        /// For an open-collector line: the pull-up as written on the drawing, or "open".
        /// </summary>
        public string? PullUp { get; set; }

        /// <summary>
        /// True when the signal is a supply on this card that is not one of the fixed supply
        /// names (+5V, GND, ...): AVC on card 3207, a 5.6 V made on the card. Power and ground
        /// pins may sit on it. Null (left out of the file) for every other signal.
        /// </summary>
        public bool? Supply { get; set; }

        /// <summary>
        /// The pins it joins.
        /// </summary>
        public List<PinReference> Pins { get; set; } = new();

        /// <summary>
        /// Free text: notes about the signal.
        /// </summary>
        public string? Note { get; set; }

        /// <summary>
        /// What the signal does, in plain words, or null when not known. Never made up: only
        /// what a source says (see <see cref="DescriptionSource"/>).
        /// </summary>
        public string? Description { get; set; }

        /// <summary>
        /// Where <see cref="Description"/> came from and how sure it is, or null.
        /// </summary>
        public DescriptionSource? DescriptionSource { get; set; }

        /// <summary>
        /// Short tags for what the signal is for (such as "interrupt", "status", "clock"), or
        /// null for none.
        /// </summary>
        public List<string>? Function { get; set; }
    }

    /// <summary>
    /// The kind of place a signal's description came from.
    /// </summary>
    public enum SourceKind
    {
        /// <summary>
        /// The drawing itself.
        /// </summary>
        Drawing,

        /// <summary>
        /// A manual or data sheet.
        /// </summary>
        Manual,

        /// <summary>
        /// A reading document written from the drawing (such as docs/2A50-reading.md).
        /// </summary>
        Reading,

        /// <summary>
        /// Worked out from other facts plus an assumption.
        /// </summary>
        Inferred,

        /// <summary>
        /// The ND PCB catalogue (pcb.json, scraped from norsk-data.com); the place is the
        /// board's page there.
        /// </summary>
        Catalogue,
    }

    /// <summary>
    /// Where a signal's description came from.
    /// </summary>
    public sealed class DescriptionSource
    {
        /// <summary>
        /// The kind of source.
        /// </summary>
        public SourceKind Kind { get; set; }

        /// <summary>
        /// The document, such as "docs/2A50-reading.md" or a manual's number, or null.
        /// </summary>
        public string? Document { get; set; }

        /// <summary>
        /// Where in it: a section heading or a page, or null.
        /// </summary>
        public string? Place { get; set; }

        /// <summary>
        /// How sure the description is.
        /// </summary>
        public Confidence Confidence { get; set; }

        /// <summary>
        /// The source's own words, copied as they are, or null.
        /// </summary>
        public string? Quote { get; set; }

        /// <summary>
        /// Free text about the source: how its words map to the sheet, for example.
        /// </summary>
        public string? Note { get; set; }
    }

    /// <summary>
    /// One pin on a net.
    /// </summary>
    public sealed class PinReference
    {
        /// <summary>
        /// Where the pin is: the part reference, a dot and the pin number (13D.7); P. and a number for a
        /// backplane pin; F. and a number for a front-connector pin.
        /// </summary>
        public string At { get; set; } = "";

        /// <summary>
        /// How sure.
        /// </summary>
        public Confidence Confidence { get; set; }

        /// <summary>
        /// Free text.
        /// </summary>
        public string? Note { get; set; }

        /// <summary>
        /// The part ref: everything before the last dot. Worked out from <see cref="At"/>, so it
        /// is not written to the file (the format has only "at").
        /// </summary>
        /// <exception cref="System.FormatException">
        /// <see cref="At"/> has no part before a dot.
        /// </exception>
        [System.Text.Json.Serialization.JsonIgnore]
        public string PartRef
        {
            get
            {
                int dot = At.LastIndexOf('.');
                if (dot <= 0)
                    throw new System.FormatException($"\"{At}\" is not <part>.<pin number>.");
                return At.Substring(0, dot);
            }
        }

        /// <summary>
        /// The pin number: everything after the last dot. A connector pin with a row (P.C.a17)
        /// gives its pin key, row index x 1000 + number (see <see cref="ConnectorPins"/>).
        /// Worked out from <see cref="At"/>, so it is not written to the file.
        /// </summary>
        [System.Text.Json.Serialization.JsonIgnore]
        public int Pin => ConnectorPins.TryParsePin(System.MemoryExtensions.AsSpan(At, At.LastIndexOf('.') + 1), out int key)
            ? key
            : throw new System.FormatException($"\"{At}\" is not <part>.<pin number>.");
    }

    /// <summary>
    /// A sheet's own display settings (the optional "display" section). Every value is
    /// optional: a missing one means "use the viewer's default".
    /// </summary>
    public sealed class SheetDisplay
    {
        /// <summary>
        /// How active-low signals are written: "slash" (/NAME), "tilde" (~NAME) or "subscript"
        /// (ND's 0 and 1).
        /// </summary>
        public string? NameStyle { get; set; }

        /// <summary>
        /// The symbol style: "nd" (the 1976 manual) or "modern".
        /// </summary>
        public string? Symbols { get; set; }

        /// <summary>
        /// The colour theme by name, such as "Light" or "Dark".
        /// </summary>
        public string? Theme { get; set; }

        /// <summary>
        /// Show pin numbers.
        /// </summary>
        public bool? PinNumbers { get; set; }

        /// <summary>
        /// Show board positions before chip types.
        /// </summary>
        public bool? BoardPositions { get; set; }

        /// <summary>
        /// Show direction arrows on block ports.
        /// </summary>
        public bool? PortArrows { get; set; }

        /// <summary>
        /// Draw the sheet's buses (off: every member on its own).
        /// </summary>
        public bool? Buses { get; set; }

        /// <summary>
        /// Make a traced signal pulse (off: it is shown still).
        /// </summary>
        public bool? TracePulse { get; set; }

        /// <summary>
        /// How thick every line is drawn, as a factor of the normal widths (1 = normal, 0.5 =
        /// half, 2 = twice). The viewer keeps it between 0.5 and 3.
        /// </summary>
        public double? LineWidth { get; set; }

        /// <summary>
        /// The chip count above which a block of this sheet is split into pages; null uses the
        /// settings file's <c>pages.chipsPerPage</c> (default 16). Layout only, never connections.
        /// </summary>
        public int? ChipsPerPage { get; set; }

        /// <summary>
        /// True when no value is set, so the section can be left out of the file.
        /// </summary>
        /// <returns>
        /// True when empty.
        /// </returns>
        public bool IsEmpty() => NameStyle == null && Symbols == null && Theme == null && PinNumbers == null
            && BoardPositions == null && PortArrows == null && Buses == null && TracePulse == null && LineWidth == null && ChipsPerPage == null;
    }
}
