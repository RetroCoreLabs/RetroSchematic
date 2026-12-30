//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text.RegularExpressions;

namespace RetroSchematic.Model
{
    /// <summary>
    /// A board type's chip grid (catalog/boards/*.json): the board size and where ND's numbered
    /// columns lie, measured once from photos of several boards of the type. Positions are in
    /// millimetres on the component side, x from the left edge and y from the top edge, with
    /// the backplane edge (the gold fingers) at the top. The solder side is the same grid
    /// mirrored left to right.
    /// </summary>
    public sealed class BoardTemplate
    {
        /// <summary>
        /// The file name without ".json", such as "nord10-card".
        /// </summary>
        public string Id { get; set; } = "";

        /// <summary>
        /// A title, such as "NORD-10 card, 156 x 149 mm".
        /// </summary>
        public string? Title { get; set; }

        /// <summary>
        /// The ND machine: NORD-10 or ND-100.
        /// </summary>
        public string? NdSystem { get; set; }

        /// <summary>
        /// The board size the grid is measured against.
        /// </summary>
        public BoardSize Size { get; set; } = new();

        /// <summary>
        /// How the board is turned for the coordinates, in words.
        /// </summary>
        public string? Orientation { get; set; }

        /// <summary>
        /// Where the columns lie, or null when not known.
        /// </summary>
        public GridColumns? Columns { get; set; }

        /// <summary>
        /// The column grids when boards of the type come in more than one: each sheet names its
        /// one in <see cref="PcbLayout.Generation"/>. Null when the type has one grid
        /// (<see cref="Columns"/>).
        /// </summary>
        public List<GridGeneration>? Generations { get; set; }

        /// <summary>
        /// The rows when every board of the type shares them, else null (each sheet gives its
        /// own in its "pcb" section). A sheet's own rows win over these.
        /// </summary>
        public List<GridRow>? Rows { get; set; }

        /// <summary>
        /// The row letters a position code may use, in order (such as "ABCDE"), for a type whose
        /// rows are not given here; null when <see cref="Rows"/> gives them.
        /// </summary>
        public string? CodeLetters { get; set; }

        /// <summary>
        /// True when the drawings of this board type draw chips on neighbouring bits as one tall
        /// column cut into one part per chip (<see cref="CodeRange.StackedChips"/>).
        /// </summary>
        public bool StackedChips { get; set; }

        /// <summary>
        /// The letter network the page reader uses on this board type's drawings, as the name of its
        /// file in the models folder without the ending (such as <c>letters-B</c>); null for the
        /// program's first letter network (<see cref="CodeRange.LetterNetwork"/>).
        /// </summary>
        public string? LetterNetwork { get; set; }

        /// <summary>
        /// What is known about the rows, in words.
        /// </summary>
        public string? RowsNote { get; set; }

        /// <summary>
        /// How the grid was measured.
        /// </summary>
        public string? Measured { get; set; }

        /// <summary>
        /// The part numbers of the boards measured.
        /// </summary>
        public List<string>? BoardsMeasured { get; set; }

        /// <summary>
        /// Facts about the plug edge of the card (which side, plug order, pin rows, pin 1), each
        /// a short text with its source; kept for reading, not drawn yet.
        /// </summary>
        public Dictionary<string, string>? PlugEdge { get; set; }

        /// <summary>
        /// How sure the grid is (inferred: measured from photos, not from a drawing).
        /// </summary>
        public Confidence Confidence { get; set; }

        /// <summary>
        /// The gold fingers on the backplane edge and which pin each one is, or null when not
        /// known for the type.
        /// </summary>
        public EdgeFingerLayout? EdgeFingers { get; set; }

        /// <summary>
        /// Free text.
        /// </summary>
        public string? Note { get; set; }

        /// <summary>
        /// Reads a board type file.
        /// </summary>
        /// <param name="path">
        /// The .json file.
        /// </param>
        /// <returns>
        /// The template.
        /// </returns>
        /// <exception cref="NetlistException">
        /// The file is not a valid board type.
        /// </exception>
        public static BoardTemplate Load(string path)
        {
            BoardTemplate t = NetlistReader.FromJson<BoardTemplate>(File.ReadAllText(path));
            if (t.Size.WidthMm <= 0 || t.Size.HeightMm <= 0)
                throw new NetlistException(path + ": the board size is missing.");
            if (t.Columns != null && t.Columns.PitchMm <= 0)
                throw new NetlistException(path + ": the column pitch must be more than 0.");
            for (int i = 0; t.Generations != null && i < t.Generations.Count; i++)
            {
                GridGeneration g = t.Generations[i];
                if (string.IsNullOrWhiteSpace(g.Id) || g.Columns == null || g.Columns.PitchMm <= 0)
                    throw new NetlistException(path + ": generation " + (i + 1).ToString(CultureInfo.InvariantCulture) + " needs an id and columns with a pitch above 0.");
            }
            if (t.EdgeFingers != null && (t.EdgeFingers.PerSide <= 0 || t.EdgeFingers.PitchMm <= 0))
                throw new NetlistException(path + ": edgeFingers needs perSide and pitchMm above 0.");
            return t;
        }

        /// <summary>
        /// The columns of one generation, or the type's own columns when no generation is named.
        /// </summary>
        /// <param name="generation">
        /// The generation id from the sheet, or null.
        /// </param>
        /// <returns>
        /// The columns, or null when the type has none or has no such generation.
        /// </returns>
        public GridColumns? ColumnsFor(string? generation)
        {
            if (string.IsNullOrEmpty(generation))
                return Columns;
            for (int i = 0; Generations != null && i < Generations.Count; i++)
            {
                if (string.Equals(Generations[i].Id, generation, StringComparison.Ordinal))
                    return Generations[i].Columns;
            }
            return null;
        }

        /// <summary>
        /// The numbers and letters a position code may use on a board of this type: the column
        /// numbers of the generation (all generations together when none is named), and the
        /// row letters of the given rows, else the type's rows, else <see cref="CodeLetters"/>.
        /// </summary>
        /// <param name="generation">
        /// The generation id from the sheet, or null.
        /// </param>
        /// <param name="rows">
        /// The sheet's own rows, or null.
        /// </param>
        /// <returns>
        /// The range, or null when the type gives no numbers or no letters.
        /// </returns>
        public CodeRange? CodeRangeFor(string? generation, List<GridRow>? rows)
        {
            int first = int.MaxValue, last = int.MinValue;
            GridColumns? c = ColumnsFor(generation);
            if (c != null)
            {
                first = c.First;
                last = c.Last;
            }
            else if (string.IsNullOrEmpty(generation))
            {
                for (int i = 0; Generations != null && i < Generations.Count; i++)
                {
                    first = Math.Min(first, Generations[i].Columns!.First);
                    last = Math.Max(last, Generations[i].Columns!.Last);
                }
            }
            List<GridRow>? r = rows ?? Rows;
            string letters = "";
            for (int i = 0; r != null && i < r.Count; i++)
                letters += r[i].Name;
            if (letters.Length == 0)
                letters = CodeLetters ?? "";
            if (first > last || letters.Length == 0)
                return null;
            return new CodeRange(first, last, letters) { StackedChips = StackedChips, LetterNetwork = LetterNetwork };
        }

        /// <summary>
        /// The board type id a sheet names itself: its pcb section's template, else the standard
        /// card of its board's ND machine. The bus is not asked (<see cref="IdFor"/> does that).
        /// </summary>
        /// <param name="n">
        /// The sheet.
        /// </param>
        /// <returns>
        /// The id, such as "nd500-card", or null when the sheet names no board type and its board
        /// facts name no machine with a standard card.
        /// </returns>
        public static string? IdForBoard(Netlist n)
        {
            ArgumentNullException.ThrowIfNull(n);
            if (n.Pcb?.Template != null)
                return n.Pcb.Template;
            return n.Board?.NdSystem switch
            {
                "NORD-10" => "nord10-card",
                "ND-100" => "nd100-card",
                "ND-500" => "nd500-card",
                _ => null,
            };
        }

        /// <summary>
        /// The board type id a sheet uses: its pcb section's template, else the one for its
        /// board's ND machine, else the one for its bus.
        /// </summary>
        /// <param name="n">
        /// The sheet.
        /// </param>
        /// <returns>
        /// The id, such as "nd100-card", or null.
        /// </returns>
        public static string? IdFor(Netlist n)
        {
            ArgumentNullException.ThrowIfNull(n);
            string? id = IdForBoard(n);
            if (id != null)
                return id;
            return n.Sheet.Bus switch
            {
                MachineBus.Nd100 => "nd100-card",
                MachineBus.Nord10 => "nord10-card",
                MachineBus.Nd500 => "nd500-card",
                _ => null,
            };
        }

        /// <summary>
        /// The position-code range of a sheet, from its board type file, its grid generation
        /// and its own rows.
        /// </summary>
        /// <param name="catalog">
        /// The catalogue folder, or null.
        /// </param>
        /// <param name="n">
        /// The sheet.
        /// </param>
        /// <returns>
        /// The range, or null when no board type file gives one.
        /// </returns>
        public static CodeRange? CodeRangeOf(string? catalog, Netlist n)
        {
            BoardTemplate? t = Find(catalog, IdFor(n));
            return t?.CodeRangeFor(n.Pcb?.Generation, n.Pcb?.Rows);
        }

        /// <summary>
        /// Finds a board type by <paramref name="id"/> in a catalogue folder (the one with chips/ and boards/).
        /// </summary>
        /// <param name="catalog">
        /// The catalogue folder, or null.
        /// </param>
        /// <param name="id">
        /// The id, such as "nord10-card".
        /// </param>
        /// <returns>
        /// The template, or null when there is no such file.
        /// </returns>
        public static BoardTemplate? Find(string? catalog, string? id)
        {
            if (catalog == null || string.IsNullOrWhiteSpace(id))
                return null;
            string path = Path.Combine(catalog, "boards", id + ".json");
            return File.Exists(path) ? Load(path) : null;
        }
    }

    /// <summary>
    /// The columns of a board type: ND numbers them 1, 2, 3 ... from the left, one number per
    /// step of the grid, so a chip one step wide sits on one number (13D) and one two steps
    /// wide on two (7-8C-D).
    /// </summary>
    public sealed class GridColumns
    {
        /// <summary>
        /// The first column number, normally 1.
        /// </summary>
        public int First { get; set; } = 1;

        /// <summary>
        /// The last column number on the board.
        /// </summary>
        public int Last { get; set; }

        /// <summary>
        /// The centre of the first column, mm from the left edge.
        /// </summary>
        public double FirstCentreMm { get; set; }

        /// <summary>
        /// The step from one column number to the next, mm.
        /// </summary>
        public double PitchMm { get; set; }

        /// <summary>
        /// The edge the columns are counted from, with the backplane edge at the top: "left"
        /// (the default) or "right". <see cref="FirstCentreMm"/> is measured from that edge.
        /// An ND-100 card counts from the plug-C corner, which is on the right.
        /// </summary>
        public string? CountFrom { get; set; }

        /// <summary>
        /// The centre of a column number, mm from the left edge.
        /// </summary>
        /// <param name="column">
        /// The column number.
        /// </param>
        /// <param name="widthMm">
        /// The board width, mm (used when counting from the right).
        /// </param>
        /// <returns>
        /// The centre, mm from the left edge.
        /// </returns>
        public double CentreMm(int column, double widthMm)
        {
            double fromEdge = FirstCentreMm + ((column - First) * PitchMm);
            return string.Equals(CountFrom, "right", StringComparison.Ordinal) ? widthMm - fromEdge : fromEdge;
        }
    }

    /// <summary>
    /// One of a board type's column grids, when boards of the type were made with more than one
    /// (the ND-100 cards: chip numbers 0.5, 0.45 or 0.4 inch apart).
    /// </summary>
    public sealed class GridGeneration
    {
        /// <summary>
        /// The id a sheet names in its pcb section, such as "nd100-0.4in".
        /// </summary>
        public string Id { get; set; } = "";

        /// <summary>
        /// A title, such as "35 numbers, 0.4 inch apart".
        /// </summary>
        public string? Title { get; set; }

        /// <summary>
        /// Where the numbered columns lie.
        /// </summary>
        public GridColumns? Columns { get; set; }

        /// <summary>
        /// The card numbers seen with this grid.
        /// </summary>
        public List<string>? Cards { get; set; }

        /// <summary>
        /// How it was measured.
        /// </summary>
        public string? Measured { get; set; }
    }

    /// <summary>
    /// The numbers and letters a position code may use on one board type (the page reader reads
    /// codes only in this range).
    /// </summary>
    /// <param name="FirstNumber">
    /// The first number, normally 1.
    /// </param>
    /// <param name="LastNumber">
    /// The last number.
    /// </param>
    /// <param name="Letters">
    /// The letters in order, such as "ABCDEFGHJ".
    /// </param>
    public sealed record CodeRange(int FirstNumber, int LastNumber, string Letters)
    {
        /// <summary>
        /// True when the drawings of this board type draw chips on neighbouring bits as one tall
        /// column cut into one part per chip (the ND-500 drawings: 33A, 33B, 33C and 33D as one
        /// column with the type once at its foot). The page reader then splits such a column
        /// into its chips.
        /// </summary>
        public bool StackedChips { get; init; }

        /// <summary>
        /// The letter network the page reader uses for these drawings: the name of its file in the
        /// models folder without the ending (such as <c>letters-B</c>, taught the hand of the ND-500
        /// drawings), or null for the program's first letter network. Letters, digits and the minus
        /// sign only.
        /// </summary>
        public string? LetterNetwork { get; init; }

        /// <summary>
        /// The range as text, such as "1-35 ABCDEFGHJ".
        /// </summary>
        /// <returns>
        /// The text.
        /// </returns>
        public override string ToString() => string.Create(CultureInfo.InvariantCulture, $"{FirstNumber}-{LastNumber} {Letters}");
    }

    /// <summary>
    /// One row of chips: its letter and where it lies, mm from the top edge.
    /// </summary>
    public sealed class GridRow
    {
        /// <summary>
        /// The row letter, such as "A".
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// The top of the row, mm from the top edge.
        /// </summary>
        public double FromMm { get; set; }

        /// <summary>
        /// The bottom of the row, mm from the top edge.
        /// </summary>
        public double ToMm { get; set; }
    }

    /// <summary>
    /// The sheet's "pcb" section: which board type grid the photos use, the board's own rows,
    /// and chip boxes drawn by hand.
    /// </summary>
    public sealed class PcbLayout
    {
        /// <summary>
        /// The board type id in catalog/boards, such as "nord10-card".
        /// </summary>
        public string? Template { get; set; }

        /// <summary>
        /// The board type's grid generation this board uses (see
        /// <see cref="BoardTemplate.Generations"/>), or null when the type has one grid.
        /// </summary>
        public string? Generation { get; set; }

        /// <summary>
        /// This board's rows (they differ between boards of one type); they win over the board
        /// type's shared rows.
        /// </summary>
        public List<GridRow>? Rows { get; set; }

        /// <summary>
        /// Where the rows were measured.
        /// </summary>
        public DescriptionSource? RowsSource { get; set; }

        /// <summary>
        /// Chip boxes set by hand; a box wins over the grid cell of its position code.
        /// </summary>
        public List<ChipBox>? Boxes { get; set; }

        /// <summary>
        /// This sheet's correction of where the gold fingers are on its photos, or null to use
        /// the board type's.
        /// </summary>
        public FingerAdjust? Fingers { get; set; }

        /// <summary>
        /// Free text.
        /// </summary>
        public string? Note { get; set; }
    }

    /// <summary>
    /// A chip's box set by hand: a rectangle in mm on the component side, turned by an angle
    /// round its centre. The solder side shows it mirrored.
    /// </summary>
    public sealed class ChipBox
    {
        /// <summary>
        /// The part (or switch block) reference, such as "13D".
        /// </summary>
        public string Ref { get; set; } = "";

        /// <summary>
        /// The centre, mm from the left edge.
        /// </summary>
        public double XMm { get; set; }

        /// <summary>
        /// The centre, mm from the top edge.
        /// </summary>
        public double YMm { get; set; }

        /// <summary>
        /// The width, mm.
        /// </summary>
        public double WidthMm { get; set; }

        /// <summary>
        /// The height, mm.
        /// </summary>
        public double HeightMm { get; set; }

        /// <summary>
        /// The turn in degrees, clockwise as seen on the component side.
        /// </summary>
        public double RotationDeg { get; set; }
    }

    /// <summary>
    /// A point in a photo, in its pixels from the top left.
    /// </summary>
    public sealed class PhotoPoint
    {
        /// <summary>
        /// Pixels from the left.
        /// </summary>
        public double X { get; set; }

        /// <summary>
        /// Pixels from the top.
        /// </summary>
        public double Y { get; set; }
    }

    /// <summary>
    /// A point in mm or pixels.
    /// </summary>
    /// <param name="X">
    /// Across.
    /// </param>
    /// <param name="Y">
    /// Down.
    /// </param>
    public readonly record struct GridPoint(double X, double Y);

    /// <summary>
    /// The grid arithmetic: position codes to cells, cells to photo pixels, and which chip is
    /// under a point.
    /// </summary>
    public static class PcbGrid
    {
        // 13D, 7-8C-D, 1E, 19C: column (or column range) then row letter (or range)
        private static readonly Regex s_code = new(@"^(\d{1,2})(?:-(\d{1,2}))?([A-Z])(?:-([A-Z]))?$", RegexOptions.CultureInvariant);

        /// <summary>
        /// Reads a position code.
        /// </summary>
        /// <param name="code">
        /// Such as "13D" or "7-8C-D".
        /// </param>
        /// <param name="firstColumn">
        /// The first column number.
        /// </param>
        /// <param name="lastColumn">
        /// The last column number (the same for one column).
        /// </param>
        /// <param name="firstRow">
        /// The first row letter.
        /// </param>
        /// <param name="lastRow">
        /// The last row letter.
        /// </param>
        /// <returns>
        /// True when the code is in that form.
        /// </returns>
        public static bool ParseCode(string code, out int firstColumn, out int lastColumn, out char firstRow, out char lastRow)
        {
            firstColumn = lastColumn = 0;
            firstRow = lastRow = ' ';
            Match m = s_code.Match(code.Trim());
            if (!m.Success)
                return false;
            firstColumn = int.Parse(m.Groups[1].Value, CultureInfo.InvariantCulture);
            lastColumn = m.Groups[2].Success ? int.Parse(m.Groups[2].Value, CultureInfo.InvariantCulture) : firstColumn;
            firstRow = m.Groups[3].Value[0];
            lastRow = m.Groups[4].Success ? m.Groups[4].Value[0] : firstRow;
            if (lastColumn < firstColumn)
                (firstColumn, lastColumn) = (lastColumn, firstColumn);
            if (lastRow < firstRow)
                (firstRow, lastRow) = (lastRow, firstRow);
            return true;
        }

        /// <summary>
        /// The cell(s) a position code names, as a rectangle in mm on the component side: from
        /// the left of its first column to the right of its last, the top of its first row to
        /// the bottom of its last. Each column number is one pitch wide, centred on its centre.
        /// </summary>
        /// <param name="template">
        /// The board type (columns).
        /// </param>
        /// <param name="rows">
        /// The rows (the sheet's own, else the template's).
        /// </param>
        /// <param name="code">
        /// The position code.
        /// </param>
        /// <param name="x">
        /// Left, mm.
        /// </param>
        /// <param name="y">
        /// Top, mm.
        /// </param>
        /// <param name="width">
        /// Width, mm.
        /// </param>
        /// <param name="height">
        /// Height, mm.
        /// </param>
        /// <returns>
        /// False when the code is not a position code, or a column or row is not on the grid.
        /// </returns>
        public static bool Cell(BoardTemplate template, List<GridRow>? rows, string code, out double x, out double y, out double width, out double height)
            => Cell(template, null, rows, code, out x, out y, out width, out height);

        /// <summary>
        /// The cell(s) a position code names on one grid generation of the board type, as a
        /// rectangle in mm on the component side (see the overload without a generation).
        /// </summary>
        /// <param name="template">
        /// The board type.
        /// </param>
        /// <param name="generation">
        /// The generation id, or null for the type's own columns.
        /// </param>
        /// <param name="rows">
        /// The rows (the sheet's own, else the template's).
        /// </param>
        /// <param name="code">
        /// The position code.
        /// </param>
        /// <param name="x">
        /// Left, mm.
        /// </param>
        /// <param name="y">
        /// Top, mm.
        /// </param>
        /// <param name="width">
        /// Width, mm.
        /// </param>
        /// <param name="height">
        /// Height, mm.
        /// </param>
        /// <returns>
        /// False when the code is not a position code, or a column or row is not on the grid.
        /// </returns>
        public static bool Cell(BoardTemplate template, string? generation, List<GridRow>? rows, string code, out double x, out double y, out double width, out double height)
        {
            x = y = width = height = 0;
            GridColumns? c = template.ColumnsFor(generation);
            if (c == null || rows == null || !ParseCode(code, out int c0, out int c1, out char r0, out char r1))
                return false;
            if (c0 < c.First || c1 > c.Last)
                return false;
            GridRow? top = RowOf(rows, r0), bottom = RowOf(rows, r1);
            if (top == null || bottom == null)
                return false;
            // the outer edges of the first and last column, whichever edge they are counted from
            double a = c.CentreMm(c0, template.Size.WidthMm), b = c.CentreMm(c1, template.Size.WidthMm);
            x = Math.Min(a, b) - (c.PitchMm / 2);
            width = (c1 - c0 + 1) * c.PitchMm;
            y = top.FromMm;
            height = bottom.ToMm - top.FromMm;
            return height > 0;
        }

        /// <summary>
        /// The four corners of a chip's area in mm on the component side, clockwise from the
        /// top left: its hand-set box when it has one, else the cell(s) of its position code.
        /// </summary>
        /// <param name="template">
        /// The board type.
        /// </param>
        /// <param name="layout">
        /// The sheet's pcb section, or null.
        /// </param>
        /// <param name="reference">
        /// The part reference (its position code).
        /// </param>
        /// <param name="corners">
        /// Four points.
        /// </param>
        /// <param name="byHand">
        /// True when the hand-set box was used.
        /// </param>
        /// <returns>
        /// False when the chip has no box and no cell.
        /// </returns>
        public static bool Area(BoardTemplate template, PcbLayout? layout, string reference, out GridPoint[] corners, out bool byHand)
        {
            byHand = false;
            corners = Array.Empty<GridPoint>();
            for (int i = 0; layout?.Boxes != null && i < layout.Boxes.Count; i++)
            {
                if (string.Equals(layout.Boxes[i].Ref, reference, StringComparison.OrdinalIgnoreCase))
                {
                    corners = BoxCorners(layout.Boxes[i]);
                    byHand = true;
                    return true;
                }
            }
            if (!Cell(template, layout?.Generation, layout?.Rows ?? template.Rows, reference, out double x, out double y, out double w, out double h))
                return false;
            corners = new[] { new GridPoint(x, y), new GridPoint(x + w, y), new GridPoint(x + w, y + h), new GridPoint(x, y + h) };
            return true;
        }

        /// <summary>
        /// The corners of a hand-set box, clockwise from its own top left, turned round its
        /// centre.
        /// </summary>
        /// <param name="b">
        /// The box.
        /// </param>
        /// <returns>
        /// Four points in mm.
        /// </returns>
        public static GridPoint[] BoxCorners(ChipBox b)
        {
            double a = b.RotationDeg * Math.PI / 180, cos = Math.Cos(a), sin = Math.Sin(a);
            double hw = b.WidthMm / 2, hh = b.HeightMm / 2;
            GridPoint[] p = new GridPoint[4];
            double[] dx = { -hw, hw, hw, -hw };
            double[] dy = { -hh, -hh, hh, hh };
            for (int i = 0; i < 4; i++)
                p[i] = new GridPoint(b.XMm + (dx[i] * cos) - (dy[i] * sin), b.YMm + (dx[i] * sin) + (dy[i] * cos));
            return p;
        }

        /// <summary>
        /// Where a board point (mm, component side) is in a photo whose board outline is given
        /// by its four corners as seen in the photo (top left, top right, bottom right, bottom
        /// left, with the backplane edge at the top). The point is placed by blending the four
        /// corners, which follows a photo taken a little at a slant. A solder-side photo shows
        /// the board turned over, so its left is the component side's right.
        /// </summary>
        /// <param name="corners">
        /// The board's corners in the photo, pixels.
        /// </param>
        /// <param name="size">
        /// The board size.
        /// </param>
        /// <param name="solder">
        /// True for a solder-side photo (mirrored).
        /// </param>
        /// <param name="p">
        /// The board point, mm.
        /// </param>
        /// <returns>
        /// The photo point, pixels.
        /// </returns>
        public static GridPoint ToPhoto(IReadOnlyList<GridPoint> corners, BoardSize size, bool solder, GridPoint p)
        {
            double u = p.X / size.WidthMm, v = p.Y / size.HeightMm;
            if (solder)
                u = 1 - u;
            GridPoint tl = corners[0], tr = corners[1], br = corners[2], bl = corners[3];
            double x = ((1 - u) * (1 - v) * tl.X) + (u * (1 - v) * tr.X) + (u * v * br.X) + ((1 - u) * v * bl.X);
            double y = ((1 - u) * (1 - v) * tl.Y) + (u * (1 - v) * tr.Y) + (u * v * br.Y) + ((1 - u) * v * bl.Y);
            return new GridPoint(x, y);
        }

        /// <summary>
        /// A board point (mm on the component side) as a pixel in a photo, using the photo's own
        /// measured scale when it has one (<see cref="BoardPhoto.Scale"/>), else the four-corner
        /// blend of <see cref="ToPhoto(IReadOnlyList{GridPoint}, BoardSize, bool, GridPoint)"/>.
        /// </summary>
        /// <remarks>
        /// <para>
        /// With a scale the point is placed from the plug-C corner of the backplane edge (board
        /// point: full width, 0 mm), where the position numbers start counting, at the measured
        /// pixels per mm along and across. The corners give only that corner and the two
        /// directions: along is the mean of the top and bottom edges, across the mean of the two
        /// ends. So the far corners need not fall on the saved outline (B39).
        /// </para>
        /// <para>
        /// On a solder-side photo the board is turned over: the plug-C corner is then the top
        /// left corner as seen and the along direction runs the other way.
        /// </para>
        /// </remarks>
        /// <param name="corners">
        /// The board's corners in the photo, pixels (top left, top right, bottom right, bottom
        /// left as seen, backplane edge at the top).
        /// </param>
        /// <param name="size">
        /// The board size.
        /// </param>
        /// <param name="solder">
        /// True for a solder-side photo (mirrored).
        /// </param>
        /// <param name="scale">
        /// The photo's measured scale, or null.
        /// </param>
        /// <param name="p">
        /// The board point, mm.
        /// </param>
        /// <returns>
        /// The photo point, pixels.
        /// </returns>
        public static GridPoint ToPhoto(IReadOnlyList<GridPoint> corners, BoardSize size, bool solder, PhotoScale? scale, GridPoint p)
        {
            if (!Usable(scale))
                return ToPhoto(corners, size, solder, p);
            Axes(corners, solder, out GridPoint origin, out GridPoint along, out GridPoint across);
            double a = (size.WidthMm - p.X) * scale!.AlongPxPerMm, c = p.Y * scale.AcrossPxPerMm;
            return new GridPoint(origin.X + (a * along.X) + (c * across.X), origin.Y + (a * along.Y) + (c * across.Y));
        }

        /// <summary>
        /// A photo pixel as a board point (mm on the component side): the reverse of
        /// <see cref="ToPhoto(IReadOnlyList{GridPoint}, BoardSize, bool, PhotoScale, GridPoint)"/>.
        /// </summary>
        /// <param name="corners">
        /// The board's corners in the photo, pixels.
        /// </param>
        /// <param name="size">
        /// The board size.
        /// </param>
        /// <param name="solder">
        /// True for a solder-side photo (mirrored).
        /// </param>
        /// <param name="scale">
        /// The photo's measured scale, or null for the four-corner blend.
        /// </param>
        /// <param name="px">
        /// The photo point, pixels.
        /// </param>
        /// <returns>
        /// The board point, mm.
        /// </returns>
        public static GridPoint FromPhoto(IReadOnlyList<GridPoint> corners, BoardSize size, bool solder, PhotoScale? scale, GridPoint px)
        {
            if (Usable(scale))
            {
                Axes(corners, solder, out GridPoint origin, out GridPoint along, out GridPoint across);
                double dx = px.X - origin.X, dy = px.Y - origin.Y;
                double det = (along.X * across.Y) - (along.Y * across.X);
                double a = ((dx * across.Y) - (dy * across.X)) / det, c = ((along.X * dy) - (along.Y * dx)) / det;
                return new GridPoint(size.WidthMm - (a / scale!.AlongPxPerMm), c / scale.AcrossPxPerMm);
            }
            // the blend has no closed reverse: Newton steps from the middle of the board, with
            // the slope taken from two small steps (the blend is smooth and close to straight)
            GridPoint b = new(size.WidthMm / 2, size.HeightMm / 2);
            for (int i = 0; i < 20; i++)
            {
                GridPoint at = ToPhoto(corners, size, solder, b);
                GridPoint du = ToPhoto(corners, size, solder, new GridPoint(b.X + 1, b.Y));
                GridPoint dv = ToPhoto(corners, size, solder, new GridPoint(b.X, b.Y + 1));
                double ux = du.X - at.X, uy = du.Y - at.Y, vx = dv.X - at.X, vy = dv.Y - at.Y;
                double det = (ux * vy) - (uy * vx);
                if (Math.Abs(det) < 1e-12)
                    break;
                double ex = px.X - at.X, ey = px.Y - at.Y;
                double su = ((ex * vy) - (ey * vx)) / det, sv = ((ux * ey) - (uy * ex)) / det;
                b = new GridPoint(b.X + su, b.Y + sv);
                if ((su * su) + (sv * sv) < 1e-12)
                    break;
            }
            return b;
        }

        /// <summary>
        /// True when a point lies inside a four-cornered shape (either winding).
        /// </summary>
        /// <param name="quad">
        /// The corners in order round the shape.
        /// </param>
        /// <param name="p">
        /// The point.
        /// </param>
        /// <returns>
        /// True when inside.
        /// </returns>
        public static bool Inside(IReadOnlyList<GridPoint> quad, GridPoint p)
        {
            bool inside = false;
            for (int i = 0, j = quad.Count - 1; i < quad.Count; j = i++)
            {
                GridPoint a = quad[i], b = quad[j];
                if ((a.Y > p.Y) != (b.Y > p.Y) && p.X < ((b.X - a.X) * (p.Y - a.Y) / (b.Y - a.Y)) + a.X)
                    inside = !inside;
            }
            return inside;
        }

        /// <summary>
        /// The area of a four-cornered shape (to let the smallest of two overlapping boxes win).
        /// </summary>
        /// <param name="quad">
        /// The corners.
        /// </param>
        /// <returns>
        /// The area.
        /// </returns>
        public static double AreaOf(IReadOnlyList<GridPoint> quad)
        {
            double s = 0;
            for (int i = 0, j = quad.Count - 1; i < quad.Count; j = i++)
                s += (quad[j].X * quad[i].Y) - (quad[i].X * quad[j].Y);
            return Math.Abs(s) / 2;
        }

        /// <summary>
        /// Finds the board in a photo of it on a plain light background: the columns and rows
        /// where more than half of the widest run is not background (light and grey), then
        /// widened to every row and column where 15 % of the board across it is not. The
        /// result is trusted only when its width to height matches the board's within 3 %;
        /// otherwise null, and the caller uses the whole picture.
        /// </summary>
        /// <param name="bgra">
        /// The pixels, 4 bytes each (blue, green, red, alpha), row after row.
        /// </param>
        /// <param name="width">
        /// Pixels across.
        /// </param>
        /// <param name="height">
        /// Pixels down.
        /// </param>
        /// <param name="stride">
        /// Bytes per row.
        /// </param>
        /// <param name="size">
        /// The board size, for the width-to-height check.
        /// </param>
        /// <returns>
        /// The four corners (top left, top right, bottom right, bottom left), or null.
        /// </returns>
        public static GridPoint[]? FindOutline(ReadOnlySpan<byte> bgra, int width, int height, int stride, BoardSize size)
        {
            if (width < 8 || height < 8)
                return null;
            int[] colCount = new int[width];
            int[] rowCount = new int[height];
            for (int y = 0; y < height; y++)
            {
                ReadOnlySpan<byte> row = bgra.Slice(y * stride, width * 4);
                for (int x = 0; x < width; x++)
                {
                    int b = row[x * 4], g = row[(x * 4) + 1], r = row[(x * 4) + 2];
                    int max = Math.Max(r, Math.Max(g, b)), min = Math.Min(r, Math.Min(g, b));
                    // background: bright and without colour (the white sheet the board lies on)
                    if (max > 170 && max - min < 40)
                        continue;
                    colCount[x]++;
                    rowCount[y]++;
                }
            }
            if (!Span(colCount, out int x0, out int x1) || !Span(rowCount, out int y0, out int y1))
                return null;
            // then a row or column is board when 15 % of the board across it is not background: the strip of
            // contact fingers on the backplane edge (white gaps between the fingers) is part of the board's
            // height, and half the busiest row cut it off (card 1002, newer photo: the top edge came out
            // 110 px low, found 2026-12-08 against the corners set by hand)
            for (int pass = 0; pass < 2; pass++)
            {
                if (!Above(colCount, 0.15 * (y1 - y0 + 1), out x0, out x1) || !Above(rowCount, 0.15 * (x1 - x0 + 1), out y0, out y1))
                    return null;
            }
            double ratio = (double)(x1 - x0) / (y1 - y0);
            double want = size.WidthMm / size.HeightMm;
            if (Math.Abs(ratio - want) / want > 0.03)
                return null;
            return new[] { new GridPoint(x0, y0), new GridPoint(x1, y0), new GridPoint(x1, y1), new GridPoint(x0, y1) };
        }

        // the first and last places where the count is above half its largest value
        private static bool Span(int[] count, out int first, out int last)
        {
            int max = 0;
            for (int i = 0; i < count.Length; i++)
                max = Math.Max(max, count[i]);
            first = -1;
            last = -1;
            if (max == 0)
                return false;
            for (int i = 0; i < count.Length; i++)
            {
                if (count[i] * 2 > max)
                {
                    if (first < 0)
                        first = i;
                    last = i;
                }
            }
            return last > first;
        }

        // the first and last places where the count is above the given level
        private static bool Above(int[] count, double level, out int first, out int last)
        {
            first = -1;
            last = -1;
            for (int i = 0; i < count.Length; i++)
            {
                if (count[i] > level)
                {
                    if (first < 0)
                        first = i;
                    last = i;
                }
            }
            return last > first;
        }

        private static GridRow? RowOf(List<GridRow> rows, char letter)
        {
            for (int i = 0; i < rows.Count; i++)
            {
                if (rows[i].Name.Length == 1 && char.ToUpperInvariant(rows[i].Name[0]) == letter)
                    return rows[i];
            }
            return null;
        }

        // a scale with both numbers above zero
        private static bool Usable(PhotoScale? scale) => scale != null && scale.AlongPxPerMm > 0 && scale.AcrossPxPerMm > 0;

        // the plug-C corner of the backplane edge as seen, the unit step along the board (away
        // from plug C) and the unit step across it (away from the backplane edge)
        private static void Axes(IReadOnlyList<GridPoint> corners, bool solder, out GridPoint origin, out GridPoint along, out GridPoint across)
        {
            GridPoint tl = corners[0], tr = corners[1], br = corners[2], bl = corners[3];
            // seen left to right, mean of the top and bottom edges
            double lx = (tr.X - tl.X) + (br.X - bl.X), ly = (tr.Y - tl.Y) + (br.Y - bl.Y);
            double ll = Math.Sqrt((lx * lx) + (ly * ly));
            // seen top to bottom, mean of the two ends
            double dx = (bl.X - tl.X) + (br.X - tr.X), dy = (bl.Y - tl.Y) + (br.Y - tr.Y);
            double dl = Math.Sqrt((dx * dx) + (dy * dy));
            across = new GridPoint(dx / dl, dy / dl);
            if (solder)
            {
                // turned over: plug C is at the seen left, and away from it is seen rightwards
                origin = tl;
                along = new GridPoint(lx / ll, ly / ll);
            }
            else
            {
                origin = tr;
                along = new GridPoint(-lx / ll, -ly / ll);
            }
        }
    }
}
