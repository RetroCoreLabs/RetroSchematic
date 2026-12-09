//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using RetroSchematic.Model;

namespace RetroSchematic.Recognition;

/// <summary>
/// Finds chips drawn side by side with a chip box: ND draws a row of memory chips as one long body
/// with a full-height line between each chip, and the page analyser boxes only the first of them.
/// </summary>
/// <remarks>
/// The method, measured on card 3094 page 4 (rows 17H-23H and 24H, 17G-24G):
///  - the body's top and bottom lines are rows that are dark across the middle half of the box,
///    searched a fifth of the box height above and below it;
///  - a top and bottom pair counts only when a full-height side line stands between them near the
///    box's right edge (a bus line drawn above the chips is not the body's top);
///  - from that right edge the walk goes right while the top and bottom lines go on, and every
///    full-height line it meets closes one more chip.
/// Nothing is guessed about the chips' codes or types: the new boxes are marked, not read.
/// </remarks>
public static class SideBySide
{
    // a pixel darker than this is ink
    private const byte Ink = 128;

    /// <summary>
    /// The chips drawn to the right of a chip box, in the same body.
    /// </summary>
    /// <param name="page">
    /// The page picture.
    /// </param>
    /// <param name="x">
    /// The box's left edge, page pixels.
    /// </param>
    /// <param name="y">
    /// The box's top edge, page pixels.
    /// </param>
    /// <param name="width">
    /// The box's width.
    /// </param>
    /// <param name="height">
    /// The box's height.
    /// </param>
    /// <returns>
    /// Each further chip as its left edge and width; empty when the box stands alone.
    /// </returns>
    public static List<(int X, int Width)> Right(GreyImage page, int x, int y, int width, int height)
    {
        ArgumentNullException.ThrowIfNull(page);
        List<(int X, int Width)> cells = new();
        int margin = height / 5;
        int y0 = Math.Max(0, y - margin), y1 = Math.Min(page.Height, y + height + margin);
        int x0 = Math.Max(0, x + width / 4), x1 = Math.Min(page.Width, x + 3 * width / 4);
        if (x1 - x0 < 4 || y1 - y0 < 4 || width < 8)
            return cells;

        // rows dark across the middle half, grouped where they touch
        List<(int From, int To)> lines = new();
        for (int r = y0; r < y1; r++)
        {
            int dark = 0;
            for (int c = x0; c < x1; c++)
            {
                if (page.Pixels[r * page.Width + c] < Ink)
                    dark++;
            }
            if (dark * 10 <= (x1 - x0) * 9)
                continue;
            if (lines.Count > 0 && r - lines[^1].To <= 2)
                lines[^1] = (lines[^1].From, r);
            else
                lines.Add((r, r));
        }

        // the first top and bottom pair with a full-height side line between them near the right edge
        int top = -1, bottom = -1, edge = -1;
        int right = Math.Min(x + width + margin, page.Width - 2);
        for (int i = 0; i < lines.Count && edge < 0; i++)
        {
            for (int j = lines.Count - 1; j > i && edge < 0; j--)
            {
                int t = lines[i].From, b = lines[j].To;
                if (b - t < height / 2)
                    continue;
                int best = -1;
                for (int c = x + width / 2; c < right; c++)
                {
                    if (Full(page, c, t, b) && (best < 0 || Math.Abs(c - (x + width)) < Math.Abs(best - (x + width))))
                        best = c;
                }
                if (best >= 0)
                {
                    top = t;
                    bottom = b;
                    edge = best;
                }
            }
        }
        if (edge < 0 || top < 2 || bottom + 3 > page.Height)
            return cells;
        while (edge + 2 < page.Width && Full(page, edge + 1, top, bottom))
            edge++;

        // walk right along the body: each full-height line closes one more chip
        int gapMin = Math.Max(4, width / 6);
        for (int guard = 0; guard < 64; guard++)
        {
            int next = -1;
            for (int c = edge + gapMin; c < Math.Min(edge + 2 * width + 20, page.Width - 2); c++)
            {
                // the body ends where its top or bottom line stops
                if (!InkNear(page, c, top) || !InkNear(page, c, bottom))
                    break;
                if (Full(page, c, top, bottom))
                {
                    next = c;
                    break;
                }
            }
            if (next < 0)
                break;
            while (next + 2 < page.Width && Full(page, next + 1, top, bottom))
                next++;
            cells.Add((edge, next - edge));
            edge = next;
        }
        return cells;
    }

    /// <summary>
    /// The chip boxes, not checked, for every chip drawn side by side with a chip box of one page
    /// that has no box yet.
    /// </summary>
    /// <param name="n">
    /// The card.
    /// </param>
    /// <param name="source">
    /// The source page, 1 = first.
    /// </param>
    /// <param name="page">
    /// The page picture.
    /// </param>
    /// <param name="made">
    /// When it runs (written into each box's finder text).
    /// </param>
    /// <returns>
    /// The new boxes; the card is not changed.
    /// </returns>
    public static List<ReviewBox> Boxes(Netlist n, int source, GreyImage page, DateTimeOffset made)
    {
        ArgumentNullException.ThrowIfNull(n);
        List<ReviewBox> found = new();
        string finder = "side by side, " + made.ToString("yyyy-MM-dd", System.Globalization.CultureInfo.InvariantCulture);
        for (int i = 0; n.ReviewBoxes != null && i < n.ReviewBoxes.Count; i++)
        {
            ReviewBox b = n.ReviewBoxes[i];
            if (b.Source != source || b.Kind != ReviewBoxes.KindChip || b.State == ReviewState.Rejected)
                continue;
            List<(int X, int Width)> cells = Right(page, (int)b.X, (int)b.Y, (int)b.Width, (int)b.Height);
            for (int k = 0; k < cells.Count; k++)
            {
                ReviewBox r = new()
                {
                    Source = source, X = cells[k].X, Y = b.Y, Width = cells[k].Width, Height = b.Height,
                    Kind = ReviewBoxes.KindChip, Finder = finder, State = ReviewState.NotChecked,
                    Comment = "drawn side by side with box " + (i + 1) + (b.Code != null ? " (" + b.Code + ")" : ""),
                };
                if (!Covered(n.ReviewBoxes, source, r) && !Covered(found, source, r))
                    found.Add(r);
            }
        }
        return found;
    }

    // a box already there whose middle lies inside the new one (run twice, nothing is added twice)
    private static bool Covered(List<ReviewBox> boxes, int source, ReviewBox r)
    {
        for (int i = 0; i < boxes.Count; i++)
        {
            ReviewBox b = boxes[i];
            if (b.Source != source || (b.Kind != ReviewBoxes.KindChip && b.Kind != ReviewBoxes.KindGate))
                continue;
            double cx = b.X + b.Width / 2, cy = b.Y + b.Height / 2;
            if (cx > r.X && cx < r.X + r.Width && cy > r.Y && cy < r.Y + r.Height)
                return true;
        }
        return false;
    }

    // a column (three pixels wide) inked over at least 95 percent of the rows top..bottom
    private static bool Full(GreyImage page, int c, int top, int bottom)
    {
        if (c < 1 || c + 1 >= page.Width)
            return false;
        int dark = 0;
        for (int r = top; r <= bottom; r++)
        {
            int p = r * page.Width + c;
            if (page.Pixels[p - 1] < Ink || page.Pixels[p] < Ink || page.Pixels[p + 1] < Ink)
                dark++;
        }
        return dark * 20 >= (bottom - top + 1) * 19;
    }

    // ink within two rows of a line, at one column
    private static bool InkNear(GreyImage page, int c, int row)
    {
        for (int r = row - 2; r <= row + 2; r++)
        {
            if (r >= 0 && r < page.Height && page.Pixels[r * page.Width + c] < Ink)
                return true;
        }
        return false;
    }
}
