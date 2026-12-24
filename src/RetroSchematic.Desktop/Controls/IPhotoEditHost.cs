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
    /// What the edit drags on a board photo (<see cref="PhotoEdit"/>) ask of the window or page
    /// that shows the photo: the card, the board type, what is drawn over the photo of a side
    /// and where, and to draw it again after a change.
    /// </summary>
    public interface IPhotoEditHost
    {
        /// <summary>
        /// Gets the sheet shown, or null.
        /// </summary>
        SheetSession? Session { get; }

        /// <summary>
        /// Gets the card's board type, or null when it has none.
        /// </summary>
        BoardTemplate? Template { get; }

        /// <summary>
        /// Gets a value indicating whether the board's outline with its four corners is drawn.
        /// </summary>
        bool OutlineShown { get; }

        /// <summary>
        /// Gets a value indicating whether the board's grid with its row lines is drawn.
        /// </summary>
        bool GridShown { get; }

        /// <summary>
        /// Gets a value indicating whether the gold fingers of the card edge are drawn.
        /// </summary>
        bool FingersShown { get; }

        /// <summary>
        /// Gets a value indicating whether every chip box is drawn.
        /// </summary>
        bool BoxesShown { get; }

        /// <summary>
        /// Gets the connector the gold fingers belong to, with what each pin carries; null when
        /// not known.
        /// </summary>
        ConnectorInfo? FingerPins { get; }

        /// <summary>
        /// Gets what the row lines shown come from when the card has no rows stored (the
        /// suggestion from the drawing's chip codes, or the even split); empty when rows are stored.
        /// </summary>
        string RowsShownFrom { get; }

        /// <summary>
        /// The view that shows the photo of a side.
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <returns>
        /// The view.
        /// </returns>
        ImageView ViewOf(BoardSide side);

        /// <summary>
        /// The board's four corners on the photo shown for a side, in the photo's pixels.
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <returns>
        /// The corners, or null when no photo of that side is shown with an outline.
        /// </returns>
        GridPoint[]? CornersOf(BoardSide side);

        /// <summary>
        /// The measured scale used on the photo shown for a side.
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <returns>
        /// The scale, or null when the corners alone place things.
        /// </returns>
        PhotoScale? ScaleOf(BoardSide side);

        /// <summary>
        /// The place in the card's list of photos of the photo shown for a side.
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <returns>
        /// The place, 0 first, or -1 when the card has no photo of that side.
        /// </returns>
        int PhotoIndexOf(BoardSide side);

        /// <summary>
        /// The chip boxes drawn on the photo of a side. A box that is dragged is replaced in
        /// this list by the box where it is now.
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <returns>
        /// The boxes.
        /// </returns>
        List<PcbBox> BoxesOf(BoardSide side);

        /// <summary>
        /// The gold fingers drawn on the photo of a side.
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <returns>
        /// The fingers.
        /// </returns>
        List<EdgeFinger> FingersOf(BoardSide side);

        /// <summary>
        /// The board rows shown when no row line is being dragged: the card's own, else the
        /// starting lines.
        /// </summary>
        /// <returns>
        /// The rows.
        /// </returns>
        List<GridRow> RowsShown();

        /// <summary>
        /// Draws what is over the photos again from the card, and brings the buttons up to date.
        /// </summary>
        /// <param name="buttons">
        /// False while a row line is being dragged: only the drawing over the photos follows.
        /// </param>
        void PhotoRefresh(bool buttons);

        /// <summary>
        /// Puts words on the status line.
        /// </summary>
        /// <param name="text">
        /// The words.
        /// </param>
        void PhotoSay(string text);
    }
}
