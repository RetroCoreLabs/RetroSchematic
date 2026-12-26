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
    /// Reads the pin number written beside each wire end on a chip or gate box, with the page
    /// analyser's letter network. It gives chances, not a verdict: the caller knows which pins
    /// the chip has and picks the numbers that fit together.
    /// </summary>
    /// <remarks>
    /// <para>
    /// On a Norsk Data drawing the pin number stands just outside the box, above the wire for a
    /// wire that comes in from the left or the right, and beside the wire for one that comes in
    /// from above or below. The reader takes the letter-sized pieces of ink in that small
    /// window, keeps the ones nearest the wire end, and reads each as a digit.
    /// </para>
    /// </remarks>
    public static class PinNumberReader
    {
        // the height range of the pieces read as digits, at the analyser's scale
        // (PinNumberReadingTests: pin digits are mostly 12 to 22 pixels high)
        private const int MinHeight = 10;
        private const int MaxHeight = 26;

        // how far from the box edge, along the wire, a pin number stands at most
        private const int Along = 48;

        // how far from the wire, across it, a pin number stands at most
        private const int Across = 32;

        /// <summary>
        /// The width of the picture cut at a wire end for the pin-number network.
        /// </summary>
        public const int CropWidth = 64;

        /// <summary>
        /// The height of the picture cut at a wire end for the pin-number network.
        /// </summary>
        public const int CropHeight = 48;

        /// <summary>
        /// Reads the number at every wire end that lies on a box.
        /// </summary>
        /// <param name="page">
        /// The scanned page the wires were found on.
        /// </param>
        /// <param name="wires">
        /// The wires of the page.
        /// </param>
        /// <param name="analyser">
        /// The page analyser, for its letter network.
        /// </param>
        /// <param name="net">
        /// The pin-number network, or null to read the digits one by one with the letter
        /// network. With it, every end gets the network's reading of the whole number, also an
        /// end where no digit-sized piece of ink was found: on the pages kept out of training
        /// (2026-12-26, 1,702 read pins) that settled 96 more pins right and one more wrong
        /// than leaving those ends with no number.
        /// </param>
        /// <returns>
        /// One reading per wire end on a box, in the order of the wires and their ends.
        /// </returns>
        public static List<PinNumberReading> Read(GreyImage page, WireFinding wires, PageAnalyser analyser, PinNumberNet? net = null)
        {
            ArgumentNullException.ThrowIfNull(page);
            ArgumentNullException.ThrowIfNull(wires);
            ArgumentNullException.ThrowIfNull(analyser);
            // the page as the analyser reads it: contrast stretched, letters at the trained size
            GreyImage g = ImageOps.StretchContrast(page);
            double size = PageAnalyser.LetterSize(g);
            double f = Math.Clamp(PageAnalyser.TargetLetterSize / size, 0.33, 3.0);
            if (Math.Abs(f - 1.0) <= 0.1)
                f = 1.0;
            if (f != 1.0)
                g = ImageOps.Scale(g, f);
            List<Blob> pieces = PageAnalyser.PageWork.LetterPieces(g, MinHeight, MaxHeight, 2, 15);

            // which pieces stand at which end
            List<(int Wire, int End, List<Blob> Pieces)> picked = new();
            List<(int X, int Y)> centres = new();
            for (int wi = 0; wi < wires.Wires.Count; wi++)
            {
                WireGroup wire = wires.Wires[wi];
                for (int e = 0; e < wire.Ends.Count; e++)
                {
                    WireEnd end = wire.Ends[e];
                    if (end.Box < 0)
                        continue;
                    List<Blob> at = PiecesAt(pieces, end, f);
                    picked.Add((wi, e, at));
                    for (int i = 0; i < at.Count; i++)
                        centres.Add((at[i].X + (at[i].W / 2), at[i].Y + (at[i].H / 2)));
                }
            }

            float[] p = analyser.Letters.Probabilities(g, centres);
            int nc = LetterNet.Classes.Length;
            Span<int> digitClass = stackalloc int[10];
            for (int d = 0; d < 10; d++)
                digitClass[d] = LetterNet.IndexOf((char)('0' + d));
            List<PinNumberReading> readings = new(picked.Count);
            int at0 = 0;
            for (int k = 0; k < picked.Count; k++)
            {
                int n = picked[k].Pieces.Count;
                float[] chances = new float[n * 10];
                for (int i = 0; i < n; i++)
                {
                    // the chances of the ten digits, made to sum to 1: a pin number holds digits only
                    float sum = 0;
                    for (int d = 0; d < 10; d++)
                        sum += p[((at0 + i) * nc) + digitClass[d]];
                    for (int d = 0; d < 10; d++)
                        chances[(i * 10) + d] = sum > 0 ? p[((at0 + i) * nc) + digitClass[d]] / sum : 0.1f;
                }
                at0 += n;
                readings.Add(new PinNumberReading(picked[k].Wire, picked[k].End, n, chances));
            }
            if (net != null)
                ReadWhole(page, wires, net, readings);
            return readings;
        }

        // Replaces the reading of every end by the network's reading of the whole number. The
        // pictures come from Crops, in the order of the readings.
        private static void ReadWhole(GreyImage page, WireFinding wires, PinNumberNet net, List<PinNumberReading> readings)
        {
            List<byte[]> crops = Crops(page, wires);
            List<char> sides = new(readings.Count);
            for (int i = 0; i < readings.Count; i++)
                sides.Add(wires.Wires[readings[i].Wire].Ends[readings[i].End].Side);
            float[] chances = net.Chances(crops, sides);
            for (int i = 0; i < readings.Count; i++)
            {
                float[] own = new float[PinNumberNet.Highest];
                Array.Copy(chances, i * PinNumberNet.Highest, own, 0, PinNumberNet.Highest);
                readings[i] = new PinNumberReading(readings[i].Wire, readings[i].End, own);
            }
        }

        /// <summary>
        /// Cuts the picture of the place where the pin number stands, for every wire end on a
        /// box, in the order <see cref="Read"/> gives its readings. The pictures are what a
        /// pin-number network is trained on and reads.
        /// </summary>
        /// <param name="page">
        /// The page the wires were found on.
        /// </param>
        /// <param name="wires">
        /// The wires of the page.
        /// </param>
        /// <returns>
        /// One picture for each end: <see cref="CropWidth"/> by <see cref="CropHeight"/> grey
        /// values, row by row, 255 white, cut from the page at the analyser's scale. The wire
        /// end lies at a fixed place in it for each side of the box.
        /// </returns>
        public static List<byte[]> Crops(GreyImage page, WireFinding wires)
        {
            ArgumentNullException.ThrowIfNull(page);
            ArgumentNullException.ThrowIfNull(wires);
            GreyImage g = ImageOps.StretchContrast(page);
            double size = PageAnalyser.LetterSize(g);
            double f = Math.Clamp(PageAnalyser.TargetLetterSize / size, 0.33, 3.0);
            if (Math.Abs(f - 1.0) <= 0.1)
                f = 1.0;
            if (f != 1.0)
                g = ImageOps.Scale(g, f);
            List<byte[]> crops = new();
            for (int wi = 0; wi < wires.Wires.Count; wi++)
            {
                WireGroup wire = wires.Wires[wi];
                for (int e = 0; e < wire.Ends.Count; e++)
                {
                    WireEnd end = wire.Ends[e];
                    if (end.Box < 0)
                        continue;
                    int ex = (int)Math.Round(end.X * f), ey = (int)Math.Round(end.Y * f);
                    // the corner of the picture: the number stands on the side the wire comes
                    // from, above a wire that runs across and beside one that runs up or down
                    int x0 = end.Side == 'L' ? ex - 56 : end.Side == 'R' ? ex - 8 : ex - 32;
                    int y0 = end.Side == 'T' ? ey - 40 : end.Side == 'B' ? ey - 8 : ey - 36;
                    byte[] crop = new byte[CropWidth * CropHeight];
                    for (int y = 0; y < CropHeight; y++)
                    {
                        for (int x = 0; x < CropWidth; x++)
                        {
                            int px = x0 + x, py = y0 + y;
                            crop[(y * CropWidth) + x] = px >= 0 && px < g.Width && py >= 0 && py < g.Height
                                ? g.Pixels[(py * g.Width) + px]
                                : (byte)255;
                        }
                    }
                    crops.Add(crop);
                }
            }
            return crops;
        }

        // The digit pieces of the number at a wire end: the pieces in the window beside the end,
        // of them the group that stands nearest the end, left to right. At most two.
        private static List<Blob> PiecesAt(List<Blob> pieces, WireEnd end, double f)
        {
            // the window, in page pixels, on the side the wire comes from
            int x1, y1, x2, y2;
            switch (end.Side)
            {
                case 'L':
                    x1 = end.X - Along;
                    x2 = end.X - 1;
                    y1 = end.Y - Across;
                    y2 = end.Y - 2;
                    break;
                case 'R':
                    x1 = end.X + 1;
                    x2 = end.X + Along;
                    y1 = end.Y - Across;
                    y2 = end.Y - 2;
                    break;
                case 'T':
                    x1 = end.X - Across;
                    x2 = end.X + Across;
                    y1 = end.Y - Along;
                    y2 = end.Y - 1;
                    break;
                default:
                    x1 = end.X - Across;
                    x2 = end.X + Across;
                    y1 = end.Y + 1;
                    y2 = end.Y + Along;
                    break;
            }

            List<Blob> inWindow = new();
            for (int i = 0; i < pieces.Count; i++)
            {
                double cx = (pieces[i].X + (pieces[i].W / 2.0)) / f, cy = (pieces[i].Y + (pieces[i].H / 2.0)) / f;
                if (cx >= x1 && cx <= x2 && cy >= y1 && cy <= y2)
                {
                    int at = 0;
                    while (at < inWindow.Count && inWindow[at].X < pieces[i].X)
                        at++;
                    inWindow.Insert(at, pieces[i]);
                }
            }
            if (inWindow.Count <= 1)
                return inWindow;

            // the piece nearest the end, and the neighbour that stands close beside it on the same line
            int nearest = 0;
            double best = double.MaxValue;
            for (int i = 0; i < inWindow.Count; i++)
            {
                double cx = (inWindow[i].X + (inWindow[i].W / 2.0)) / f, cy = (inWindow[i].Y + (inWindow[i].H / 2.0)) / f;
                double d = Math.Abs(cx - end.X) + Math.Abs(cy - end.Y);
                if (d < best)
                {
                    best = d;
                    nearest = i;
                }
            }
            List<Blob> number = new() { inWindow[nearest] };
            Blob n = inWindow[nearest];
            for (int i = 0; i < inWindow.Count && number.Count < 2; i++)
            {
                if (i == nearest)
                    continue;
                Blob o = inWindow[i];
                int gap = o.X > n.X ? o.X - (n.X + n.W) : n.X - (o.X + o.W);
                bool sameLine = Math.Abs((o.Y + (o.H / 2)) - (n.Y + (n.H / 2))) <= n.H / 2;
                if (sameLine && gap <= Math.Max(n.H, o.H) * 0.6)
                {
                    if (o.X < n.X)
                        number.Insert(0, o);
                    else
                        number.Add(o);
                }
            }
            return number;
        }
    }
}
