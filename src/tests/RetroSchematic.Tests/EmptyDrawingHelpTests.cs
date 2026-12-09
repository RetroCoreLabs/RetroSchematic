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
    /// The text the Drawing tab shows while a card has no parts: the card's own counts of what has been
    /// read on the original pages, and the steps still needed before a symbol is drawn.
    /// </summary>
    [TestFixture]
    public class EmptyDrawingHelpTests
    {
        /// <summary>
        /// A card with read boxes and no parts gets its counts and the steps; one part makes the text go.
        /// </summary>
        [Test]
        public void ACardWithReadBoxesAndNoParts_SaysWhatIsReadAndWhatIsLeft_AndAPartEndsIt()
        {
            Netlist n = new()
            {
                Sources = new List<SourcePage> { new(), new() },
                ReviewBoxes = new List<ReviewBox>
                {
                    new() { Kind = ReviewBoxes.KindChip, Code = "13D", Type = "74LS244" },
                    new() { Kind = ReviewBoxes.KindGate, Code = "8C", Type = "74S04" },
                    new() { Kind = ReviewBoxes.KindGate, Code = "31G", Ask = "S or F?" },
                    new() { Kind = ReviewBoxes.KindChip, State = ReviewState.Rejected },
                    new() { Kind = ReviewBoxes.KindPin, Text = "3" },
                    new() { Kind = ReviewBoxes.KindPin, Text = "4", State = ReviewState.Accepted },
                },
            };
            string? text = EmptyDrawingHelp.Text(n);
            Assert.That(text, Is.Not.Null);
            Assert.That(text, Does.Contain("no parts"));
            Assert.That(text, Does.Contain("2 original pages"));
            // the rejected box is not counted; the box with a question has no type
            Assert.That(text, Does.Contain("3 chip and gate boxes, 2 of them with a position code and chip type, 1 waiting for a person"));
            Assert.That(text, Does.Contain("2 pin number boxes, 1 of them checked"));
            Assert.That(text, Does.Contain("Accept (MCP accept_find)"));
            Assert.That(text, Does.Contain("Connect (MCP connect_pin_on_page)"));

            n.Parts.Add(new Part { Ref = "13D", Type = "74LS244" });
            Assert.That(EmptyDrawingHelp.Text(n), Is.Null, "a card with a part has something to draw");
        }

        /// <summary>
        /// A card with no original pages and no parts says so, instead of counting boxes it cannot have.
        /// </summary>
        [Test]
        public void ACardWithNoPagesAndNoParts_SaysTheyAreMissing()
        {
            string? text = EmptyDrawingHelp.Text(new Netlist());
            Assert.That(text, Does.Contain("no original pages"));
            Assert.That(text, Does.Not.Contain("pin number boxes"));
        }
    }
}
