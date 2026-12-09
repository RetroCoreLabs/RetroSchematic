//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The new-card recipe worked out from a card's own data: each step done, open, or not built in
    /// the app yet, with its counts and the window command that does it.
    /// </summary>
    [TestFixture]
    public class ImportStepsTests
    {
        /// <summary>
        /// An empty card has every step left; the two readers the app does not have show as not built.
        /// </summary>
        [Test]
        public void AnEmptyCard_HasEveryStepLeft_AndTheMissingReadersShowAsNotBuilt()
        {
            List<ImportStep> steps = ImportSteps.For(new Netlist(), null);
            Assert.That(steps, Has.Count.EqualTo(9));
            for (int i = 0; i < steps.Count; i++)
            {
                Assert.That(steps[i].Number, Is.EqualTo(i + 1));
                Assert.That(steps[i].State, Is.Not.EqualTo(ImportStepState.Done), steps[i].Title);
            }
            Assert.That(steps[5].State, Is.EqualTo(ImportStepState.NotBuilt), "codes and types: no offline reader");
            Assert.That(steps[6].State, Is.EqualTo(ImportStepState.NotBuilt), "photo print: no offline reader");
            Assert.That(steps[0].Command, Is.EqualTo("ui.file.import-board-info-from-the"));
        }

        /// <summary>
        /// The board steps are done once the board is in, the grid named, every component photo has its
        /// corners and its chips; the reading step is open while a box waits for a person.
        /// </summary>
        [Test]
        public void TheCardsOwnData_MarksTheStepsDone_AndCountsWhatIsLeft()
        {
            List<PhotoPoint> four = new() { new(), new(), new(), new() };
            Netlist n = new()
            {
                Board = new BoardSection(),
                Pcb = new PcbLayout { Generation = "nd100-0.45in" },
                Sources = new List<SourcePage> { new() },
                Photos = new List<BoardPhoto>
                {
                    new() { Side = BoardSide.Component, Corners = four, Chips = new List<PhotoChip> { new() { Code = "13D", Cells = "13D", Type = "74LS244", State = ReviewState.Accepted } } },
                    new() { Side = BoardSide.Solder },
                },
                ReviewBoxes = new List<ReviewBox>
                {
                    new() { Source = 1, Kind = ReviewBoxes.KindChip, Code = "13D", Type = "74LS244" },
                    new() { Source = 1, Kind = ReviewBoxes.KindGate, Code = "8C", Ask = "S or F?" },
                },
            };
            List<ImportStep> steps = ImportSteps.For(n, null);
            for (int i = 0; i < 5; i++)
                Assert.That(steps[i].State, Is.EqualTo(ImportStepState.Done), steps[i].Title + ": " + steps[i].Detail);
            Assert.That(steps[5].State, Is.EqualTo(ImportStepState.Open), "a box waits for a person");
            Assert.That(steps[5].Detail, Does.StartWith("1 of 2 boxes read, 1 waiting for a person"));
            Assert.That(steps[5].Command, Is.EqualTo("ui.page.review-toggle"));
            Assert.That(steps[7].Detail, Does.StartWith("1 agree"), "the photo chip at 13D meets the drawing's 13D");
        }
    }
}
