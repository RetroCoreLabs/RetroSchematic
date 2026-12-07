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

        private const int MinShort = 20, MinLong = 45, MaxRatioTimes10 = 60, MinFillPercent = 60;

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
        /// <returns>
        /// The upright rectangles found, in the picture's pixels.
        /// </returns>
        public static List<(int X, int Y, int Width, int Height)> Find(ReadOnlySpan<byte> bgra, int width, int height, int stride)
        {
            bool[] m = new bool[width * height];
            for (int y = 0; y < height; y++)
            {
                int row = y * stride;
                for (int x = 0; x < width; x++)
                {
                    int b = bgra[row + (x * 4)], g = bgra[row + (x * 4) + 1], r = bgra[row + (x * 4) + 2];
                    int lum = ((r * 3) + (g * 6) + b) / 10;
                    int sat = Math.Max(r, Math.Max(g, b)) - Math.Min(r, Math.Min(g, b));
                    m[(y * width) + x] = lum < 125 && sat < 16;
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
                Split(x0, y0, sub, w, h, 0, found);
            }
            return found;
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
        private static void Split(int x, int y, bool[] sub, int w, int h, int depth, List<(int X, int Y, int Width, int Height)> found)
        {
            if (w < MinShort || h < MinShort)
                return;
            int filled = 0;
            for (int i = 0; i < sub.Length; i++)
                filled += sub[i] ? 1 : 0;
            int lo = Math.Min(w, h), hi = Math.Max(w, h);
            if (lo >= MinShort && hi >= MinLong && hi * 10 <= lo * MaxRatioTimes10 && filled * 100 >= sub.Length * MinFillPercent)
            {
                found.Add((x, y, w, h));
                return;
            }
            if (depth > 4)
                return;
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
            List<(int From, int To)> rr = Runs(rows, 0.55 * Median(rows)), cc = Runs(cols, 0.55 * Median(cols));
            if (rr.Count > 1)
            {
                for (int i = 0; i < rr.Count; i++)
                    Split(x, y + rr[i].From, Rows(sub, w, rr[i].From, rr[i].To), w, rr[i].To - rr[i].From, depth + 1, found);
            }
            else if (cc.Count > 1)
            {
                for (int i = 0; i < cc.Count; i++)
                    Split(x + cc[i].From, y, Cols(sub, w, h, cc[i].From, cc[i].To), cc[i].To - cc[i].From, h, depth + 1, found);
            }
            else if (rr.Count == 1 && cc.Count == 1 && (rr[0].To - rr[0].From != h || cc[0].To - cc[0].From != w))
            {
                bool[] part = Cols(Rows(sub, w, rr[0].From, rr[0].To), w, rr[0].To - rr[0].From, cc[0].From, cc[0].To);
                Split(x + cc[0].From, y + rr[0].From, part, cc[0].To - cc[0].From, rr[0].To - rr[0].From, depth + 1, found);
            }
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
        private static List<(int From, int To)> Runs(double[] profile, double limit)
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
                    list.Add((start, i));
                    start = -1;
                }
            }
            return list;
        }

        private static double Median(double[] v)
        {
            double[] s = (double[])v.Clone();
            Array.Sort(s);
            return s.Length == 0 ? 0 : s[s.Length / 2];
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
