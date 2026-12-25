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
    /// Reads the signal name written at the open end of a wire. On a Norsk Data drawing most
    /// connections are made by name: a wire leaves a pin and ends in the open with the name of
    /// its signal beside it, and every other wire with that name is the same signal.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The name stands on the line of the wire, past its open end: to the left of a wire that
    /// comes in from the left, to the right of one that goes out to the right. The letters are
    /// the pieces of ink that follow one another from the end with no wide gap. Each is read
    /// with the letter network, which also knows the two small level digits written low after
    /// a name.
    /// </para>
    /// <para>
    /// Only wires that run across the page are read; a name at the end of a wire that runs up
    /// or down is not.
    /// </para>
    /// </remarks>
    public static class SignalNameReader
    {
        // the height range of the pieces read, at the analyser's scale: letters, and the small
        // level digits after a name
        private const int MinHeight = 8;
        private const int MaxHeight = 40;

        // how far from the open end, along the wire, a name reaches at most (page pixels)
        private const int Along = 320;

        // how far above and below the wire the letters stand at most
        private const int Across = 15;

        // the widest gap between the wire end and the first letter, and between two letters
        private const int FirstGap = 44;
        private const int LetterGap = 20;

        /// <summary>
        /// Reads the name at every open end of the wires that run across the page.
        /// </summary>
        /// <param name="page">
        /// The page the wires were found on.
        /// </param>
        /// <param name="wires">
        /// The wires of the page.
        /// </param>
        /// <param name="analyser">
        /// The analyser whose letter network reads the letters.
        /// </param>
        /// <returns>
        /// One reading for each open end with letters beside it.
        /// </returns>
        public static List<SignalNameReading> Read(GreyImage page, WireFinding wires, PageAnalyser analyser)
        {
            // the page as the analyser reads it: contrast stretched, letters at the trained size
            GreyImage g = ImageOps.StretchContrast(page);
            double size = PageAnalyser.LetterSize(g);
            double f = Math.Clamp(PageAnalyser.TargetLetterSize / size, 0.33, 3.0);
            if (Math.Abs(f - 1.0) <= 0.1)
                f = 1.0;
            if (f != 1.0)
                g = ImageOps.Scale(g, f);
            List<Blob> pieces = PageAnalyser.PageWork.LetterPieces(g, MinHeight, MaxHeight, 2, 10);

            List<(int Wire, int End, List<Blob> Pieces)> picked = new();
            List<(int X, int Y)> centres = new();
            for (int wi = 0; wi < wires.Wires.Count; wi++)
            {
                WireGroup wire = wires.Wires[wi];
                for (int e = 0; e < wire.Ends.Count; e++)
                {
                    WireEnd end = wire.Ends[e];
                    if (end.Box >= 0 || (end.Side != 'L' && end.Side != 'R'))
                        continue;
                    List<Blob> at = PiecesAt(pieces, end, f);
                    if (at.Count == 0)
                        continue;
                    picked.Add((wi, e, at));
                    for (int i = 0; i < at.Count; i++)
                        centres.Add((at[i].X + (at[i].W / 2), at[i].Y + (at[i].H / 2)));
                }
            }

            float[] p = analyser.Letters.Probabilities(g, centres);
            int nc = LetterNet.Classes.Length;
            int sub0 = LetterNet.IndexOf("sub0"), sub1 = LetterNet.IndexOf("sub1"), none = LetterNet.IndexOf("x");
            List<SignalNameReading> readings = new(picked.Count);
            int at0 = 0;
            Span<char> text = stackalloc char[64];
            for (int k = 0; k < picked.Count; k++)
            {
                int n = picked[k].Pieces.Count;
                int length = 0;
                char level = ' ';
                double sure = 1;
                for (int i = 0; i < n && length < text.Length; i++)
                {
                    int best = 0;
                    for (int c = 1; c < nc; c++)
                    {
                        if (p[((at0 + i) * nc) + c] > p[((at0 + i) * nc) + best])
                            best = c;
                    }
                    if (best == none)
                        continue;
                    if (best == sub0 || best == sub1)
                    {
                        // the level digit ends the name
                        level = best == sub0 ? '0' : '1';
                        if (i == n - 1)
                            break;
                        continue;
                    }
                    text[length++] = LetterNet.Classes[best][0];
                    sure = Math.Min(sure, p[((at0 + i) * nc) + best]);
                }
                at0 += n;
                if (length > 0)
                    readings.Add(new SignalNameReading(picked[k].Wire, picked[k].End, new string(text.Slice(0, length)), level, sure));
            }
            return readings;
        }

        /// <summary>
        /// Says whether two names are the same when letters and digits that look alike in
        /// handwriting are taken as one: O, Q and 0; I and 1; S and 5; G and 6. A hand-written
        /// zero and a capital O are the same shape, so no reader can tell CLE0 from CLEO.
        /// </summary>
        /// <param name="a">
        /// One name.
        /// </param>
        /// <param name="b">
        /// The other name.
        /// </param>
        /// <returns>
        /// True when the names differ only in such look-alikes.
        /// </returns>
        public static bool LookAlike(string a, string b)
        {
            if (a.Length != b.Length)
                return false;
            for (int i = 0; i < a.Length; i++)
            {
                if (Fold(a[i]) != Fold(b[i]))
                    return false;
            }
            return true;
        }

        // the one letter that stands for a group of look-alikes
        private static char Fold(char c) => c switch
        {
            '0' or 'Q' => 'O',
            '1' => 'I',
            '5' => 'S',
            '6' => 'G',
            _ => c,
        };

        // The pieces of the name at an open wire end, left to right: the pieces on the line of
        // the wire that follow one another from the end with no wide gap.
        private static List<Blob> PiecesAt(List<Blob> pieces, WireEnd end, double f)
        {
            bool right = end.Side == 'R';
            // the pieces in the window, nearest the end first
            List<Blob> inWindow = new();
            for (int i = 0; i < pieces.Count; i++)
            {
                Blob b = pieces[i];
                double x1 = b.X / f, x2 = (b.X + b.W) / f, cy = (b.Y + (b.H / 2.0)) / f;
                if (cy < end.Y - Across || cy > end.Y + Across)
                    continue;
                double near = right ? x1 - end.X : end.X - x2;
                if (near < -2 || near > Along)
                    continue;
                int at = 0;
                while (at < inWindow.Count && Near(inWindow[at], end, f, right) <= near)
                    at++;
                inWindow.Insert(at, b);
            }

            // follow them from the end until a wide gap
            List<Blob> name = new();
            double cursor = end.X;
            for (int i = 0; i < inWindow.Count; i++)
            {
                Blob b = inWindow[i];
                double near = right ? (b.X / f) - cursor : cursor - ((b.X + b.W) / f);
                if (near > (name.Count == 0 ? FirstGap : LetterGap))
                    break;
                double far = right ? (b.X + b.W) / f : b.X / f;
                if (right ? far > cursor : far < cursor)
                    cursor = far;
                if (right)
                    name.Add(b);
                else
                    name.Insert(0, b);
            }
            return name;
        }

        // how far a piece's near edge is from the end, along the wire
        private static double Near(Blob b, WireEnd end, double f, bool right)
            => right ? (b.X / f) - end.X : end.X - ((b.X + b.W) / f);
    }
}
