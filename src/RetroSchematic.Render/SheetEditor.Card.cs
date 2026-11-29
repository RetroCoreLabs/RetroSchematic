//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// The card library facts of the sheet: its card section and its I/O section
    /// (docs/CARD-LIBRARY.md). One undo step.
    /// </summary>
    public sealed partial class SheetEditor
    {
        /// <summary>
        /// Replaces the card section and the I/O section with the ones given; a null one is left
        /// as it is. The result is checked as a reader checks it, and a refused change leaves the
        /// sheet as it was.
        /// </summary>
        /// <param name="facts">
        /// The new sections.
        /// </param>
        /// <returns>
        /// What was done, in words.
        /// </returns>
        /// <exception cref="SheetEditException">
        /// The sheet is read-only, or the sections break a rule of the format.
        /// </exception>
        public string SetCardFacts(CardFactsFile facts)
        {
            CheckWritable();
            Netlist test = NetlistReader.Clone(Root);
            if (facts.Card != null)
                test.Card = NetlistReader.Clone(facts.Card);
            if (facts.Io != null)
                test.Io = NetlistReader.Clone(facts.Io);
            try
            {
                CardCheck.Check(test);
            }
            catch (NetlistException e)
            {
                throw new SheetEditException("The card facts were refused: " + e.Message);
            }
            Snapshot();
            if (facts.Card != null)
                Root.Card = test.Card;
            if (facts.Io != null)
                Root.Io = test.Io;
            Done();
            return (facts.Card != null ? "Card section set. " : "") + (facts.Io != null ? "I/O section set." : "");
        }
    }
}
