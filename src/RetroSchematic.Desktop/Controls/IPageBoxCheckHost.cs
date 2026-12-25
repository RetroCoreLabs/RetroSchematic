//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System.Collections.Generic;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// What the check of the boxes on a card's original pages (<see cref="PageBoxCheck"/>) asks
    /// of the window or page it works for: the card, the page in view, the list's filters, the
    /// fields a person types in, and where it writes.
    /// </summary>
    public interface IPageBoxCheckHost
    {
        /// <summary>
        /// Gets the card, or null when none is open.
        /// </summary>
        SheetSession? Session { get; }

        /// <summary>
        /// Gets a value indicating whether the check is in use: an original page is in view and
        /// the check is switched on.
        /// </summary>
        bool CheckOpen { get; }

        /// <summary>
        /// Gets the original page in view (1 = the card's first).
        /// </summary>
        int ShownSource { get; }

        /// <summary>
        /// Gets how many screen units one pixel of the page takes at the zoom in use.
        /// </summary>
        double ScreenPerPixel { get; }

        /// <summary>
        /// Gets the kind the list shows: <see cref="PageBoxCheck.KindAll"/>, a kind of box, or
        /// <see cref="PageBoxCheck.KindSettle"/>.
        /// </summary>
        string KindFilter { get; }

        /// <summary>
        /// Gets the state the list shows: <see cref="PageBoxCheck.FilterAll"/> or a state's word.
        /// </summary>
        string StateFilter { get; }

        /// <summary>
        /// Gets a value indicating whether accepted boxes are left out of the list.
        /// </summary>
        bool HideAccepted { get; }

        /// <summary>
        /// Gets a value indicating whether the list has the least certain boxes first.
        /// </summary>
        bool LeastCertain { get; }

        /// <summary>
        /// Gets a value indicating whether the person sorted the list by one of its columns.
        /// </summary>
        bool SortedByColumn { get; }

        /// <summary>
        /// Gets the text of the comment field.
        /// </summary>
        string? CommentText { get; }

        /// <summary>
        /// Gets the text field: the pin number or code a text box holds.
        /// </summary>
        string? TextText { get; }

        /// <summary>
        /// Gets the position code field of a chip or gate box.
        /// </summary>
        string? CodeText { get; }

        /// <summary>
        /// Gets the chip type field of a chip or gate box.
        /// </summary>
        string? TypeText { get; }

        /// <summary>
        /// Gives the boxes of the list in the order it shows them.
        /// </summary>
        /// <returns>
        /// The box numbers (1 = first).
        /// </returns>
        List<int> ListedBoxes();

        /// <summary>
        /// Shows a box that was picked: its fields, its line in the list, and its place on the page.
        /// </summary>
        /// <param name="index">
        /// The box's number (1 = first).
        /// </param>
        /// <param name="b">
        /// The box.
        /// </param>
        void CheckPicked(int index, ReviewBox b);

        /// <summary>
        /// Makes ready for a box about to be drawn: the list shows that kind, the comment is
        /// emptied and no line is picked.
        /// </summary>
        /// <param name="kind">
        /// The kind of box.
        /// </param>
        void CheckAdding(string kind);

        /// <summary>
        /// Writes a line of status text.
        /// </summary>
        /// <param name="text">
        /// The text.
        /// </param>
        void CheckSay(string text);

        /// <summary>
        /// Adds to the line of status text.
        /// </summary>
        /// <param name="text">
        /// The text to add at its end.
        /// </param>
        void CheckSayMore(string text);

        /// <summary>
        /// Called after the card changed: the buttons that depend on it follow.
        /// </summary>
        void CheckChanged();

        /// <summary>
        /// Fills the list again.
        /// </summary>
        void CheckList();

        /// <summary>
        /// Draws the boxes on the page again.
        /// </summary>
        void CheckRedraw();

        /// <summary>
        /// Shows whether Fix is on.
        /// </summary>
        /// <param name="on">
        /// True while the next drag fixes the picked box.
        /// </param>
        void CheckFixShown(bool on);

        /// <summary>
        /// Shows a warning about the text typed, or takes it away.
        /// </summary>
        /// <param name="text">
        /// The warning; empty for none.
        /// </param>
        void CheckWarning(string text);

        /// <summary>
        /// Puts the keyboard in the text field.
        /// </summary>
        void CheckFocusText();
    }
}
