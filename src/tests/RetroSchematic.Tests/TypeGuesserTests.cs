//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using NUnit.Framework;
using RetroSchematic.Recognition;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The review panel's type guesses give the same best type as the page reader's own type
    /// network for the same box: the crop is written out twice (TypeGuesser and TypeNet) and must
    /// not drift apart.
    /// </summary>
    [TestFixture]
    public class TypeGuesserTests
    {
        [Test]
        public void TheBestGuess_IsThePageReadersType_ForTheSameBox()
        {
            // a page of ink strokes, so the network gives different answers for different boxes
            const int w = 600, h = 400;
            byte[] pixels = new byte[w * h];
            Random r = new(1057);
            for (int i = 0; i < pixels.Length; i++)
                pixels[i] = (byte)(r.Next(10) == 0 ? 0 : 255);
            for (int x = 100; x < 160; x++)
            {
                pixels[(50 * w) + x] = 0;
                pixels[(120 * w) + x] = 0;
            }
            GreyImage page = new(w, h, pixels);
            List<(int X, int Y, int W, int H)> boxes = new() { (100, 50, 60, 70), (0, 0, 40, 300), (550, 350, 60, 60), (300, 100, 200, 80) };
            string models = PageAnalyser.DefaultModelsDir;
            using TypeNet net = new(System.IO.Path.Combine(models, TypeNet.ModelFile));
            using TypeGuesser guesser = new(models);
            (int Class, float P)[] best = net.Best(page, boxes);
            for (int k = 0; k < boxes.Count; k++)
            {
                List<(string Type, float P)> top = guesser.Top(page, boxes[k].X, boxes[k].Y, boxes[k].W, boxes[k].H, 3);
                Assert.That(top, Has.Count.EqualTo(3));
                Assert.That(top[0].Type, Is.EqualTo(net.Classes[best[k].Class]), "box " + k);
                Assert.That(top[0].P, Is.EqualTo(best[k].P).Within(1e-4), "box " + k);
                Assert.That(top[0].P, Is.GreaterThanOrEqualTo(top[1].P));
                Assert.That(top[1].P, Is.GreaterThanOrEqualTo(top[2].P));
            }
        }

        [Test]
        public void TheShape_LeavesOutThe74FamilyLetters()
        {
            Assert.That(TypeGuesser.Shape("74LS32"), Is.EqualTo("7432"));
            Assert.That(TypeGuesser.Shape("74S157"), Is.EqualTo("74157"));
            Assert.That(TypeGuesser.Shape("8098"), Is.EqualTo("8098"));
        }
    }
}
