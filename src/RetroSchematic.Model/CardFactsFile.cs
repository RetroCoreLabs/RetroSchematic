//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// A card's library facts on their own, as the command <c>retroschematic card</c> reads them:
    /// a JSON object with an optional <c>card</c> and an optional <c>io</c> section, the same
    /// fields as in a sheet file (docs/FORMAT.md, "Card library facts").
    /// </summary>
    public sealed class CardFactsFile
    {
        /// <summary>
        /// The card section, or null to leave the sheet's as it is.
        /// </summary>
        public CardSection? Card { get; set; }

        /// <summary>
        /// The I/O section, or null to leave the sheet's as it is.
        /// </summary>
        public IoSection? Io { get; set; }
    }
}
