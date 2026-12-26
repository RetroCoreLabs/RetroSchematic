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
/// The chip type network's best guesses for one box on a page, with how sure it is of each, for a
/// person checking the box (the review panel's type guesses).
/// </summary>
/// <remarks>
/// It runs the same network file as the page reader (<c>models/types-B.onnx</c>) on the same crop:
/// the box plus 15 % of its longer side, made square with paper at the right and bottom, scaled to
/// 48 by 48 and divided by 255. The crop is written out here rather than shared with the page
/// reader's own class, so the page reader's sources (and the version of every kept analysis) stay
/// as they are; a test holds the two to the same answer.
/// </remarks>
public sealed class TypeGuesser : IDisposable
{
    private readonly InferenceSession session;
    private readonly Dictionary<string, string[]> alike;

    /// <summary>
    /// Loads the type network and its class names from a models folder.
    /// </summary>
    /// <param name="modelsDir">
    /// The folder with the network (<see cref="TypeNet.ModelFile"/>), its class names and its
    /// list of types drawn alike.
    /// </param>
    public TypeGuesser(string modelsDir)
    {
        string path = Path.Combine(modelsDir, TypeNet.ModelFile);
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
        alike = TypeNet.ReadAlike(Path.Combine(modelsDir, Path.GetFileNameWithoutExtension(TypeNet.ModelFile) + "-alike.txt"));
    }

    /// <summary>
    /// Gives the other types that are drawn as the same box as a type; the network cannot tell
    /// them apart, so a guess of one of them needs the written type to settle it.
    /// </summary>
    /// <param name="shape">
    /// A type as the network names it (<see cref="Shape"/>).
    /// </param>
    /// <returns>
    /// The other types of its group; empty for a type with a drawing of its own.
    /// </returns>
    public IReadOnlyList<string> DrawnLike(string shape) => alike.TryGetValue(shape, out string[]? others) ? others : Array.Empty<string>();

    /// <summary>
    /// Gets the network's types, in the order of its outputs.
    /// </summary>
    public string[] Classes { get; }

    /// <summary>
    /// Gives the drawn shape of a chip type, the name the network knows it by: the 74 family
    /// letters are left out (74LS32 and 74S32 are drawn as 7432).
    /// </summary>
    /// <param name="type">
    /// A chip type.
    /// </param>
    /// <returns>
    /// The shape's name.
    /// </returns>
    public static string Shape(string type) => TypeNet.Shape(type);

    /// <summary>
    /// Gives the network's most likely types for one box, most likely first.
    /// </summary>
    /// <param name="page">
    /// The page, in the pixels the box is given in.
    /// </param>
    /// <param name="x">
    /// The box's left edge.
    /// </param>
    /// <param name="y">
    /// The box's top edge.
    /// </param>
    /// <param name="width">
    /// The box's width.
    /// </param>
    /// <param name="height">
    /// The box's height.
    /// </param>
    /// <param name="count">
    /// How many guesses to give.
    /// </param>
    /// <returns>
    /// Up to <paramref name="count"/> types (the drawn shape, such as 7432), each with its share
    /// from 0 to 1.
    /// </returns>
    public List<(string Type, float P)> Top(GreyImage page, int x, int y, int width, int height, int count)
    {
        ArgumentNullException.ThrowIfNull(page);
        int size = TypeNet.Size;
        DenseTensor<float> input = new DenseTensor<float>(new[] { 1, 1, size, size });
        Span<float> xs = input.Buffer.Span;
        byte[] small = new byte[size * size];
        // the crop, as TypeNet.Best makes it
        int m = (int)(0.15 * Math.Max(width, height));
        int x0 = Math.Max(0, x - m);
        int y0 = Math.Max(0, y - m);
        int x1 = Math.Min(page.Width, x + width + m);
        int y1 = Math.Min(page.Height, y + height + m);
        int cw = Math.Max(1, x1 - x0);
        int ch = Math.Max(1, y1 - y0);
        int side = Math.Max(cw, ch);
        byte[] sq = new byte[side * side];
        Array.Fill(sq, (byte)255);
        for (int yy = 0; yy < y1 - y0; yy++)
        {
            Array.Copy(page.Pixels, ((y0 + yy) * page.Width) + x0, sq, yy * side, x1 - x0);
        }

        ImageOps.ResizeArea(sq, side, side, size, size, small);
        for (int i = 0; i < small.Length; i++)
        {
            xs[i] = small[i] / 255f;
        }

        List<NamedOnnxValue> inputs = new List<NamedOnnxValue> { NamedOnnxValue.CreateFromTensor("x", input) };
        using IDisposableReadOnlyCollection<DisposableNamedOnnxValue> outs = session.Run(inputs);
        Tensor<float> logits = outs[0].AsTensor<float>();
        int nc = Classes.Length;
        float mx = float.MinValue;
        for (int c = 0; c < nc; c++)
        {
            mx = Math.Max(mx, logits[0, c]);
        }

        double sum = 0;
        double[] p = new double[nc];
        for (int c = 0; c < nc; c++)
        {
            p[c] = Math.Exp(logits[0, c] - mx);
            sum += p[c];
        }

        // the largest shares, picked one at a time (count is small)
        List<(string Type, float P)> top = new List<(string Type, float P)>();
        bool[] used = new bool[nc];
        for (int k = 0; k < Math.Min(count, nc); k++)
        {
            int best = -1;
            for (int c = 0; c < nc; c++)
            {
                if (!used[c] && (best < 0 || p[c] > p[best]))
                {
                    best = c;
                }
            }

            used[best] = true;
            top.Add((Classes[best], (float)(p[best] / sum)));
        }

        return top;
    }

    /// <summary>
    /// Frees the network.
    /// </summary>
    public void Dispose() => session.Dispose();
}
