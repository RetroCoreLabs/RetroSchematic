//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;

namespace RetroSchematic.Recognition;

/// <summary>
/// The box of a chip type note on a page, in page pixels.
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
public readonly record struct TypeNoteBox(int X, int Y, int Width, int Height);

/// <summary>
/// A chip type note as read: the text that fits the writing best, its score, and how far it is ahead of
/// the best text that names another chip number.
/// </summary>
/// <param name="Family">
/// The family letters read between 74 and the number ("F", "S", "LS"), or empty.
/// </param>
/// <param name="Number">
/// The chip number read ("244").
/// </param>
/// <param name="Score">
/// Mean log probability per character of the best text.
/// </param>
/// <param name="Margin">
/// The score less the score of the best text with another chip number.
/// </param>
public readonly record struct TypeNoteReading(string Family, string Number, double Score, double Margin);

/// <summary>
/// The chip type notes of the ND-500 drawings: under the foot of a chip box (or of a column of chips)
/// the type is written once in a small hand, right of the control pin's number ("19 | F244",
/// "15 | 2x74S153"), its characters often joined. <see cref="Find"/> finds the note's writing,
/// <see cref="Read"/> lays the texts it may be over the letter network's answers along it.
/// </summary>
public static class TypeNotes
{
    // an upright line of this many pixels or more under a box is a pin's line or the side of a pin
    // number's box, never part of the note (the notes are 14 to 18 px tall at 300 dpi)
    private const int StemRun = 20;

    // the look of the multiplication sign of a count ("4x") is not scored: each one costs this much
    private const double TimesSign = -0.7;

    // the share of a character's stretch of the writing, taken round its middle, over which the
    // network must see that character
    private const double MiddleShare = 0.5;

    private static readonly string[] Families = { string.Empty, "F", "S", "LS", "AS", "ALS", "H" };

    /// <summary>
    /// Finds the type note under the foot of a chip box: the leftmost word of at least three characters
    /// whose top is within 30 px under the foot and that starts within 170 px of the box's left edge.
    /// </summary>
    /// <param name="ink">
    /// The page's ink, 255 = ink, one byte per pixel.
    /// </param>
    /// <param name="text">
    /// The page's ink with the long lines taken out, same form.
    /// </param>
    /// <param name="width">
    /// Page width.
    /// </param>
    /// <param name="height">
    /// Page height.
    /// </param>
    /// <param name="x">
    /// Left edge of the chip box.
    /// </param>
    /// <param name="foot">
    /// The row of the box's bottom line.
    /// </param>
    /// <returns>
    /// The note's box, or null when no such word is there.
    /// </returns>
    public static TypeNoteBox? Find(byte[] ink, byte[] text, int width, int height, int x, int foot)
    {
        ArgumentNullException.ThrowIfNull(ink);
        ArgumentNullException.ThrowIfNull(text);
        int rx = Math.Max(0, x);
        int ry = foot + 2;
        int rw = Math.Min(400, width - rx);
        int rh = Math.Min(60, height - ry);
        if (rw < 30 || rh < 12 || ry < 0)
        {
            return null;
        }

        // the writing of the strip, without the upright lines
        byte[] t = new byte[rw * rh];
        for (int r = 0; r < rh; r++)
        {
            Array.Copy(text, ((ry + r) * width) + rx, t, r * rw, rw);
        }

        List<int> stems = new List<int>();
        for (int c = 0; c < rw; c++)
        {
            int run = 0;
            for (int r = 0; r <= rh; r++)
            {
                if (r < rh && ink[((ry + r) * width) + rx + c] != 0)
                {
                    run++;
                    continue;
                }

                if (run >= StemRun)
                {
                    for (int rr = r - run; rr < r; rr++)
                    {
                        for (int cc = Math.Max(0, c - 1); cc <= Math.Min(rw - 1, c + 1); cc++)
                        {
                            t[(rr * rw) + cc] = 0;
                        }
                    }

                    stems.Add(c);
                }

                run = 0;
            }
        }

        List<Blob> all = ImageOps.Components(t, rw, rh, out _);
        List<Blob> pieces = new List<Blob>();
        for (int i = 0; i < all.Count; i++)
        {
            Blob b = all[i];
            if (b.H >= 8 && b.H <= 30 && b.Area >= 12 && b.W <= 160)
            {
                pieces.Add(b);
            }
        }

        pieces.Sort((a, b) => a.X != b.X ? a.X.CompareTo(b.X) : a.Y.CompareTo(b.Y));

        // words: pieces along one row, not across an upright line, a gap of at most 0.7 heights
        List<int[]> words = new List<int[]>();
        for (int i = 0; i < pieces.Count; i++)
        {
            Blob p = pieces[i];
            bool joined = false;
            for (int k = 0; k < words.Count && !joined; k++)
            {
                int[] wd = words[k];
                int hh = wd[3] - wd[1];
                bool across = false;
                for (int s = 0; s < stems.Count && !across; s++)
                {
                    across = wd[2] - 1 <= stems[s] && stems[s] <= p.X + 1;
                }

                int overlap = Math.Min(wd[3], p.Y + p.H) - Math.Max(wd[1], p.Y);
                if (!across && p.X - wd[2] <= 0.7 * Math.Max(hh, p.H) && overlap >= 0.5 * Math.Min(hh, p.H))
                {
                    wd[0] = Math.Min(wd[0], p.X);
                    wd[1] = Math.Min(wd[1], p.Y);
                    wd[2] = Math.Max(wd[2], p.X + p.W);
                    wd[3] = Math.Max(wd[3], p.Y + p.H);
                    joined = true;
                }
            }

            if (!joined)
            {
                words.Add(new[] { p.X, p.Y, p.X + p.W, p.Y + p.H });
            }
        }

        int[]? best = null;
        for (int k = 0; k < words.Count; k++)
        {
            int[] wd = words[k];
            if (wd[1] > 30 || wd[2] - wd[0] < 1.9 * (wd[3] - wd[1]) || wd[0] > 170)
            {
                continue;
            }

            if (best == null || wd[0] < best[0])
            {
                best = wd;
            }
        }

        return best == null ? null : new TypeNoteBox(rx + best[0], ry + best[1], best[2] - best[0], best[3] - best[1]);
    }

    /// <summary>
    /// The chip numbers the 74-series chips of a catalogue have ("244" for 74244, 74LS244, 74S244), each
    /// once.
    /// </summary>
    /// <param name="chipIds">
    /// The chip ids of the catalogue.
    /// </param>
    /// <returns>
    /// The numbers, sorted.
    /// </returns>
    public static List<string> Numbers(IReadOnlyCollection<string> chipIds)
    {
        ArgumentNullException.ThrowIfNull(chipIds);
        HashSet<string> seen = new HashSet<string>(StringComparer.Ordinal);
        List<string> numbers = new List<string>();
        // the collection may have no index, so foreach walks it
        foreach (string id in chipIds)
        {
            if (id.Length < 4 || id[0] != '7' || id[1] != '4')
            {
                continue;
            }

            int at = 2;
            while (at < id.Length && id[at] >= 'A' && id[at] <= 'Z')
            {
                at++;
            }

            int digits = id.Length - at;
            bool ok = at - 2 <= 3 && digits >= 2 && digits <= 3;
            for (int i = at; i < id.Length && ok; i++)
            {
                ok = id[i] >= '0' && id[i] <= '9';
            }

            if (ok && seen.Add(id.Substring(at)))
            {
                numbers.Add(id.Substring(at));
            }
        }

        numbers.Sort(StringComparer.Ordinal);
        return numbers;
    }

    /// <summary>
    /// Reads a note from the letter network's answers along its middle line: every chip number, with
    /// and without 74 and a family letter in front, and with the count of the column's chips in front
    /// ("4x") when there is more than one, is laid over the whole writing, each character 0.25 to 1.1
    /// heights wide and scored by the mean over the windows in the middle half of its stretch; the
    /// text with the best mean log probability per character wins.
    /// </summary>
    /// <param name="logP">
    /// Log probabilities, one row of <paramref name="classes"/> values per window, windows every 2 px
    /// from the note's left edge to its right edge.
    /// </param>
    /// <param name="classes">
    /// Values per window.
    /// </param>
    /// <param name="width">
    /// Width of the note in the picture the windows were cut from.
    /// </param>
    /// <param name="height">
    /// Height of the note there.
    /// </param>
    /// <param name="numbers">
    /// The chip numbers it may be (<see cref="Numbers"/>).
    /// </param>
    /// <param name="parts">
    /// How many chips the column has.
    /// </param>
    /// <returns>
    /// The reading, or null when no text can be laid over the writing.
    /// </returns>
    public static TypeNoteReading? Read(double[] logP, int classes, int width, int height, IReadOnlyList<string> numbers, int parts)
    {
        ArgumentNullException.ThrowIfNull(logP);
        ArgumentNullException.ThrowIfNull(numbers);
        int windows = logP.Length / classes;
        int cuts = (width / 2) + 1;
        if (windows == 0 || cuts < 3 || numbers.Count == 0)
        {
            return null;
        }

        int mn = Math.Max(1, (int)(0.25 * height / 2));
        int mx = Math.Max(2, (int)(1.1 * height / 2));
        double[] dp = new double[cuts];
        double[] next = new double[cuts];

        // running sums of the log probabilities down the windows, one column per character class, so
        // the mean over any run of windows is two look-ups
        double[] sums = new double[(windows + 1) * classes];
        for (int w = 0; w < windows; w++)
        {
            for (int c = 0; c < classes; c++)
            {
                sums[((w + 1) * classes) + c] = sums[(w * classes) + c] + logP[(w * classes) + c];
            }
        }

        string count = parts >= 2 && parts <= 9 ? parts.ToString(System.Globalization.CultureInfo.InvariantCulture) + "x" : string.Empty;

        double best = double.NegativeInfinity;
        double other = double.NegativeInfinity;
        string bestFamily = string.Empty;
        string bestNumber = string.Empty;
        double[] perNumber = new double[numbers.Count];
        string[] familyOf = new string[numbers.Count];
        for (int n = 0; n < numbers.Count; n++)
        {
            perNumber[n] = double.NegativeInfinity;
            familyOf[n] = string.Empty;
            for (int f = 0; f < Families.Length; f++)
            {
                for (int form = 0; form < (count.Length > 0 ? 4 : 2); form++)
                {
                    string text = ((form & 2) != 0 ? count : string.Empty) + ((form & 1) != 0 ? "74" : string.Empty) + Families[f] + numbers[n];
                    double sc = Lay(sums, classes, windows, cuts, mn, mx, text, dp, next);
                    if (sc > perNumber[n])
                    {
                        perNumber[n] = sc;
                        familyOf[n] = Families[f];
                    }
                }
            }
        }

        int at = -1;
        for (int n = 0; n < numbers.Count; n++)
        {
            if (perNumber[n] > best)
            {
                other = best;
                best = perNumber[n];
                at = n;
            }
            else if (perNumber[n] > other)
            {
                other = perNumber[n];
            }
        }

        if (at < 0 || double.IsNegativeInfinity(best))
        {
            return null;
        }

        bestFamily = familyOf[at];
        bestNumber = numbers[at];
        return new TypeNoteReading(bestFamily, bestNumber, best, double.IsNegativeInfinity(other) ? double.PositiveInfinity : best - other);
    }

    // Mean log probability per character of one text laid over the whole writing, or minus infinity
    // when its characters cannot fill the width.
    private static double Lay(double[] sums, int classes, int windows, int cuts, int mn, int mx, string text, double[] dp, double[] next)
    {
        Array.Fill(dp, double.NegativeInfinity);
        dp[0] = 0;
        for (int k = 0; k < text.Length; k++)
        {
            char ch = text[k];
            int cls = ch == 'x' ? -1 : LetterNet.IndexOf(ch);
            Array.Fill(next, double.NegativeInfinity);
            for (int b = mn; b < cuts; b++)
            {
                double bestHere = double.NegativeInfinity;
                for (int d = mn; d <= mx && d <= b; d++)
                {
                    int a = b - d;
                    if (double.IsNegativeInfinity(dp[a]))
                    {
                        continue;
                    }

                    double v = dp[a] + TimesSign;
                    if (cls >= 0)
                    {
                        // the character must be what the network sees over the whole middle part of
                        // its stretch, not at one window: a text that leaves a character out has to
                        // stretch a neighbour over it, and the neighbour's middle part then holds
                        // windows that see the other character
                        int q = (int)Math.Round(d * (1 - MiddleShare) / 2, MidpointRounding.ToEven);
                        int lo = Math.Min(windows - 1, a + q);
                        int hi = Math.Min(windows - 1, Math.Max(lo, b - q));
                        v = dp[a] + ((sums[((hi + 1) * classes) + cls] - sums[(lo * classes) + cls]) / (hi - lo + 1));
                    }

                    if (v > bestHere)
                    {
                        bestHere = v;
                    }
                }

                next[b] = bestHere;
            }

            Array.Copy(next, dp, cuts);
        }

        return double.IsNegativeInfinity(dp[cuts - 1]) ? double.NegativeInfinity : dp[cuts - 1] / text.Length;
    }
}
