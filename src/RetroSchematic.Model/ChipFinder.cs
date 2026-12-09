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
    /// Finds the chip bodies on a board photo: the black or grey plastic rectangles, told from the
    /// green board by their lack of colour.
    /// </summary>
    /// <remarks>
    /// <para><b>Method</b></para>
    /// Worked out on the card 1002 photos (2026-12-07), where it finds 27 of the 33 chips on the
    /// newer photo and 26 on the older one:
    ///  - a pixel is chip when it is darkish (luminance below 125) and nearly grey (largest minus
    ///    smallest of red, green and blue below 16); the board, even where it is dark green, has far
    ///    more colour than that;
    ///  - an opening (radius 2) takes away thin legs and traces, a closing (radius 4) joins the body
    ///    across its white print, and the holes the print leaves inside a body are filled;
    ///  - each joined piece is a chip when it is at least 20 by 45 pixels (on a picture about 1000
    ///    pixels wide), at most 6 times as long as wide, and filled for at least 60 percent;
    ///  - a piece that is not is cut where a row (or column) across it is much emptier than its usual
    ///    rows: chips that stand in a column join through the dark pads between them, and are split
    ///    there.
    /// <para>The pieces found are suggestions: a person confirms each one.</para>
    /// </remarks>
    public static class ChipFinder
    {
        /// <summary>
        /// The width or height in pixels the picture should be scaled to before finding: the sizes
        /// above are for it.
        /// </summary>
        public const int WorkSize = 1000;

        /// <summary>
        /// The board scale in pixels per mm that the pixel sizes below were measured at: card 1002's
        /// newer photo at <see cref="WorkSize"/> (2016 px over its 156 mm board, scaled by 1000/2128).
        /// </summary>
        /// <remarks>
        /// A caller that knows the board's scale scales the photo to this, not to a fixed width: an
        /// ND-100 board (367 mm) at 1000 pixels comes out at 2 px/mm, a narrow chip is then 15 px
        /// across, under the 20 px smallest chip, and most chips were lost (card 3094, 2026-12-09).
        /// </remarks>
        public const double TunedPxPerMm = 6.07;

        private const int MinShort = 20, MinLong = 45, MaxRatioTimes10 = 60, MinFillPercent = 60, MaxBodyLum = 95;

        // a cut along a piece: where the fill across steps by this much (a chip of another width
        // begins) or dips this far below the fill on both sides (the gap between two chips)
        private const double CutStep = 0.25;

        // a dip is a cut when the fill falls to this part of the fill on both sides: the joints on
        // card 1002 fall to 0.16-0.54 of their sides, the ripple of the solder joints along one
        // chip's sides only to 0.68 (the DM74189 at 8C, measured 2026-12-07)
        private const double CutDip = 0.6;

        // the longest DIP chip, in mm with its pins: narrow (under 11 mm across) 36.5 mm, wide 53 mm
        // (40 pins); the shortest (8 pins) 9.5 mm. Two chips end to end that touch (the 7404 and the
        // 74157 at 8A on card 1002: fill 0.48 at the joint against 0.66 beside it) are only told
        // apart by their length
        private const double NarrowMaxMm = 36.5, WideMaxMm = 53, NarrowAcrossMm = 11, ShortestMm = 9.5;
        // a 64-pin chip (the MC68000 on card 3094) is 22.9 mm (0.9 inch) across and 81.3 mm long:
        // a piece wider than WideAcrossMm may be that long before it is cut (2026-12-09; before
        // this the 68000 was cut into three chips). The box holds the legs and the solder too: the
        // 68000's box on the 3094 photo G is 84 mm long, so the limit is 90
        private const double WideAcrossMm = 18, BigMaxMm = 90;
        // the narrowest chip body (an 8-pin DIP) is 6.3 mm across: a piece thinner than this is a
        // resistor, a hole row or a strip of print (card 3094 photo G: 3.4, 4.3 and 4.7 mm pieces)
        private const double ThinnestMm = 5.5;

        /// <summary>
        /// Finds the chip bodies in a picture of a board, already scaled so its larger side is about
        /// <see cref="WorkSize"/> pixels.
        /// </summary>
        /// <param name="bgra">
        /// The pixels, four bytes each: blue, green, red, alpha.
        /// </param>
        /// <param name="width">
        /// Width in pixels.
        /// </param>
        /// <param name="height">
        /// Height in pixels.
        /// </param>
        /// <param name="stride">
        /// Bytes per row.
        /// </param>
        /// <param name="pxPerMm">
        /// The board's scale on this picture in pixels per mm (from its corners), or 0 when not
        /// known; with it, a piece too long for one DIP chip is cut in two.
        /// </param>
        /// <returns>
        /// The upright rectangles found, in the picture's pixels.
        /// </returns>
        public static List<(int X, int Y, int Width, int Height)> Find(ReadOnlySpan<byte> bgra, int width, int height, int stride, double pxPerMm = 0)
        {
            bool[] m = new bool[width * height];
            byte[] lums = new byte[width * height];
            for (int y = 0; y < height; y++)
            {
                int row = y * stride;
                for (int x = 0; x < width; x++)
                {
                    int b = bgra[row + (x * 4)], g = bgra[row + (x * 4) + 1], r = bgra[row + (x * 4) + 2];
                    int lum = ((r * 3) + (g * 6) + b) / 10;
                    int sat = Math.Max(r, Math.Max(g, b)) - Math.Min(r, Math.Min(g, b));
                    m[(y * width) + x] = lum < 125 && sat < 16;
                    lums[(y * width) + x] = (byte)lum;
                }
            }
            m = Dilate(Erode(m, width, height, 2), width, height, 2);
            m = Erode(Dilate(m, width, height, 4), width, height, 4);
            FillHoles(m, width, height);
            List<(int X, int Y, int Width, int Height)> found = new();
            int[] label = new int[width * height];
            int next = 0;
            Stack<int> todo = new();
            for (int start = 0; start < m.Length; start++)
            {
                if (!m[start] || label[start] != 0)
                    continue;
                // one piece, 4-connected
                next++;
                int x0 = width, y0 = height, x1 = -1, y1 = -1, count = 0;
                label[start] = next;
                todo.Push(start);
                while (todo.Count > 0)
                {
                    int p = todo.Pop();
                    int px = p % width, py = p / width;
                    count++;
                    x0 = Math.Min(x0, px);
                    x1 = Math.Max(x1, px);
                    y0 = Math.Min(y0, py);
                    y1 = Math.Max(y1, py);
                    if (px > 0)
                        Visit(m, label, todo, p - 1, next);
                    if (px < width - 1)
                        Visit(m, label, todo, p + 1, next);
                    if (py > 0)
                        Visit(m, label, todo, p - width, next);
                    if (py < height - 1)
                        Visit(m, label, todo, p + width, next);
                }
                if (count < 400)
                    continue;
                int w = x1 - x0 + 1, h = y1 - y0 + 1;
                bool[] sub = new bool[w * h];
                for (int y = 0; y < h; y++)
                {
                    for (int x = 0; x < w; x++)
                        sub[(y * w) + x] = label[((y0 + y) * width) + x0 + x] == next;
                }
                Split(x0, y0, sub, w, h, 0, pxPerMm, found);
            }
            // a chip body is black: the middle brightness of its dark pixels was 14 to 89 on every
            // chip of both card 1002 photos (89: the shiny DS8831), 101 to 111 on the grey metal strip
            // at the board's edge that the finder also marked (measured 2026-12-07)
            List<(int X, int Y, int Width, int Height)> chips = new();
            Span<int> histogram = stackalloc int[256];
            for (int i = 0; i < found.Count; i++)
            {
                (int bx, int by, int bw, int bh) = found[i];
                histogram.Clear();
                int count = 0;
                for (int y = by; y < by + bh; y++)
                {
                    for (int x = bx; x < bx + bw; x++)
                    {
                        if (m[(y * width) + x])
                        {
                            histogram[lums[(y * width) + x]]++;
                            count++;
                        }
                    }
                }
                int seen = 0, middle = 255;
                for (int v = 0; v < 256; v++)
                {
                    seen += histogram[v];
                    if (seen * 2 > count)
                    {
                        middle = v;
                        break;
                    }
                }
                if (middle < MaxBodyLum && (pxPerMm <= 0 || Math.Min(bw, bh) >= ThinnestMm * pxPerMm))
                    chips.Add(found[i]);
            }
            return chips;
        }

        private static void Visit(bool[] m, int[] label, Stack<int> todo, int p, int id)
        {
            if (m[p] && label[p] == 0)
            {
                label[p] = id;
                todo.Push(p);
            }
        }

        // a chip, or cut where a row or column across it is much emptier than its middle value
        private static void Split(int x, int y, bool[] sub, int w, int h, int depth, double ppm, List<(int X, int Y, int Width, int Height)> found)
        {
            if (w < MinShort || h < MinShort)
                return;
            int filled = 0;
            for (int i = 0; i < sub.Length; i++)
                filled += sub[i] ? 1 : 0;
            int lo = Math.Min(w, h), hi = Math.Max(w, h);
            bool chipShaped = lo >= MinShort && hi >= MinLong && hi * 10 <= lo * MaxRatioTimes10 && filled * 100 >= sub.Length * MinFillPercent;
            if (depth > 6)
            {
                if (chipShaped)
                    found.Add((x, y, w, h));
                return;
            }
            // a cut is looked for BEFORE the piece is taken as one chip: two chips end to end in one
            // column (the two 74150s at 4C on card 1002, 69.5 mm long) are as chip-shaped as one
            // long chip, and only the joint between them tells them apart. A piece is often joined
            // to the chips beside it too, so the fill across it changes with the widths of the chips
            // in each stretch; measured on the 1002 photo's mask: 0.45 where one narrow chip stands,
            // 0.80 along the two 74150s, 0.50 at their joint, 0.14 at the joint of the 74181 and the
            // 74157 below it. So the cut is made where the fill steps or dips against the fill next
            // to it, not against one value for the whole piece
            double[] rows = new double[h], cols = new double[w];
            for (int r = 0; r < h; r++)
            {
                for (int c = 0; c < w; c++)
                {
                    if (sub[(r * w) + c])
                    {
                        rows[r] += 1.0 / w;
                        cols[c] += 1.0 / h;
                    }
                }
            }
            bool tall = h >= w;
            List<int> cuts = Cuts(tall ? rows : cols);
            if (cuts.Count > 0)
            {
                int from = 0;
                for (int i = 0; i <= cuts.Count; i++)
                {
                    int to = i < cuts.Count ? cuts[i] : (tall ? h : w);
                    if (tall)
                        Split(x, y + from, Rows(sub, w, from, to), w, to - from, depth + 1, ppm, found);
                    else
                        Split(x + from, y, Cols(sub, w, h, from, to), to - from, h, depth + 1, ppm, found);
                    from = to;
                }
                return;
            }
            // the median of the rows or columns that hold anything: a piece whose half is empty
            // (a narrow chip in the corner of a wide piece) would otherwise get a limit of 0
            List<(int From, int To)> rr = Runs(rows, 0.55 * MedianOfFilled(rows), MinShort / 2), cc = Runs(cols, 0.55 * MedianOfFilled(cols), MinShort / 2);
            if (rr.Count > 1)
            {
                for (int i = 0; i < rr.Count; i++)
                    Split(x, y + rr[i].From, Rows(sub, w, rr[i].From, rr[i].To), w, rr[i].To - rr[i].From, depth + 1, ppm, found);
            }
            else if (cc.Count > 1)
            {
                for (int i = 0; i < cc.Count; i++)
                    Split(x + cc[i].From, y, Cols(sub, w, h, cc[i].From, cc[i].To), cc[i].To - cc[i].From, h, depth + 1, ppm, found);
            }
            else if (chipShaped)
            {
                double longMm = ppm > 0 ? hi / ppm : 0, acrossMm = ppm > 0 ? lo / ppm : 0;
                if (ppm > 0 && longMm > (acrossMm < NarrowAcrossMm ? NarrowMaxMm : acrossMm < WideAcrossMm ? WideMaxMm : BigMaxMm))
                {
                    // two chips: cut where the fill is lowest, at least the shortest chip from each end
                    double[] along = tall ? rows : cols;
                    int k0 = (int)(ShortestMm * ppm), k1 = along.Length - k0, at = k0;
                    for (int i = k0; i < k1; i++)
                    {
                        if (along[i] < along[at])
                            at = i;
                    }
                    if (tall)
                    {
                        Split(x, y, Rows(sub, w, 0, at), w, at, depth + 1, ppm, found);
                        Split(x, y + at, Rows(sub, w, at, h), w, h - at, depth + 1, ppm, found);
                    }
                    else
                    {
                        Split(x, y, Cols(sub, w, h, 0, at), at, h, depth + 1, ppm, found);
                        Split(x + at, y, Cols(sub, w, h, at, w), w - at, h, depth + 1, ppm, found);
                    }
                }
                else
                {
                    found.Add((x, y, w, h));
                }
            }
            else if (rr.Count == 1 && cc.Count == 1 && (rr[0].To - rr[0].From != h || cc[0].To - cc[0].From != w))
            {
                bool[] part = Cols(Rows(sub, w, rr[0].From, rr[0].To), w, rr[0].To - rr[0].From, cc[0].From, cc[0].To);
                Split(x + cc[0].From, y + rr[0].From, part, cc[0].To - cc[0].From, rr[0].To - rr[0].From, depth + 1, ppm, found);
            }
        }

        // the places along a profile where the fill steps by CutStep or more (the biggest change
        // within 6 of it) or dips CutStep below the highest fill within 25 on both sides (the
        // lowest within 6); places closer together than MinShort / 2 are one cut, at the lowest
        private static List<int> Cuts(double[] p)
        {
            int n = p.Length;
            double[] sm = new double[n];
            for (int i = 0; i < n; i++)
                sm[i] = ((i > 0 ? p[i - 1] : 0) + p[i] + (i < n - 1 ? p[i + 1] : 0)) / 3;
            List<int> found = new();
            for (int i = MinShort / 2; i < n - (MinShort / 2); i++)
            {
                double l = Mean(sm, Math.Max(0, i - 8), i), r = Mean(sm, i + 1, Math.Min(n, i + 9));
                double left = Max(sm, Math.Max(0, i - 25), i), right = Max(sm, i + 1, Math.Min(n, i + 26));
                bool dip = sm[i] <= CutDip * Math.Min(left, right) && sm[i] <= Min(sm, Math.Max(0, i - 6), Math.Min(n, i + 7));
                bool step = false;
                if (!dip && Math.Abs(l - r) >= CutStep)
                {
                    double here = Math.Abs(sm[i - 1] - sm[i + 1]), most = 0;
                    for (int j = Math.Max(1, i - 6); j < Math.Min(n - 1, i + 7); j++)
                        most = Math.Max(most, Math.Abs(sm[j - 1] - sm[j + 1]));
                    step = here >= most;
                }
                if (dip || step)
                    found.Add(i);
            }
            List<int> cuts = new();
            int groupEnd = int.MinValue;
            for (int k = 0; k < found.Count; k++)
            {
                if (cuts.Count > 0 && found[k] - groupEnd < MinShort / 2)
                {
                    if (sm[found[k]] < sm[cuts[^1]])
                        cuts[^1] = found[k];
                }
                else
                {
                    cuts.Add(found[k]);
                }
                groupEnd = found[k];
            }
            return cuts;
        }

        private static double Mean(double[] v, int from, int to)
        {
            double s = 0;
            for (int i = from; i < to; i++)
                s += v[i];
            return to > from ? s / (to - from) : 0;
        }

        private static double Max(double[] v, int from, int to)
        {
            double m = 0;
            for (int i = from; i < to; i++)
                m = Math.Max(m, v[i]);
            return m;
        }

        private static double Min(double[] v, int from, int to)
        {
            double m = double.MaxValue;
            for (int i = from; i < to; i++)
                m = Math.Min(m, v[i]);
            return m;
        }

        private static double MedianOfFilled(double[] v)
        {
            List<double> s = new();
            for (int i = 0; i < v.Length; i++)
            {
                if (v[i] > 0.02)
                    s.Add(v[i]);
            }
            s.Sort();
            return s.Count == 0 ? 0 : s[s.Count / 2];
        }

        private static bool[] Rows(bool[] sub, int w, int from, int to)
        {
            bool[] r = new bool[(to - from) * w];
            Array.Copy(sub, from * w, r, 0, r.Length);
            return r;
        }

        private static bool[] Cols(bool[] sub, int w, int h, int from, int to)
        {
            int nw = to - from;
            bool[] r = new bool[nw * h];
            for (int y = 0; y < h; y++)
                Array.Copy(sub, (y * w) + from, r, y * nw, nw);
            return r;
        }

        // the stretches where the profile is at or over the limit
        // (a stretch shorter than shortest is left out: a speck of dark, not a chip)
        private static List<(int From, int To)> Runs(double[] profile, double limit, int shortest)
        {
            List<(int, int)> list = new();
            int start = -1;
            for (int i = 0; i <= profile.Length; i++)
            {
                bool on = i < profile.Length && profile[i] >= limit;
                if (on && start < 0)
                    start = i;
                if (!on && start >= 0)
                {
                    if (i - start >= shortest)
                        list.Add((start, i));
                    start = -1;
                }
            }
            return list;
        }

        // square neighbourhoods of the given radius, done as a row pass then a column pass
        private static bool[] Erode(bool[] m, int w, int h, int r) => Pass(Pass(m, w, h, r, true, true), w, h, r, false, true);

        private static bool[] Dilate(bool[] m, int w, int h, int r) => Pass(Pass(m, w, h, r, true, false), w, h, r, false, false);

        private static bool[] Pass(bool[] m, int w, int h, int r, bool alongRows, bool erode)
        {
            bool[] o = new bool[m.Length];
            int n = alongRows ? w : h, lines = alongRows ? h : w;
            for (int line = 0; line < lines; line++)
            {
                for (int i = 0; i < n; i++)
                {
                    // erode: on only when every pixel in reach is on (outside the picture counts as off);
                    // dilate: on when any is
                    bool v = erode;
                    for (int k = i - r; k <= i + r; k++)
                    {
                        bool p = k >= 0 && k < n && m[alongRows ? (line * w) + k : (k * w) + line];
                        if (erode && !p)
                        {
                            v = false;
                            break;
                        }
                        if (!erode && p)
                        {
                            v = true;
                            break;
                        }
                    }
                    o[alongRows ? (line * w) + i : (i * w) + line] = v;
                }
            }
            return o;
        }

        // every off pixel that cannot be reached from the edge of the picture is turned on
        private static void FillHoles(bool[] m, int w, int h)
        {
            bool[] outside = new bool[m.Length];
            Stack<int> todo = new();
            for (int x = 0; x < w; x++)
            {
                Seed(m, outside, todo, x);
                Seed(m, outside, todo, ((h - 1) * w) + x);
            }
            for (int y = 0; y < h; y++)
            {
                Seed(m, outside, todo, y * w);
                Seed(m, outside, todo, (y * w) + w - 1);
            }
            while (todo.Count > 0)
            {
                int p = todo.Pop();
                int px = p % w, py = p / w;
                if (px > 0)
                    Seed(m, outside, todo, p - 1);
                if (px < w - 1)
                    Seed(m, outside, todo, p + 1);
                if (py > 0)
                    Seed(m, outside, todo, p - w);
                if (py < h - 1)
                    Seed(m, outside, todo, p + w);
            }
            for (int i = 0; i < m.Length; i++)
                m[i] = m[i] || !outside[i];
        }

        private static void Seed(bool[] m, bool[] outside, Stack<int> todo, int p)
        {
            if (!m[p] && !outside[p])
            {
                outside[p] = true;
                todo.Push(p);
            }
        }
    }
}
