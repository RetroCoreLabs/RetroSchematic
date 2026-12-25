//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// What the check of the chips on a photo (<see cref="PhotoChipCheck"/>) asks of the window
    /// or page it works for: the card, the photo of the component side in view, what is typed
    /// for the picked chip, and the places it writes to.
    /// </summary>
    public interface IPhotoChipCheckHost
    {
        /// <summary>
        /// Gets the sheet shown, or null.
        /// </summary>
        SheetSession? Session { get; }

        /// <summary>
        /// Gets the place of the photo being checked in the card's photo list, -1 for none.
        /// </summary>
        int CheckPhotoIndex { get; }

        /// <summary>
        /// Gets the photo being checked, or null.
        /// </summary>
        BoardPhoto? CheckPhoto { get; }

        /// <summary>
        /// Gets a value indicating whether the check is open; a drag on the photo is taken only then.
        /// </summary>
        bool CheckOpen { get; }

        /// <summary>
        /// Gets the board type of the card, or null when it is not known.
        /// </summary>
        BoardTemplate? Template { get; }

        /// <summary>
        /// Gets the board's four corners on the photo, or null.
        /// </summary>
        GridPoint[]? Corners { get; }

        /// <summary>
        /// Gets the photo's scale along its edges, or null.
        /// </summary>
        PhotoScale? Scale { get; }

        /// <summary>
        /// Gets how many screen units one photo pixel takes at the zoom in force.
        /// </summary>
        double ScreenPerPixel { get; }

        /// <summary>
        /// Gets the type typed for the picked chip.
        /// </summary>
        string TypeText { get; }

        /// <summary>
        /// Gets the code typed for the picked chip.
        /// </summary>
        string CodeText { get; }

        /// <summary>
        /// Gets the comment typed for the picked chip.
        /// </summary>
        string CommentText { get; }

        /// <summary>
        /// Gets the marks drawn on the photo now.
        /// </summary>
        IReadOnlyList<FindMark>? Marks { get; }

        /// <summary>
        /// The board cells under a box on the photo.
        /// </summary>
        /// <param name="x">
        /// Left edge, photo pixels.
        /// </param>
        /// <param name="y">
        /// Top edge, photo pixels.
        /// </param>
        /// <param name="w">
        /// Width, photo pixels.
        /// </param>
        /// <param name="h">
        /// Height, photo pixels.
        /// </param>
        /// <returns>
        /// The cells, such as <c>13D-14D</c>, or null when the grid cannot say.
        /// </returns>
        string? CellsUnder(double x, double y, double w, double h);

        /// <summary>
        /// Draws these marks on the photo in place of the ones there (a drag in progress).
        /// </summary>
        /// <param name="marks">
        /// The marks.
        /// </param>
        void ShowMarks(List<FindMark> marks);

        /// <summary>
        /// Zooms the photo on a box.
        /// </summary>
        /// <param name="x">
        /// Left edge, photo pixels.
        /// </param>
        /// <param name="y">
        /// Top edge, photo pixels.
        /// </param>
        /// <param name="w">
        /// Width, photo pixels.
        /// </param>
        /// <param name="h">
        /// Height, photo pixels.
        /// </param>
        void ZoomTo(double x, double y, double w, double h);

        /// <summary>
        /// Writes on the status line.
        /// </summary>
        /// <param name="text">
        /// The words.
        /// </param>
        void CheckSay(string text);

        /// <summary>
        /// The card was changed: the buttons that depend on it are brought up to date.
        /// </summary>
        void CheckChanged();

        /// <summary>
        /// Another chip is picked, or its state changed: the check's panel is filled again.
        /// </summary>
        void CheckBar();

        /// <summary>
        /// The marks on the photo are drawn again from the card.
        /// </summary>
        void CheckRedraw();
    }
}
