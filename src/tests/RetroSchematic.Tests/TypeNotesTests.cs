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
        /// A box with no control pin at its foot has its note beside its lower right corner, level with
        /// the foot line. It is found there, where the strip under the foot holds nothing.
        /// </summary>
        [Test]
        public void TheNoteBesideTheLowerRightCorner_IsFound()
        {
            byte[] ink = new byte[W * H];

            // the box's side line down to the foot at row 100, and its foot line
            Fill(ink, 160, 20, 161, 100);
            Fill(ink, 100, 100, 161, 101);

            // the note: four characters of 10 x 16 px, 4 px apart, from 9 px right of the side line,
            // its top 8 px over the foot line
            for (int i = 0; i < 4; i++)
                Fill(ink, 170 + (i * 14), 92, 179 + (i * 14), 107);

            Assert.That(TypeNotes.Find(ink, ink, W, H, 100, 100), Is.Null, "the strip under the foot starts under the note's top");
            List<TypeNoteBox> lines = TypeNotes.FindAtCorner(ink, ink, W, H, 161, 100);

            Assert.That(lines.Count, Is.EqualTo(1));
            Assert.That(lines[0], Is.EqualTo(new TypeNoteBox(170, 92, 52, 16)));
        }

        /// <summary>
        /// Writing higher over the foot than a note stands (a pin's signal name), or further right of
        /// the box than a note starts (the next chip's writing), is not the box's corner note.
        /// </summary>
        [Test]
        public void WritingHighOverTheFoot_OrFarRightOfTheBox_IsNoCornerNote()
        {
            byte[] high = new byte[W * H];
            for (int i = 0; i < 4; i++)
                Fill(high, 170 + (i * 14), 50, 179 + (i * 14), 65);

            Assert.That(TypeNotes.FindAtCorner(high, high, W, H, 161, 100), Is.Empty);

            byte[] far = new byte[W * H];
            for (int i = 0; i < 4; i++)
                Fill(far, 240 + (i * 14), 92, 249 + (i * 14), 107);

            Assert.That(TypeNotes.FindAtCorner(far, far, W, H, 161, 100), Is.Empty);
        }

        /// <summary>
        /// A corner note of two lines ("S381/" over "F381") gives both lines, the upper first.
        /// </summary>
        [Test]
        public void ACornerNoteOfTwoLines_GivesBothLines()
        {
            byte[] ink = new byte[W * H];
            for (int i = 0; i < 5; i++)
                Fill(ink, 170 + (i * 14), 84, 179 + (i * 14), 99);
            for (int i = 0; i < 4; i++)
                Fill(ink, 170 + (i * 14), 104, 179 + (i * 14), 119);

            List<TypeNoteBox> lines = TypeNotes.FindAtCorner(ink, ink, W, H, 161, 100);

            Assert.That(lines.Count, Is.EqualTo(2));
            Assert.That(lines[0], Is.EqualTo(new TypeNoteBox(170, 84, 66, 16)));
            Assert.That(lines[1], Is.EqualTo(new TypeNoteBox(170, 104, 52, 16)));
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
        /// A note of two lines ("74S182/" over "74F182") gives both lines, the upper first; a note of one
        /// line gives that line alone, and it is the box <see cref="TypeNotes.Find"/> gives.
        /// </summary>
        [Test]
        public void ANoteOfTwoLines_GivesBothLines_AndANoteOfOneLineOnlyItsOwn()
        {
            byte[] ink = new byte[W * H];
            Fill(ink, 130, 100, 131, 139);
            for (int i = 0; i < 5; i++)
                Fill(ink, 140 + (i * 14), 106, 149 + (i * 14), 121);

            List<TypeNoteBox> one = TypeNotes.FindLines(ink, ink, W, H, 100, 100);
            Assert.That(one.Count, Is.EqualTo(1));
            Assert.That(one[0], Is.EqualTo(TypeNotes.Find(ink, ink, W, H, 100, 100)!.Value));

            // the second line, 6 px under the first and a little to the left, four characters
            for (int i = 0; i < 4; i++)
                Fill(ink, 136 + (i * 14), 128, 145 + (i * 14), 143);

            // the lower line starts further left, so it is the line found first; the upper is still first
            List<TypeNoteBox> two = TypeNotes.FindLines(ink, ink, W, H, 100, 100);
            Assert.That(two.Count, Is.EqualTo(2));
            Assert.That(two[0], Is.EqualTo(one[0]));
            Assert.That(two[1], Is.EqualTo(new TypeNoteBox(136, 128, 52, 16)));

            // and with the lower line starting further right than the upper
            byte[] ink2 = new byte[W * H];
            for (int i = 0; i < 5; i++)
                Fill(ink2, 140 + (i * 14), 106, 149 + (i * 14), 121);
            for (int i = 0; i < 4; i++)
                Fill(ink2, 146 + (i * 14), 128, 155 + (i * 14), 143);
            List<TypeNoteBox> right = TypeNotes.FindLines(ink2, ink2, W, H, 100, 100);
            Assert.That(right.Count, Is.EqualTo(2));
            Assert.That(right[0], Is.EqualTo(new TypeNoteBox(140, 106, 66, 16)));
            Assert.That(right[1], Is.EqualTo(new TypeNoteBox(146, 128, 52, 16)));
        }

        /// <summary>
        /// Writing far under the note (a signal name three lines down) is not its second line.
        /// </summary>
        [Test]
        public void WritingFarUnderTheNote_IsNotItsSecondLine()
        {
            byte[] ink = new byte[W * H];
            for (int i = 0; i < 4; i++)
            {
                Fill(ink, 140 + (i * 14), 106, 149 + (i * 14), 121);
                Fill(ink, 140 + (i * 14), 160, 149 + (i * 14), 175);
            }

            Assert.That(TypeNotes.FindLines(ink, ink, W, H, 100, 100).Count, Is.EqualTo(1));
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
        /// "74S182/" over "74F182" is the 182 with the family of each line; the slash is not read as a
        /// character of the number.
        /// </summary>
        [Test]
        public void ATwoLineNote_IsReadAsOneNumberWithTheFamilyOfEachLine()
        {
            int classes = LetterNet.Classes.Length;
            TypeNotePairReading? r = TypeNotes.ReadPair(Windows("74S182/"), Width("74S182/"), 26, Windows("74F182"), Width("74F182"), 26, classes, new[] { "18", "181", "182", "82" }, 1);

            Assert.That(r, Is.Not.Null);
            Assert.That(r!.Value.Number, Is.EqualTo("182"));
            Assert.That(r.Value.UpperFamily, Is.EqualTo("S"));
            Assert.That(r.Value.LowerFamily, Is.EqualTo("F"));
            Assert.That(r.Value.Score, Is.GreaterThan(-1.0));
            Assert.That(r.Value.Margin, Is.GreaterThan(0.15));
        }

        /// <summary>
        /// Under a column the upper line carries the count: "3x74S381/" over "74F381".
        /// </summary>
        [Test]
        public void ATwoLineNoteUnderAColumn_HasItsCountOnTheUpperLine()
        {
            int classes = LetterNet.Classes.Length;
            TypeNotePairReading? r = TypeNotes.ReadPair(Windows("3x74S381/"), Width("3x74S381/"), 26, Windows("74F381"), Width("74F381"), 26, classes, new[] { "181", "381", "38" }, 3);

            Assert.That(r, Is.Not.Null);
            Assert.That(r!.Value.Number, Is.EqualTo("381"));
            Assert.That(r.Value.UpperFamily, Is.EqualTo("S"));
            Assert.That(r.Value.LowerFamily, Is.EqualTo("F"));
        }

        /// <summary>
        /// Two lines that name different chip numbers are no pair: no number scores well on both.
        /// </summary>
        [Test]
        public void TwoLinesThatNameDifferentNumbers_AreNoPair()
        {
            int classes = LetterNet.Classes.Length;
            TypeNotePairReading? r = TypeNotes.ReadPair(Windows("S240/"), Width("S240/"), 26, Windows("F374"), Width("F374"), 26, classes, new[] { "240", "374" }, 1);

            Assert.That(r == null || r.Value.Score <= -1.0, Is.True);
        }

        /// <summary>
        /// An upper line read alone, told it may end in a slash, gives its type and not the number with
        /// a character more; without being told, the reading of "S240/" is not trusted to be the 240.
        /// </summary>
        [Test]
        public void AnUpperLineReadAlone_MayEndInASlash()
        {
            int classes = LetterNet.Classes.Length;
            TypeNoteReading? r = TypeNotes.Read(Windows("S240/"), classes, Width("S240/"), 26, new[] { "240", "241", "40" }, 1, true);

            Assert.That(r, Is.Not.Null);
            Assert.That(r!.Value.Number, Is.EqualTo("240"));
            Assert.That(r.Value.Family, Is.EqualTo("S"));
        }

        /// <summary>
        /// The parts of a catalogue that are not 74-series chips and can be written whole in a note:
        /// digits and capital letters, a dash inside allowed, at least four characters.
        /// </summary>
        [Test]
        public void TheWholeNames_AreTheCataloguesPartsThatAreNot74Series()
        {
            List<string> names = TypeNotes.Others(new[] { "74F244", "7400", "2918", "63S081", "HY5010-100", "HM51258P_10", "6305", "PAL16L8", "293", "2918" });

            Assert.That(names, Is.EqualTo(new[] { "2918", "6305", "63S081", "HY5010-100", "PAL16L8" }));
        }

        /// <summary>
        /// A note that names a part that is not a 74-series chip ("2918") is read as that part, whole,
        /// and not as the 74 chip number that is nearest to it (298).
        /// </summary>
        [Test]
        public void APartThatIsNot74Series_IsReadByItsWholeName()
        {
            string[] numbers = { "18", "29", "291", "298" };
            TypeNoteReading? r = TypeNotes.Read(Windows("2918"), LetterNet.Classes.Length, Width("2918"), 26, numbers, 1, false, new[] { "2918", "2942" });

            Assert.That(r, Is.Not.Null);
            Assert.That(r!.Value.Whole, Is.True);
            Assert.That(r.Value.Number, Is.EqualTo("2918"));
            Assert.That(r.Value.Family, Is.Empty);
            Assert.That(r.Value.Score, Is.GreaterThan(-0.6));
            Assert.That(r.Value.Margin, Is.GreaterThan(0.15));
        }

        /// <summary>
        /// Under a column the count stands in front of the whole name ("6x2918"); a name in brackets
        /// ("(63S081)") and one with a dash ("HY5010-100") are read too.
        /// </summary>
        [Test]
        public void AWholeName_IsReadWithACount_InBrackets_AndWithADash()
        {
            int classes = LetterNet.Classes.Length;
            string[] numbers = { "18", "81", "100", "298" };
            string[] others = { "2918", "63S081", "HY5010-100" };

            TypeNoteReading? counted = TypeNotes.Read(Windows("6x2918"), classes, Width("6x2918"), 26, numbers, 6, false, others);
            Assert.That(counted!.Value.Whole, Is.True);
            Assert.That(counted.Value.Number, Is.EqualTo("2918"));

            TypeNoteReading? bracketed = TypeNotes.Read(Windows("(63S081)"), classes, Width("(63S081)"), 26, numbers, 1, false, others);
            Assert.That(bracketed!.Value.Whole, Is.True);
            Assert.That(bracketed.Value.Number, Is.EqualTo("63S081"));

            TypeNoteReading? dashed = TypeNotes.Read(Windows("HY5010-100"), classes, Width("HY5010-100"), 26, numbers, 1, false, others);
            Assert.That(dashed!.Value.Whole, Is.True);
            Assert.That(dashed.Value.Number, Is.EqualTo("HY5010-100"));
        }

        /// <summary>
        /// The whole names are rivals only: a 74 type is still read as its chip number and family.
        /// </summary>
        [Test]
        public void A74Type_IsStillReadAsANumber_WhenWholeNamesAreTried()
        {
            TypeNoteReading? r = TypeNotes.Read(Windows("F298"), LetterNet.Classes.Length, Width("F298"), 26, new[] { "29", "298", "98" }, 1, false, new[] { "2918", "2942" });

            Assert.That(r, Is.Not.Null);
            Assert.That(r!.Value.Whole, Is.False);
            Assert.That(r.Value.Number, Is.EqualTo("298"));
            Assert.That(r.Value.Family, Is.EqualTo("F"));
            Assert.That(r.Value.Margin, Is.GreaterThan(0.15));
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

                // a slash, a bracket and a dash have no class: the network sees nothing it knows there
                // (-1 = every class low)
                int cls = ch == 'x' ? Array.IndexOf(LetterNet.Classes, "x") : ch == '/' || ch == '(' || ch == ')' || ch == '-' ? -1 : LetterNet.IndexOf(ch);
                for (int c = 0; c < classes; c++)
                    logP[(w * classes) + c] = cls < 0 ? Math.Log(1.0 / classes) : c == cls ? Math.Log(0.97) : rest;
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
