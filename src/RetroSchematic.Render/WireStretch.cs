//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// Changes a fixed wire path (its branches of bend points, in whole mm) by hand, keeping every
    /// piece level or upright:
    /// - <see cref="Follow"/> takes the ends that sat on a moved pin to the pin's new place and
    /// stretches the end pieces, so a hand-kept wire follows its chip.
    /// - <see cref="MovePiece"/> slides one straight piece sideways; its neighbours stretch.
    /// The result is only a proposal: the layout keeps it only when it still obeys every routing
    /// rule (<see cref="WireRouter.Keep"/>).
    /// </summary>
    public static class WireStretch
    {
        /// <summary>
        /// Takes every branch end that lies on a pin's old place to that pin's new place. A
        /// branch whose two ends both moved by the same step is moved whole. Otherwise the end
        /// piece keeps its direction and the next bend slides with it; where that cannot keep the
        /// pieces level or upright, one bend is added (two for a branch of a single piece, so it
        /// still leaves both ends level).
        /// </summary>
        /// <param name="branches">
        /// The path, changed in place.
        /// </param>
        /// <param name="from">
        /// The old places of the pins that moved, in mm.
        /// </param>
        /// <param name="to">
        /// The new places of the same pins, in the same order.
        /// </param>
        /// <returns>
        /// True when any point changed.
        /// </returns>
        public static bool Follow(List<List<Point>> branches, List<Point> from, List<Point> to)
        {
            bool changed = false;
            for (int b = 0; b < branches.Count; b++)
            {
                List<Point> pts = branches[b];
                if (pts.Count < 2)
                    continue;
                int first = IndexOf(from, pts[0]), last = IndexOf(from, pts[^1]);
                if (first < 0 && last < 0)
                    continue;
                changed = true;
                List<Point> old = new(pts);
                if (first >= 0 && last >= 0
                    && to[first].X - from[first].X == to[last].X - from[last].X
                    && to[first].Y - from[first].Y == to[last].Y - from[last].Y)
                {
                    // both ends moved alike (a wire between two pins of the moved chip)
                    double dx = to[first].X - from[first].X, dy = to[first].Y - from[first].Y;
                    for (int i = 0; i < pts.Count; i++)
                        pts[i] = new Point { X = pts[i].X + dx, Y = pts[i].Y + dy };
                    TakeJoinsAlong(branches, b, old, new Point { X = dx, Y = dy }, null, null);
                    continue;
                }
                if (first >= 0)
                    StretchStart(pts, to[first]);
                if (last >= 0)
                {
                    pts.Reverse();
                    StretchStart(pts, to[last]);
                    pts.Reverse();
                }
                Clean(pts);
                // a later branch that joined one of the stretched end pieces slides with it
                // (docs/BUGS.md B16)
                Point? startShift = first >= 0 ? Across(old[0], old[1], to[first]) : null;
                Point? endShift = last >= 0 ? Across(old[^1], old[^2], to[last]) : null;
                TakeJoinsAlong(branches, b, old, null, startShift, endShift);
            }
            return changed;
        }

        // the part of a branch end's move that runs across its end piece (a level piece moves up
        // or down, an upright one left or right): that is how far the piece itself slides
        private static Point Across(Point end, Point next, Point to)
            => end.Y == next.Y ? new Point { X = 0, Y = to.Y - end.Y } : new Point { X = to.X - end.X, Y = 0 };

        // Takes along every later branch whose joining end lay on the old form of branch b and is
        // no longer on the new one. The joining end moves as the piece it sat on moved: by
        // "whole" for a branch moved whole, else by the slide of the first or the last piece. The
        // side branch keeps its own bends: only its end piece stretches (StretchStart), and a
        // branch joining that one is taken along in turn.
        private static void TakeJoinsAlong(List<List<Point>> branches, int b, List<Point> old, Point? whole, Point? startShift, Point? endShift)
        {
            List<Point> now = branches[b];
            for (int j = b + 1; j < branches.Count; j++)
            {
                List<Point> other = branches[j];
                if (other.Count < 2)
                    continue;
                bool atEnd = OnPath(old, other[^1]) && !OnPath(now, other[^1]);
                bool atStart = !atEnd && OnPath(old, other[0]) && !OnPath(now, other[0]);
                if (!atEnd && !atStart)
                    continue;
                Point join = atEnd ? other[^1] : other[0];
                Point? shift = whole ?? ShiftAt(old, join, startShift, endShift);
                if (shift == null || (shift.X == 0 && shift.Y == 0))
                    continue;
                List<Point> before = new(other);
                if (atEnd)
                    other.Reverse();
                Point q = new() { X = join.X + shift.X, Y = join.Y + shift.Y };
                Point next = other[1];
                StretchStart(other, q);
                if (atEnd)
                    other.Reverse();
                Clean(other);
                // the side branch's own end piece slid: branches joining it come along too
                Point slide = Across(join, next, q);
                TakeJoinsAlong(branches, j, before, null, atEnd ? null : slide, atEnd ? slide : null);
            }
        }

        // which slide applies to a point on the old branch: the first piece's or the last piece's
        // (for a single piece whose two ends both moved, the nearer end's)
        private static Point? ShiftAt(List<Point> old, Point p, Point? startShift, Point? endShift)
        {
            bool onFirst = OnPiece(old[0], old[1], p), onLast = OnPiece(old[^2], old[^1], p);
            if (onFirst && onLast && startShift != null && endShift != null)
            {
                double toStart = Math.Abs(p.X - old[0].X) + Math.Abs(p.Y - old[0].Y);
                double toEnd = Math.Abs(p.X - old[^1].X) + Math.Abs(p.Y - old[^1].Y);
                return toStart <= toEnd ? startShift : endShift;
            }
            if (onFirst && startShift != null)
                return startShift;
            if (onLast && endShift != null)
                return endShift;
            return null;
        }

        /// <summary>
        /// Slides one straight piece of a path sideways (a level piece up or down, an upright one
        /// left or right). The pieces on each side stretch to meet it. An end of the piece that is
        /// a branch end (a pin, or where the branch joins the wire before it) stays, and a short
        /// piece is added from it, as it is where a neighbour does not run at right angles. A
        /// later branch that ended on the slid piece is taken along and stretched the same way.
        /// </summary>
        /// <param name="branches">
        /// The path, changed in place.
        /// </param>
        /// <param name="branch">
        /// The branch the piece is in.
        /// </param>
        /// <param name="piece">
        /// The piece: from point <paramref name="piece"/> to the point after it.
        /// </param>
        /// <param name="step">
        /// How far, in whole mm: down or right is more than 0.
        /// </param>
        /// <exception cref="ArgumentException">
        /// No such branch or piece, a piece of no length, or a slanted one.
        /// </exception>
        public static void MovePiece(List<List<Point>> branches, int branch, int piece, double step)
        {
            if (branch < 0 || branch >= branches.Count)
                throw new ArgumentException("There is no branch " + branch + ".", nameof(branch));
            List<Point> pts = branches[branch];
            if (piece < 0 || piece + 1 >= pts.Count)
                throw new ArgumentException("There is no piece " + piece + " in branch " + branch + ".", nameof(piece));
            Point a = pts[piece], c = pts[piece + 1];
            bool level = a.Y == c.Y;
            if (level == (a.X == c.X))
                throw new ArgumentException("The piece has no length or is slanted.", nameof(piece));
            if (step == 0)
                return;
            double dx = level ? 0 : step, dy = level ? step : 0;
            Point na = new() { X = a.X + dx, Y = a.Y + dy }, nc = new() { X = c.X + dx, Y = c.Y + dy };
            // a side may slide when it is not a branch end and its neighbour runs at right angles
            // to the piece (then sliding only makes that neighbour longer or shorter)
            bool slideA = piece > 0 && (level ? pts[piece - 1].X == a.X : pts[piece - 1].Y == a.Y);
            bool slideC = piece + 2 < pts.Count && (level ? pts[piece + 2].X == c.X : pts[piece + 2].Y == c.Y);
            List<Point> result = new(pts.Count + 2);
            for (int i = 0; i < piece; i++)
                result.Add(pts[i]);
            if (!slideA)
                result.Add(a);
            result.Add(na);
            result.Add(nc);
            if (!slideC)
                result.Add(c);
            for (int i = piece + 2; i < pts.Count; i++)
                result.Add(pts[i]);
            Clean(result);
            branches[branch] = result;

            // later branches that ended on the old piece (and are now off the wire) come along
            for (int b = branch + 1; b < branches.Count; b++)
            {
                List<Point> other = branches[b];
                if (other.Count < 2)
                    continue;
                if (OnPiece(a, c, other[^1]) && !OnPath(result, other[^1]))
                {
                    other.Reverse();
                    StretchStart(other, new Point { X = other[0].X + dx, Y = other[0].Y + dy });
                    other.Reverse();
                    Clean(other);
                }
                else if (OnPiece(a, c, other[0]) && !OnPath(result, other[0]))
                {
                    StretchStart(other, new Point { X = other[0].X + dx, Y = other[0].Y + dy });
                    Clean(other);
                }
            }
        }

        /// <summary>
        /// Finds the straight piece of a laid wire nearest a point, within a reach.
        /// </summary>
        /// <param name="branches">
        /// The wire's branches as drawn (drawing units).
        /// </param>
        /// <param name="x">
        /// X of the point.
        /// </param>
        /// <param name="y">
        /// Y of the point.
        /// </param>
        /// <param name="reach">
        /// How far from the piece the point may be.
        /// </param>
        /// <param name="branch">
        /// The branch found, or -1.
        /// </param>
        /// <param name="piece">
        /// The piece found (from point <paramref name="piece"/> to the next), or -1.
        /// </param>
        /// <returns>
        /// True when a piece is near enough.
        /// </returns>
        public static bool FindPiece(List<List<DrawPoint>> branches, double x, double y, double reach, out int branch, out int piece)
        {
            branch = -1;
            piece = -1;
            double best = reach;
            for (int b = 0; b < branches.Count; b++)
            {
                List<DrawPoint> pts = branches[b];
                for (int i = 0; i + 1 < pts.Count; i++)
                {
                    DrawPoint p = pts[i], q = pts[i + 1];
                    if (p.X == q.X && p.Y == q.Y)
                        continue;
                    double l = Math.Min(p.X, q.X), r = Math.Max(p.X, q.X), t = Math.Min(p.Y, q.Y), bo = Math.Max(p.Y, q.Y);
                    double ox = x < l ? l - x : (x > r ? x - r : 0);
                    double oy = y < t ? t - y : (y > bo ? y - bo : 0);
                    double far = Math.Max(ox, oy);
                    if (far <= best)
                    {
                        best = far;
                        branch = b;
                        piece = i;
                    }
                }
            }
            return branch >= 0;
        }

        /// <summary>
        /// True when a piece of a path is level (the same Y at both ends).
        /// </summary>
        /// <param name="branches">
        /// The path as drawn.
        /// </param>
        /// <param name="branch">
        /// The branch.
        /// </param>
        /// <param name="piece">
        /// The piece.
        /// </param>
        /// <returns>
        /// True for level, false for upright.
        /// </returns>
        public static bool IsLevel(List<List<DrawPoint>> branches, int branch, int piece) => branches[branch][piece].Y == branches[branch][piece + 1].Y;

        // takes the first point of a branch to q and keeps every piece level or upright
        private static void StretchStart(List<Point> pts, Point q)
        {
            Point p0 = pts[0], p1 = pts[1];
            bool level = p0.Y == p1.Y;
            if (level ? q.Y == p1.Y : q.X == p1.X)
            {
                // still in line with the next bend: the end piece only gets longer or shorter
                pts[0] = q;
                return;
            }
            if (pts.Count == 2)
            {
                // a single piece between two ends: a step in the middle, so both ends keep their
                // direction (a pin is left level)
                if (level)
                {
                    double mx = Math.Round((q.X + p1.X) / 2, MidpointRounding.AwayFromZero);
                    pts[0] = q;
                    pts.Insert(1, new Point { X = mx, Y = q.Y });
                    pts.Insert(2, new Point { X = mx, Y = p1.Y });
                }
                else
                {
                    double my = Math.Round((q.Y + p1.Y) / 2, MidpointRounding.AwayFromZero);
                    pts[0] = q;
                    pts.Insert(1, new Point { X = q.X, Y = my });
                    pts.Insert(2, new Point { X = p1.X, Y = my });
                }
                return;
            }
            Point p2 = pts[2];
            bool nextAtRightAngles = level ? p2.X == p1.X : p2.Y == p1.Y;
            pts[0] = q;
            if (nextAtRightAngles)
            {
                // the bend slides along the next piece
                pts[1] = level ? new Point { X = p1.X, Y = q.Y } : new Point { X = q.X, Y = p1.Y };
                return;
            }
            // the next piece runs on in line: a new bend joins the end piece to it
            pts.Insert(1, level ? new Point { X = p1.X, Y = q.Y } : new Point { X = q.X, Y = p1.Y });
        }

        // drops repeated points and the middle one of three in a line, so the path has only
        // real bends
        private static void Clean(List<Point> pts)
        {
            for (int i = pts.Count - 1; i > 0; i--)
            {
                if (pts[i].X == pts[i - 1].X && pts[i].Y == pts[i - 1].Y)
                    pts.RemoveAt(i);
            }
            for (int i = pts.Count - 2; i > 0; i--)
            {
                Point p = pts[i - 1], q = pts[i], r = pts[i + 1];
                if ((p.X == q.X && q.X == r.X) || (p.Y == q.Y && q.Y == r.Y))
                    pts.RemoveAt(i);
            }
        }

        private static int IndexOf(List<Point> list, Point p)
        {
            for (int i = 0; i < list.Count; i++)
            {
                if (list[i].X == p.X && list[i].Y == p.Y)
                    return i;
            }
            return -1;
        }

        private static bool OnPiece(Point a, Point c, Point p)
            => p.X >= Math.Min(a.X, c.X) && p.X <= Math.Max(a.X, c.X) && p.Y >= Math.Min(a.Y, c.Y) && p.Y <= Math.Max(a.Y, c.Y);

        private static bool OnPath(List<Point> pts, Point p)
        {
            for (int i = 0; i + 1 < pts.Count; i++)
            {
                if (OnPiece(pts[i], pts[i + 1], p))
                    return true;
            }
            return false;
        }
    }
}
