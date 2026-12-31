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
/// <param name="Whole">
/// True when <paramref name="Number"/> is the whole name of a part that is not a 74-series chip
/// ("2918", "63S081"), taken as the catalogue writes it; no 74 and no family letters go in front.
/// </param>
public readonly record struct TypeNoteReading(string Family, string Number, double Score, double Margin, bool Whole = false);

/// <summary>
/// What a chip type note of two lines was read as ("74S182/" over "74F182").
/// </summary>
/// <param name="UpperFamily">
/// The family letters of the upper line ("S"), empty for the plain series.
/// </param>
/// <param name="LowerFamily">
/// The family letters of the lower line ("F").
/// </param>
/// <param name="Number">
/// The chip number both lines name ("182").
/// </param>
/// <param name="Score">
/// The mean of the two lines' scores (each a mean log probability per character).
/// </param>
/// <param name="Margin">
/// The score less the score of the best other chip number.
/// </param>
public readonly record struct TypeNotePairReading(string UpperFamily, string LowerFamily, string Number, double Score, double Margin);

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

    // the strip under a box's foot a note's first line is looked for in is this tall, and this tall
    // when its second line is looked for (three lines of writing: a count, a type, a second type)
    private const int StripHeight = 60;
    private const int TallStripHeight = 100;

    // a note beside a box's lower right corner starts at most this far right of the box's side line,
    // and its top is at most this far over or under the foot line (FindAtCorner)
    private const int CornerReach = 60;
    private const int CornerRise = 30;

    // the look of the multiplication sign of a count ("4x"), of a slash, of the brackets round a
    // whole part name ("(63S081)") and of the dash inside one ("HY5010-100") is not scored (the
    // letter network has no class for them): each one costs this much. A type in brackets
    // ("(F241)") was
    // tried the same way on 2026-12-31 and taken out: it read 2 of 24 bracket notes and, as a cheap
    // rival text for every note, pushed 9 of 72 plain notes under the margin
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
        List<int[]>? words = Words(ink, text, width, height, x, foot + 2, StripHeight);
        int[]? best = words == null ? null : First(words, foot + 2, 30, 170);
        return best == null ? null : new TypeNoteBox(best[0], best[1], best[2] - best[0], best[3] - best[1]);
    }

    /// <summary>
    /// Finds the type note under the foot of a chip box as <see cref="Find"/> does, and with it the
    /// line written straight under it when the note has two lines ("74S182/" over "74F182": one type
    /// or the other may be fitted). The other line starts within 1.2 heights under the line found, or
    /// ends within 1.2 heights over it (the lower line is found first when it starts further left), its left
    /// edge within 2 heights of the first line's, its height 0.6 to 1.6 times the first line's, and it
    /// is at least three characters long.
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
    /// The note's lines from the top, one or two; empty when no note is there.
    /// </returns>
    public static List<TypeNoteBox> FindLines(byte[] ink, byte[] text, int width, int height, int x, int foot)
    {
        List<TypeNoteBox> lines = new List<TypeNoteBox>(2);
        TypeNoteBox? first = Find(ink, text, width, height, x, foot);
        if (first == null)
        {
            return lines;
        }

        // the same strip made taller, so a second line is whole in it; the first line was picked in
        // the strip of the usual height, so a note of one line is found exactly as before
        return WithOtherLine(first.Value, Words(ink, text, width, height, x, foot + 2, TallStripHeight));
    }

    /// <summary>
    /// Finds the type note written beside the lower right corner of a chip box, where a box with no
    /// control pin at its foot has it ("F138" right of the corner, level with the foot line or just
    /// under it), with its second line when it has two.
    /// </summary>
    /// <remarks>
    /// The first line is the leftmost word of at least three characters that starts within
    /// <see cref="CornerReach"/> px right of the box's right edge and whose top is at most
    /// <see cref="CornerRise"/> px over the foot line or under it. Measured 2026-12-31 on the ND-500
    /// pages: of 40 notes looked at that were not found or were read off other writing, 15 stood
    /// at the corner.
    /// </remarks>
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
    /// <param name="right">
    /// Right edge of the chip box.
    /// </param>
    /// <param name="foot">
    /// The row of the box's bottom line.
    /// </param>
    /// <returns>
    /// The note's lines from the top, one or two; empty when no note is there.
    /// </returns>
    public static List<TypeNoteBox> FindAtCorner(byte[] ink, byte[] text, int width, int height, int right, int foot)
    {
        ArgumentNullException.ThrowIfNull(ink);
        ArgumentNullException.ThrowIfNull(text);

        // from 3 px right of the box's side line, so that line is not in the strip
        int top = foot - CornerRise - 2;
        List<int[]>? words = Words(ink, text, width, height, right + 3, top, (2 * CornerRise) + 2 + StripHeight);
        int[]? best = words == null ? null : First(words, top, 2 * CornerRise, CornerReach);
        if (best == null)
        {
            return new List<TypeNoteBox>(0);
        }

        TypeNoteBox first = new TypeNoteBox(best[0], best[1], best[2] - best[0], best[3] - best[1]);
        return WithOtherLine(first, Words(ink, text, width, height, right + 3, top, (2 * CornerRise) + 2 + TallStripHeight));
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
    /// The names of the catalogue's parts that are not 74-series chips and that a note can write
    /// whole ("2918", "63S081", "PAL16L8", "HY5010-100"): at least four characters, digits and capital
    /// letters, with a dash allowed inside (a speed grade), each once.
    /// </summary>
    /// <param name="chipIds">
    /// The chip ids of the catalogue.
    /// </param>
    /// <returns>
    /// The names, sorted.
    /// </returns>
    public static List<string> Others(IReadOnlyCollection<string> chipIds)
    {
        ArgumentNullException.ThrowIfNull(chipIds);
        List<string> names = new List<string>();
        // the collection may have no index, so foreach walks it
        foreach (string id in chipIds)
        {
            if (id.Length < 4 || (id[0] == '7' && id[1] == '4'))
            {
                continue;
            }

            bool ok = true;
            for (int i = 0; i < id.Length && ok; i++)
            {
                ok = (id[i] >= '0' && id[i] <= '9') || (id[i] >= 'A' && id[i] <= 'Z') || (id[i] == '-' && i > 0 && i < id.Length - 1);
            }

            if (ok && !names.Contains(id))
            {
                names.Add(id);
            }
        }

        names.Sort(StringComparer.Ordinal);
        return names;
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
    /// <param name="slash">
    /// True when the line may end in a slash (the upper line of a note of two lines whose lower line
    /// could not be read with it): every text is then tried with a slash after it too.
    /// </param>
    /// <param name="others">
    /// The whole names of the parts that are not 74-series chips (<see cref="Others"/>), or null. Each
    /// is laid over the writing as it stands, plain and in brackets, with the column's count in front
    /// when there is more than one chip, and is a rival of every chip number and every other name.
    /// </param>
    /// <returns>
    /// The reading, or null when no text can be laid over the writing.
    /// </returns>
    public static TypeNoteReading? Read(double[] logP, int classes, int width, int height, IReadOnlyList<string> numbers, int parts, bool slash = false, IReadOnlyList<string>? others = null)
    {
        ArgumentNullException.ThrowIfNull(logP);
        ArgumentNullException.ThrowIfNull(numbers);
        if (logP.Length / classes == 0 || (width / 2) + 1 < 3 || numbers.Count == 0)
        {
            return null;
        }

        double[] perNumber = new double[numbers.Count];
        string[] familyOf = new string[numbers.Count];
        Array.Fill(perNumber, double.NegativeInfinity);
        Array.Fill(familyOf, string.Empty);
        string count = Count(parts);
        Score(logP, classes, width, height, numbers, count, string.Empty, string.Empty, perNumber, familyOf);
        if (slash)
        {
            Score(logP, classes, width, height, numbers, count, string.Empty, "/", perNumber, familyOf);
        }

        (int at, double best, double other) = Top(perNumber);

        // the parts that are not 74-series: their whole names, rivals of the chip numbers and of
        // each other
        int whole = -1;
        if (others != null && others.Count > 0)
        {
            double[] perName = new double[others.Count];
            ScoreWhole(logP, classes, width, height, others, count, perName);
            (int nameAt, double nameBest, double nameOther) = Top(perName);
            if (nameAt >= 0 && nameBest > best)
            {
                // the best name wins: the runner-up is the next name or the best chip number
                other = Math.Max(nameOther, best);
                best = nameBest;
                whole = nameAt;
            }
            else if (nameAt >= 0)
            {
                other = Math.Max(other, nameBest);
            }
        }

        if (whole >= 0)
        {
            return new TypeNoteReading(string.Empty, others![whole], best, double.IsNegativeInfinity(other) ? double.PositiveInfinity : best - other, true);
        }

        if (at < 0)
        {
            return null;
        }

        return new TypeNoteReading(familyOf[at], numbers[at], best, double.IsNegativeInfinity(other) ? double.PositiveInfinity : best - other);
    }

    /// <summary>
    /// Reads a note of two lines, the upper ending in a slash ("74S182/" over "74F182": one type or
    /// the other may be fitted). Both lines name the same chip number, so every chip number is laid
    /// over both lines (the upper with the slash after it and the column's count in front when there
    /// is more than one chip, the lower plain) and scored by the mean of its two scores.
    /// </summary>
    /// <param name="upper">
    /// Log probabilities along the upper line, as <see cref="Read"/> takes them.
    /// </param>
    /// <param name="upperWidth">
    /// Width of the upper line in the picture its windows were cut from.
    /// </param>
    /// <param name="upperHeight">
    /// Height of the upper line there.
    /// </param>
    /// <param name="lower">
    /// Log probabilities along the lower line.
    /// </param>
    /// <param name="lowerWidth">
    /// Width of the lower line.
    /// </param>
    /// <param name="lowerHeight">
    /// Height of the lower line.
    /// </param>
    /// <param name="classes">
    /// Values per window.
    /// </param>
    /// <param name="numbers">
    /// The chip numbers it may be (<see cref="Numbers"/>).
    /// </param>
    /// <param name="parts">
    /// How many chips the column has.
    /// </param>
    /// <returns>
    /// The reading, or null when no chip number can be laid over both lines.
    /// </returns>
    public static TypeNotePairReading? ReadPair(double[] upper, int upperWidth, int upperHeight, double[] lower, int lowerWidth, int lowerHeight, int classes, IReadOnlyList<string> numbers, int parts)
    {
        ArgumentNullException.ThrowIfNull(upper);
        ArgumentNullException.ThrowIfNull(lower);
        ArgumentNullException.ThrowIfNull(numbers);
        if (upper.Length / classes == 0 || lower.Length / classes == 0 || (upperWidth / 2) + 1 < 3 || (lowerWidth / 2) + 1 < 3 || numbers.Count == 0)
        {
            return null;
        }

        double[] up = new double[numbers.Count];
        double[] low = new double[numbers.Count];
        string[] upFamily = new string[numbers.Count];
        string[] lowFamily = new string[numbers.Count];
        Array.Fill(up, double.NegativeInfinity);
        Array.Fill(low, double.NegativeInfinity);
        Array.Fill(upFamily, string.Empty);
        Array.Fill(lowFamily, string.Empty);
        Score(upper, classes, upperWidth, upperHeight, numbers, Count(parts), string.Empty, "/", up, upFamily);
        Score(lower, classes, lowerWidth, lowerHeight, numbers, string.Empty, string.Empty, string.Empty, low, lowFamily);
        for (int n = 0; n < numbers.Count; n++)
        {
            up[n] = (up[n] + low[n]) / 2;
        }

        (int at, double best, double other) = Top(up);
        if (at < 0)
        {
            return null;
        }

        return new TypeNotePairReading(upFamily[at], lowFamily[at], numbers[at], best, double.IsNegativeInfinity(other) ? double.PositiveInfinity : best - other);
    }

    // The first line of a note together with its other line, when it has one: the line straight under
    // it, or straight over it (the lower line is the one found first when it starts further left than
    // the upper). The words are those of a strip tall enough to hold both lines.
    private static List<TypeNoteBox> WithOtherLine(TypeNoteBox f, List<int[]>? words)
    {
        List<TypeNoteBox> lines = new List<TypeNoteBox>(2) { f };
        int[]? under = null;
        int[]? over = null;
        for (int k = 0; words != null && k < words.Count; k++)
        {
            int[] wd = words[k];
            int wh = wd[3] - wd[1];
            if (Math.Abs(wd[0] - f.X) > 2 * f.Height || wh < 0.6 * f.Height || wh > 1.6 * f.Height || wd[2] - wd[0] < 1.9 * wh)
            {
                continue;
            }

            if (wd[1] >= f.Y + f.Height - 2 && wd[1] <= f.Y + f.Height + (1.2 * f.Height))
            {
                if (under == null || wd[1] < under[1])
                {
                    under = wd;
                }
            }
            else if (wd[3] <= f.Y + 2 && wd[3] >= f.Y - (1.2 * f.Height))
            {
                if (over == null || wd[3] > over[3])
                {
                    over = wd;
                }
            }
        }

        if (over != null)
        {
            lines.Insert(0, new TypeNoteBox(over[0], over[1], over[2] - over[0], over[3] - over[1]));
        }
        else if (under != null)
        {
            lines.Add(new TypeNoteBox(under[0], under[1], under[2] - under[0], under[3] - under[1]));
        }

        return lines;
    }

    // The leftmost word of at least three characters whose top is within drop px under the strip's top
    // and that starts within reach px of the strip's left edge (the words are in page pixels, sorted by
    // their left edge, so the first that fits is the leftmost).
    private static int[]? First(List<int[]> words, int stripTop, int drop, int reach)
    {
        int[]? best = null;
        for (int k = 0; k < words.Count; k++)
        {
            int[] wd = words[k];
            if (wd[1] - stripTop > drop || wd[2] - wd[0] < 1.9 * (wd[3] - wd[1]) || wd[0] - wd[4] > reach)
            {
                continue;
            }

            if (best == null || wd[0] < best[0])
            {
                best = wd;
            }
        }

        return best;
    }

    // The words of a strip of the page (400 px wide from x, stripHeight tall from top; under a chip
    // box's foot that is from the box's left edge and 2 px under the foot): left, top, right, bottom
    // in page pixels, and the strip's left edge as the fifth value. Null when the strip is too small
    // to hold a note.
    private static List<int[]>? Words(byte[] ink, byte[] text, int width, int height, int x, int top, int stripHeight)
    {
        int rx = Math.Max(0, x);
        int ry = top;
        int rw = Math.Min(400, width - rx);
        int rh = Math.Min(stripHeight, height - ry);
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
                words.Add(new[] { p.X, p.Y, p.X + p.W, p.Y + p.H, 0 });
            }
        }

        // from the strip's pixels to the page's
        for (int k = 0; k < words.Count; k++)
        {
            int[] wd = words[k];
            wd[0] += rx;
            wd[1] += ry;
            wd[2] += rx;
            wd[3] += ry;
            wd[4] = rx;
        }

        return words;
    }

    // The count written in front of the type under a column of chips ("4x"), or nothing for one chip.
    private static string Count(int parts)
        => parts >= 2 && parts <= 9 ? parts.ToString(System.Globalization.CultureInfo.InvariantCulture) + "x" : string.Empty;

    // The best score and where it is, and the second best.
    private static (int At, double Best, double Other) Top(double[] perNumber)
    {
        double best = double.NegativeInfinity;
        double other = double.NegativeInfinity;
        int at = -1;
        for (int n = 0; n < perNumber.Length; n++)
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

        return (double.IsNegativeInfinity(best) ? -1 : at, best, other);
    }

    // Lays every chip number over one line of writing, with each family and with and without 74, the
    // marks before and after it, and the count in front (tried with and without when there is one),
    // and keeps for each number its best score and the family that gave it where that beats what the
    // caller already has.
    private static void Score(double[] logP, int classes, int width, int height, IReadOnlyList<string> numbers, string count, string before, string after, double[] perNumber, string[] familyOf)
    {
        int windows = logP.Length / classes;
        int cuts = (width / 2) + 1;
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

        for (int n = 0; n < numbers.Count; n++)
        {
            for (int f = 0; f < Families.Length; f++)
            {
                for (int form = 0; form < (count.Length > 0 ? 4 : 2); form++)
                {
                    string text = ((form & 2) != 0 ? count : string.Empty) + before + ((form & 1) != 0 ? "74" : string.Empty) + Families[f] + numbers[n] + after;
                    double sc = Lay(sums, classes, windows, cuts, mn, mx, text, dp, next);
                    if (sc > perNumber[n])
                    {
                        perNumber[n] = sc;
                        familyOf[n] = Families[f];
                    }
                }
            }
        }
    }

    // The best score of each whole part name laid over the writing: plain and in brackets, with and
    // without the column's count in front. A name that cannot fill the width keeps minus infinity.
    private static void ScoreWhole(double[] logP, int classes, int width, int height, IReadOnlyList<string> names, string count, double[] perName)
    {
        int windows = logP.Length / classes;
        int cuts = (width / 2) + 1;
        int mn = Math.Max(1, (int)(0.25 * height / 2));
        int mx = Math.Max(2, (int)(1.1 * height / 2));
        double[] dp = new double[cuts];
        double[] next = new double[cuts];
        double[] sums = new double[(windows + 1) * classes];
        for (int w = 0; w < windows; w++)
        {
            for (int c = 0; c < classes; c++)
            {
                sums[((w + 1) * classes) + c] = sums[(w * classes) + c] + logP[(w * classes) + c];
            }
        }

        Array.Fill(perName, double.NegativeInfinity);
        for (int n = 0; n < names.Count; n++)
        {
            for (int form = 0; form < (count.Length > 0 ? 4 : 2); form++)
            {
                string name = (form & 1) != 0 ? "(" + names[n] + ")" : names[n];
                string text = ((form & 2) != 0 ? count : string.Empty) + name;
                double sc = Lay(sums, classes, windows, cuts, mn, mx, text, dp, next);
                if (sc > perName[n])
                {
                    perName[n] = sc;
                }
            }
        }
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
            int cls = ch == 'x' || ch == '/' || ch == '(' || ch == ')' || ch == '-' ? -1 : LetterNet.IndexOf(ch);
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
