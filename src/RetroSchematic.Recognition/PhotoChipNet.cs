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
/// The photo chip finder as a trained network: finds the chip bodies on a colour board photo.
/// </summary>
/// <remarks>
/// Trained by <c>tools/recognition/scripts/photonet.py</c> on the chips a person decided on in the
/// window's photo check. The colour rule of the older finder (a chip is dark and nearly grey) was
/// measured on the 28 NORD-10 component-side photos on 2026-12-12 and fails on most of them; Ronny
/// chose a trained finder that day. The network sees the photo scaled to 6.07 px per mm, as the
/// older finder does, and gives a centre heat map and a box size at a quarter of that scale.
/// </remarks>
public sealed class PhotoChipNet : IDisposable
{
    /// <summary>
    /// The model's file name in the models folder.
    /// </summary>
    public const string ModelFile = "photo-chips-A.onnx";

    // a heat peak is a chip from this value on
    private const float Threshold = 0.3f;

    // the outputs are at a quarter of the input's scale
    private const int Step = 4;

    private readonly InferenceSession session;

    /// <summary>
    /// Initializes a new instance of the <see cref="PhotoChipNet"/> class.
    /// </summary>
    /// <param name="modelsDir">
    /// The models folder, holding <see cref="ModelFile"/>.
    /// </param>
    public PhotoChipNet(string modelsDir)
    {
        using SessionOptions o = new SessionOptions();
        o.GraphOptimizationLevel = GraphOptimizationLevel.ORT_ENABLE_ALL;
        session = new InferenceSession(Path.Combine(modelsDir, ModelFile), o);
    }

    /// <summary>
    /// Says whether the trained photo finder is in a models folder.
    /// </summary>
    /// <param name="modelsDir">
    /// The models folder.
    /// </param>
    /// <returns>
    /// True when <see cref="ModelFile"/> is there.
    /// </returns>
    public static bool IsIn(string modelsDir) => File.Exists(Path.Combine(modelsDir, ModelFile));

    /// <summary>
    /// Finds the chip bodies in a photo already scaled to 6.07 px per mm.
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
    /// The upright boxes found, in the picture's pixels, with how sure the network is (0 to 1).
    /// </returns>
    public List<(int X, int Y, int Width, int Height, float Score)> Find(ReadOnlySpan<byte> bgra, int width, int height, int stride)
    {
        // the network halves the picture five times: its size is padded to a multiple of 32
        int pw = (width + 31) / 32 * 32, ph = (height + 31) / 32 * 32;
        DenseTensor<float> input = new DenseTensor<float>(new[] { 1, 3, ph, pw });
        Span<float> xs = input.Buffer.Span;
        int plane = pw * ph;
        for (int y = 0; y < height; y++)
        {
            int row = y * stride;
            for (int x = 0; x < width; x++)
            {
                int at = (y * pw) + x;
                xs[at] = bgra[row + (x * 4) + 2] / 255f;
                xs[plane + at] = bgra[row + (x * 4) + 1] / 255f;
                xs[(2 * plane) + at] = bgra[row + (x * 4)] / 255f;
            }
        }
        List<NamedOnnxValue> inputs = new List<NamedOnnxValue> { NamedOnnxValue.CreateFromTensor("image", input) };
        using IDisposableReadOnlyCollection<DisposableNamedOnnxValue> outs = session.Run(inputs);
        Tensor<float> hm = outs[0].AsTensor<float>();
        Tensor<float> reg = outs[1].AsTensor<float>();
        int oh = hm.Dimensions[2], ow = hm.Dimensions[3];
        List<(int X, int Y, int Width, int Height, float Score)> found = new List<(int, int, int, int, float)>();
        for (int y = 0; y < oh; y++)
        {
            for (int x = 0; x < ow; x++)
            {
                float v = hm[0, 0, y, x];
                if (v < Threshold || !Peak(hm, x, y, ow, oh, v))
                {
                    continue;
                }

                double w = Math.Exp(reg[0, 0, y, x]) * Step, h = Math.Exp(reg[0, 1, y, x]) * Step;
                double cx = (x + reg[0, 2, y, x]) * Step, cy = (y + reg[0, 3, y, x]) * Step;
                int bx = (int)Math.Max(0, Math.Round(cx - (w / 2))), by = (int)Math.Max(0, Math.Round(cy - (h / 2)));
                int bw = (int)Math.Min(width - bx, Math.Round(w)), bh = (int)Math.Min(height - by, Math.Round(h));
                if (bw > 0 && bh > 0)
                {
                    found.Add((bx, by, bw, bh, v));
                }
            }
        }

        return found;
    }

    /// <inheritdoc/>
    public void Dispose() => session.Dispose();

    // the highest value in the 5 x 5 cells round it (as photonet.py's decode keeps a peak)
    private static bool Peak(Tensor<float> hm, int x, int y, int w, int h, float v)
    {
        for (int dy = -2; dy <= 2; dy++)
        {
            for (int dx = -2; dx <= 2; dx++)
            {
                int xx = x + dx, yy = y + dy;
                if ((dx != 0 || dy != 0) && xx >= 0 && yy >= 0 && xx < w && yy < h && hm[0, 0, yy, xx] > v)
                {
                    return false;
                }
            }
        }

        return true;
    }
}
