//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// What a drawing step shows. Every output (SVG, the window) picks the colour from the role,
    /// so the layout code never names a colour and every theme can recolour the whole sheet.
    /// </summary>
    public enum DrawRole
    {
        /// <summary>
        /// The sheet title line.
        /// </summary>
        Title,

        /// <summary>
        /// The frame around a chip at its board position.
        /// </summary>
        PartOutline,

        /// <summary>
        /// The chip's position code and type ("11D 7402").
        /// </summary>
        PartLabel,

        /// <summary>
        /// A gate symbol's own lines.
        /// </summary>
        Symbol,

        /// <summary>
        /// A pin line from a symbol out to its signal.
        /// </summary>
        PinLine,

        /// <summary>
        /// A small pin number beside a pin line.
        /// </summary>
        PinNumber,

        /// <summary>
        /// A signal name at a pin.
        /// </summary>
        SignalName,

        /// <summary>
        /// Lower-priority text such as a chip's function.
        /// </summary>
        Note,

        /// <summary>
        /// A routed wire between two pins of one signal.
        /// </summary>
        Wire,

        /// <summary>
        /// The small dot at the end of a pin line, where a wire starts; picks the pin itself.
        /// </summary>
        PinDot,

        /// <summary>
        /// The ND net-label diamond at the end of a pin's short stub, in front of the signal name:
        /// the signal goes on elsewhere on the sheet under that name, without a drawn wire.
        /// </summary>
        NetLabel,

        /// <summary>
        /// A datasheet pin name written inside a chip drawn as a box of pins.
        /// </summary>
        PinName,

        /// <summary>
        /// A virtual bus line and its name: drawn thicker than a wire, thinner than a chip frame.
        /// </summary>
        Bus,

        /// <summary>
        /// The direction arrow on a block port pin, drawn filled.
        /// </summary>
        PortArrow,

        /// <summary>
        /// A chip's board position (11D) before its type: written muted.
        /// </summary>
        BoardPosition,

        /// <summary>
        /// The dot where a wire branches into three or more ways.
        /// </summary>
        Junction,

        /// <summary>
        /// The band across the top of a block instance box, behind its name.
        /// </summary>
        BlockHeader,

        /// <summary>
        /// An off-page marker: the small box after a signal's label naming the other pages the
        /// signal is on. Clicking it goes there.
        /// </summary>
        OffPage,
    }

    /// <summary>
    /// Line widths shared by the window and the SVG output, so both draw the sheet the same way.
    /// Chip frames and gate symbols are drawn clearly thicker than signal lines, so the parts
    /// stand out from the wires.
    /// </summary>
    public static class LineWidths
    {
        /// <summary>
        /// A wire: the reference width.
        /// </summary>
        public const double Wire = 1.1;

        /// <summary>
        /// A pin line and a pin dot: a little thinner than a wire.
        /// </summary>
        public const double Pin = 0.9;

        /// <summary>
        /// The outline of a net-label diamond.
        /// </summary>
        public const double Label = 1.2;

        /// <summary>
        /// Chip, gate and block outlines: 1.7 times a wire, so a body stands out from its wires
        /// without looking heavy (it was 3 times, which the owner found too thick).
        /// </summary>
        public const double Outline = 1.7 * Wire;

        /// <summary>
        /// A virtual bus: much thicker than a wire, a little thicker than an outline.
        /// </summary>
        public const double Bus = 4 * Wire;

        /// <summary>
        /// The radius of a junction dot.
        /// </summary>
        public const double JunctionRadius = 2.6;

        /// <summary>
        /// The line width of a drawing step (see <see cref="SchematicStyle.Of"/>).
        /// </summary>
        /// <param name="it">
        /// The step.
        /// </param>
        /// <returns>
        /// Its width.
        /// </returns>
        public static double Of(DrawItem it) => SchematicStyle.Of(it).Width;
    }

    /// <summary>
    /// The kind of one drawing step.
    /// </summary>
    public enum DrawKind
    {
        /// <summary>
        /// Straight line from (X1,Y1) to (X2,Y2).
        /// </summary>
        Line,

        /// <summary>
        /// Rectangle at (X1,Y1) with width X2 and height Y2.
        /// </summary>
        Rect,

        /// <summary>
        /// Circle centred on (X1,Y1) with radius X2.
        /// </summary>
        Circle,

        /// <summary>
        /// Outline built from <see cref="DrawItem.Path"/>.
        /// </summary>
        Path,

        /// <summary>
        /// Text with its baseline at (X1,Y1).
        /// </summary>
        Text,

        /// <summary>
        /// Starts a named group (a part or a gate); <see cref="DrawItem.Owner"/> names it.
        /// </summary>
        GroupStart,

        /// <summary>
        /// Ends the most recent group.
        /// </summary>
        GroupEnd,
    }

    /// <summary>
    /// Where text sits relative to its anchor point.
    /// </summary>
    public enum TextAnchor
    {
        /// <summary>
        /// Text starts at the point.
        /// </summary>
        Start,

        /// <summary>
        /// Text is centred on the point.
        /// </summary>
        Middle,

        /// <summary>
        /// Text ends at the point.
        /// </summary>
        End,
    }

    /// <summary>
    /// One step of an outline path.
    /// </summary>
    public enum PathOp
    {
        /// <summary>
        /// Start a new figure at (X,Y).
        /// </summary>
        MoveTo,

        /// <summary>
        /// Straight line to (X,Y).
        /// </summary>
        LineTo,

        /// <summary>
        /// Quadratic curve with control point (CX,CY) ending at (X,Y).
        /// </summary>
        QuadTo,

        /// <summary>
        /// Circular arc of radius R ending at (X,Y), turning clockwise.
        /// </summary>
        ArcClockwiseTo,

        /// <summary>
        /// Close the figure back to its start.
        /// </summary>
        Close,

        /// <summary>
        /// Circular arc of radius R ending at (X,Y), turning anticlockwise: a clockwise arc
        /// seen in a mirror (a gate symbol of a chip drawn turned round).
        /// </summary>
        ArcAnticlockwiseTo,
    }

    /// <summary>
    /// One step of a path outline.
    /// </summary>
    public readonly struct PathSegment
    {
        /// <summary>
        /// What the step does.
        /// </summary>
        public readonly PathOp Op;

        /// <summary>
        /// End point X.
        /// </summary>
        public readonly double X;

        /// <summary>
        /// End point Y.
        /// </summary>
        public readonly double Y;

        /// <summary>
        /// Curve control point X (QuadTo) or the radius (ArcClockwiseTo).
        /// </summary>
        public readonly double CX;

        /// <summary>
        /// Curve control point Y (QuadTo).
        /// </summary>
        public readonly double CY;

        /// <summary>
        /// Creates a path step.
        /// </summary>
        /// <param name="op">
        /// What the step does.
        /// </param>
        /// <param name="x">
        /// End point X.
        /// </param>
        /// <param name="y">
        /// End point Y.
        /// </param>
        /// <param name="cx">
        /// Curve control point X, or the arc radius.
        /// </param>
        /// <param name="cy">
        /// Curve control point Y.
        /// </param>
        public PathSegment(PathOp op, double x, double y, double cx = 0, double cy = 0)
        {
            Op = op;
            X = x;
            Y = y;
            CX = cx;
            CY = cy;
        }
    }

    /// <summary>
    /// A point in drawing units.
    /// </summary>
    public readonly struct DrawPoint
    {
        /// <summary>
        /// X in drawing units.
        /// </summary>
        public readonly double X;

        /// <summary>
        /// Y in drawing units.
        /// </summary>
        public readonly double Y;

        /// <summary>
        /// Creates a point.
        /// </summary>
        /// <param name="x">
        /// X in drawing units.
        /// </param>
        /// <param name="y">
        /// Y in drawing units.
        /// </param>
        public DrawPoint(double x, double y)
        {
            X = x;
            Y = y;
        }
    }

    /// <summary>
    /// The frame round one chip, in drawing units.
    /// </summary>
    public readonly struct PartFrame
    {
        /// <summary>
        /// Left edge.
        /// </summary>
        public readonly double X;

        /// <summary>
        /// Top edge.
        /// </summary>
        public readonly double Y;

        /// <summary>
        /// Width.
        /// </summary>
        public readonly double Width;

        /// <summary>
        /// Height.
        /// </summary>
        public readonly double Height;

        /// <summary>
        /// Creates a frame.
        /// </summary>
        /// <param name="x">
        /// Left edge.
        /// </param>
        /// <param name="y">
        /// Top edge.
        /// </param>
        /// <param name="width">
        /// Width.
        /// </param>
        /// <param name="height">
        /// Height.
        /// </param>
        public PartFrame(double x, double y, double width, double height)
        {
            X = x;
            Y = y;
            Width = width;
            Height = height;
        }
    }

    /// <summary>
    /// One drawing step: a shape or a piece of text, with its role, how sure the reading is, and
    /// which part, gate or signal it belongs to (used to pick it with the mouse).
    /// </summary>
    public sealed class DrawItem
    {
        /// <summary>
        /// What kind of step this is.
        /// </summary>
        public DrawKind Kind;

        /// <summary>
        /// What it shows; chooses the colour.
        /// </summary>
        public DrawRole Role;

        /// <summary>
        /// How sure the reading behind it is. Inferred items are drawn in their own colour.
        /// </summary>
        public Confidence Confidence;

        /// <summary>
        /// First coordinate pair, see <see cref="DrawKind"/> for the meaning per kind.
        /// </summary>
        public double X1, Y1;

        /// <summary>
        /// Second coordinate pair, see <see cref="DrawKind"/> for the meaning per kind.
        /// </summary>
        public double X2, Y2;

        /// <summary>
        /// Dashed outline (a part whose type is not proved).
        /// </summary>
        public bool Dashed;

        /// <summary>
        /// The path steps for <see cref="DrawKind.Path"/>.
        /// </summary>
        public PathSegment[]? Path;

        /// <summary>
        /// The text for <see cref="DrawKind.Text"/>.
        /// </summary>
        public string Text = "";

        /// <summary>
        /// Text written after <see cref="Text"/> as a lowered, smaller subscript - ND's 1 (active
        /// high) or 0 (active low) on a signal name. Empty for none.
        /// </summary>
        public string Subscript = "";

        /// <summary>
        /// Font size in drawing units.
        /// </summary>
        public double FontSize = 10;

        /// <summary>
        /// Bold text.
        /// </summary>
        public bool Bold;

        /// <summary>
        /// Where the text sits relative to (X1,Y1).
        /// </summary>
        public TextAnchor Anchor;

        /// <summary>
        /// What this step belongs to, written as "part:11D", "gate:11D/1", "net:BD0" or "pin:11D.3". Empty when
        /// it belongs to nothing that can be picked (the title).
        /// </summary>
        public string Owner = "";

        /// <summary>
        /// The font size of a subscript: 0.8 of the text, at least 8 so it can be read, but never
        /// bigger than the text itself (a chip pin name is 7: its 0 is 7 too).
        /// </summary>
        /// <param name="fontSize">
        /// The size of the text it follows.
        /// </param>
        /// <returns>
        /// The subscript's size.
        /// </returns>
        public static double SubscriptSize(double fontSize) => Math.Min(fontSize, Math.Max(8, fontSize * 0.8));

        /// <summary>
        /// A copy of this step (the path, if any, is shared: paths are never changed after drawing).
        /// </summary>
        /// <returns>
        /// The copy.
        /// </returns>
        public DrawItem Clone() => (DrawItem)MemberwiseClone();
    }

    /// <summary>
    /// A whole sheet as a list of drawing steps, in drawing units. Built once by
    /// <see cref="SheetLayout"/>; written out by <see cref="SvgRenderer"/> and drawn on screen by the
    /// desktop viewer, so the two always show the same thing.
    /// </summary>
    public sealed class SchematicDrawing
    {
        /// <summary>
        /// Creates an empty drawing of the given size.
        /// </summary>
        /// <param name="width">
        /// Width in drawing units.
        /// </param>
        /// <param name="height">
        /// Height in drawing units.
        /// </param>
        public SchematicDrawing(double width, double height)
        {
            Width = width;
            Height = height;
        }

        /// <summary>
        /// Width in drawing units.
        /// </summary>
        public double Width { get; }

        /// <summary>
        /// Height in drawing units.
        /// </summary>
        public double Height { get; }

        /// <summary>
        /// The steps, in drawing order.
        /// </summary>
        public List<DrawItem> Items { get; } = new();

        /// <summary>
        /// Where each drawn pin ends ("11D.3"), which is where its wires start. Pins that are not
        /// drawn (backplane P., front F., or a chip with no catalogue file) are not in it.
        /// </summary>
        public Dictionary<string, DrawPoint> Pins { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// The frame of each chip, by part reference.
        /// </summary>
        public Dictionary<string, PartFrame> Frames { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// The box of each drawn gate symbol, by gate id (13D/6): inside its chip's frame, or on
        /// its own where it was moved by hand (<see cref="RetroSchematic.Model.Gate.Place"/>).
        /// </summary>
        public Dictionary<string, PartFrame> GateFrames { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// The box of each block instance, by instance name.
        /// </summary>
        public Dictionary<string, PartFrame> InstanceFrames { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// The chips drawn turned round (mirrored left to right), by hand or by the layout.
        /// </summary>
        public HashSet<string> Turned { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// The box of each connector, by connector reference (P, F, P.A ...), and of each box of
        /// its own of a connector (<c>P#modem</c>).
        /// </summary>
        public Dictionary<string, PartFrame> ConnectorFrames { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// How far right everything stored on the sheet (positions, wire and bus paths) is drawn,
        /// in drawing units: the room made on the left for a connector box. A position read off
        /// the drawing and written back takes it away again (<see cref="SheetLayout.XToMm"/>).
        /// </summary>
        public double ShiftX { get; set; }

        /// <summary>
        /// Where each port pin of an instance meets its box, by "U1:PORT": the place a trace
        /// marks where a signal goes inside a block.
        /// </summary>
        public Dictionary<string, DrawPoint> PortEdges { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// The bus ports of instances that are joined to a virtual bus on this level, by
        /// "U1:PORT", with the name of the bus each one joins.
        /// </summary>
        public Dictionary<string, string> BusPorts { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// How the signal names in this drawing are written.
        /// </summary>
        public SignalNameStyle NameStyle { get; set; } = SignalNames.Default;

        /// <summary>
        /// The factor every line width is drawn with (the "Line width" setting; 1 = normal).
        /// </summary>
        public double LineScale { get; set; } = 1;

        /// <summary>
        /// Every wired signal's branches as laid (bend points in drawing units), so the editor can
        /// fix a wire's current path into the sheet's layout section.
        /// </summary>
        public Dictionary<string, List<List<DrawPoint>>> WireBranches { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// On the whole-card plane: the signals that end in a name tag at their port ends instead
        /// of a wire between the frames, by key, with why (see <see cref="CardPlane"/>).
        /// </summary>
        public Dictionary<string, string> NameTags { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// Signals whose stored wire path was kept as it was.
        /// </summary>
        public List<string> KeptWires { get; } = new();

        /// <summary>
        /// Signals whose stored wire path broke a routing rule (most often: a chip was moved onto
        /// it) and was dropped; each got a fresh route, or labels.
        /// </summary>
        public List<string> Rerouted { get; } = new();

        /// <summary>
        /// For each signal in <see cref="Rerouted"/>, why its stored path was dropped ("CLK: branch
        /// 2 runs through a chip ... at (300, 120)").
        /// </summary>
        public List<string> RerouteReasons { get; } = new();

        /// <summary>
        /// Every drawn name label at a pin, by pin ("11D.3"): its signal, where it starts and the
        /// box it takes, so a label can be picked and dragged.
        /// </summary>
        public Dictionary<string, LabelSpot> Labels { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// Why a label place set by hand (<c>layout.labels</c>) was not used, one line per label
        /// ("11D.3: the place lies on chip 12D; the label is drawn at its pin").
        /// </summary>
        public List<string> LabelNotes { get; } = new();

        /// <summary>
        /// Every drawn bus's path as laid (bend points in drawing units), by bus name.
        /// </summary>
        public Dictionary<string, List<DrawPoint>> BusPaths { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// What went wrong with a bus, in plain words: no path yet, a stored path through a chip
        /// that was routed afresh, a member pin that could not reach the bus (it keeps its label).
        /// </summary>
        public List<string> BusProblems { get; } = new();

        /// <summary>
        /// True when this drawing is one part of a split card page; its buses are then routed
        /// again to fit it instead of taking the card page's stored path.
        /// </summary>
        public bool OnSplitPage { get; set; }

        /// <summary>
        /// For each signal with an off-page marker on this page, by key: the other drawn pages
        /// it is on, in page order.
        /// </summary>
        public Dictionary<string, List<string>> OffPage { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// For each signal with an off-page marker on this page: how far the marker reaches past
        /// the end of the signal's name (the gap and the box). The layout keeps that room free
        /// beside every label of the signal, as it keeps the label's own room.
        /// </summary>
        internal Dictionary<Net, double> MarkerRooms { get; } = new(ReferenceEqualityComparer.Instance);

        /// <summary>
        /// The owner ("part:11D", "gate:11D/1", "net:BD0", "pin:11D.3") of what lies under a point,
        /// or an empty string. The smaller, deliberate target wins: a pin dot, then a signal name
        /// or part label, then a gate, then a wire, then the rest of the part frame. A wire that
        /// runs across a label therefore does not hide the label.
        /// </summary>
        /// <param name="x">
        /// Point X in drawing units.
        /// </param>
        /// <param name="y">
        /// Point Y in drawing units.
        /// </param>
        /// <returns>
        /// The owner of the item under the point, or an empty string.
        /// </returns>
        public string HitTest(double x, double y)
        {
            string best = "";
            int bestRank = int.MaxValue;
            for (int i = 0; i < Items.Count; i++)
            {
                DrawItem it = Items[i];
                if (it.Owner.Length == 0 || it.Kind == DrawKind.GroupStart || it.Kind == DrawKind.GroupEnd)
                    continue;
                Bounds(it, out double left, out double top, out double right, out double bottom);
                if (x < left || x > right || y < top || y > bottom)
                    continue;
                int rank = Rank(it);
                if (rank < bestRank)
                {
                    bestRank = rank;
                    best = it.Owner;
                }
            }
            return best;
        }

        /// <summary>
        /// The box an item covers. Text width is estimated at 0.6 x the font size per character,
        /// which is the monospace width the sheet is drawn with.
        /// </summary>
        /// <param name="it">
        /// The drawing step.
        /// </param>
        /// <param name="left">
        /// Left edge.
        /// </param>
        /// <param name="top">
        /// Top edge.
        /// </param>
        /// <param name="right">
        /// Right edge.
        /// </param>
        /// <param name="bottom">
        /// Bottom edge.
        /// </param>
        public static void Bounds(DrawItem it, out double left, out double top, out double right, out double bottom)
        {
            BoundsCore(it, out left, out top, out right, out bottom);
        }

        /// <summary>
        /// Whether a drawing step has to be drawn for a view: it lies at least partly inside the
        /// visible area, and a text is not too small to read. Big cards (card 3207 has about 395
        /// chips) draw only what can be seen this way.
        /// </summary>
        /// <param name="it">
        /// The drawing step.
        /// </param>
        /// <param name="left">
        /// Left edge of the visible area, in drawing units.
        /// </param>
        /// <param name="top">
        /// Top edge of the visible area.
        /// </param>
        /// <param name="right">
        /// Right edge of the visible area.
        /// </param>
        /// <param name="bottom">
        /// Bottom edge of the visible area.
        /// </param>
        /// <param name="minFontSize">
        /// The smallest font size, in drawing units, worth drawing; 0 draws every text.
        /// </param>
        /// <returns>
        /// True to draw the step; a group start or end is always true.
        /// </returns>
        public static bool Visible(DrawItem it, double left, double top, double right, double bottom, double minFontSize)
        {
            if (it.Kind == DrawKind.GroupStart || it.Kind == DrawKind.GroupEnd)
                return true;
            if (it.Kind == DrawKind.Text && it.FontSize < minFontSize)
                return false;
            BoundsCore(it, out double l, out double t, out double r, out double b);
            return r >= left && l <= right && b >= top && t <= bottom;
        }

        /// <summary>
        /// How strongly an item claims a click; lower wins. See <see cref="HitTest"/>.
        /// </summary>
        /// <param name="it">
        /// The drawing step.
        /// </param>
        /// <returns>
        /// 0 (pin dot) to 4 (part frame).
        /// </returns>
        private static int Rank(DrawItem it)
        {
            if (it.Role == DrawRole.PinDot)
                return 0;
            if (it.Role == DrawRole.SignalName || it.Role == DrawRole.NetLabel || it.Role == DrawRole.OffPage || it.Role == DrawRole.PartLabel || it.Role == DrawRole.BoardPosition || it.Role == DrawRole.PinName)
                return 1;
            if (it.Owner.StartsWith("gate:", StringComparison.Ordinal))
                return 2;
            if (it.Role == DrawRole.Wire)
                return 3;
            return 4;
        }

        // widens a box by the short clockwise arc of radius r from (x0, y0) to (x1, y1)
        private static void ArcBox(double x0, double y0, double x1, double y1, double r, ref double left, ref double top, ref double right, ref double bottom)
        {
            double dx = x1 - x0, dy = y1 - y0;
            double chord = Math.Sqrt((dx * dx) + (dy * dy));
            if (chord == 0 || r <= 0)
                return;
            double half = Math.Min(chord / 2, r);
            // the bulge side: the chord's direction turned a quarter towards the left of the
            // screen's clockwise turn, which with Y down is (dy, -dx)
            double bx = dy / chord, by = -dx / chord;
            double mx = (x0 + x1) / 2, my = (y0 + y1) / 2;
            double h = Math.Sqrt((r * r) - (half * half));
            double cx = mx - (bx * h), cy = my - (by * h);
            ArcExtreme(cx + r, cy, mx, my, bx, by, ref left, ref top, ref right, ref bottom);
            ArcExtreme(cx - r, cy, mx, my, bx, by, ref left, ref top, ref right, ref bottom);
            ArcExtreme(cx, cy + r, mx, my, bx, by, ref left, ref top, ref right, ref bottom);
            ArcExtreme(cx, cy - r, mx, my, bx, by, ref left, ref top, ref right, ref bottom);
        }

        // takes in one of the circle's four outer points when it lies on the arc's side of the chord
        private static void ArcExtreme(double x, double y, double mx, double my, double bx, double by, ref double left, ref double top, ref double right, ref double bottom)
        {
            if (((x - mx) * bx) + ((y - my) * by) <= 0)
                return;
            left = Math.Min(left, x);
            right = Math.Max(right, x);
            top = Math.Min(top, y);
            bottom = Math.Max(bottom, y);
        }

        // the box of one drawing step (see Bounds)
        private static void BoundsCore(DrawItem it, out double left, out double top, out double right, out double bottom)
        {
            switch (it.Kind)
            {
                case DrawKind.Rect:
                    left = it.X1; top = it.Y1; right = it.X1 + it.X2; bottom = it.Y1 + it.Y2;
                    return;
                case DrawKind.Circle:
                    left = it.X1 - it.X2; top = it.Y1 - it.X2; right = it.X1 + it.X2; bottom = it.Y1 + it.X2;
                    return;
                case DrawKind.Text:
                    double w = 0.6 * it.FontSize * (it.Text.Length + (0.7 * it.Subscript.Length));
                    left = it.Anchor == TextAnchor.Start ? it.X1 : it.Anchor == TextAnchor.Middle ? it.X1 - (w / 2) : it.X1 - w;
                    right = left + w;
                    top = it.Y1 - it.FontSize;
                    bottom = it.Y1 + (0.3 * it.FontSize);
                    return;
                case DrawKind.Path:
                    left = double.MaxValue; top = double.MaxValue; right = double.MinValue; bottom = double.MinValue;
                    PathSegment[] p = it.Path!;
                    double lastX = 0, lastY = 0;
                    for (int i = 0; i < p.Length; i++)
                    {
                        if (p[i].Op == PathOp.Close)
                            continue;
                        left = Math.Min(left, p[i].X); right = Math.Max(right, p[i].X);
                        top = Math.Min(top, p[i].Y); bottom = Math.Max(bottom, p[i].Y);
                        if (p[i].Op == PathOp.QuadTo)
                        {
                            // a quadratic curve stays inside the box of its ends and its control point
                            left = Math.Min(left, p[i].CX); right = Math.Max(right, p[i].CX);
                            top = Math.Min(top, p[i].CY); bottom = Math.Max(bottom, p[i].CY);
                        }
                        else if (p[i].Op == PathOp.ArcClockwiseTo)
                        {
                            // the short clockwise arc (as SvgRenderer and the canvas draw it, Y
                            // down) is the part of its circle on the bulge side of the chord; the
                            // circle's left, right, top and bottom points on that side widen the box
                            // (an AND gate's round front)
                            ArcBox(lastX, lastY, p[i].X, p[i].Y, p[i].CX, ref left, ref top, ref right, ref bottom);
                        }
                        else if (p[i].Op == PathOp.ArcAnticlockwiseTo)
                        {
                            // the anticlockwise arc from A to B is the clockwise arc from B to A
                            ArcBox(p[i].X, p[i].Y, lastX, lastY, p[i].CX, ref left, ref top, ref right, ref bottom);
                        }
                        lastX = p[i].X;
                        lastY = p[i].Y;
                    }
                    return;
                default:
                    // a line: its box, widened by 2 units so a thin line can still be picked
                    left = Math.Min(it.X1, it.X2) - 2; right = Math.Max(it.X1, it.X2) + 2;
                    top = Math.Min(it.Y1, it.Y2) - 2; bottom = Math.Max(it.Y1, it.Y2) + 2;
                    return;
            }
        }
    }
}
