//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using RetroSchematic.Model;

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// Measures how many pixels one repeat of a hole pattern takes on a board photo, along the
    /// board and across it, from the photo alone (B39: a photo can be scaled differently in its
    /// two directions, so one scale between the four corners puts the grid off the chips).
    /// </summary>
    /// <remarks>
    /// <para>
    /// The picture is read in straight lines inside the board outline, every line parallel to
    /// the direction measured. Each line's mean is taken off, and for each line the products of
    /// a sample with the sample a lag further on are added up (an autocorrelation), for lags
    /// near every whole number of steps up to the last one asked for. The lines are added as
    /// power, not as values, so lines whose holes sit at other places along them do not cancel.
    /// </para>
    /// <para>
    /// For each step count the lag with the highest sum is taken and refined with a parabola
    /// through it and its two neighbours; a straight line fitted through (step count, lag)
    /// gives the pixels per step. Many steps are used because the error of one peak is shared
    /// out over all of them.
    /// </para>
    /// <para>
    /// What repeats: across an ND-100 board the pins of every DIP chip are 0.1 inch (2.54 mm)
    /// apart, a clean repeat. Along the board there is no row of 0.1 inch holes long enough
    /// (the DIP chips stand across the board); the clean repeat there is the chip rows, one per
    /// position number (0.4 inch, 10.16 mm, on the nd100-0.4in generation). A 0.1 inch search
    /// along the board finds side peaks of that 0.4 inch pattern instead (18.0, 18.16 and 18.34
    /// pixels on the 3207 photo, the strongest changing from strip to strip), which is why the
    /// earlier along-board value of B39 (18.3) was wrong.
    /// </para>
    /// </remarks>
    public static class PhotoPitch
    {
        /// <summary>
        /// Measures the repeat of the pattern in one direction of the board.
        /// </summary>
        /// <param name="image">
        /// The photo, grey.
        /// </param>
        /// <param name="corners">
        /// The board's four corners in the photo (top left, top right, bottom right, bottom
        /// left as the grid sees the board, backplane edge at the top).
        /// </param>
        /// <param name="along">
        /// True to measure along the board (top left to top right), false across it (top left
        /// to bottom left).
        /// </param>
        /// <param name="guessPx">
        /// The repeat in pixels, roughly (within a quarter of itself).
        /// </param>
        /// <param name="steps">
        /// How many repeats to use, at least 2.
        /// </param>
        /// <param name="insetFraction">
        /// How much of each edge to leave out at both ends, as a fraction of its length (the
        /// edge itself and the plug housings are not part of the pattern).
        /// </param>
        /// <returns>
        /// The repeat in pixels and the largest distance of one peak from the fitted line.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// Fewer than four corners, fewer than two steps, or a line too short for the steps.
        /// </exception>
        public static PitchResult Measure(GreyImage image, IReadOnlyList<GridPoint> corners, bool along, double guessPx, int steps, double insetFraction)
        {
            if (corners.Count != 4)
                throw new ArgumentException("Four corners are needed.", nameof(corners));
            if (steps < 2)
                throw new ArgumentException("At least two steps are needed.", nameof(steps));
            GridPoint tl = corners[0], tr = corners[1], bl = corners[3];
            // the direction measured (d) and the direction the lines are spread over (o)
            double dx, dy, ox, oy;
            if (along)
            {
                dx = tr.X - tl.X;
                dy = tr.Y - tl.Y;
                ox = bl.X - tl.X;
                oy = bl.Y - tl.Y;
            }
            else
            {
                dx = bl.X - tl.X;
                dy = bl.Y - tl.Y;
                ox = tr.X - tl.X;
                oy = tr.Y - tl.Y;
            }
            double dLen = Math.Sqrt((dx * dx) + (dy * dy)), oLen = Math.Sqrt((ox * ox) + (oy * oy));
            double ux = dx / dLen, uy = dy / dLen;
            int length = (int)(dLen * (1 - (2 * insetFraction)));
            int window = Math.Max(1, (int)(guessPx * 0.25));
            int maxLag = (int)Math.Round(steps * guessPx) + window + 1;
            if (maxLag + 2 >= length)
                throw new ArgumentException("The line is too short for " + steps + " steps of " + guessPx + " pixels.", nameof(steps));

            // the sum of products per lag, only near whole steps
            double[] sum = new double[maxLag + 2];
            bool[] wanted = new bool[maxLag + 2];
            for (int k = 1; k <= steps; k++)
            {
                int c = (int)Math.Round(k * guessPx);
                for (int l = c - window - 1; l <= c + window + 1; l++)
                    wanted[l] = true;
            }
            double[] line = new double[length];
            // a line every 4 pixels across the inner part of the board
            int lines = (int)(oLen * (1 - (2 * insetFraction)) / 4);
            for (int j = 0; j < lines; j++)
            {
                double off = (oLen * insetFraction) + (j * 4.0);
                double sx = tl.X + (ox / oLen * off) + (ux * dLen * insetFraction);
                double sy = tl.Y + (oy / oLen * off) + (uy * dLen * insetFraction);
                double mean = 0;
                for (int t = 0; t < length; t++)
                {
                    line[t] = Sample(image, sx + (ux * t), sy + (uy * t));
                    mean += line[t];
                }
                mean /= length;
                for (int t = 0; t < length; t++)
                    line[t] -= mean;
                for (int l = 1; l < sum.Length; l++)
                {
                    if (!wanted[l])
                        continue;
                    double s = 0;
                    for (int t = 0; t + l < length; t++)
                        s += line[t] * line[t + l];
                    sum[l] += s;
                }
            }

            // the peak near each whole step, refined with a parabola
            double[] lagAt = new double[steps];
            for (int k = 1; k <= steps; k++)
            {
                int c = (int)Math.Round(k * guessPx);
                int best = c - window;
                for (int l = c - window; l <= c + window; l++)
                {
                    if (sum[l] > sum[best])
                        best = l;
                }
                double y0 = sum[best - 1], y1 = sum[best], y2 = sum[best + 1];
                double den = y0 - (2 * y1) + y2;
                lagAt[k - 1] = best + (den == 0 ? 0 : 0.5 * (y0 - y2) / den);
            }

            // a straight line through (k, lag)
            double mk = 0, ml = 0;
            for (int k = 1; k <= steps; k++)
            {
                mk += k;
                ml += lagAt[k - 1];
            }
            mk /= steps;
            ml /= steps;
            double sxy = 0, sxx = 0;
            for (int k = 1; k <= steps; k++)
            {
                sxy += (k - mk) * (lagAt[k - 1] - ml);
                sxx += (k - mk) * (k - mk);
            }
            double slope = sxy / sxx, cut = ml - (slope * mk);
            double worst = 0;
            for (int k = 1; k <= steps; k++)
                worst = Math.Max(worst, Math.Abs(lagAt[k - 1] - (cut + (slope * k))));
            return new PitchResult(slope, worst);
        }

        /// <summary>
        /// Measures a photo's two scales: along the board from the step of the chip rows (the
        /// grid's number pitch, 30 steps) and across it from the 0.1 inch pin pitch (60 steps),
        /// each with 1.5 percent of the edge left out at both ends.
        /// </summary>
        /// <param name="image">
        /// The photo, grey.
        /// </param>
        /// <param name="corners">
        /// The board's four corners in the photo.
        /// </param>
        /// <param name="size">
        /// The board size (only for the first guess of each repeat).
        /// </param>
        /// <param name="numberPitchMm">
        /// The grid's number pitch, mm (10.16 on the nd100-0.4in generation).
        /// </param>
        /// <param name="along">
        /// The along measurement, pixels per number pitch.
        /// </param>
        /// <param name="across">
        /// The across measurement, pixels per 0.1 inch.
        /// </param>
        /// <returns>
        /// The scale, with how it was measured.
        /// </returns>
        public static PhotoScale MeasureScale(GreyImage image, IReadOnlyList<GridPoint> corners, BoardSize size, double numberPitchMm, out PitchResult along, out PitchResult across)
        {
            GridPoint tl = corners[0], tr = corners[1], bl = corners[3];
            double top = Math.Sqrt(((tr.X - tl.X) * (tr.X - tl.X)) + ((tr.Y - tl.Y) * (tr.Y - tl.Y)));
            double end = Math.Sqrt(((bl.X - tl.X) * (bl.X - tl.X)) + ((bl.Y - tl.Y) * (bl.Y - tl.Y)));
            // the guess from the outline can be a percent off, which over 60 steps is more than
            // the search window: measure over a few steps first and take that as the next guess
            along = Refine(image, corners, true, numberPitchMm * top / size.WidthMm, 30);
            across = Refine(image, corners, false, InchTenthMm * end / size.HeightMm, 60);
            return new PhotoScale
            {
                AlongPxPerMm = Math.Round(along.Px / numberPitchMm, 4),
                AcrossPxPerMm = Math.Round(across.Px / InchTenthMm, 4),
                How = string.Create(System.Globalization.CultureInfo.InvariantCulture,
                    $"retroschematic measure-photo: along {along.Px:0.000} px per {numberPitchMm} mm chip-row step (30 steps, worst peak {along.WorstPx:0.00} px), across {across.Px:0.000} px per 2.54 mm pin pitch (60 steps, worst peak {across.WorstPx:0.00} px)"),
            };
        }

        // the most step-like hole pitch of DIP pins: 0.1 inch
        private const double InchTenthMm = 2.54;

        // 5 steps, then 15, then the full count, each starting from the one before
        private static PitchResult Refine(GreyImage image, IReadOnlyList<GridPoint> corners, bool along, double guess, int steps)
        {
            PitchResult r = Measure(image, corners, along, guess, Math.Min(5, steps), 0.015);
            if (steps > 15)
                r = Measure(image, corners, along, r.Px, 15, 0.015);
            return Measure(image, corners, along, r.Px, steps, 0.015);
        }

        // the grey value at a point between pixels (bilinear), white outside the picture
        private static double Sample(GreyImage image, double x, double y)
        {
            int x0 = (int)Math.Floor(x), y0 = (int)Math.Floor(y);
            if (x0 < 0 || y0 < 0 || x0 + 1 >= image.Width || y0 + 1 >= image.Height)
                return 255;
            double fx = x - x0, fy = y - y0;
            byte[] p = image.Pixels;
            int w = image.Width, i = (y0 * w) + x0;
            double top = (p[i] * (1 - fx)) + (p[i + 1] * fx);
            double bottom = (p[i + w] * (1 - fx)) + (p[i + w + 1] * fx);
            return (top * (1 - fy)) + (bottom * fy);
        }
    }

    /// <summary>
    /// One measured repeat.
    /// </summary>
    /// <param name="Px">
    /// Pixels per repeat.
    /// </param>
    /// <param name="WorstPx">
    /// The largest distance of one peak from the fitted line, pixels: small means the repeat
    /// is clean.
    /// </param>
    public readonly record struct PitchResult(double Px, double WorstPx);
}
