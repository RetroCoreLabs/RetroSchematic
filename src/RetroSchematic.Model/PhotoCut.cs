//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The piece of a board photo that shows one position code (3C, 7-8C-D), so a person checking
    /// a box on the drawing can see which chip stands there on the real board.
    /// </summary>
    /// <remarks>
    /// The columns come from the board type's grid. The rows differ from board to board: when the
    /// sheet's pcb section has no rows, the piece is the whole column(s) from the finger edge to
    /// the far edge, and the caller says that the rows are not measured.
    /// </remarks>
    public static class PhotoCut
    {
        /// <summary>
        /// The area of a position code in mm on the component side, clockwise from the top left.
        /// </summary>
        /// <param name="template">
        /// The board type.
        /// </param>
        /// <param name="layout">
        /// The sheet's pcb section, or null.
        /// </param>
        /// <param name="code">
        /// The position code.
        /// </param>
        /// <param name="mm">
        /// Four points in mm.
        /// </param>
        /// <param name="rowsKnown">
        /// True when the rows were known and the area is the cell itself; false when it is the
        /// whole column(s).
        /// </param>
        /// <returns>
        /// False when the code is not a position code on the grid.
        /// </returns>
        public static bool AreaMm(BoardTemplate template, PcbLayout? layout, string code, out GridPoint[] mm, out bool rowsKnown)
        {
            rowsKnown = true;
            if (PcbGrid.Area(template, layout, code, out mm, out _))
                return true;
            rowsKnown = false;
            mm = Array.Empty<GridPoint>();
            GridColumns? c = template.ColumnsFor(layout?.Generation);
            if (c == null || !PcbGrid.ParseCode(code, out int c0, out int c1, out _, out _) || c0 < c.First || c1 > c.Last)
                return false;
            double a = c.CentreMm(c0, template.Size.WidthMm), b = c.CentreMm(c1, template.Size.WidthMm);
            double x = Math.Min(a, b) - (c.PitchMm / 2), w = (c1 - c0 + 1) * c.PitchMm, h = template.Size.HeightMm;
            mm = new[] { new GridPoint(x, 0), new GridPoint(x + w, 0), new GridPoint(x + w, h), new GridPoint(x, h) };
            return true;
        }

        /// <summary>
        /// The position code of a point on the board in mm: the nearest column, and the row whose
        /// middle is nearest (rows overlap on purpose, so the nearest middle decides).
        /// </summary>
        /// <param name="template">
        /// The board type.
        /// </param>
        /// <param name="layout">
        /// The sheet's pcb section, or null.
        /// </param>
        /// <param name="mm">
        /// The point in mm on the component side.
        /// </param>
        /// <returns>
        /// The code such as 12B; the column and a question mark when the rows are not known, or
        /// an empty text when the point is off the columns.
        /// </returns>
        public static string CodeAt(BoardTemplate template, PcbLayout? layout, GridPoint mm)
        {
            GridColumns? c = template.ColumnsFor(layout?.Generation);
            if (c == null)
                return "";
            int best = -1;
            double bestGap = double.MaxValue;
            for (int col = c.First; col <= c.Last; col++)
            {
                double gap = Math.Abs(c.CentreMm(col, template.Size.WidthMm) - mm.X);
                if (gap < bestGap)
                {
                    bestGap = gap;
                    best = col;
                }
            }
            if (best < 0 || bestGap > c.PitchMm)
                return "";
            List<GridRow>? rows = layout?.Rows ?? template.Rows;
            string row = "?";
            double rowGap = double.MaxValue;
            for (int i = 0; rows != null && i < rows.Count; i++)
            {
                if (mm.Y < rows[i].FromMm || mm.Y > rows[i].ToMm)
                    continue;
                double gap = Math.Abs(((rows[i].FromMm + rows[i].ToMm) / 2) - mm.Y);
                if (gap < rowGap)
                {
                    rowGap = gap;
                    row = rows[i].Name;
                }
            }
            return best.ToString(System.Globalization.CultureInfo.InvariantCulture) + row;
        }

        /// <summary>
        /// The upright rectangle in photo pixels that holds an area in mm, with a margin round it,
        /// cut to the picture.
        /// </summary>
        /// <param name="mm">
        /// The area in mm on the component side.
        /// </param>
        /// <param name="corners">
        /// The board's corners in the photo (saved, found, or the whole picture).
        /// </param>
        /// <param name="size">
        /// The board size.
        /// </param>
        /// <param name="solder">
        /// True for a solder-side photo (the grid is mirrored).
        /// </param>
        /// <param name="scale">
        /// The photo's measured scale, or null.
        /// </param>
        /// <param name="marginMm">
        /// The margin in mm added on every side.
        /// </param>
        /// <param name="photoWidth">
        /// The photo's width in pixels.
        /// </param>
        /// <param name="photoHeight">
        /// The photo's height in pixels.
        /// </param>
        /// <param name="x">
        /// Left, pixels.
        /// </param>
        /// <param name="y">
        /// Top, pixels.
        /// </param>
        /// <param name="width">
        /// Width, pixels.
        /// </param>
        /// <param name="height">
        /// Height, pixels.
        /// </param>
        /// <returns>
        /// False when nothing of the area lies on the picture.
        /// </returns>
        public static bool Rect(GridPoint[] mm, IReadOnlyList<GridPoint> corners, BoardSize size, bool solder, PhotoScale? scale, double marginMm,
            int photoWidth, int photoHeight, out int x, out int y, out int width, out int height)
        {
            x = y = width = height = 0;
            if (mm.Length == 0)
                return false;
            double minX = double.MaxValue, minY = double.MaxValue, maxX = double.MinValue, maxY = double.MinValue;
            for (int i = 0; i < mm.Length; i++)
            {
                minX = Math.Min(minX, mm[i].X);
                minY = Math.Min(minY, mm[i].Y);
                maxX = Math.Max(maxX, mm[i].X);
                maxY = Math.Max(maxY, mm[i].Y);
            }
            // the four corners of the area with its margin, each taken to the photo
            GridPoint[] grown =
            {
                new(minX - marginMm, minY - marginMm), new(maxX + marginMm, minY - marginMm),
                new(maxX + marginMm, maxY + marginMm), new(minX - marginMm, maxY + marginMm),
            };
            double left = double.MaxValue, top = double.MaxValue, right = double.MinValue, bottom = double.MinValue;
            for (int i = 0; i < 4; i++)
            {
                GridPoint p = PcbGrid.ToPhoto(corners, size, solder, scale, grown[i]);
                left = Math.Min(left, p.X);
                top = Math.Min(top, p.Y);
                right = Math.Max(right, p.X);
                bottom = Math.Max(bottom, p.Y);
            }
            int l = Math.Clamp((int)Math.Floor(left), 0, photoWidth), t = Math.Clamp((int)Math.Floor(top), 0, photoHeight);
            int r = Math.Clamp((int)Math.Ceiling(right), 0, photoWidth), b = Math.Clamp((int)Math.Ceiling(bottom), 0, photoHeight);
            if (r - l < 2 || b - t < 2)
                return false;
            x = l;
            y = t;
            width = r - l;
            height = b - t;
            return true;
        }
    }
}
