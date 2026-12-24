//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The edit drags on a board photo (edit mode): a corner of the board's outline, a row line
    /// of the grid, the row of gold fingers sideways, and a chip box (moved, sized at a corner,
    /// turned with Shift). Each drag is shown at once and saved when it ends, as one undo step.
    /// One copy for the desktop window and the web page.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The board rows (A, B, C ...) differ from board to board (catalog/boards/nord10-card.json,
    /// rowsNote), so they cannot come from the board type: a person drags the row lines into the
    /// gaps between the chip rows of the component-side photo. A card without rows shows
    /// starting lines marked "A?", "B?", never stored until a person drags a line or accepts
    /// them; the first drag stores all rows at the places shown.
    /// </para>
    /// </remarks>
    public sealed class PhotoEdit
    {
        private readonly IPhotoEditHost _host;

        // what is dragged: "", "corner", "row", "fingers", "move", "size" or "turn"
        private string _mode = "";
        private BoardSide _side;
        private GridPoint _from;
        private ChipBox? _original, _box;
        private int _corner = -1;
        private GridPoint[]? _corners;
        private double _fingerShift;

        // the row line being dragged (index into the row lines), and the rows while dragging
        private int _rowLine = -1;
        private List<GridRow>? _rows;

        /// <summary>
        /// Creates the drags for a window or page.
        /// </summary>
        /// <param name="host">
        /// The window or page that shows the photos.
        /// </param>
        public PhotoEdit(IPhotoEditHost host)
        {
            _host = host;
        }

        /// <summary>
        /// Gets the board rows the grid shows: the ones being dragged, else the card's own or the
        /// starting lines (see <see cref="RowsStored"/>).
        /// </summary>
        public List<GridRow> Rows => _rows ?? _host.RowsShown();

        /// <summary>
        /// Gets a value indicating whether a row line is being dragged now: the rows shown are
        /// then the person's own, not starting lines, and carry no question mark.
        /// </summary>
        public bool RowsDragged => _rows != null;

        /// <summary>
        /// Gets a value indicating whether the card shown has its own board rows stored.
        /// </summary>
        public bool RowsStored => _host.Session?.Editor.Root.Pcb?.Rows is { Count: > 0 };

        /// <summary>
        /// Stores the row lines shown as the card's rows (the suggestion from the drawing, after a
        /// person looked at it), as a drag does.
        /// </summary>
        /// <exception cref="SheetEditException">
        /// The card has rows stored already, or it has no board type.
        /// </exception>
        public void AcceptRows()
        {
            if (RowsStored)
                throw new SheetEditException("This card has its board rows stored already; drag a line to move one.");
            List<GridRow> rows = Copy(Rows);
            if (rows.Count == 0)
                throw new SheetEditException("No board rows to store: the card has no board type.");
            StoreRows(rows, "the lines shown accepted (" + _host.RowsShownFrom + ")");
        }

        /// <summary>
        /// Moves one row line to a new place on the board and stores the rows, as a drag on the
        /// photo does.
        /// </summary>
        /// <param name="line">
        /// The line, 0 = the top of the first row, then the line under each row.
        /// </param>
        /// <param name="mm">
        /// The new place, mm from the board's top edge.
        /// </param>
        /// <exception cref="SheetEditException">
        /// There is no such line, or the card does not take the change.
        /// </exception>
        public void SetRowLine(int line, double mm)
        {
            List<GridRow> rows = Copy(Rows);
            MoveRowLine(rows, line, mm);
            StoreRows(rows, "row line " + line.ToString(CultureInfo.InvariantCulture) + " set to " + mm.ToString("0.0", CultureInfo.InvariantCulture) + " mm");
        }

        /// <summary>
        /// Starts an edit drag at a photo point (edit mode): a board corner when the outline is
        /// shown, else a row line when the grid is shown, else the gold fingers, else a chip box
        /// when the boxes are shown - near a box corner it sizes the box (with Shift it turns
        /// it), inside it moves it.
        /// </summary>
        /// <param name="side">
        /// The side the photo shows.
        /// </param>
        /// <param name="p">
        /// The point in the photo's pixels.
        /// </param>
        /// <param name="shift">
        /// True when Shift is held.
        /// </param>
        /// <returns>
        /// True when the drag edits something.
        /// </returns>
        public bool Start(BoardSide side, GridPoint p, bool shift)
        {
            _mode = "";
            SheetSession? session = _host.Session;
            BoardTemplate? template = _host.Template;
            if (session == null || session.Editor.ReadOnly || template == null)
                return false;
            double near = ImageView.HandleSize / Math.Max(1e-9, _host.ViewOf(side).ScreenPerPixel);
            GridPoint[]? corners = _host.CornersOf(side);
            _side = side;
            _from = p;
            if (_host.OutlineShown && corners != null)
            {
                for (int i = 0; i < 4; i++)
                {
                    if (Math.Abs(corners[i].X - p.X) <= near && Math.Abs(corners[i].Y - p.Y) <= near)
                    {
                        _mode = "corner";
                        _corner = i;
                        _corners = (GridPoint[])corners.Clone();
                        return true;
                    }
                }
            }
            if (StartRowDrag(p, near))
                return true;
            if (_host.FingersShown && template.EdgeFingers != null && EdgeFingerMap.At(_host.FingersOf(side), p) != null)
            {
                // a drag on a finger moves the whole row sideways (this sheet's correction)
                _mode = "fingers";
                _fingerShift = 0;
                return true;
            }
            if (!_host.BoxesShown)
                return false;
            List<PcbBox> all = _host.BoxesOf(side);
            PcbBox? b = PcbOverlay.At(all, p);
            if (b == null)
            {
                // a press near a corner just outside the box still sizes it
                for (int i = 0; i < all.Count && b == null; i++)
                {
                    for (int k = 0; k < all[i].Corners.Length; k++)
                    {
                        if (Math.Abs(all[i].Corners[k].X - p.X) <= near && Math.Abs(all[i].Corners[k].Y - p.Y) <= near)
                            b = all[i];
                    }
                }
            }
            if (b == null)
                return false;
            _original = BoxOf(session, b);
            _box = NetlistReader.Clone(_original);
            _mode = "move";
            for (int k = 0; k < b.Corners.Length; k++)
            {
                if (Math.Abs(b.Corners[k].X - p.X) <= near && Math.Abs(b.Corners[k].Y - p.Y) <= near)
                {
                    _mode = shift ? "turn" : "size";
                    _corner = k;
                }
            }
            return true;
        }

        /// <summary>
        /// The edit drag moved to a photo point: the box, corner, fingers or row line follows
        /// (shown at once; saved when the drag ends).
        /// </summary>
        /// <param name="p">
        /// The point in the photo's pixels.
        /// </param>
        public void Move(GridPoint p)
        {
            BoardTemplate? template = _host.Template;
            if (_mode.Length == 0 || template == null)
                return;
            ImageView view = _host.ViewOf(_side);
            if (_mode == "fingers")
            {
                _fingerShift = ToBoard(p).X - ToBoard(_from).X;
                view.Fingers = EdgeFingerMap.Build(template.EdgeFingers!, DraggedFingers(), template.Size, _host.CornersOf(_side)!, _side,
                    PhotoBoard.PinNames(_host.Session!, _host.Session!.Editor.Root), _host.FingerPins?.PinMap, _host.ScaleOf(_side));
                view.InvalidateVisual();
                return;
            }
            if (_mode == "row")
            {
                MoveRowLine(_rows!, _rowLine, ToBoard(p).Y);
                _host.PhotoRefresh(false);
                return;
            }
            if (_mode == "corner")
            {
                _corners![_corner] = p;
                view.Outline = _corners;
                view.InvalidateVisual();
                return;
            }
            GridPoint a = ToBoard(_from), b = ToBoard(p);
            ChipBox o = _original!, box = _box!;
            double dx = b.X - a.X, dy = b.Y - a.Y;
            if (_mode == "move")
            {
                box.XMm = o.XMm + dx;
                box.YMm = o.YMm + dy;
            }
            else if (_mode == "size")
            {
                // the drag in the box's own turned axes; the far corner stays where it is
                GridPoint[] oc = PcbGrid.BoxCorners(o);
                GridPoint far = oc[(_corner + 2) % 4];
                double rad = o.RotationDeg * Math.PI / 180, cos = Math.Cos(rad), sin = Math.Sin(rad);
                double vx = b.X - far.X, vy = b.Y - far.Y;
                double lw = Math.Abs((vx * cos) + (vy * sin)), lh = Math.Abs((-vx * sin) + (vy * cos));
                box.WidthMm = Math.Max(1, lw);
                box.HeightMm = Math.Max(1, lh);
                box.XMm = (far.X + b.X) / 2;
                box.YMm = (far.Y + b.Y) / 2;
            }
            else
            {
                double from = Math.Atan2(a.Y - o.YMm, a.X - o.XMm), to = Math.Atan2(b.Y - o.YMm, b.X - o.XMm);
                box.RotationDeg = Math.Round(o.RotationDeg + ((to - from) * 180 / Math.PI), 1);
            }
            // show the box where it is now, in place of the one in the list
            List<PcbBox> list = _host.BoxesOf(_side);
            GridPoint[]? corners = _host.CornersOf(_side);
            for (int i = 0; corners != null && i < list.Count; i++)
            {
                if (list[i].Ref != box.Ref)
                    continue;
                GridPoint[] mm = PcbGrid.BoxCorners(box);
                GridPoint[] px = new GridPoint[4];
                for (int k = 0; k < 4; k++)
                    px[k] = PcbGrid.ToPhoto(corners, template.Size, _side == BoardSide.Solder, _host.ScaleOf(_side), mm[k]);
                list[i] = new PcbBox { Ref = list[i].Ref, Owner = list[i].Owner, Type = list[i].Type, Function = list[i].Function, Corners = px, BoardCorners = mm, ByHand = true };
            }
            view.Boxes = list;
            view.InvalidateVisual();
        }

        /// <summary>
        /// Ends the edit drag: saves the box (it now wins over the grid cell), the photo's
        /// corners, the finger position or the board rows into the sheet, one undo step.
        /// </summary>
        public void End()
        {
            string mode = _mode;
            _mode = "";
            SheetSession? session = _host.Session;
            if (session == null || mode.Length == 0)
                return;
            try
            {
                if (mode == "row")
                {
                    List<GridRow> rows = _rows!;
                    int line = _rowLine;
                    _rows = null;
                    _rowLine = -1;
                    StoreRows(rows, "row line " + line.ToString(CultureInfo.InvariantCulture) + " dragged");
                    return;
                }
                if (mode == "fingers")
                {
                    FingerAdjust a = DraggedFingers();
                    a.FirstCentreMm = Math.Round(a.FirstCentreMm ?? 0, 2);
                    session.Editor.SetFingerAdjust(a);
                    _host.PhotoSay("Saved the finger position: finger 0 centred " + a.FirstCentreMm.Value.ToString("0.00", CultureInfo.InvariantCulture) + " mm from the left edge (this sheet only).");
                }
                else if (mode == "corner")
                {
                    Netlist n = session.Editor.Root;
                    int index = _host.PhotoIndexOf(_side);
                    session.Editor.SetPhotoCorners(index, _corners);
                    _host.PhotoSay("Saved the board corners of " + n.Photos![index].File + ".");
                }
                else if (_box != null)
                {
                    _box.XMm = Math.Round(_box.XMm, 2);
                    _box.YMm = Math.Round(_box.YMm, 2);
                    _box.WidthMm = Math.Round(_box.WidthMm, 2);
                    _box.HeightMm = Math.Round(_box.HeightMm, 2);
                    session.Editor.SetChipBox(_box);
                    _host.PhotoSay("Saved the box of " + _box.Ref + " (set by hand; it now wins over the grid cell).");
                }
            }
            catch (SheetEditException ex)
            {
                _host.PhotoSay(ex.Message);
            }
            _host.PhotoRefresh(true);
        }

        /// <summary>
        /// The board cells a box on the component-side photo covers: the cells under two points a
        /// fifth in from its top-left and bottom-right corners (so the pins at its edge, which
        /// reach into the next column, do not count), in ND's code form.
        /// </summary>
        /// <param name="template">
        /// The board type.
        /// </param>
        /// <param name="pcb">
        /// The card's own board layout (its rows), or null.
        /// </param>
        /// <param name="corners">
        /// The board's corners on the photo.
        /// </param>
        /// <param name="scale">
        /// The photo's measured scale, or null.
        /// </param>
        /// <param name="x">
        /// The box's left edge, photo pixels.
        /// </param>
        /// <param name="y">
        /// The box's top edge.
        /// </param>
        /// <param name="w">
        /// The box's width.
        /// </param>
        /// <param name="h">
        /// The box's height.
        /// </param>
        /// <returns>
        /// The cells, or null when the two points name none.
        /// </returns>
        public static string? CellsUnder(BoardTemplate template, PcbLayout? pcb, GridPoint[] corners, PhotoScale? scale, double x, double y, double w, double h)
        {
            GridPoint a = PcbGrid.FromPhoto(corners, template.Size, false, scale, new GridPoint(x + (w / 5), y + (h / 5)));
            GridPoint b = PcbGrid.FromPhoto(corners, template.Size, false, scale, new GridPoint(x + (w * 4 / 5), y + (h * 4 / 5)));
            return PhotoCheck.CellsOf(PhotoCut.CodeAt(template, pcb, a), PhotoCut.CodeAt(template, pcb, b));
        }

        // moves a line: both rows beside it move their edge by the same amount, so an overlap
        // stays as it was; a line never passes its neighbours
        private static void MoveRowLine(List<GridRow> rows, int line, double mm)
        {
            double[] y = PhotoBoard.RowLines(rows);
            if (line < 0 || line >= y.Length)
                throw new SheetEditException("There is no row line " + line + "; lines 0 to " + (y.Length - 1) + ".");
            double low = line > 0 ? y[line - 1] + 1 : 0, high = line < y.Length - 1 ? y[line + 1] - 1 : double.MaxValue;
            double d = Math.Round(Math.Clamp(mm, low, high), 1) - y[line];
            if (line > 0)
                rows[line - 1].ToMm = Math.Round(rows[line - 1].ToMm + d, 1);
            if (line < rows.Count)
                rows[line].FromMm = Math.Round(rows[line].FromMm + d, 1);
        }

        private static List<GridRow> Copy(List<GridRow> rows)
        {
            List<GridRow> c = new(rows.Count);
            for (int i = 0; i < rows.Count; i++)
                c.Add(new GridRow { Name = rows[i].Name, FromMm = rows[i].FromMm, ToMm = rows[i].ToMm });
            return c;
        }

        private static string RowsText(List<GridRow> rows)
        {
            System.Text.StringBuilder sb = new();
            for (int i = 0; i < rows.Count; i++)
            {
                if (i > 0)
                    sb.Append(", ");
                sb.Append(rows[i].Name).Append(' ').Append(rows[i].FromMm.ToString("0.#", CultureInfo.InvariantCulture))
                  .Append('-').Append(rows[i].ToMm.ToString("0.#", CultureInfo.InvariantCulture));
            }
            return sb.ToString();
        }

        // a box as a hand-set box: the saved one, else the grid cell as an upright box
        private static ChipBox BoxOf(SheetSession session, PcbBox b)
        {
            List<ChipBox>? saved = session.Editor.Root.Pcb?.Boxes;
            for (int i = 0; saved != null && i < saved.Count; i++)
            {
                if (string.Equals(saved[i].Ref, b.Ref, StringComparison.OrdinalIgnoreCase))
                    return NetlistReader.Clone(saved[i]);
            }
            double x0 = double.MaxValue, y0 = double.MaxValue, x1 = double.MinValue, y1 = double.MinValue;
            for (int i = 0; i < b.BoardCorners.Length; i++)
            {
                x0 = Math.Min(x0, b.BoardCorners[i].X);
                y0 = Math.Min(y0, b.BoardCorners[i].Y);
                x1 = Math.Max(x1, b.BoardCorners[i].X);
                y1 = Math.Max(y1, b.BoardCorners[i].Y);
            }
            return new ChipBox { Ref = b.Ref, XMm = (x0 + x1) / 2, YMm = (y0 + y1) / 2, WidthMm = x1 - x0, HeightMm = y1 - y0 };
        }

        // a press near a row line (grid shown, edit mode) starts a row drag
        private bool StartRowDrag(GridPoint p, double nearPx)
        {
            if (!_host.GridShown || _host.CornersOf(_side) == null)
                return false;
            GridPoint mm = ToBoard(p);
            if (mm.X < -5 || mm.X > _host.Template!.Size.WidthMm + 5)
                return false;
            GridPoint a = ToBoard(new GridPoint(p.X, p.Y - nearPx)), b = ToBoard(new GridPoint(p.X, p.Y + nearPx));
            double near = Math.Max(1, Math.Abs(b.Y - a.Y) / 2);
            double[] y = PhotoBoard.RowLines(Rows);
            int best = -1;
            for (int i = 0; i < y.Length; i++)
            {
                if (Math.Abs(y[i] - mm.Y) <= near && (best < 0 || Math.Abs(y[i] - mm.Y) < Math.Abs(y[best] - mm.Y)))
                    best = i;
            }
            if (best < 0)
                return false;
            _mode = "row";
            _rowLine = best;
            _rows = Copy(Rows);
            return true;
        }

        // stores the rows in the card's pcb section, keeping everything else there; one undo step
        private void StoreRows(List<GridRow> rows, string what)
        {
            SheetSession session = _host.Session ?? throw new InvalidOperationException("No card is open.");
            Netlist n = session.Editor.Root;
            PcbLayout pcb = n.Pcb == null ? new PcbLayout { Template = _host.Template?.Id } : NetlistReader.Clone(n.Pcb);
            pcb.Rows = rows;
            int front = _host.PhotoIndexOf(BoardSide.Component);
            string photo = front >= 0 ? n.Photos![front].File : "";
            pcb.RowsSource = new DescriptionSource
            {
                Kind = SourceKind.Inferred,
                Document = photo.Length > 0 ? "component-side photo " + photo : "component-side photo",
                Place = what.StartsWith("the lines shown accepted (suggested", StringComparison.Ordinal)
                    ? "row lines suggested from the drawing's chip codes paired with the photo chips, accepted by a person in the window"
                    : "row lines dragged by hand in the window into the gaps between the chip rows",
                Confidence = Confidence.Inferred,
            };
            session.Editor.SetPcb(pcb);
            RecodePhotoChips(session);
            _host.PhotoRefresh(true);
            _host.PhotoSay("Saved the board rows (" + what + "): " + RowsText(rows) + ".");
        }

        // the rows changed: the chips not checked yet on the component photo shown get their
        // position code again (a chip found before the rows were set had only its column, "7?");
        // chips a person decided on are kept as they are
        private void RecodePhotoChips(SheetSession session)
        {
            Netlist n = session.Editor.Root;
            int index = _host.PhotoIndexOf(BoardSide.Component);
            GridPoint[]? frontCorners = _host.CornersOf(BoardSide.Component);
            BoardTemplate? template = _host.Template;
            if (index < 0 || frontCorners == null || template == null)
                return;
            PhotoScale? frontScale = _host.ScaleOf(BoardSide.Component);
            List<PhotoChip>? chips = n.Photos![index].Chips;
            List<PhotoChip> again = new();
            // decided chips whose code nobody settled (none, or only the column: "7?") get their code
            // too - a box accepted or added before the rows were set kept "?" for ever (found
            // 2026-12-14 on card 1056, whose 31 chips were boxed before it had rows)
            List<(PhotoChip Chip, string Code)> settle = new();
            for (int i = 0; chips != null && i < chips.Count; i++)
            {
                PhotoChip c = chips[i];
                if (c.State != ReviewState.NotChecked)
                {
                    if (c.State != ReviewState.Rejected && (c.Code == null || c.Code.EndsWith('?')))
                    {
                        GridPoint at = PcbGrid.FromPhoto(frontCorners, template.Size, false, frontScale, new GridPoint(c.X + (c.Width / 2.0), c.Y + (c.Height / 2.0)));
                        string full = PhotoCut.CodeAt(template, n.Pcb, at);
                        if (full.Length > 0 && full != c.Code)
                            settle.Add((c, full));
                    }
                    continue;
                }
                GridPoint mm = PcbGrid.FromPhoto(frontCorners, template.Size, false, frontScale, new GridPoint(c.X + (c.Width / 2.0), c.Y + (c.Height / 2.0)));
                string code = PhotoCut.CodeAt(template, n.Pcb, mm);
                again.Add(new PhotoChip
                {
                    X = c.X,
                    Y = c.Y,
                    Width = c.Width,
                    Height = c.Height,
                    Code = code.Length == 0 ? null : code,
                    Cells = CellsUnder(template, n.Pcb, frontCorners, frontScale, c.X, c.Y, c.Width, c.Height),
                    Type = c.Type,
                    Print = c.Print,
                    PrintBy = c.PrintBy,
                    Comment = c.Comment,
                });
            }
            if (again.Count == 0 && settle.Count == 0)
                return;
            // one undo step: StorePhotoChips keeps the decided chips (the same objects) and takes the
            // snapshot first, so the codes set on them just after are taken back by the same undo
            session.Editor.StorePhotoChips(index, again);
            for (int i = 0; i < settle.Count; i++)
                settle[i].Chip.Code = settle[i].Code;
        }

        // the sheet's finger correction with the drag added (ToBoard already turns a drag on
        // the solder photo round)
        private FingerAdjust DraggedFingers()
        {
            FingerAdjust? old = _host.Session!.Editor.Root.Pcb?.Fingers;
            double first = old?.FirstCentreMm ?? _host.Template!.EdgeFingers!.FirstCentreMm;
            return new FingerAdjust { FirstCentreMm = first + _fingerShift, PitchMm = old?.PitchMm };
        }

        // a photo point as a board point in mm: the reverse of the mapping the boxes are drawn
        // with (the photo's two measured scales when it has them, else the corner blend), so a
        // photo shown turned a quarter (3207: the long side upright) drags the right way
        private GridPoint ToBoard(GridPoint p)
        {
            GridPoint[] c = _host.CornersOf(_side)!;
            return PcbGrid.FromPhoto(c, _host.Template!.Size, _side == BoardSide.Solder, _host.ScaleOf(_side), p);
        }
    }
}
