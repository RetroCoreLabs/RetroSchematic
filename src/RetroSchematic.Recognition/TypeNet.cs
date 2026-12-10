//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using Microsoft.ML.OnnxRuntime;
using Microsoft.ML.OnnxRuntime.Tensors;

namespace RetroSchematic.Recognition;

/// <summary>
/// The chip type network (<c>models/types-A.onnx</c>): the drawn shape of one chip or gate box
/// gives its type, such as <c>7404</c>. It knows types by their drawing, so <c>74S04</c> and
/// <c>7404</c> are one class (<see cref="Shape"/>).
/// </summary>
/// <remarks>
/// Trained 2026-12-10 on 3666 boxes the app itself typed (from written type text and the parts
/// list) on 234 NORD-10 pages; the five hand-read cards, card 1050 (2A50) and the SCSI test sheets
/// were left out. The crop is made as in training: the box plus 15 % of its longer side on each
/// side (cut at the page's top and left edge), padded square with paper to the right and below,
/// shrunk by area averaging to 48 x 48, paper = 1.0.
/// </remarks>
internal sealed class TypeNet : IDisposable
{
    /// <summary>
    /// Network input size.
    /// </summary>
    public const int Size = 48;

    private readonly InferenceSession session;

    /// <summary>
    /// Loads the network and its class names (<c>types-A.txt</c> beside it, one per line).
    /// </summary>
    /// <param name="path">
    /// The ONNX file.
    /// </param>
    public TypeNet(string path)
    {
        using SessionOptions o = new SessionOptions();
        o.GraphOptimizationLevel = GraphOptimizationLevel.ORT_ENABLE_ALL;
        session = new InferenceSession(path, o);
        string[] lines = File.ReadAllLines(Path.ChangeExtension(path, ".txt"));
        List<string> cls = new List<string>();
        for (int i = 0; i < lines.Length; i++)
        {
            if (lines[i].Length > 0)
            {
                cls.Add(lines[i]);
            }
        }

        Classes = cls.ToArray();
    }

    /// <summary>
    /// Gets the class names in the network's output order.
    /// </summary>
    public string[] Classes { get; }

    /// <summary>
    /// Gets the drawn shape of a type: the 74 family letters (S, LS, H, L, ALS, AS, F) taken out,
    /// as ND draws <c>74S04</c> the same as <c>7404</c>.
    /// </summary>
    /// <param name="type">
    /// A chip type.
    /// </param>
    /// <returns>
    /// The type without family letters.
    /// </returns>
    public static string Shape(string type)
    {
        ArgumentNullException.ThrowIfNull(type);
        if (!type.StartsWith("74", StringComparison.Ordinal))
        {
            return type;
        }

        string[] fam = { "ALS", "LS", "AS", "S", "H", "L", "F" };
        for (int i = 0; i < fam.Length; i++)
        {
            int e = 2 + fam[i].Length;
            if (type.Length > e && string.CompareOrdinal(type, 2, fam[i], 0, fam[i].Length) == 0 && char.IsDigit(type[e]))
            {
                return "74" + type.Substring(e);
            }
        }

        return type;
    }

    /// <summary>
    /// Runs the network on boxes of a page.
    /// </summary>
    /// <param name="page">
    /// The page picture the boxes are in.
    /// </param>
    /// <param name="boxes">
    /// The boxes (x, y, width, height) in page pixels.
    /// </param>
    /// <returns>
    /// For each box, the best class index and its probability.
    /// </returns>
    public (int Class, float P)[] Best(GreyImage page, IReadOnlyList<(int X, int Y, int W, int H)> boxes)
    {
        ArgumentNullException.ThrowIfNull(page);
        ArgumentNullException.ThrowIfNull(boxes);
        int n = boxes.Count;
        (int, float)[] result = new (int, float)[n];
        if (n == 0)
        {
            return result;
        }

        int nc = Classes.Length;
        DenseTensor<float> x = new DenseTensor<float>(new[] { n, 1, Size, Size });
        Span<float> xs = x.Buffer.Span;
        byte[] small = new byte[Size * Size];
        for (int k = 0; k < n; k++)
        {
            (int bx, int by, int bw, int bh) = boxes[k];
            int m = (int)(0.15 * Math.Max(bw, bh));
            int x0 = Math.Max(0, bx - m);
            int y0 = Math.Max(0, by - m);
            int x1 = Math.Min(page.Width, bx + bw + m);
            int y1 = Math.Min(page.Height, by + bh + m);
            int cw = Math.Max(1, x1 - x0);
            int ch = Math.Max(1, y1 - y0);
            int side = Math.Max(cw, ch);
            byte[] sq = new byte[side * side];
            Array.Fill(sq, (byte)255);
            for (int yy = 0; yy < y1 - y0; yy++)
            {
                Array.Copy(page.Pixels, ((y0 + yy) * page.Width) + x0, sq, yy * side, x1 - x0);
            }

            ImageOps.ResizeArea(sq, side, side, Size, Size, small);
            int o = k * Size * Size;
            for (int i = 0; i < small.Length; i++)
            {
                xs[o + i] = small[i] / 255f;
            }
        }

        List<NamedOnnxValue> inputs = new List<NamedOnnxValue> { NamedOnnxValue.CreateFromTensor("x", x) };
        using IDisposableReadOnlyCollection<DisposableNamedOnnxValue> outs = session.Run(inputs);
        Tensor<float> logits = outs[0].AsTensor<float>();
        for (int k = 0; k < n; k++)
        {
            int best = 0;
            float mx = float.MinValue;
            for (int c = 0; c < nc; c++)
            {
                if (logits[k, c] > mx)
                {
                    mx = logits[k, c];
                    best = c;
                }
            }

            double sum = 0;
            for (int c = 0; c < nc; c++)
            {
                sum += Math.Exp(logits[k, c] - mx);
            }

            result[k] = (best, (float)(1.0 / sum));
        }

        return result;
    }

    /// <inheritdoc/>
    public void Dispose() => session.Dispose();
}
