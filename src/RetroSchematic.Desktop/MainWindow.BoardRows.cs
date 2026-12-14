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

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The board rows (A, B, C ...) on the PCB photos: shown by the grid, and measured by a person
    /// who drags the row lines into the gaps between the chip rows of the component-side photo.
    /// </summary>
    /// <remarks>
    /// Rows differ from board to board (catalog/boards/nord10-card.json, rowsNote), so they cannot
    /// come from the board type. Before this, rows could be set only by writing the card file by
    /// hand, and the grid showed column numbers alone on nine NORD-10 cards (Ronny, 2026-12-11).
    /// A card without rows shows starting lines marked "A?", "B?": an even split, never stored
    /// until a person drags a line; the first drag stores all rows at the places shown.
    /// </remarks>
    public partial class MainWindow
    {
        // the row lines being dragged: index into RowLines, and the rows while dragging
        private int _dragRowLine = -1;
        private List<GridRow>? _dragRows;

        /// <summary>
        /// Gets the board rows the grid shows for the open card: the stored ones, or the starting
        /// lines when the card has none (see <see cref="RowsStored"/>).
        /// </summary>
        public List<GridRow> GridRows => _dragRows ?? RowsOf(_session?.Editor.Root);

        /// <summary>
        /// Gets a value indicating whether the open card has its own board rows stored.
        /// </summary>
        public bool RowsStored => _session?.Editor.Root.Pcb?.Rows is { Count: > 0 };

        /// <summary>
        /// Gets what the row lines shown come from when the card has no rows stored: the suggestion from
        /// the drawing's chip codes, or the even split. Empty when rows are stored.
        /// </summary>
        public string RowsShownFrom { get; private set; } = "";

        /// <summary>
        /// Stores the row lines shown as the card's rows (the suggestion from the drawing, after Ronny
        /// looked at it), as a drag does.
        /// </summary>
        public void AcceptRows()
        {
            if (RowsStored)
                throw new SheetEditException("This card has its board rows stored already; drag a line to move one.");
            List<GridRow> rows = Copy(GridRows);
            if (rows.Count == 0)
                throw new SheetEditException("No board rows to store: the card has no board type.");
            StoreRows(rows, "the lines shown accepted (" + RowsShownFrom + ")");
        }

        /// <summary>
        /// Moves one row line to a new place on the board and stores the rows, as a drag on the
        /// photo does (for MCP and tests).
        /// </summary>
        /// <param name="line">
        /// The line, 0 = the top of the first row, then the line under each row.
        /// </param>
        /// <param name="mm">
        /// The new place, mm from the board's top edge.
        /// </param>
        public void SetRowLine(int line, double mm)
        {
            List<GridRow> rows = Copy(GridRows);
            MoveRowLine(rows, line, mm);
            StoreRows(rows, "row line " + line.ToString(CultureInfo.InvariantCulture) + " set to " + mm.ToString("0.0", CultureInfo.InvariantCulture) + " mm");
        }

        // the stored rows, or the starting lines: the board's letters split evenly below the
        // gold fingers (12 mm, as measured on 1002 and 1050)
        private List<GridRow> RowsOf(Netlist? n)
        {
            if (n?.Pcb?.Rows is { Count: > 0 } stored)
                return stored;
            List<GridRow> start = new();
            if (_pcbTemplate == null || n == null)
                return start;
            string letters = n.Sheet.Bus == MachineBus.Nd100 ? "ABCDEFGHJ" : "ABCDE";
            // first choice: rows suggested from the drawing's chip codes and the photo chips (Ronny, 2026-12-11)
            List<GridRow>? suggested = SuggestedRows(n, letters, out string from);
            if (suggested != null)
            {
                RowsShownFrom = from;
                return suggested;
            }
            RowsShownFrom = "an even split below the gold fingers" + from;
            double top = 12, step = (_pcbTemplate.Size.HeightMm - top) / letters.Length;
            for (int i = 0; i < letters.Length; i++)
                start.Add(new GridRow { Name = letters[i].ToString(), FromMm = Math.Round(top + (i * step), 1), ToMm = Math.Round(top + ((i + 1) * step), 1) });
            return start;
        }

        // rows from the drawing's chip codes paired with the photo chips of the shown component
        // photo, column by column (BoardCheck.RowsFromDrawing); null when that gives too little
        private List<GridRow>? SuggestedRows(Netlist n, string letters, out string from)
        {
            from = "";
            List<int> mine = PhotosOf(n, BoardSide.Component);
            if (mine.Count == 0 || _frontCorners == null || _pcbTemplate == null)
                return null;
            List<PhotoChip>? chips = n.Photos![mine[Math.Clamp(PhotoShown(BoardSide.Component), 0, mine.Count - 1)]].Chips;
            List<(int Column, double YMm)> at = new();
            for (int i = 0; chips != null && i < chips.Count; i++)
            {
                PhotoChip c = chips[i];
                if (c.State == ReviewState.Rejected)
                    continue;
                // the column from where the box sits on the board, not from its stored code: a chip
                // drawn by hand or added through MCP may have no code yet (card 1056, 2026-12-14)
                GridPoint mm = PcbGrid.FromPhoto(_frontCorners, _pcbTemplate.Size, false, _frontScale, new GridPoint(c.X + (c.Width / 2.0), c.Y + (c.Height / 2.0)));
                if (!BoardCheck.ColumnOf(PhotoCut.CodeAt(_pcbTemplate, n.Pcb, mm), out int col))
                    continue;
                at.Add((col, mm.Y));
            }
            List<GridRow>? rows = BoardCheck.RowsFromDrawing(BoardCheck.DrawingCodes(n), at, letters, out int used, out double worst, out string outside);
            if (rows == null)
            {
                if (outside.Length > 0)
                    from = " (rows fitted to the drawing's codes were refused: they leave the photo chip " + outside + " outside every row)";
                return null;
            }
            from = "suggested from the drawing: " + used.ToString(CultureInfo.InvariantCulture) + " chips paired with their drawing code, furthest "
                + worst.ToString("0.0", CultureInfo.InvariantCulture) + " mm from its row middle";
            return rows;
        }

        // where each row line is, mm: the top of the first row, the middle between two rows
        // (rows may overlap on purpose), the bottom of the last row
        private static double[] RowLines(List<GridRow> rows)
        {
            double[] y = new double[rows.Count + 1];
            if (rows.Count == 0)
                return y;
            y[0] = rows[0].FromMm;
            for (int i = 1; i < rows.Count; i++)
                y[i] = (rows[i - 1].ToMm + rows[i].FromMm) / 2;
            y[rows.Count] = rows[^1].ToMm;
            return y;
        }

        // moves a line: both rows beside it move their edge by the same amount, so an overlap
        // stays as it was; a line never passes its neighbours
        private static void MoveRowLine(List<GridRow> rows, int line, double mm)
        {
            double[] y = RowLines(rows);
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

        // a press near a row line (grid shown, edit mode) starts a row drag
        private bool StartRowDrag(GridPoint p, double nearPx)
        {
            if (TbBoardGrid.IsChecked != true || BoardCorners(_dragSide) == null)
                return false;
            GridPoint mm = ToBoard(p);
            if (mm.X < -5 || mm.X > _pcbTemplate!.Size.WidthMm + 5)
                return false;
            GridPoint a = ToBoard(new GridPoint(p.X, p.Y - nearPx)), b = ToBoard(new GridPoint(p.X, p.Y + nearPx));
            double near = Math.Max(1, Math.Abs(b.Y - a.Y) / 2);
            double[] y = RowLines(GridRows);
            int best = -1;
            for (int i = 0; i < y.Length; i++)
            {
                if (Math.Abs(y[i] - mm.Y) <= near && (best < 0 || Math.Abs(y[i] - mm.Y) < Math.Abs(y[best] - mm.Y)))
                    best = i;
            }
            if (best < 0)
                return false;
            _dragMode = "row";
            _dragRowLine = best;
            _dragRows = Copy(GridRows);
            return true;
        }

        private void MoveRowDrag(GridPoint p)
        {
            MoveRowLine(_dragRows!, _dragRowLine, ToBoard(p).Y);
            RefreshPcb();
        }

        private void EndRowDrag()
        {
            List<GridRow> rows = _dragRows!;
            int line = _dragRowLine;
            _dragRows = null;
            _dragRowLine = -1;
            StoreRows(rows, "row line " + line.ToString(CultureInfo.InvariantCulture) + " dragged");
        }

        // stores the rows in the card's pcb section, keeping everything else there; one undo step
        private void StoreRows(List<GridRow> rows, string what)
        {
            if (_session == null)
                throw new InvalidOperationException("No card is open.");
            Netlist n = _session.Editor.Root;
            PcbLayout pcb = n.Pcb == null ? new PcbLayout { Template = _pcbTemplate?.Id } : NetlistReader.Clone(n.Pcb);
            pcb.Rows = rows;
            string photo = "";
            List<int> mine = PhotosOf(n, BoardSide.Component);
            if (mine.Count > 0)
                photo = n.Photos![mine[Math.Clamp(PhotoShown(BoardSide.Component), 0, mine.Count - 1)]].File;
            pcb.RowsSource = new DescriptionSource
            {
                Kind = SourceKind.Inferred,
                Document = photo.Length > 0 ? "component-side photo " + photo : "component-side photo",
                Place = what.StartsWith("the lines shown accepted (suggested", StringComparison.Ordinal)
                    ? "row lines suggested from the drawing's chip codes paired with the photo chips, accepted by a person in the window"
                    : "row lines dragged by hand in the window into the gaps between the chip rows",
                Confidence = Confidence.Inferred,
            };
            _session.Editor.SetPcb(pcb);
            RecodePhotoChips();
            RefreshPcb();
            ShowEditState();
            StatusText.Text = "Saved the board rows (" + what + "): " + RowsText(rows) + ".";
        }

        // the rows changed: the chips not checked yet on the component photo shown get their
        // position code again (a chip found before the rows were set had only its column, "7?");
        // chips a person decided on are kept as they are
        private void RecodePhotoChips()
        {
            Netlist n = _session!.Editor.Root;
            List<int> mine = PhotosOf(n, BoardSide.Component);
            if (mine.Count == 0 || _frontCorners == null || _pcbTemplate == null)
                return;
            int index = mine[Math.Clamp(PhotoShown(BoardSide.Component), 0, mine.Count - 1)];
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
                        GridPoint at = PcbGrid.FromPhoto(_frontCorners, _pcbTemplate.Size, false, _frontScale, new GridPoint(c.X + (c.Width / 2.0), c.Y + (c.Height / 2.0)));
                        string full = PhotoCut.CodeAt(_pcbTemplate, n.Pcb, at);
                        if (full.Length > 0 && full != c.Code)
                            settle.Add((c, full));
                    }
                    continue;
                }
                GridPoint mm = PcbGrid.FromPhoto(_frontCorners, _pcbTemplate.Size, false, _frontScale, new GridPoint(c.X + (c.Width / 2.0), c.Y + (c.Height / 2.0)));
                string code = PhotoCut.CodeAt(_pcbTemplate, n.Pcb, mm);
                again.Add(new PhotoChip
                {
                    X = c.X,
                    Y = c.Y,
                    Width = c.Width,
                    Height = c.Height,
                    Code = code.Length == 0 ? null : code,
                    Cells = CellsUnder(c.X, c.Y, c.Width, c.Height),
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
            _session.Editor.StorePhotoChips(index, again);
            for (int i = 0; i < settle.Count; i++)
                settle[i].Chip.Code = settle[i].Code;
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
    }
}
