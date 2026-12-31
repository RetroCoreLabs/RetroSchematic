//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using Avalonia;
using Avalonia.Media.Imaging;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Where the board is in a photo of it: the board type a card names, and the board's four
    /// corners in the photo's pixels. The chip boxes, the grid and the edge fingers are all placed
    /// from those corners.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The one copy of these rules. The desktop window (MainWindow.RefreshPcb and MainWindow.Side)
    /// and the web page (RetroSchematic.Browser, which links this file) both call it, so a photo
    /// gets the same corners in both. It was inside MainWindow until 2026-12-24.
    /// </para>
    /// </remarks>
    public static class PhotoBoard
    {
        /// <summary>
        /// The corners were set by hand and are stored in the card (<see cref="BoardPhoto.Corners"/>).
        /// </summary>
        public const string Saved = "saved";

        /// <summary>
        /// The board's outline was found in the photo (<see cref="FindCorners"/>).
        /// </summary>
        public const string Found = "found";

        /// <summary>
        /// No corners are stored and the board was not found: the whole picture is taken as the board.
        /// </summary>
        public const string WholePicture = "whole picture";

        /// <summary>
        /// The name of the board type file (catalog/boards/NAME.json) for a card: the one the card
        /// names, else the standard card of the card's machine.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <returns>
        /// The board type's name, or null when the card names none and its machine has no standard card.
        /// </returns>
        public static string? TemplateId(Netlist n)
            => BoardTemplate.IdForBoard(n);

        /// <summary>
        /// Why a card's photos get no chip boxes: it has no board type, or the board type has no
        /// column grid for the card.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="template">
        /// The board type found for it (<see cref="TemplateId"/>), or null when there is none.
        /// </param>
        /// <returns>
        /// The reason as a sentence, or an empty text when the board type has a grid for the card.
        /// </returns>
        public static string Problem(Netlist n, BoardTemplate? template)
        {
            if (template == null)
            {
                string? id = TemplateId(n);
                return id == null ? "The sheet names no board type (pcb.template, or the board's ND machine)." : "There is no board type file catalog/boards/" + id + ".json.";
            }

            if (template.ColumnsFor(n.Pcb?.Generation) == null)
            {
                return n.Pcb?.Generation == null && template.Generations != null
                    ? "The board type " + template.Id + " has several grids: the sheet names none (pcb.generation)."
                    : "The board type " + template.Id + " has no columns" + (n.Pcb?.Generation == null ? "" : " for generation " + n.Pcb.Generation) + " (open).";
            }

            return "";
        }

        /// <summary>
        /// Finds the board's outline in a photo, on a copy of it at most 600 pixels wide.
        /// </summary>
        /// <param name="bitmap">
        /// The photo.
        /// </param>
        /// <param name="size">
        /// The board's size, from its board type.
        /// </param>
        /// <returns>
        /// The four corners in the photo's own pixels, or null when no board was found.
        /// </returns>
        public static GridPoint[]? FindCorners(Bitmap bitmap, BoardSize size)
        {
            GridPoint[]? result = null;
            PixelSize full = bitmap.PixelSize;
            int w = Math.Min(600, full.Width);
            int h = Math.Max(1, (int)Math.Round((double)full.Height * w / full.Width));
            using (Bitmap small = bitmap.CreateScaledBitmap(new PixelSize(w, h), BitmapInterpolationMode.LowQuality))
            {
                int stride = w * 4;
                byte[] pixels = new byte[stride * h];
                GCHandle pin = GCHandle.Alloc(pixels, GCHandleType.Pinned);
                try
                {
                    small.CopyPixels(new PixelRect(0, 0, w, h), pin.AddrOfPinnedObject(), pixels.Length, stride);
                }
                finally
                {
                    pin.Free();
                }
                GridPoint[]? c = PcbGrid.FindOutline(pixels, w, h, stride, size);
                if (c != null)
                {
                    double k = (double)full.Width / w;
                    result = new GridPoint[4];
                    for (int i = 0; i < 4; i++)
                        result[i] = new GridPoint(c[i].X * k, c[i].Y * k);
                }
            }
            return result;
        }

        /// <summary>
        /// The board's corners in a photo: the ones stored in the card, else the outline found in
        /// the photo, else the whole picture.
        /// </summary>
        /// <param name="photo">
        /// The photo's entry in the card.
        /// </param>
        /// <param name="bitmap">
        /// The photo.
        /// </param>
        /// <param name="template">
        /// The card's board type, or null when it has none: the board is then not looked for.
        /// </param>
        /// <param name="found">
        /// What <see cref="FindCorners"/> gave for each photo file so far (null for a photo with no
        /// board found), so a photo is searched once. Filled here.
        /// </param>
        /// <param name="from">
        /// Where the corners came from: <see cref="Saved"/>, <see cref="Found"/> or
        /// <see cref="WholePicture"/>.
        /// </param>
        /// <returns>
        /// The four corners in the photo's pixels: top left, top right, bottom right, bottom left
        /// for the whole picture; in the stored or found order otherwise.
        /// </returns>
        public static GridPoint[] Corners(BoardPhoto photo, Bitmap bitmap, BoardTemplate? template, Dictionary<string, GridPoint[]?> found, out string from)
        {
            if (photo.Corners != null && photo.Corners.Count == 4)
            {
                GridPoint[] saved = new GridPoint[4];
                for (int i = 0; i < 4; i++)
                    saved[i] = new GridPoint(photo.Corners[i].X, photo.Corners[i].Y);
                from = Saved;
                return saved;
            }

            if (template != null)
            {
                if (!found.TryGetValue(photo.File, out GridPoint[]? known))
                {
                    known = FindCorners(bitmap, template.Size);
                    found[photo.File] = known;
                }

                if (known != null)
                {
                    from = Found;
                    return known;
                }
            }

            PixelSize s = bitmap.PixelSize;
            from = WholePicture;
            return new[] { new GridPoint(0, 0), new GridPoint(s.Width, 0), new GridPoint(s.Width, s.Height), new GridPoint(0, s.Height) };
        }

        /// <summary>
        /// Gets the board rows the grid shows for a card: the rows stored with the card, else rows
        /// suggested from the drawing's chip codes and the chips marked on a component-side photo,
        /// else an even split below the gold fingers.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="template">
        /// The card's board type; null gives no rows unless the card has its own.
        /// </param>
        /// <param name="frontPhoto">
        /// The component-side photo whose marked chips the suggestion is fitted to; null when none is at hand.
        /// </param>
        /// <param name="frontCorners">
        /// The board's corners in that photo; null when not known.
        /// </param>
        /// <param name="frontScale">
        /// That photo's own two scales, when its corners are saved with the card.
        /// </param>
        /// <param name="from">
        /// Set to what the rows come from when the card has none stored (the suggestion with its
        /// numbers, or the even split with why a suggestion was refused); empty when rows are stored.
        /// </param>
        /// <returns>
        /// The rows, top to bottom; the card's own list when it has one.
        /// </returns>
        public static List<GridRow> Rows(Netlist? n, BoardTemplate? template, BoardPhoto? frontPhoto, GridPoint[]? frontCorners, PhotoScale? frontScale, out string from)
        {
            from = "";
            if (n?.Pcb?.Rows is { Count: > 0 } stored)
                return stored;
            List<GridRow> start = new();
            if (template == null || n == null)
                return start;
            // the letters of the card's machine, from the one place that knows them (ND-500: A-H)
            string letters = RetroSchematic.Recognition.PageAnalyser.RangeOf(RetroSchematic.Recognition.PageAnalyser.GridOf(n.Sheet.Bus)).Letters;
            // first choice: rows suggested from the drawing's chip codes and the photo chips (Ronny, 2026-12-11)
            List<GridRow>? suggested = SuggestedRows(n, template, frontPhoto, frontCorners, frontScale, letters, out string why);
            if (suggested != null)
            {
                from = why;
                return suggested;
            }
            from = "an even split below the gold fingers" + why;
            double top = 12, step = (template.Size.HeightMm - top) / letters.Length;
            for (int i = 0; i < letters.Length; i++)
                start.Add(new GridRow { Name = letters[i].ToString(), FromMm = Math.Round(top + (i * step), 1), ToMm = Math.Round(top + ((i + 1) * step), 1) });
            return start;
        }

        /// <summary>
        /// Gets where each row line is, in mm from the board's top: the top of the first row, the
        /// middle between two rows (rows may overlap on purpose), the bottom of the last row.
        /// </summary>
        /// <param name="rows">
        /// The rows, top to bottom.
        /// </param>
        /// <returns>
        /// One more line than there are rows; one zero for no rows.
        /// </returns>
        public static double[] RowLines(List<GridRow> rows)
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

        /// <summary>
        /// Gives a picture view the board grid of a photo: a line between every two columns and
        /// every two rows (where two rows overlap, the middle of the overlap), the column numbers
        /// above and below the board and the row letters left and right of it.
        /// </summary>
        /// <param name="view">
        /// The view showing the photo; its grid lines, row lines, labels and pitch are set (emptied when there is no grid).
        /// </param>
        /// <param name="template">
        /// The card's board type.
        /// </param>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="corners">
        /// The board's corners in the photo; null gives no grid.
        /// </param>
        /// <param name="solder">
        /// True for a solder-side photo (the board is seen mirrored).
        /// </param>
        /// <param name="scale">
        /// The photo's own two scales, when its corners are saved with the card.
        /// </param>
        /// <param name="rows">
        /// The rows to draw (see <see cref="Rows"/>); empty for columns only.
        /// </param>
        /// <param name="mark">
        /// Written after each row letter: a question mark while the rows are not the card's own, else empty.
        /// </param>
        public static void BuildGrid(ImageView view, BoardTemplate? template, Netlist n, GridPoint[]? corners, bool solder, PhotoScale? scale, List<GridRow> rows, string mark)
        {
            List<(GridPoint From, GridPoint To)> lines = new();
            List<(GridPoint At, string Text)> labels = new();
            view.GridLines = lines;
            view.GridLabels = labels;
            List<(GridPoint From, GridPoint To)> rowLineList = new();
            view.GridRowLines = rowLineList;
            GridColumns? cols = template?.ColumnsFor(n.Pcb?.Generation);
            if (corners == null || cols == null || template == null)
                return;
            BoardSize size = template.Size;
            double w = size.WidthMm, h = size.HeightMm, out1 = 4;
            GridPoint P(double x, double y) => PcbGrid.ToPhoto(corners, size, solder, scale, new GridPoint(x, y));
            GridPoint c0 = P(cols.CentreMm(cols.First, w), h / 2), c1 = P(cols.CentreMm(cols.First + 1, w), h / 2);
            view.GridPitch = Math.Sqrt(((c1.X - c0.X) * (c1.X - c0.X)) + ((c1.Y - c0.Y) * (c1.Y - c0.Y)));
            for (int c = cols.First; c <= cols.Last; c++)
            {
                double x = cols.CentreMm(c, w);
                double edge = x + (cols.PitchMm / 2 * (string.Equals(cols.CountFrom, "right", StringComparison.Ordinal) ? -1 : 1));
                if (c < cols.Last)
                    lines.Add((P(edge, 0), P(edge, h)));
                string t = c.ToString(System.Globalization.CultureInfo.InvariantCulture);
                labels.Add((P(x, -out1), t));
                labels.Add((P(x, h + out1), t));
            }
            // the rows: a label each side, and a line at the top and bottom of the rows too, so each
            // one can be dragged in the desktop window (MainWindow.BoardRows.cs)
            for (int r = 0; r < rows.Count; r++)
            {
                double mid = (rows[r].FromMm + rows[r].ToMm) / 2;
                labels.Add((P(-out1, mid), rows[r].Name + mark));
                labels.Add((P(w + out1, mid), rows[r].Name + mark));
            }
            double[] rowLines = RowLines(rows);
            for (int r = 0; rows.Count > 0 && r < rowLines.Length; r++)
                rowLineList.Add((P(0, rowLines[r]), P(w, rowLines[r])));
        }

        /// <summary>
        /// Gets the card's signal on each backplane pin with a plain number (P.n or P.x.n), for the
        /// edge fingers of a photo.
        /// </summary>
        /// <param name="session">
        /// The open card's session, which names its signals.
        /// </param>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <returns>
        /// Pin number to the signal's name and its owner text (net: and the signal's key).
        /// </returns>
        public static Dictionary<int, (string Name, string Owner)> PinNames(SheetSession session, Netlist n)
        {
            Dictionary<int, (string, string)> names = new();
            for (int i = 0; i < n.Nets.Count; i++)
            {
                List<PinReference> pins = n.Nets[i].Pins;
                for (int j = 0; j < pins.Count; j++)
                {
                    string at = pins[j].At;
                    int dot = at.LastIndexOf('.');
                    if (dot <= 0 || at[0] != 'P' || !ConnectorPins.IsConnector(at.Substring(0, dot)))
                        continue;
                    // plain numbers only: the finger model is a one-row card edge (NORD-10, 0-99),
                    // so a row pin of an ND-100 plug (P.C.a17) is not a finger and is skipped
                    if (int.TryParse(at.AsSpan(dot + 1), System.Globalization.NumberStyles.None, System.Globalization.CultureInfo.InvariantCulture, out int pin))
                        names[pin] = (session.NameOf(n.Nets[i]), "net:" + SheetLayout.NetKey(n.Nets[i]));
                }
            }
            return names;
        }

        // rows from the drawing's chip codes paired with the photo chips of a component-side
        // photo, column by column (BoardCheck.RowsFromDrawing); null when that gives too little
        private static List<GridRow>? SuggestedRows(Netlist n, BoardTemplate template, BoardPhoto? frontPhoto, GridPoint[]? frontCorners, PhotoScale? frontScale, string letters, out string from)
        {
            from = "";
            if (frontPhoto == null || frontCorners == null)
                return null;
            List<PhotoChip>? chips = frontPhoto.Chips;
            List<(int Column, double YMm)> at = new();
            for (int i = 0; chips != null && i < chips.Count; i++)
            {
                PhotoChip c = chips[i];
                if (c.State == ReviewState.Rejected)
                    continue;
                // the column from where the box sits on the board, not from its stored code: a chip
                // drawn by hand or added through MCP may have no code yet (card 1056, 2026-12-14)
                GridPoint mm = PcbGrid.FromPhoto(frontCorners, template.Size, false, frontScale, new GridPoint(c.X + (c.Width / 2.0), c.Y + (c.Height / 2.0)));
                if (!BoardCheck.ColumnOf(PhotoCut.CodeAt(template, n.Pcb, mm), out int col))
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
            from = "suggested from the drawing: " + used.ToString(System.Globalization.CultureInfo.InvariantCulture) + " chips paired with their drawing code, furthest "
                + worst.ToString("0.0", System.Globalization.CultureInfo.InvariantCulture) + " mm from its row middle";
            return rows;
        }
    }
}
