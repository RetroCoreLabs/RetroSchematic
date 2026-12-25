//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// Finds the wires on a scanned schematic page: the straight horizontal and vertical lines
    /// outside the chip and gate boxes, joined at corners, at T joints and at crossings with a
    /// dot, and where each wire ends.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The steps: the ink of the page; the runs of ink at least <see cref="WireOptions.MinLength"/>
    /// long, along the rows and along the columns, each joined piece one straight piece of line;
    /// the pieces inside a box or along its edge are the symbol and are dropped; a piece with one
    /// end in a box ends there, at a pin; two pieces that meet at the end of one of them are
    /// joined; two pieces that cross are joined only when there is a dot on the crossing.
    /// </para>
    /// <para>
    /// The finder does not read a pin number or a signal name: it says where the wires run and
    /// which box sides they reach. Slanted lines are not followed.
    /// </para>
    /// </remarks>
    public static class WireFinder
    {
        /// <summary>
        /// Finds the wires of a page.
        /// </summary>
        /// <param name="page">
        /// The scanned page.
        /// </param>
        /// <param name="boxes">
        /// The chip and gate boxes on the page.
        /// </param>
        /// <param name="options">
        /// The sizes to work with; null for the defaults.
        /// </param>
        /// <returns>
        /// The pieces of line and the wires.
        /// </returns>
        public static WireFinding Find(GreyImage page, IReadOnlyList<WireBox> boxes, WireOptions? options = null)
        {
            WireOptions o = options ?? new WireOptions();
            int w = page.Width, h = page.Height;
            byte[] ink = ImageOps.OtsuInk(page, out _);
            WireFinding found = new();

            List<Piece> pieces = new();
            Collect(ImageOps.OpenBar(ink, w, h, o.MinLength, true), w, h, true, o, pieces);
            Collect(ImageOps.OpenBar(ink, w, h, o.MinLength, false), w, h, false, o, pieces);

            // A straight stroke of a letter or digit is not a wire: a piece whose whole blob of
            // ink is no bigger than a letter. A wire is joined to more ink than that (a box, a
            // dot, a signal mark, other wires).
            List<Blob> blobs = ImageOps.Components(ink, w, h, out int[] labels);
            for (int i = 0; i < pieces.Count; i++)
            {
                Piece p = pieces[i];
                int mx = (p.X1 + p.X2) / 2, my = (p.Y1 + p.Y2) / 2;
                int label = 0;
                // the ink of the piece at its middle; the mean line can lie a pixel off the ink
                for (int d = 0; d <= 2 && label == 0; d++)
                {
                    for (int sign = -1; sign <= 1 && label == 0; sign += 2)
                    {
                        int x = p.Horizontal ? mx : mx + (sign * d), y = p.Horizontal ? my + (sign * d) : my;
                        if (x >= 0 && x < w && y >= 0 && y < h)
                            label = labels[(y * w) + x];
                    }
                }
                if (label > 0 && blobs[label - 1].W <= o.LetterSize && blobs[label - 1].H <= o.LetterSize)
                {
                    p.Dropped = true;
                    found.LetterStrokes++;
                }
            }

            // a piece against the boxes: dropped (part of a box), ending at a box, or free
            int margin = o.BoxMargin;
            for (int i = 0; i < pieces.Count; i++)
            {
                Piece p = pieces[i];
                for (int b = 0; b < boxes.Count && !p.Dropped; b++)
                {
                    WireBox box = boxes[b];
                    bool in1 = Inside(box, p.X1, p.Y1, margin), in2 = Inside(box, p.X2, p.Y2, margin);
                    if (in1 && in2)
                    {
                        p.Dropped = true;
                        found.BoxPieces++;
                    }
                    else if (IsOutline(box, p, o.OutlineBand))
                    {
                        // the drawn outline of the box, lying just outside the box as it was marked
                        p.Dropped = true;
                        p.OutlineOf = b;
                        found.BoxPieces++;
                    }
                    else if (in1 && p.Box1 < 0)
                    {
                        p.Box1 = b;
                    }
                    else if (in2 && p.Box2 < 0)
                    {
                        p.Box2 = b;
                    }
                    else if (!in1 && !in2 && Crosses(box, p))
                    {
                        found.ThroughBox++;
                    }
                }
            }

            // keep the pieces that are not part of a box
            List<Piece> kept = new(pieces.Count);
            List<Piece> outlines = new();
            for (int i = 0; i < pieces.Count; i++)
            {
                if (!pieces[i].Dropped)
                    kept.Add(pieces[i]);
                else if (pieces[i].OutlineOf >= 0)
                    outlines.Add(pieces[i]);
            }

            // a line that ends on the drawn outline of a box ends at that box
            for (int i = 0; i < kept.Count; i++)
            {
                Piece p = kept[i];
                for (int k = 0; k < outlines.Count; k++)
                {
                    Piece edge = outlines[k];
                    if (edge.Horizontal == p.Horizontal)
                        continue;
                    if (p.Box1 < 0 && Touches(edge, p.X1, p.Y1, o.JoinGap))
                        p.Box1 = edge.OutlineOf;
                    if (p.Box2 < 0 && Touches(edge, p.X2, p.Y2, o.JoinGap))
                        p.Box2 = edge.OutlineOf;
                }
            }
            int n = kept.Count;
            int[] parent = new int[n];
            for (int i = 0; i < n; i++)
                parent[i] = i;
            int[] joins = new int[n];
            int[] dots = new int[n];

            // straight on: one line with a small break
            for (int i = 0; i < n; i++)
            {
                Piece a = kept[i];
                for (int k = i + 1; k < n; k++)
                {
                    Piece c = kept[k];
                    if (a.Horizontal != c.Horizontal)
                        continue;
                    Piece first = a.Horizontal ? (a.X1 <= c.X1 ? a : c) : (a.Y1 <= c.Y1 ? a : c);
                    Piece second = ReferenceEquals(first, a) ? c : a;
                    int gap = a.Horizontal ? second.X1 - first.X2 : second.Y1 - first.Y2;
                    int off = a.Horizontal ? Math.Abs(second.Y1 - first.Y2) : Math.Abs(second.X1 - first.X2);
                    if (gap > 0 && gap <= o.CollinearGap && off <= 2 && first.Box2 < 0 && second.Box1 < 0)
                    {
                        first.Joined2 = true;
                        second.Joined1 = true;
                        first.Straight2 = true;
                        second.Straight1 = true;
                        Join(parent, joins, dots, i, k, false);
                    }
                }
            }

            // a horizontal piece against a vertical one
            for (int i = 0; i < n; i++)
            {
                Piece a = kept[i];
                if (!a.Horizontal)
                    continue;
                for (int k = 0; k < n; k++)
                {
                    Piece v = kept[k];
                    if (v.Horizontal)
                        continue;
                    // where they meet: the column of the vertical piece, the row of the horizontal one
                    int x = v.XAt(a.Y1), y = a.YAt(x);
                    if (x < a.X1 - o.JoinGap || x > a.X2 + o.JoinGap || y < v.Y1 - o.JoinGap || y > v.Y2 + o.JoinGap)
                        continue;
                    // An end where the line goes straight on in another piece is not an end of the
                    // line: the line was only cut in two by the line that crosses it there.
                    bool hStart = x <= a.X1 + o.EndSlack && !a.Straight1, hEnd = x >= a.X2 - o.EndSlack && !a.Straight2;
                    bool vStart = y <= v.Y1 + o.EndSlack && !v.Straight1, vEnd = y >= v.Y2 - o.EndSlack && !v.Straight2;
                    bool dot = false;
                    if (!hStart && !hEnd && !vStart && !vEnd)
                    {
                        // a crossing: joined only by a dot
                        dot = IsDot(ink, w, h, x, y, o.DotReach);
                        if (!dot)
                        {
                            found.PlainCrossings++;
                            continue;
                        }
                    }
                    // an end that lies in a box is a pin, not a joint
                    if ((hStart && a.Box1 >= 0) || (hEnd && a.Box2 >= 0) || (vStart && v.Box1 >= 0) || (vEnd && v.Box2 >= 0))
                        continue;
                    a.Joined1 |= hStart;
                    a.Joined2 |= hEnd;
                    v.Joined1 |= vStart;
                    v.Joined2 |= vEnd;
                    Join(parent, joins, dots, i, k, dot);
                }
            }

            // the wires
            int[] wireOf = new int[n];
            Array.Fill(wireOf, -1);
            int[] count = new int[n];
            for (int i = 0; i < n; i++)
            {
                int r = Find(parent, i);
                if (wireOf[r] < 0)
                {
                    wireOf[r] = found.Wires.Count;
                    found.Wires.Add(new WireGroup { Dots = dots[r] });
                }
                count[r]++;
                Piece p = kept[i];
                WireGroup g = found.Wires[wireOf[r]];
                WireSegment s = new() { Horizontal = p.Horizontal, X1 = p.X1, Y1 = p.Y1, X2 = p.X2, Y2 = p.Y2, Wire = wireOf[r] };
                g.Segments.Add(found.Segments.Count);
                g.Length += s.Length;
                found.Segments.Add(s);
                AddEnd(g, p, true, boxes);
                AddEnd(g, p, false, boxes);
            }
            for (int i = 0; i < n; i++)
            {
                // joined pieces with no loop are a tree: one join fewer than pieces
                if (wireOf[i] >= 0 && Find(parent, i) == i)
                    found.Wires[wireOf[i]].HasLoop = joins[i] >= count[i];
            }
            return found;
        }

        // One end of a piece as an end of its wire: at a box, or in the open when nothing joins it.
        private static void AddEnd(WireGroup g, Piece p, bool first, IReadOnlyList<WireBox> boxes)
        {
            int box = first ? p.Box1 : p.Box2;
            bool joined = first ? p.Joined1 : p.Joined2;
            int x = first ? p.X1 : p.X2, y = first ? p.Y1 : p.Y2;
            if (box >= 0)
            {
                WireBox b = boxes[box];
                char side;
                if (p.Horizontal)
                {
                    // the first (left) end in the box: the line leaves the box to the right.
                    // The end point is the box edge, or the line's own end when the drawn
                    // outline lies outside the box.
                    side = first ? 'R' : 'L';
                    x = first ? Math.Max(x, b.X + b.Width) : Math.Min(x, b.X);
                }
                else
                {
                    side = first ? 'B' : 'T';
                    y = first ? Math.Max(y, b.Y + b.Height) : Math.Min(y, b.Y);
                }
                g.Ends.Add(new WireEnd { X = x, Y = y, Box = box, Side = side });
            }
            else if (!joined)
            {
                g.Ends.Add(new WireEnd { X = x, Y = y, Side = p.Horizontal ? (first ? 'L' : 'R') : (first ? 'T' : 'B') });
            }
        }

        // The joined pieces of one run mask as straight pieces.
        private static void Collect(byte[] mask, int w, int h, bool horizontal, WireOptions o, List<Piece> pieces)
        {
            List<Blob> blobs = ImageOps.Components(mask, w, h, out int[] labels);
            int n = blobs.Count;
            // the mean place across the line near each end, over the first and last few pixels along it
            const int EndSpan = 6;
            long[] sum1 = new long[n], sum2 = new long[n];
            int[] n1 = new int[n], n2 = new int[n];
            for (int y = 0; y < h; y++)
            {
                int row = y * w;
                for (int x = 0; x < w; x++)
                {
                    int k = labels[row + x] - 1;
                    if (k < 0)
                        continue;
                    Blob b = blobs[k];
                    int along = horizontal ? x - b.X : y - b.Y;
                    int length = horizontal ? b.W : b.H;
                    int across = horizontal ? y : x;
                    if (along < EndSpan)
                    {
                        sum1[k] += across;
                        n1[k]++;
                    }
                    if (along >= length - EndSpan)
                    {
                        sum2[k] += across;
                        n2[k]++;
                    }
                }
            }
            for (int k = 0; k < n; k++)
            {
                Blob b = blobs[k];
                int length = horizontal ? b.W : b.H, thick = horizontal ? b.H : b.W;
                // a line may lean a little over a long run: about 1 in 100
                if (length < o.MinLength || thick > o.MaxThickness + (length / 100) || n1[k] == 0 || n2[k] == 0)
                    continue;
                int c1 = (int)Math.Round(sum1[k] / (double)n1[k]), c2 = (int)Math.Round(sum2[k] / (double)n2[k]);
                pieces.Add(horizontal
                    ? new Piece { Horizontal = true, X1 = b.X, Y1 = c1, X2 = b.X + b.W - 1, Y2 = c2 }
                    : new Piece { Horizontal = false, X1 = c1, Y1 = b.Y, X2 = c2, Y2 = b.Y + b.H - 1 });
            }
        }

        private static bool Inside(WireBox b, int x, int y, int margin)
        {
            return x >= b.X - margin && x <= b.X + b.Width + margin && y >= b.Y - margin && y <= b.Y + b.Height + margin;
        }

        // True when a piece runs along a side of the box, no further out than the band, over at
        // least half of that side: the outline of the box as drawn.
        private static bool IsOutline(WireBox b, Piece p, int band)
        {
            if (p.Horizontal)
            {
                bool near = Math.Abs(p.Y1 - b.Y) <= band || Math.Abs(p.Y1 - (b.Y + b.Height)) <= band;
                int overlap = Math.Min(p.X2, b.X + b.Width) - Math.Max(p.X1, b.X);
                return near && overlap * 2 >= b.Width;
            }
            bool nearSide = Math.Abs(p.X1 - b.X) <= band || Math.Abs(p.X1 - (b.X + b.Width)) <= band;
            int over = Math.Min(p.Y2, b.Y + b.Height) - Math.Max(p.Y1, b.Y);
            return nearSide && over * 2 >= b.Height;
        }

        // true when a point lies on a piece of line, within the gap
        private static bool Touches(Piece line, int x, int y, int gap)
        {
            if (line.Horizontal)
                return x >= line.X1 - gap && x <= line.X2 + gap && Math.Abs(y - line.YAt(x)) <= gap + 2;
            return y >= line.Y1 - gap && y <= line.Y2 + gap && Math.Abs(x - line.XAt(y)) <= gap + 2;
        }

        // true when a piece with both ends outside the box runs through it
        private static bool Crosses(WireBox b, Piece p)
        {
            if (p.Horizontal)
                return p.Y1 > b.Y && p.Y1 < b.Y + b.Height && p.X1 < b.X && p.X2 > b.X + b.Width;
            return p.X1 > b.X && p.X1 < b.X + b.Width && p.Y1 < b.Y && p.Y2 > b.Y + b.Height;
        }

        // A dot on a crossing: ink on all four diagonals, where two plain lines leave white.
        private static bool IsDot(byte[] ink, int w, int h, int x, int y, int reach)
        {
            int set = 0;
            for (int q = 0; q < 4; q++)
            {
                int dx = (q & 1) == 0 ? -reach : reach, dy = (q & 2) == 0 ? -reach : reach;
                int px = x + dx, py = y + dy;
                if (px >= 0 && px < w && py >= 0 && py < h && ink[(py * w) + px] != 0)
                    set++;
            }
            return set == 4;
        }

        private static int Find(int[] parent, int i)
        {
            while (parent[i] != i)
            {
                parent[i] = parent[parent[i]];
                i = parent[i];
            }
            return i;
        }

        // Joins two pieces into one wire and keeps the wire's count of joins and of dots at its root.
        private static void Join(int[] parent, int[] joins, int[] dots, int a, int b, bool dot)
        {
            int ra = Find(parent, a), rb = Find(parent, b);
            int total = joins[ra] + (ra == rb ? 0 : joins[rb]) + 1;
            int totalDots = dots[ra] + (ra == rb ? 0 : dots[rb]) + (dot ? 1 : 0);
            if (ra != rb)
                parent[rb] = ra;
            joins[ra] = total;
            dots[ra] = totalDots;
        }

        // a piece of line while the finder works on it
        private sealed class Piece
        {
            public bool Horizontal;
            public int X1, Y1, X2, Y2;
            public bool Dropped;
            public int Box1 = -1, Box2 = -1;

            // true when the line goes straight on in another piece at its first or its last end
            public bool Straight1, Straight2;

            // the box whose drawn outline this piece is, or -1
            public int OutlineOf = -1;
            public bool Joined1, Joined2;

            // the row of a horizontal piece at a column (it may lean a pixel or two)
            public int YAt(int x)
            {
                if (X2 == X1)
                    return Y1;
                double t = Math.Clamp((x - X1) / (double)(X2 - X1), 0, 1);
                return (int)Math.Round(Y1 + (t * (Y2 - Y1)));
            }

            // the column of a vertical piece at a row
            public int XAt(int y)
            {
                if (Y2 == Y1)
                    return X1;
                double t = Math.Clamp((y - Y1) / (double)(Y2 - Y1), 0, 1);
                return (int)Math.Round(X1 + (t * (X2 - X1)));
            }
        }
    }
}
