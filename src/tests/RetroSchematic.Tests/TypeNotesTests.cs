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
    /// The finding and reading of the chip type note under a chip column (<see cref="TypeNotes"/>), on
    /// ink drawn here and on window readings made here, so no network is needed.
    /// </summary>
    [TestFixture]
    public class TypeNotesTests
    {
        private const int W = 500;
        private const int H = 200;

        // one character of the made writing is this many windows wide (windows stand 2 px apart)
        private const int PerChar = 8;

        /// <summary>
        /// Under a chip's foot stands the control pin's number, then the pin's upright line, then the
        /// note. The note is found; the pin number left of the line is not taken for it.
        /// </summary>
        [Test]
        public void TheNoteRightOfThePinLine_IsFound_NotThePinNumber()
        {
            byte[] ink = new byte[W * H];

            // the pin number "19": two characters of 8 x 14 px, 4 px apart, left of the line
            Fill(ink, 104, 108, 111, 121);
            Fill(ink, 116, 108, 123, 121);

            // the pin's upright line, 40 px long
            Fill(ink, 130, 100, 131, 139);

            // the note: four characters of 10 x 16 px, 4 px apart
            for (int i = 0; i < 4; i++)
                Fill(ink, 140 + (i * 14), 106, 149 + (i * 14), 121);

            TypeNoteBox? note = TypeNotes.Find(ink, ink, W, H, 100, 100);

            Assert.That(note, Is.Not.Null);
            Assert.That(note!.Value.X, Is.EqualTo(140));
            Assert.That(note.Value.Y, Is.EqualTo(106));
            Assert.That(note.Value.Width, Is.EqualTo(52));
            Assert.That(note.Value.Height, Is.EqualTo(16));
        }

        /// <summary>
        /// With nothing but a pin's line under the foot there is no note.
        /// </summary>
        [Test]
        public void OnlyAPinLineUnderTheFoot_IsNoNote()
        {
            byte[] ink = new byte[W * H];
            Fill(ink, 130, 100, 131, 139);

            Assert.That(TypeNotes.Find(ink, ink, W, H, 100, 100), Is.Null);
        }

        /// <summary>
        /// A strip that runs off the page's lower edge is no note and no error.
        /// </summary>
        [Test]
        public void AFootAtThePagesLowerEdge_IsNoNote()
        {
            byte[] ink = new byte[W * H];

            Assert.That(TypeNotes.Find(ink, ink, W, H, 100, H - 5), Is.Null);
        }

        /// <summary>
        /// The chip numbers are those of the 74-series ids, each once, whatever the family letters.
        /// </summary>
        [Test]
        public void TheNumbers_AreThoseOfThe74SeriesChips_EachOnce()
        {
            List<string> numbers = TypeNotes.Numbers(new[] { "74LS244", "7400", "74F244", "2114", "74S138", "8T26", "74244" });

            Assert.That(numbers, Is.EqualTo(new[] { "00", "138", "244" }));
        }

        /// <summary>
        /// Writing that shows F, 2, 4, 4 is read as the 244 of the F family.
        /// </summary>
        [Test]
        public void APlainNote_IsReadWithItsFamily()
        {
            TypeNoteReading? r = TypeNotes.Read(Windows("F244"), LetterNet.Classes.Length, Width("F244"), 26, new[] { "138", "240", "244", "38", "44" }, 1);

            Assert.That(r, Is.Not.Null);
            Assert.That(r!.Value.Number, Is.EqualTo("244"));
            Assert.That(r.Value.Family, Is.EqualTo("F"));
            Assert.That(r.Value.Margin, Is.GreaterThan(0.15));
        }

        /// <summary>
        /// A shorter type must not win by leaving a character out: F138 is not read as F38, though 38
        /// is a chip number too and every character of "F38" is in the writing. The text "F38" has to
        /// stretch a character over the 1, and the middle of that stretch does not show that character.
        /// </summary>
        [Test]
        public void AShorterType_DoesNotWinByLeavingACharacterOut()
        {
            TypeNoteReading? r = TypeNotes.Read(Windows("F138"), LetterNet.Classes.Length, Width("F138"), 26, new[] { "138", "38" }, 1);

            Assert.That(r, Is.Not.Null);
            Assert.That(r!.Value.Number, Is.EqualTo("138"));
            Assert.That(r.Value.Margin, Is.GreaterThan(0.15));
        }

        /// <summary>
        /// Under a column of four chips the note starts with the count: "4xF240" is the 240, and the
        /// count's digit is not taken for a part of the chip number.
        /// </summary>
        [Test]
        public void TheCountOfAColumn_IsNotPartOfTheNumber()
        {
            TypeNoteReading? r = TypeNotes.Read(Windows("4xF240"), LetterNet.Classes.Length, Width("4xF240"), 26, new[] { "240", "40", "424" }, 4);

            Assert.That(r, Is.Not.Null);
            Assert.That(r!.Value.Number, Is.EqualTo("240"));
            Assert.That(r.Value.Family, Is.EqualTo("F"));
        }

        /// <summary>
        /// Writing the joined 74 in front ("74S153") gives the same number and family.
        /// </summary>
        [Test]
        public void ANoteWithThe74InFront_IsReadTheSame()
        {
            TypeNoteReading? r = TypeNotes.Read(Windows("74S153"), LetterNet.Classes.Length, Width("74S153"), 26, new[] { "153", "15", "53" }, 1);

            Assert.That(r, Is.Not.Null);
            Assert.That(r!.Value.Number, Is.EqualTo("153"));
            Assert.That(r.Value.Family, Is.EqualTo("S"));
        }

        /// <summary>
        /// With no chip numbers to try there is no reading.
        /// </summary>
        [Test]
        public void WithNoNumbers_ThereIsNoReading()
        {
            Assert.That(TypeNotes.Read(Windows("F244"), LetterNet.Classes.Length, Width("F244"), 26, Array.Empty<string>(), 1), Is.Null);
        }

        // The width in pixels of made writing: one window more than its characters fill, as the
        // analyser's windows stand at both ends of the note.
        private static int Width(string text) => text.Length * PerChar * 2;

        // What a perfect letter network would say along made writing: over each character's stretch
        // of windows that character with 0.97, the rest shared among the other classes. The small x of
        // a count is its own class.
        private static double[] Windows(string text)
        {
            int classes = LetterNet.Classes.Length;
            int windows = (Width(text) / 2) + 1;
            double[] logP = new double[windows * classes];
            double rest = Math.Log(0.03 / (classes - 1));
            for (int w = 0; w < windows; w++)
            {
                char ch = text[Math.Min(text.Length - 1, w / PerChar)];
                int cls = ch == 'x' ? Array.IndexOf(LetterNet.Classes, "x") : LetterNet.IndexOf(ch);
                for (int c = 0; c < classes; c++)
                    logP[(w * classes) + c] = c == cls ? Math.Log(0.97) : rest;
            }

            return logP;
        }

        private static void Fill(byte[] ink, int x0, int y0, int x1, int y1)
        {
            for (int y = y0; y <= y1; y++)
            {
                for (int x = x0; x <= x1; x++)
                    ink[(y * W) + x] = 255;
            }
        }
    }
}
