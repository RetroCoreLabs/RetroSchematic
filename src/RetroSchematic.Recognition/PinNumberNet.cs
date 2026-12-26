//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using Microsoft.ML.OnnxRuntime;
using Microsoft.ML.OnnxRuntime.Tensors;

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// The pin-number network: the picture cut at one wire end on a chip or gate box
    /// (<see cref="PinNumberReader.Crops"/>) and the side of the box the wire meets give the
    /// pin number written there, as a chance for every number from 1 to <see cref="Highest"/>.
    /// </summary>
    /// <remarks>
    /// Trained by <c>tools/recognition/scripts/pinnum.py</c> on the pictures that
    /// <c>retroschematic read-wires --crops</c> writes, so the network sees in the program the
    /// same pixels it was trained on. The input has five planes of
    /// <see cref="PinNumberReader.CropHeight"/> rows by <see cref="PinNumberReader.CropWidth"/>
    /// columns: the ink (0 paper, 1 black), then one plane per side in the order left, right,
    /// top, bottom, all 1 for the side of the wire end and all 0 for the others (the
    /// <c>tensor</c> function of the script).
    /// </remarks>
    public sealed class PinNumberNet : IDisposable
    {
        /// <summary>
        /// The highest pin number the network knows (<c>NC</c> in the training script).
        /// </summary>
        public const int Highest = 40;

        /// <summary>
        /// The file of the network in the models folder. In use since 2026-12-26, on the owner's
        /// word, with the measurement in <c>models/README.md</c>.
        /// </summary>
        public const string ModelFile = "pins-A.onnx";

        // the sides in the order of the network's side planes (SIDES in the training script)
        private const string Sides = "LRTB";

        private readonly InferenceSession session;

        /// <summary>
        /// Loads the network.
        /// </summary>
        /// <param name="path">
        /// The ONNX file.
        /// </param>
        public PinNumberNet(string path)
        {
            using SessionOptions o = new SessionOptions();
            o.GraphOptimizationLevel = GraphOptimizationLevel.ORT_ENABLE_ALL;
            session = new InferenceSession(path, o);
        }

        /// <summary>
        /// The network of a models folder, or null when the folder has none; the wire reader then
        /// reads the numbers digit by digit.
        /// </summary>
        /// <param name="modelsDir">
        /// The models folder (<see cref="PageAnalyser.DefaultModelsDir"/> in the program).
        /// </param>
        /// <returns>
        /// The loaded network, which the caller disposes, or null.
        /// </returns>
        public static PinNumberNet? InModels(string modelsDir)
        {
            string path = System.IO.Path.Combine(modelsDir, ModelFile);
            return System.IO.File.Exists(path) ? new PinNumberNet(path) : null;
        }

        /// <summary>
        /// Runs the network on the pictures of wire ends.
        /// </summary>
        /// <param name="crops">
        /// The pictures, as <see cref="PinNumberReader.Crops"/> cuts them: 255 paper, 0 black.
        /// </param>
        /// <param name="sides">
        /// For each picture the side of the box its wire end lies on: L, R, T or B.
        /// </param>
        /// <returns>
        /// <see cref="Highest"/> chances per picture, picture after picture; the chance of pin
        /// number n of picture i is at index i * <see cref="Highest"/> + n - 1. The chances of
        /// one picture sum to 1.
        /// </returns>
        public float[] Chances(IReadOnlyList<byte[]> crops, IReadOnlyList<char> sides)
        {
            ArgumentNullException.ThrowIfNull(crops);
            ArgumentNullException.ThrowIfNull(sides);
            int n = crops.Count;
            float[] chances = new float[n * Highest];
            if (n == 0)
                return chances;
            const int W = PinNumberReader.CropWidth, H = PinNumberReader.CropHeight;
            int plane = W * H;
            DenseTensor<float> x = new DenseTensor<float>(new[] { n, 5, H, W });
            Span<float> xs = x.Buffer.Span;
            for (int k = 0; k < n; k++)
            {
                int at = k * 5 * plane;
                byte[] crop = crops[k];
                for (int i = 0; i < plane; i++)
                    xs[at + i] = (255 - crop[i]) / 255f;
                int side = Sides.IndexOf(sides[k], StringComparison.Ordinal);
                if (side >= 0)
                    xs.Slice(at + ((1 + side) * plane), plane).Fill(1f);
            }

            List<NamedOnnxValue> inputs = new List<NamedOnnxValue> { NamedOnnxValue.CreateFromTensor("x", x) };
            using IDisposableReadOnlyCollection<DisposableNamedOnnxValue> outs = session.Run(inputs);
            Tensor<float> logits = outs[0].AsTensor<float>();
            for (int k = 0; k < n; k++)
            {
                // softmax, with the largest value taken off first so the exponent cannot overflow
                float mx = float.MinValue;
                for (int c = 0; c < Highest; c++)
                    mx = Math.Max(mx, logits[k, c]);
                double sum = 0;
                for (int c = 0; c < Highest; c++)
                    sum += Math.Exp(logits[k, c] - mx);
                for (int c = 0; c < Highest; c++)
                    chances[(k * Highest) + c] = (float)(Math.Exp(logits[k, c] - mx) / sum);
            }
            return chances;
        }

        /// <inheritdoc/>
        public void Dispose() => session.Dispose();
    }
}
