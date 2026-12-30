//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;

namespace RetroSchematic.Recognition;

/// <summary>
/// One chip of a stack on a page: its part of the stack's outline, in the page's pixels.
/// </summary>
/// <param name="X">
/// Left edge.
/// </param>
/// <param name="Y">
/// Top edge.
/// </param>
/// <param name="Width">
/// Width.
/// </param>
/// <param name="Height">
/// Height.
/// </param>
public readonly record struct StackSection(int X, int Y, int Width, int Height);

/// <summary>
/// Splits a stack of chips into its chips.
/// </summary>
/// <remarks>
/// <para>
/// The ND-500 drawings draw chips that do the same job on neighbouring bits as one tall
/// rectangle, cut by lines across it into one part per chip: 33A, 33B, 33C and 33D, four
/// eight-bit drivers, are one column with three lines across. Each part has its own position
/// code written in it and its own pin numbers along the sides; the type is written once, at the
/// foot of the column, with the count ("4 x F240"). A chip drawn in two halves that alternate
/// with the halves of its neighbour (30C, 30D, 30C, 30D) has a dashed line between the halves.
/// </para>
/// <para>
/// The symbol detector learned chips on NORD-10 and ND-100 drawings, where a chip is one box.
/// On a stack it gives boxes that lie on the column but start and end anywhere. This class
/// takes such a box and reads the column itself off the page: the two long side lines give the
/// outline, the lines across it give the parts. Nothing is guessed from the box's own height.
/// </para>
/// </remarks>
public static class ChipStacks
{
    // how far, in pixels, a side line may lie from the detector box's side
    private const int SideSearch = 12;

    // a side line is followed over a break of this many rows (a scan drop-out, a crossing mark)
    private const int SideGap = 6;

    // the part of the rows between two ends that must have ink for a line to count as a side line
    private const double SideCover = 0.8;

    // the part of the inner width that must have ink for a full line across
    private const double SolidCover = 0.85;

    // the part of the inner width a dashed line across covers at least
    private const double DashCover = 0.35;

    // The part of the inner width that may have ink just over and just under a dashed line. The foot or
    // the head of a position code written across the column ("33A") also gives three stretches of ink in
    // one band of rows, but the letters go on over or under it: three strokes are more than this.
    private const double ClearCover = 0.08;

    /// <summary>
    /// Finds the outline of the column a detector box lies on and the chips it is cut into.
    /// </summary>
    /// <param name="ink">
    /// The page's ink mask, one byte per pixel, not zero where there is ink.
    /// </param>
    /// <param name="width">
    /// The page's width.
    /// </param>
    /// <param name="height">
    /// The page's height.
    /// </param>
    /// <param name="x">
    /// The detector box's left edge.
    /// </param>
    /// <param name="y">
    /// The detector box's top edge.
    /// </param>
    /// <param name="w">
    /// The detector box's width.
    /// </param>
    /// <param name="h">
    /// The detector box's height.
    /// </param>
    /// <param name="letter">
    /// The page's letter size in pixels: a part lower than a line of text and a half is a strip
    /// for a control mark, not a chip, and goes with the chip under it.
    /// </param>
    /// <returns>
    /// The chips from top to bottom (one when no line cuts the outline), or null when the box
    /// does not lie on a rectangle with two long side lines.
    /// </returns>
    public static List<StackSection>? Split(byte[] ink, int width, int height, int x, int y, int w, int h, double letter)
    {
        ArgumentNullException.ThrowIfNull(ink);
        if (w < 8 || h < 8 || x < 0 || y < 0 || x + w > width || y + h > height)
            return null;

        // the side lines, looked for along the middle of the box where a wrong top or bottom does no harm
        int ya = y + (h / 5);
        int yb = y + h - (h / 5);
        int left = SideLine(ink, width, x - SideSearch, x + SideSearch, ya, yb);
        int right = SideLine(ink, width, x + w - SideSearch, x + w + SideSearch, ya, yb);
        if (left < 0 || right < 0 || right - left < 12)
            return null;

        // both sides are followed up and down; the outline ends where either of them ends
        int top = Follow(ink, width, height, left, right, ya, -1);
        int bottom = Follow(ink, width, height, left, right, yb, 1);
        if (bottom - top < 12)
            return null;

        List<int> cuts = Cuts(ink, width, left, right, top, bottom);
        List<int> edges = new(cuts.Count + 2) { top };
        edges.AddRange(cuts);
        edges.Add(bottom);

        // a strip too low for a chip belongs to the chip under it (the last one: to the chip over it)
        double low = 1.6 * (letter > 0 ? letter : PageAnalyser.TargetLetterSize);
        for (int i = 0; i + 1 < edges.Count && edges.Count > 2;)
        {
            if (edges[i + 1] - edges[i] >= low)
            {
                i++;
                continue;
            }
            if (i + 2 < edges.Count)
                edges.RemoveAt(i + 1);
            else
                edges.RemoveAt(i);
        }

        List<StackSection> parts = new(edges.Count - 1);
        for (int i = 0; i + 1 < edges.Count; i++)
            parts.Add(new StackSection(left, edges[i], right - left + 1, edges[i + 1] - edges[i] + 1));
        return parts;
    }

    // The column between x0 and x1 whose pixels have ink in most rows from ya to yb, or -1. A line drawn
    // with a ruler and scanned is up to three pixels wide and may lean by one: a row counts when the
    // column or one of its two neighbours has ink.
    private static int SideLine(byte[] ink, int width, int x0, int x1, int ya, int yb)
    {
        int best = -1;
        int bestCount = 0;
        int rows = yb - ya + 1;
        for (int cx = Math.Max(1, x0); cx <= Math.Min(width - 2, x1); cx++)
        {
            int count = 0;
            for (int r = ya; r <= yb; r++)
            {
                int at = (r * width) + cx;
                if (ink[at] != 0 || ink[at - 1] != 0 || ink[at + 1] != 0)
                    count++;
            }
            if (count > bestCount)
            {
                bestCount = count;
                best = cx;
            }
        }
        return bestCount >= SideCover * rows ? best : -1;
    }

    // Follows both side lines from a row in one direction and gives the last row where both have ink.
    private static int Follow(byte[] ink, int width, int height, int left, int right, int from, int step)
    {
        int last = from;
        int gap = 0;
        for (int r = from + step; r >= 0 && r < height; r += step)
        {
            if (Near(ink, width, left, r) && Near(ink, width, right, r))
            {
                last = r;
                gap = 0;
            }
            else if (++gap > SideGap)
            {
                break;
            }
        }
        return last;
    }

    private static bool Near(byte[] ink, int width, int cx, int r)
    {
        int at = (r * width) + cx;
        for (int d = -2; d <= 2; d++)
        {
            int px = cx + d;
            if (px >= 0 && px < width && ink[at + d] != 0)
                return true;
        }
        return false;
    }

    // The rows of the lines across the outline, top to bottom: full lines, and dashed lines that
    // stand clear of everything else.
    private static List<int> Cuts(byte[] ink, int width, int left, int right, int top, int bottom)
    {
        int x0 = left + 4;
        int x1 = right - 4;
        List<int> cuts = new();
        if (x1 - x0 < 8)
            return cuts;
        int inner = x1 - x0 + 1;
        int runFrom = -1;
        for (int r = top + 5; r <= bottom - 5; r++)
        {
            // A full line: one row with ink nearly all the way. One row, not a band of rows: a pin's stub that
            // runs on into the column under the foot of the position code fills a band together with the
            // letters' feet, but no single row (sequencer 324306, sheet 1, under "33A").
            bool line = Cover(ink, width, x0, x1, r, r, out _) >= SolidCover * inner;
            if (!line)
            {
                // a dashed line: at least three dashes in a band of three rows, with clear paper over and under it
                int dashed = Cover(ink, width, x0, x1, r - 1, r + 1, out int dashes);
                line = dashed >= DashCover * inner && dashes >= 3
                    && Cover(ink, width, x0, x1, r - 8, r - 4, out _) <= ClearCover * inner
                    && Cover(ink, width, x0, x1, r + 4, r + 8, out _) <= ClearCover * inner;
            }
            if (line)
            {
                if (runFrom < 0)
                    runFrom = r;
            }
            else if (runFrom >= 0)
            {
                cuts.Add((runFrom + r - 1) / 2);
                runFrom = -1;
            }
        }
        if (runFrom >= 0)
            cuts.Add((runFrom + bottom - 5) / 2);
        return cuts;
    }

    // How many columns from x0 to x1 have ink in any row from r0 to r1, and in how many separate
    // stretches of at least five columns.
    private static int Cover(byte[] ink, int width, int x0, int x1, int r0, int r1, out int stretches)
    {
        int count = 0;
        int run = 0;
        stretches = 0;
        int rows = ink.Length / width;
        for (int cx = x0; cx <= x1; cx++)
        {
            bool any = false;
            for (int r = Math.Max(0, r0); r <= Math.Min(rows - 1, r1) && !any; r++)
                any = ink[(r * width) + cx] != 0;
            if (any)
            {
                count++;
                run++;
            }
            else
            {
                if (run >= 5)
                    stretches++;
                run = 0;
            }
        }
        if (run >= 5)
            stretches++;
        return count;
    }
}
