//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The card index (<see cref="CardIndex"/>): the text file the web page reads to list the
    /// cards. What is written is read back the same, for made-up cards and for every card in
    /// <c>sheets/</c>; text that is not an index is refused with the line named; and the
    /// command-line command <c>card-index</c> writes the same text to a file.
    /// </summary>
    [TestFixture]
    public class CardIndexTests
    {
        private static readonly string Sheets = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets");
        private string _out = "";

        [SetUp]
        public void SetUp()
        {
            _out = Path.Combine(TestContext.CurrentContext.WorkDirectory, "card-index-" + TestContext.CurrentContext.Test.Name + ".txt");
        }

        [TearDown]
        public void TearDown()
        {
            if (File.Exists(_out))
                File.Delete(_out);
        }

        // runs the command-line tool and gives its exit code, standard output and standard error
        private static int Run(out string output, out string error, params string[] args)
        {
            TextWriter oldOut = Console.Out, oldError = Console.Error;
            StringWriter o = new(), e = new();
            Console.SetOut(o);
            Console.SetError(e);
            try
            {
                int code = RetroSchematic.Cli.Program.Main(args);
                output = o.ToString();
                error = e.ToString();
                return code;
            }
            finally
            {
                Console.SetOut(oldOut);
                Console.SetError(oldError);
            }
        }

        [Test]
        public void EveryCardInSheetsIsWrittenAndReadBackTheSame()
        {
            List<string> problems = new();
            List<CardEntry> cards = CardLibrary.Scan(Sheets, problems);
            Assert.That(problems, Is.Empty);
            Assert.That(cards.Count, Is.GreaterThan(0));

            List<CardEntry> back = CardIndex.Read(CardIndex.Write(cards, Sheets));

            Assert.That(back.Count, Is.EqualTo(cards.Count));
            for (int i = 0; i < cards.Count; i++)
            {
                string relative = Path.GetRelativePath(Sheets, cards[i].File).Replace('\\', '/');
                Assert.That(back[i].File, Is.EqualTo(relative));
                Assert.That(back[i].Family, Is.EqualTo(cards[i].Family), relative);
                Assert.That(back[i].Number, Is.EqualTo(cards[i].Number), relative);
                Assert.That(back[i].Id, Is.EqualTo(cards[i].Id), relative);
                Assert.That(back[i].Title, Is.EqualTo(cards[i].Title), relative);
                Assert.That(back[i].Pages, Is.EqualTo(cards[i].Pages), relative);
                Assert.That(back[i].Parts, Is.EqualTo(cards[i].Parts), relative);
            }
        }

        [Test]
        public void TheFileIsWrittenAsItsPathUnderTheLibraryWithForwardSlashes()
        {
            List<CardEntry> cards = new()
            {
                new CardEntry { File = Path.Combine(Sheets, "nd-100", "9999-made-up.rsc"), Family = "ND-100", Number = "9999", Id = "9Z99", Title = "Made up", Pages = 3, Parts = 41 },
            };

            string text = CardIndex.Write(cards, Sheets);

            Assert.That(text, Is.EqualTo(CardIndex.Header + "\nnd-100/9999-made-up.rsc\tND-100\t9999\t9Z99\tMade up\t3\t41\n"));
        }

        [Test]
        public void ATabOrLineBreakInATitleIsWrittenAsASpaceSoTheLineStaysOneCard()
        {
            List<CardEntry> cards = new()
            {
                new CardEntry { File = Path.Combine(Sheets, "a.rsc"), Family = "ND-100", Number = "1", Id = "1", Title = "Two\tparts\nof a title", Pages = 1, Parts = 0 },
            };

            List<CardEntry> back = CardIndex.Read(CardIndex.Write(cards, Sheets));

            Assert.That(back.Count, Is.EqualTo(1));
            Assert.That(back[0].Title, Is.EqualTo("Two parts of a title"));
        }

        [Test]
        public void AnEmptyTitleAndSheetNumberAreKeptEmpty()
        {
            List<CardEntry> cards = new()
            {
                new CardEntry { File = Path.Combine(Sheets, "a.rsc"), Family = CardLibrary.UnknownFamily, Number = "7", Id = "", Title = "", Pages = 1, Parts = 2 },
            };

            List<CardEntry> back = CardIndex.Read(CardIndex.Write(cards, Sheets));

            Assert.That(back[0].Id, Is.EqualTo(""));
            Assert.That(back[0].Title, Is.EqualTo(""));
            Assert.That(back[0].Parts, Is.EqualTo(2));
        }

        [Test]
        public void ACardFileOutsideTheLibraryFolderIsRefused()
        {
            List<CardEntry> cards = new()
            {
                new CardEntry { File = Path.Combine(Path.GetDirectoryName(Sheets)!, "elsewhere.rsc"), Family = "ND-100", Number = "1", Id = "1", Title = "t", Pages = 1, Parts = 0 },
            };

            Assert.That(() => CardIndex.Write(cards, Sheets), Throws.ArgumentException);
        }

        [Test]
        public void LinesEndingInCarriageReturnLineFeedAreRead()
        {
            List<CardEntry> back = CardIndex.Read(CardIndex.Header + "\r\nnd-100/a.rsc\tND-100\t1\t1A\tTitle\t2\t3\r\n");

            Assert.That(back.Count, Is.EqualTo(1));
            Assert.That(back[0].Parts, Is.EqualTo(3));
            Assert.That(back[0].Title, Is.EqualTo("Title"));
        }

        [Test]
        public void TextWithoutTheHeaderIsRefused()
        {
            FormatException? e = Assert.Throws<FormatException>(() => CardIndex.Read("nd-100/a.rsc\tND-100\t1\t1A\tTitle\t2\t3\n"));
            Assert.That(e!.Message, Does.Contain("line 1"));
            Assert.Throws<FormatException>(() => CardIndex.Read(""));
        }

        [Test]
        public void ALineWithTooFewFieldsIsRefusedAndNamed()
        {
            FormatException? e = Assert.Throws<FormatException>(() => CardIndex.Read(CardIndex.Header + "\nnd-100/a.rsc\tND-100\t1\t1A\tTitle\t2\t3\nnd-100/b.rsc\tND-100\n"));
            Assert.That(e!.Message, Does.Contain("line 3"));
            Assert.That(e.Message, Does.Contain("2 fields"));
        }

        [Test]
        public void ALineWithTooManyFieldsIsRefused()
        {
            FormatException? e = Assert.Throws<FormatException>(() => CardIndex.Read(CardIndex.Header + "\na\tb\tc\td\te\t1\t2\textra\n"));
            Assert.That(e!.Message, Does.Contain("line 2"));
        }

        [Test]
        public void ACountThatIsNotANumberIsRefused()
        {
            FormatException? e = Assert.Throws<FormatException>(() => CardIndex.Read(CardIndex.Header + "\na\tb\tc\td\te\tmany\t2\n"));
            Assert.That(e!.Message, Does.Contain("line 2"));
        }

        [Test]
        public void TheCommandWritesTheIndexOfTheSheetsFolder()
        {
            Assert.That(Run(out string output, out string error, "card-index", Sheets, _out), Is.EqualTo(0), error);

            List<string> problems = new();
            List<CardEntry> cards = CardLibrary.Scan(Sheets, problems);
            Assert.That(File.ReadAllText(_out), Is.EqualTo(CardIndex.Write(cards, Sheets)));
            Assert.That(output, Does.Contain(cards.Count + " cards"));
        }

        [Test]
        public void TheCommandRefusesAFolderThatIsNotThere()
        {
            Assert.That(Run(out _, out string error, "card-index", Path.Combine(Sheets, "no-such-folder"), _out), Is.EqualTo(1));
            Assert.That(error, Does.Contain("no such folder"));
            Assert.That(File.Exists(_out), Is.False);
        }

        [Test]
        public void TheCommandWithAMissingFileNameIsAWrongCommandLine()
        {
            Assert.That(Run(out _, out _, "card-index", Sheets), Is.EqualTo(2));
        }
    }
}
